FROM python:2.7-slim

# Install libcurl, libssl headers, and build tools
RUN apt-get update && apt-get install -y \
    libcurl4-openssl-dev \
    libssl-dev \
    curl \
    gcc \
    build-essential

WORKDIR /app

# Copy the entire project into the container
COPY . .

# Install dependencies using setup.py
RUN python setup.py install

# Expose port for the application
EXPOSE 4404

WORKDIR /app/vgtranslate

# Command to run the application
CMD ["python", "serve.py", "--debug"]
