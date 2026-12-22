
# ==========================================
# STAGE 1: BUILD DEPENDENCIES
# ==========================================
FROM python:3.12-slim AS builder

RUN apt-get update && \
    apt-get upgrade -y && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /build

COPY requirements.txt .

# Download all dependencies and their required packages
RUN pip install --no-cache-dir --upgrade pip && \
    pip wheel --no-cache-dir --wheel-dir=/wheels -r requirements.txt

# Verify that wheels were downloaded
RUN ls -lh /wheels


# ==========================================
# STAGE 2: PRODUCTION RUNTIME
# ==========================================
FROM python:3.12-slim AS runtime

RUN apt-get update && \
    apt-get upgrade -y && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /app

RUN useradd --create-home --uid 10001 appuser

# Copy dependencies from builder
COPY --from=builder /wheels /wheels

COPY requirements.txt .

# Install dependencies offline
RUN pip install --no-cache-dir --no-index --find-links=/wheels -r requirements.txt && \
    rm -rf /wheels

# Copy application
COPY app/ ./app/
COPY run.py .

# Set permissions
RUN chown -R appuser:appuser /app

USER appuser

EXPOSE 5000

# Health check
HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
    CMD python -c "import urllib.request; urllib.request.urlopen('http://127.0.0.1:5000/health', timeout=3)" || exit 1

# Start application using Gunicorn
CMD ["gunicorn", "--bind", "0.0.0.0:5000", "--workers", "2", "--access-logfile", "-", "--error-logfile", "-", "app:create_app()"]
