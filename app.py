import os
from flask import Flask, jsonify
from flask_cors import CORS

app = Flask(__name__)
# Enable CORS for all routes (adjust origins in production)
CORS(app, resources={r"/*": {"origins": "*"}})


@app.route('/')
def home():
    return "The Forbes Fortress is online."


@app.route('/health')
def health():
    return jsonify(status='ok')


if __name__ == '__main__':
    port = int(os.environ.get('PORT', 5000))
    app.run(host='0.0.0.0', port=port)
