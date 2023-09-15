FROM python:2.7-slim

# Install libcurl, libssl headers, and build tools
RUN apt-get update && apt-get install -y \
    libcurl4-openssl-dev \
    libssl-dev \
    curl \
    gcc \
    build-essential

WORKDIR /app

# Copy the setup.py and README.md first
COPY ./setup.py .
COPY ./README.md .

# Install dependencies
RUN python setup.py install

# Now copy the rest of the project
COPY . .

# Expose port for the application
EXPOSE 4404

WORKDIR /app/vgtranslate

# Command to run the application
CMD ["python2", "serve.py", "--debug-extra"]
