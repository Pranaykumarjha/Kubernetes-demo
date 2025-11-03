# Stop execution if any command fails
$ErrorActionPreference = "Stop"

# Variables
$NAME = "devops-kubernetes-api"
$USERNAME = "pranaykr25"
$IMAGE = $USERNAME + "/" + $NAME + ":latest"


Write-Host "Using image tag: $IMAGE"

Write-Host "Building Docker image..."
docker build -t $IMAGE .

Write-Host "Pushing Docker image to Docker Hub..."
docker push $IMAGE

Write-Host "Applying Kubernetes configurations..."
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml

Write-Host "Getting pods status..."
kubectl get pods

Write-Host "Getting services status..."
kubectl get services

Write-Host "Getting the main service details..."
kubectl get service "$NAME-service"
