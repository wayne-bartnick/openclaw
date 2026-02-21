# OpenClaw Dockerfile for Ollama Integration

FROM ollama/ollama:latest

COPY ./entrypoint.sh /usr/local/bin/entrypoint.sh

RUN apt-get update && apt-get install -y dos2unix curl
RUN dos2unix /usr/local/bin/entrypoint.sh

RUN chmod +x /usr/local/bin/entrypoint.sh

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]