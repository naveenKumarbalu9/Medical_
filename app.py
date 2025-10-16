import os
import base64
from datetime import datetime
from flask import Flask, render_template, request, redirect, url_for, flash, session, send_from_directory
from werkzeug.security import generate_password_hash, check_password_hash
from werkzeug.utils import secure_filename
import google.generativeai as genai
from flask_mysqldb import MySQL
from config import Config

# Initialize Flask app
app = Flask(__name__)
app.config.from_object(Config)
Config.init_app(app)

# Initialize MySQL
mysql = MySQL(app)

# Configure Gemini AI
genai.configure(api_key=app.config['GEMINI_API_KEY'])

def allowed_file(filename):
    return '.' in filename and \
           filename.rsplit('.', 1)[1].lower() in app.config['ALLOWED_EXTENSIONS']

def encode_image(image_path):
    with open(image_path, "rb") as image_file:
        return image_file.read()

def get_prescription_info(image_path: str):
    model = genai.GenerativeModel("gemini-1.5-pro")
    
    image_data = encode_image(image_path)
    prompt = """
    Extract the following details from the prescription image:
    - Patient's full name
    - Patient's age and gender
    - Doctor's full name and license number
    - Prescription date
    - Medications with name, dosage, frequency, and duration
    - Additional notes or instructions
    If any information is missing or illegible, return 'Not available'.
    """
    
    response = model.generate_content([
        {"text": prompt},
        {"inline_data": {"mime_type": "image/jpeg", "data": base64.b64encode(image_data).decode("utf-8")}}
    ])
    
    return response.text if hasattr(response, "text") else "Error processing image."

@app.route('/')
def index():
    if 'loggedin' in session:
        return redirect(url_for('predict'))
    return redirect(url_for('login'))

@app.route('/login/', methods=['GET', 'POST'])
def login():
    if request.method == 'POST' and 'email' in request.form and 'password' in request.form:
        email = request.form['email']
        password = request.form['password']
        
        cursor = mysql.connection.cursor()
        cursor.execute('SELECT * FROM users WHERE email = %s', (email,))
        account = cursor.fetchone()
        
        if account and check_password_hash(account['password'], password):
            session['loggedin'] = True
            session['id'] = account['id']
            session['email'] = account['email']
            session['username'] = account['username']
            flash('Logged in successfully!', 'success')
            return redirect(url_for('predict'))
        else:
            flash('Incorrect email/password!', 'danger')
    
    return render_template('login.html')

@app.route('/register/', methods=['GET', 'POST'])
def register():
    if request.method == 'POST' and 'username' in request.form and 'password' in request.form and 'email' in request.form:
        username = request.form['username']
        email = request.form['email']
        password = request.form['password']
        
        hashed_password = generate_password_hash(password)
        
        cursor = mysql.connection.cursor()
        cursor.execute('SELECT * FROM users WHERE email = %s', (email,))
        account = cursor.fetchone()
        
        if account:
            flash('Account already exists!', 'danger')
        else:
            cursor.execute('INSERT INTO users (username, email, password) VALUES (%s, %s, %s)', 
                          (username, email, hashed_password))
            mysql.connection.commit()
            flash('You have successfully registered!', 'success')
            return redirect(url_for('login'))
    
    return render_template('register.html')

@app.route('/predict/', methods=['GET', 'POST'])
def predict():
    if 'loggedin' not in session:
        return redirect(url_for('login'))
    
    if request.method == 'POST':
        if 'file' not in request.files:
            flash('No file selected', 'error')
            return redirect(request.url)
        
        file = request.files['file']
        
        if file.filename == '':
            flash('No selected file', 'error')
            return redirect(request.url)
        
        if file and allowed_file(file.filename):
            filename = secure_filename(file.filename)
            timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
            unique_filename = f"{timestamp}_{filename}"
            save_path = os.path.join(app.config['UPLOAD_FOLDER'], unique_filename)
            file.save(save_path)
            
            # Process the image
            result = get_prescription_info(save_path)
            
            # Save to database
            cursor = mysql.connection.cursor()
            cursor.execute('INSERT INTO prescriptions (user_id, filename, extracted_text) VALUES (%s, %s, %s)',
                          (session['id'], unique_filename, result))
            mysql.connection.commit()
            
            return render_template('result.html', 
                                image_filename=unique_filename,
                                extracted_text=result)
        
        flash('Invalid file type. Allowed types are: png, jpg, jpeg', 'error')
    
    return render_template('predict.html', username=session['username'])

@app.route('/uploads/<filename>')
def uploaded_file(filename):
    return send_from_directory(app.config['UPLOAD_FOLDER'], filename)

@app.route('/logout/')
def logout():
    session.pop('loggedin', None)
    session.pop('id', None)
    session.pop('email', None)
    session.pop('username', None)
    return redirect(url_for('login'))

if __name__ == '__main__':
    app.run(debug=True)