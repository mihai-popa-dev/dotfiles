# My first Dockerfile
FROM ubuntu:latest

# Update package list
RUN apt-get update

# Install curl and git
RUN apt-get install -y curl git vim

# Install NVM
RUN curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.7/install.sh | bash

# Install Node.js LTS
ENV NVM_DIR=/root/.nvm
RUN bash -c "source $NVM_DIR/nvm.sh && nvm install --lts && nvm use --lts"

# Set working directory
WORKDIR /workspace
