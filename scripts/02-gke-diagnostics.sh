#!/usr/bin/env bash

set -u

NAMESPACE="${1:-}"

if [[ -z "$NAMESPACE" ]]; then
    echo "ERROR: Debes indicar un namespace."
    echo "Uso: $0 <namespace>"
    exit 1
fi

echo "======================================"
echo " Kubernetes / GKE Diagnostics"
echo "======================================"

echo
echo "[1] Kubernetes context"

kubectl config current-context || exit 1

echo
echo "[2] Namespace validation"

if ! kubectl get namespace "$NAMESPACE" >/dev/null 2>&1; then
    echo "ERROR: Namespace '$NAMESPACE' no existe o no es accesible."
    exit 1
fi

echo "Namespace: $NAMESPACE"

echo
echo "[3] Cluster nodes"

kubectl get nodes -o wide

echo
echo "[4] Node resource usage"

kubectl top nodes 2>&1 || echo "Node metrics not available."

echo
echo "[5] Deployments"

kubectl get deployments -n "$NAMESPACE" -o wide

echo
echo "[6] Pods"

kubectl get pods -n "$NAMESPACE" -o wide

echo
echo "[7] Pod resource usage"

kubectl top pods -n "$NAMESPACE" 2>&1 || echo "Pod metrics not available."

echo
echo "[8] Services"

kubectl get services -n "$NAMESPACE" -o wide

echo
echo "[9] EndpointSlices"

kubectl get endpointslices -n "$NAMESPACE" -o wide

echo
echo "[10] Ingress"

kubectl get ingress -n "$NAMESPACE" -o wide

echo
echo "[11] IngressClasses"

kubectl get ingressclasses

echo
echo "[12] Recent events"

kubectl get events -n "$NAMESPACE" \
    --sort-by='.metadata.creationTimestamp'

echo
echo "======================================"
echo "[DIAGNOSTICS COMPLETED]"
echo "======================================"