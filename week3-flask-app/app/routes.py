from flask import Blueprint, jsonify

main = Blueprint("main", __name__)

@main.route("/")
def home():
    return jsonify({
        "application": "week3-flask-app",
        "message": "Welcome to DevOps application",
        "status": "running"
    })

@main.route("/health")
def health():
    return jsonify({
        "status": "healthy"
    })