# Use Ubuntu 22.04 LTS as the base image for environment stability
FROM ubuntu:22.04

# Disable interactive prompts during package installation
ENV DEBIAN_FRONTEND=noninteractive

# 1. Install core build system dependencies and utilities
RUN apt-get update && apt-get install -y \
    build-essential \
    cmake \
    ninja-build \
    git \
    python3 \
    python3-pip \
    python3-venv \
    curl \
    unzip \
    && rm -rf /var/lib/apt/lists/*

# 2. Install ARM cross-compilation toolchain for Zynq targets (Linux/GNU)
RUN apt-get update && apt-get install -y \
    gcc-arm-linux-gnueabihf \
    g++-arm-linux-gnueabihf \
    && rm -rf /var/lib/apt/lists/*

# 3. Install NASA F´ framework tools and GDS globally
# These tools manage the build process inside fprime-project
RUN pip3 install --upgrade pip && \
    pip3 install fprime-tools fprime-gds

# 4. Install Sonar Scanner CLI for static code analysis
# This will be used to analyze the custom Drivers and HAL in SoftwareStack
RUN curl -sSLo /tmp/sonar-scanner.zip https://binaries.sonarsource.com/Distribution/sonar-scanner-cli/sonar-scanner-cli-5.0.1.3006-linux.zip && \
    unzip /tmp/sonar-scanner.zip -d /opt && \
    ln -s /opt/sonar-scanner-5.0.1.3006-linux/bin/sonar-scanner /usr/local/bin/sonar-scanner && \
    rm /tmp/sonar-scanner.zip

# Set the working directory for the project volume mount
WORKDIR /project

# Default to bash for interactive sessions or CI script execution
CMD ["/bin/bash"]