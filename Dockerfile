# Use an official lightweight Python image.
# The slim version is optimized for size while remaining compatible with most packages.
FROM python:3.11-slim

# Set the working directory in the container
WORKDIR /app

# Set environment variables:
# 1. Prevent Python from writing .pyc files to disk
# 2. Ensure Python output is sent straight to terminal without buffering
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Copy the requirements file first to leverage Docker layer caching.
# This prevents re-installing dependencies if only the source code changes.
COPY requirements.txt .

# Install dependencies and Gunicorn for production.
# --no-cache-dir helps keep the image size small.
RUN pip install --no-cache-dir -r requirements.txt gunicorn

# Copy the rest of the application code
COPY . .

# Expose the port specified (8080)
EXPOSE 8080

# Start the application using Gunicorn.
# 'app:app' tells Gunicorn to look for the 'app' object in the 'app.py' module.
CMD ["gunicorn", "--bind", "0.0.0.0:8080", "--workers", "1", "--threads", "8", "--timeout", "0", "app:app"]