# DevSecOps Workshop

A complete DevSecOps CI/CD pipeline implementation using GitHub Actions, Docker, GHCR, and Kubernetes (Minikube).

## 🏗️ Project Structure

```
devsecops-workshop/
├── app/
│   ├── Dockerfile
│   ├── index.js
│   └── package.json
├── k8s/
│   ├── deployment.yaml
│   └── service.yaml
└── .github/
    └── workflows/
        └── cicd.yaml
```

## 🚀 Prerequisites

- Ubuntu 22.04 (VM or WSL2)
- Docker installed and running
- kubectl installed
- Minikube installed and running
- GitHub account with PAT (Personal Access Token)

## 📋 Setup Instructions

### 1. Environment Setup

```bash
# Update system
sudo apt update && sudo apt upgrade -y

# Install Docker
sudo apt install -y docker.io docker-compose git curl wget
sudo systemctl enable docker
sudo systemctl start docker
sudo usermod -aG docker "$USER"
# Logout and login again

# Install kubectl
curl -LO https://dl.k8s.io/release/v1.31.0/bin/linux/amd64/kubectl
chmod +x kubectl
sudo mv kubectl /usr/local/bin/

# Install Minikube
curl -LO https://storage.googleapis.com/minikube/releases/latest/minikube-linux-amd64
sudo install minikube-linux-amd64 /usr/local/bin/minikube

# Start Minikube
minikube start --driver=docker
kubectl get nodes
```

### 2. GitHub Configuration

1. **Create GitHub PAT**:
   - Go to: GitHub → Settings → Developer Settings → Personal Access Tokens → Classic
   - Permissions: `read:packages`, `write:packages`, `delete:packages`, `repo`

2. **Add Repository Secret**:
   - Go to: Repository → Settings → Secrets and variables → Actions
   - Add secret named `GHCR_PAT` with your PAT value

3. **Update deployment.yaml**:
   - Replace `<YOUR_GITHUB_USERNAME>` with your actual GitHub username

### 3. Self-Hosted Runner Setup

1. Go to: Repository → Settings → Actions → Runners → New self-hosted runner
2. Select Linux and follow the commands
3. Keep the runner running: `./run.sh`

### 4. Push Code

```bash
git add .
git commit -m "Initial commit"
git push origin main
```

### 5. Access the Application

```bash
# Get service URL
minikube service devsecops-svc --url

# Or port-forward
kubectl port-forward svc/devsecops-svc 3000:3000
# Visit: http://localhost:3000
```

## 🧹 Cleanup

```bash
kubectl delete deployment devsecops-app
kubectl delete svc devsecops-svc
minikube delete
```

## 📚 Technologies Used

- **Container Runtime**: Docker
- **Container Registry**: GitHub Container Registry (GHCR)
- **Orchestration**: Kubernetes (Minikube)
- **CI/CD**: GitHub Actions (Self-Hosted Runner)
- **Security Scanning**: Trivy
- **Versioning**: Semantic Versioning
