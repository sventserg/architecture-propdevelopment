#!/bin/bash
echo "=== Creating ServiceAccounts ==="
kubectl create namespace development --dry-run=client -o yaml | kubectl apply -f -
kubectl create namespace secure-space --dry-run=client -o yaml | kubectl apply -f -
kubectl apply -f - <<EOF
apiVersion: v1
kind: ServiceAccount
metadata:
  name: developer
  namespace: development
---
apiVersion: v1
kind: ServiceAccount
metadata:
  name: dev-ops
  namespace: development
---
apiVersion: v1
kind: ServiceAccount
metadata:
  name: secure-operator
  namespace: secure-space
EOF
echo "=== ServiceAccounts created ==="