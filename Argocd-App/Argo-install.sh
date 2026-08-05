#!/usr/bin/env bash
# Run on the EC2 node that already has kubernetes installed.
set -euo pipefail

kubectl create namespace argocd --dry-run=client -o yaml | kubectl apply -f -
kubectl apply -n argocd -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml

echo "Waiting for ArgoCD deployments to become available..."
kubectl -n argocd wait --for=condition=available --timeout=300s deployment --all

echo "Switching argocd-server service to NodePort..."
kubectl -n argocd patch svc argocd-server -p '{"spec": {"type": "NodePort"}}'

HTTPS_NODEPORT=$(kubectl -n argocd get svc argocd-server -o jsonpath='{.spec.ports[?(@.name=="https")].nodePort}')

echo ""
echo "Initial admin password:"
kubectl -n argocd get secret argocd-initial-admin-secret -o jsonpath="{.data.password}" | base64 -d
echo ""
echo ""
echo "Access the UI at:"
echo "  https://<EC2-PUBLIC-IP>:${HTTPS_NODEPORT}  (user: admin)"
echo "Make sure the EC2 security group allows inbound TCP ${HTTPS_NODEPORT}."

