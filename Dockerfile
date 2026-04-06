# Dockerfile
FROM python:3.9-slim

WORKDIR /app

# Install dependencies first (leverage Docker cache)
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy all code
COPY . .

# Expose ports that might be used
EXPOSE 5050 5051 5052

# Environment variables for security (default safe fallbacks)
ENV FLASK_SECRET_KEY="production_super_secret"
ENV FLASK_API_TOKEN="business_api_token_2026"
ENV FLASK_ADMIN_PASSWORD="admin"

# Command is overridden in docker-compose.yml
CMD ["gunicorn", "--bind", "0.0.0.0:5050", "server.server:app"]
