# The recipe for the Docker box.
# 1. Start from a small Linux computer that already has Python
FROM python:3.13-slim

# 2. Print logs straight away, so you can read them in Cloud Run
ENV PYTHONUNBUFFERED=1 PORT=8080

# 3. Make a folder for the app and install what it needs
WORKDIR /app
COPY requirements-dev.txt .
RUN pip install --no-cache-dir -r requirements-dev.txt

# 4. Copy the app into the box
COPY . .

# 5. Do not run as the all-powerful root user
RUN useradd --create-home appuser
USER appuser

# 6. Start the web server on the port Cloud Run gives us
CMD exec gunicorn --bind :$PORT --workers 1 --threads 8 --timeout 0 app:app
