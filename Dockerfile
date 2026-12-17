# Use an official Python runtime as the base image
FROM python:3.13-slim

# Set the working directory in the container
WORKDIR /app

# Install system dependencies required for pandas
RUN apt-get update && apt-get install -y \
    gcc \
    python3-dev
    # \
    #&& rm -rf /var/lib/apt/lists/*

# Copy the current directory contents into the container at /app
COPY data /app
COPY requirements.txt /app/requirements.txt

# Install pinned dependencies
RUN pip install --no-cache-dir -r /app/requirements.txt

# Command to run when the container starts
CMD ["python", "./oe3crawler.py", "all"]
