# 1. Use Ubuntu as the base image
FROM ubuntu:22.04

# 2. Set environment variables to avoid prompts
ENV DEBIAN_FRONTEND=noninteractive

# 3. Install Python, pip, git, and other dependencies
RUN apt-get update && apt-get install -y \
    python3 \
    python3-pip \
    python3-venv \
    git \
    && rm -rf /var/lib/apt/lists/*

# 4. Set working directory inside the container
WORKDIR /app

# 5. Clone your Django project from GitHub
# Replace YOUR_USERNAME/YOUR_REPO with your actual GitHub repo
RUN git clone https://github.com/YOUR_USERNAME/YOUR_REPO.git /app

# 6. Install Python dependencies
RUN pip3 install --no-cache-dir -r requirements.txt

# 7. Expose Django default port
EXPOSE 8000

# 8. Run Django server
CMD ["python3", "manage.py", "runserver", "0.0.0.0:8000"]
