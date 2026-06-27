from flask import Flask
import os

app = Flask(__name__)

@app.route('/')
def home():
    return '''
    <!doctype html>
    <html>
      <head>
        <title>ECS Python Frontend</title>
        <style>
          body { font-family: Arial, sans-serif; background: #f4f7fb; text-align: center; padding-top: 80px; }
          .card { background: white; padding: 40px; border-radius: 14px; display: inline-block; box-shadow: 0 4px 16px rgba(0,0,0,0.12); }
          h1 { color: #1f4e79; }
        </style>
      </head>
      <body>
        <div class="card">
          <h1>Hello from Python UI on ECS!</h1>
          <p>This frontend container is running as an ECS Fargate task.</p>
          <p><b>Service:</b> frontend</p>
        </div>
      </body>
    </html>
    '''

@app.route('/health')
def health():
    return 'OK', 200

if __name__ == '__main__':
    port = int(os.environ.get('PORT', 5000))
    app.run(host='0.0.0.0', port=port)
