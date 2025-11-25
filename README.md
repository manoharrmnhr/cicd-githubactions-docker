# CI/CD Pipeline with GitHub Actions & Docker

This project demonstrates a complete CI/CD pipeline using GitHub Actions and Docker, with local deployment options using Docker Compose and Minikube.

## Project Structure

```
.
├── app.py              # Flask application
├── Dockerfile          # Docker image configuration
├── docker-compose.yml  # Docker Compose configuration
├── requirements.txt    # Python dependencies
├── test_app.py        # Unit tests
├── k8s/               # Kubernetes manifests
└── scripts/           # Deployment scripts
```

## Prerequisites

- Docker and Docker Compose
- Minikube (optional, for Kubernetes deployment)
- Python 3.9+
- GitHub account
- Docker Hub account

## Local Development

1. Clone the repository:
   ```bash
   git clone <your-repo-url>
   cd cicd-githubactions-docker
   ```

2. Create a virtual environment and install dependencies:
   ```bash
   python -m venv venv
   source venv/bin/activate  # On Windows: .\venv\Scripts\activate
   pip install -r requirements.txt
   ```

3. Run tests:
   ```bash
   pytest
   ```

## Deployment Options

### Docker Compose

Run the application using Docker Compose:
```bash
./scripts/deploy-docker.sh
```

The application will be available at http://localhost:5000

### Minikube (Kubernetes)

Deploy to Minikube:
```bash
./scripts/deploy-minikube.sh
```

## GitHub Actions Configuration

To enable CI/CD pipeline with GitHub Actions:

1. Add the following secrets to your GitHub repository:
   - `DOCKER_HUB_USERNAME`: Your Docker Hub username
   - `DOCKER_HUB_TOKEN`: Your Docker Hub access token

2. Push to the main branch to trigger the pipeline:
   ```bash
   git push origin main
   ```

The pipeline will:
1. Run tests
2. Build the Docker image
3. Push to Docker Hub (on main branch only)

## API Endpoints

- `GET /`: Returns a welcome message
- `GET /health`: Returns the application health status

## License

MIT