#!/bin/bash
# DevSecOps Workshop - Environment Setup Script
# Run this on Ubuntu 22.04 or WSL2

echo "=========================================="
echo "DevSecOps Workshop - Environment Setup"
echo "=========================================="

# Update system
echo "[1/6] Updating system..."
sudo apt update && sudo apt upgrade -y

# Install Docker and tools
echo "[2/6] Installing Docker and required tools..."
sudo apt install -y docker.io docker-compose git curl wget

# Enable Docker
echo "[3/6] Enabling Docker service..."
sudo systemctl enable docker
sudo systemctl start docker
sudo usermod -aG docker "$USER"

# Install kubectl
echo "[4/6] Installing kubectl..."
curl -LO https://dl.k8s.io/release/v1.31.0/bin/linux/amd64/kubectl
chmod +x kubectl
sudo mv kubectl /usr/local/bin/
kubectl version --client

# Install Minikube
echo "[5/6] Installing Minikube..."
curl -LO https://storage.googleapis.com/minikube/releases/latest/minikube-linux-amd64
sudo install minikube-linux-amd64 /usr/local/bin/minikube
rm minikube-linux-amd64

echo "[6/6] Setup complete!"
echo ""
echo "=========================================="
echo "IMPORTANT: Please logout and login again"
echo "to apply Docker group changes."
echo ""
echo "After re-login, run:"
echo "  minikube start --driver=docker"
echo "  kubectl get nodes"
echo "=========================================="
