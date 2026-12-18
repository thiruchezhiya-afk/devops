# The recipe for the Docker box.
# 1. Start from a small Linux computer that already has Python
FROM python:3.13-slim

# 2. Print logs straight away, and listen on port 8080 (Cloud Run's default)
ENV PYTHONUNBUFFERED=1 PORT=8080

# 3. Make a folder for the app and install what it needs
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# 4. Copy the Django project (the "source" folder) into the box
COPY source/ .

# 5. Collect the CSS and JavaScript files, and create the SQLite database
RUN python manage.py collectstatic --noinput && python manage.py migrate --noinput

# 6. Do not run as the all-powerful root user. The app user owns /app,
#    so it can write to the database and the email folder
RUN useradd --create-home appuser && chown -R appuser /app
USER appuser

# 7. Start the web server on port 8080
CMD exec gunicorn --bind :$PORT --workers 1 --threads 8 --timeout 0 app.wsgi:application
