import os

class Config:
    SECRET_KEY ='abcdef'
    UPLOAD_FOLDER = 'uploads'
    ALLOWED_EXTENSIONS = {'png', 'jpg', 'jpeg'}
    GEMINI_API_KEY = "AIzaSyDk5ZhY29kxlZ_1GqGw6TzDdvWGzE413q4"
    MAX_CONTENT_LENGTH = 16 * 1024 * 1024  # 16MB upload limit
    
    # MySQL configurations
    MYSQL_HOST = 'localhost'
    MYSQL_USER = 'root'
    MYSQL_PASSWORD = ''
    MYSQL_DB = 'medical_prescription_db'
    MYSQL_CURSORCLASS = 'DictCursor'

    @staticmethod
    def init_app(app):
        # Create necessary folders
        if not os.path.exists(Config.UPLOAD_FOLDER):
            os.makedirs(Config.UPLOAD_FOLDER)