# OpenCode Server

Run an OpenCode server in a Docker container and connect from a browser or compatible client.

## Deploy with Docker

This repository uses the official OpenCode container image. Your hosting provider must support Docker containers, HTTPS, and persistent volumes.

1. Create a new Docker service from this GitHub repository.
2. Set the service's listening port to `4096`.
3. Add a secret environment variable named `OPENCODE_SERVER_PASSWORD` with a long, unique password. Do not put the password in this repository.
4. Add persistent storage for these paths:
   - `/root/.local/share/opencode` (sessions and database)
   - `/root/.config/opencode` (configuration)
   - `/workspace` (your project files)
5. Deploy, then open the HTTPS URL provided by your host.

The server listens on port `4096` and uses HTTP Basic Authentication (username: `opencode`; password: the secret you configured).

## Run locally

```sh
docker compose up -d
```

Then open `http://localhost:4096`.

## Add provider credentials

If you use an AI provider that requires an API key, add its environment variable in your hosting provider's secret settings (for example, `ANTHROPIC_API_KEY`). Never commit API keys or passwords.

## Security and persistence

- Keep `OPENCODE_SERVER_PASSWORD` set. Do not expose an unprotected server to the public internet.
- Use your host's HTTPS URL; do not share the password publicly.
- Attach persistent volumes to all three paths above, or sessions, settings, and workspace files may be lost when the container is replaced.
- This repository does not include any API keys or passwords.

## Official documentation

- [OpenCode server and Docker instructions](https://opencode.ai/docs/cli/web)
