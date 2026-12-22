import pytest

from app import create_app


@pytest.fixture
def client():
    app = create_app()
    app.config["TESTING"] = True
    with app.test_client() as client:
        yield client
def test_home_endpoint(client):
    response = client.get("/")
    assert response.status_code == 200
    data = response.get_json()
    assert data["application"] == "week3-flask-app"
    assert data["status"] == "running"
def test_health_endpoint(client):
    response = client.get("/health")
    assert response.status_code == 200
    data = response.get_json()
    assert data["status"] == "healthy"
def test_metrics_endpoint(client):
    # Generate an application request first
    client.get("/")
    response = client.get("/metrics")
    assert response.status_code == 200
    assert b"flask_http_requests_total" in response.data
    assert b"flask_http_request_duration_seconds" in response.data
def test_invalid_endpoint(client):
    response = client.get("/invalid")
    assert response.status_code == 404
