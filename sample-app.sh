#!/bin/bash

set -e

# Create application directories
mkdir -p tempdir/templates
mkdir -p tempdir/static

# Copy application files
cp sample_app.py tempdir/
cp -r templates/. tempdir/templates/
cp -r static/. tempdir/static/

# Create Dockerfile (overwrite existing file)
cat > tempdir/Dockerfile <<'EOF'
FROM python:3.12-slim

WORKDIR /home/myapp

RUN pip install --no-cache-dir --progress-bar off flask

COPY ./static /home/myapp/static/
COPY ./templates /home/myapp/templates/
COPY sample_app.py /home/myapp/

EXPOSE 5050

CMD ["python", "/home/myapp/sample_app.py"]
EOF

# Build Docker image
cd tempdir
docker build -t sampleapp .

# Remove previous container if exists
docker rm -f samplerunning 2>/dev/null || true

# Run container
docker run -d -p 5050:5050 --name samplerunning sampleapp

# Display container status
docker ps -a
