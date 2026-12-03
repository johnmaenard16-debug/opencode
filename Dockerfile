# Use the official OpenCode container image.
FROM ghcr.io/anomalyco/opencode:latest

WORKDIR /workspace

# OpenCode's container entrypoint is the opencode CLI.
CMD ["serve", "--hostname", "0.0.0.0", "--port", "4096"]
