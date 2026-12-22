from flask import Flask

from app.metrics import initialize_metrics
from app.routes import main


def create_app():
  app = Flask(__name__)
  app.register_blueprint(main)
  initialize_metrics(app)
  return app