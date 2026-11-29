FROM docker.io/library/python:3.11-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

WORKDIR /app

# Create a non-root user
RUN adduser --disabled-password --gecos "" appuser \
    && chown appuser:appuser /app

# Install Python dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy agent source
COPY --chown=appuser:appuser search_agent/ ./search_agent/

USER appuser

EXPOSE 8000

CMD ["adk", "web", "--host", "0.0.0.0", "--port", "8000", "."]
