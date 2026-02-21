# .devcontainer/Dockerfile

FROM mcr.microsoft.com/devcontainers/base:ubuntu

# install dependencies & install Node
RUN apt-get update && apt-get install -y \
    iputils-ping \
    curl \
    autossh \
    && rm -rf /var/lib/apt/lists/*
