# Kubernetes Namespace Management using Minikube

## Project Overview

This project demonstrates the installation and configuration of a local Kubernetes cluster using Minikube and the management of Kubernetes namespaces using Kubectl.

The Kubernetes cluster was configured on a Windows system using WSL2, Ubuntu and Docker Desktop.

## Objectives

- Set up a local Kubernetes cluster using Minikube.
- Explore default Kubernetes namespaces.
- Create namespaces using imperative commands and declarative YAML manifests.
- Deploy an Nginx application inside a namespace.
- Understand namespace-based resource separation.
- Perform namespace switching and deletion.


## 1. Docker and WSL2 Setup

Installed Docker Desktop, enabled hardware virtualization and configured Ubuntu using WSL2.

Verified Docker using:

```bash
docker --version
docker ps
docker run hello-world
```

## 2. Minikube and Kubectl Installation

Installed Minikube and Kubectl inside Ubuntu.

```bash
minikube version
kubectl version --client
```

## 3. Kubernetes Cluster Setup

Created a local Kubernetes cluster using the Docker driver.

```bash
minikube start --driver=docker
minikube status
kubectl get nodes
kubectl cluster-info
kubectl version
```

## 4. Exploring Default Namespaces

```bash
kubectl get namespaces
```

Kubernetes provides four initial namespaces:

- default
- kube-system
- kube-public
- kube-node-lease

## 5. Creating Custom Namespaces

Created development, testing and production namespaces using imperative commands.

```bash
kubectl create namespace dev
kubectl create namespace test
kubectl create namespace prod
kubectl get namespaces
kubectl describe namespace dev
```

## 6. Namespace Creation Using YAML

Created a staging namespace using a declarative YAML manifest.

File: `manifests/namespace.yaml`

```yaml
apiVersion: v1
kind: Namespace
metadata:
  name: staging
  labels:
    environment: staging
```

Applied the manifest:

```bash
kubectl apply -f manifests/namespace.yaml
kubectl get namespaces --show-labels
kubectl describe namespace staging
```

## 7. Nginx Application Deployment

Deployed an Nginx application with two replicas inside the dev namespace.

```bash
kubectl apply -f manifests/nginx-deployment.yaml
kubectl rollout status deployment/nginx-deployment -n dev
kubectl get deployments -n dev
kubectl get pods -n dev
```


## 8. Namespace Resource Separation

Verified that the Nginx pods belong to the dev namespace, while the test, prod and staging namespaces contain no application pods.

```bash
kubectl get pods -n dev
kubectl get pods -n test
kubectl get pods -n prod
kubectl get pods -n staging
kubectl get pods -A
```

Namespaces provide logical resource separation but do not automatically enforce network isolation.


## 9. Namespace Switching

Changed the default namespace of the current Kubernetes context.

```bash
kubectl config set-context --current --namespace=dev
kubectl get pods
kubectl config set-context --current --namespace=default
```


## 10. Namespace Deletion

Created and deleted a temporary namespace to demonstrate namespace lifecycle management.

```bash
kubectl create namespace demo
kubectl get namespace demo
kubectl delete namespace demo
kubectl get namespaces
```



## Learning Outcomes

- Understanding Kubernetes cluster architecture.
- Setting up a local Kubernetes environment.
- Working with Docker and WSL2.
- Managing Kubernetes namespaces.
- Understanding imperative and declarative resource management.
- Deploying containerized applications.
- Managing Kubernetes context and resource lifecycle.

## Conclusion

Successfully configured a local Kubernetes cluster using Minikube and Docker. Demonstrated namespace creation, application deployment, logical resource separation, namespace switching and deletion.



- WSL: https://learn.microsoft.com/en-us/windows/wsl/install
