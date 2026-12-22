from flask import request
from prometheus_client import (
    CONTENT_TYPE_LATEST,
    CollectorRegistry,
    Counter,
    Histogram,
    generate_latest,
)


def initialize_metrics(app):
    # Create a separate metrics registry
    registry = CollectorRegistry()
    # Count incoming HTTP requests
    request_count = Counter(
        "flask_http_requests_total",
        "Total number of HTTP requests",
        ["method", "endpoint", "status"],
        registry=registry
    )
    # Measure HTTP request duration
    request_duration = Histogram(
        "flask_http_request_duration_seconds",
        "HTTP request duration in seconds",
        ["endpoint"],
        registry=registry
    )
    # Start measuring request duration
    @app.before_request
    def start_timer():
        import time
        request.start_time = time.perf_counter()

    # Record metrics after each request
    @app.after_request
    def record_metrics(response):
        import time
        duration = time.perf_counter() - request.start_time
        request_count.labels(
            method=request.method,
            endpoint=request.endpoint or "unknown",
            status=response.status_code
        ).inc()

        request_duration.labels(
            endpoint=request.endpoint or "unknown"
        ).observe(duration)

        return response

    # Expose metrics to Prometheus
    @app.route("/metrics", methods=["GET"])
    def metrics():
        return (
            generate_latest(registry),
            200,
            {"Content-Type": CONTENT_TYPE_LATEST}
        )
