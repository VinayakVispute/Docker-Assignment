FROM python:3.13.11-alpine

# Set working directory
WORKDIR /app

# Copy requirements first (layer caching)
COPY requirements.txt .

RUN pip install -r requirements.txt waitress

# Copy application code
COPY app.py .

# Document the exposed port
EXPOSE 5000
# waitress-serve --host 127.0.0.1 hello:app
CMD ["waitress-serve", "--host", "0.0.0.0", "app:app"]
