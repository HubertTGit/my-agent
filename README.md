# Search Agent (Google ADK)

A Google Agent Development Kit (ADK) agent powered by Gemini with the built-in `google_search` tool, containerized for Podman / Docker Compose.

## Project Structure

```text
.
├── Dockerfile
├── docker-compose.yml
├── requirements.txt
├── .dockerignore
├── .gitignore
└── search_agent/
    ├── __init__.py
    ├── agent.py
    └── .env            # Local environment variables (gitignored)
```

## Prerequisites

- **Google Cloud CLI (`gcloud`)** with Application Default Credentials (ADC) configured
- **Podman** (with `docker-compose` or `podman-compose`) — for containerized runs
- **Python 3.11+** — for optional local development without containers

## Setup

### 1. Authenticate with Google Cloud

```bash
gcloud auth application-default login
```

This creates `~/.config/gcloud/application_default_credentials.json`, which `docker-compose.yml` mounts read-only into the container.

### 2. Configure Environment Variables

Create `search_agent/.env`:

```dotenv
GOOGLE_GENAI_USE_ENTERPRISE=1
GOOGLE_CLOUD_PROJECT=<your-gcp-project-id>
GOOGLE_CLOUD_LOCATION=global
```

## Running with Podman Compose

### Start the Podman Machine (macOS)

If your Podman VM is not already running:

```bash
podman machine init   # First time only
podman machine start
```

### Start the Container (Up)

Build the image and start the container in detached mode:

```bash
podman compose up -d --build
```

Access the ADK Web UI at **http://localhost:8000**.

### View Logs

```bash
podman compose logs -f
```

### Stop and Remove the Container (Down)

```bash
podman compose down
```

*(Note: If you use Docker instead of Podman, replace `podman compose` with `docker compose`.)*

## Running Directly with Dockerfile (Without Compose)

```bash
# Build the image
podman build -t search-agent .

# Run the container
podman run -d --name search-agent -p 8000:8000 \
  --env-file search_agent/.env \
  -v "$HOME/.config/gcloud/application_default_credentials.json:/tmp/adc.json:ro" \
  -e GOOGLE_APPLICATION_CREDENTIALS=/tmp/adc.json \
  search-agent

# Stop and remove the container
podman stop search-agent && podman rm search-agent
```

## Local Development (Without Container)

```bash
python3.11 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
adk web
```

Then open **http://127.0.0.1:8000**.
