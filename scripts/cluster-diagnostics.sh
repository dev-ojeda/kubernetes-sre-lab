#!/usr/bin/env bash

set -u

NAMESPACE="${1:-}"
TRAEFIK_NAMESPACE="${2:-traefik}"

if [[ -z "$NAMESPACE" ]]; then
    echo "ERROR: Debes indicar un namespace."
    echo "Uso: $0 <namespace> [traefik-namespace]"
    exit 1
fi

if ! command -v kubectl >/dev/null 2>&1; then
    echo "ERROR: kubectl no está instalado."
    exit 1
fi

echo "======================================"
echo " Kubernetes / SRE Diagnostics"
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

echo "Application namespace: $NAMESPACE"
echo "Traefik namespace: $TRAEFIK_NAMESPACE"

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
echo "[10] Kubernetes Ingress"
kubectl get ingress -n "$NAMESPACE" -o wide

echo
echo "[11] Traefik IngressRoute"

if kubectl get crd ingressroutes.traefik.io >/dev/null 2>&1; then
    kubectl get ingressroutes.traefik.io -n "$NAMESPACE" -o wide
else
    echo "Traefik IngressRoute CRD not installed."
fi

echo
echo "[12] IngressClasses"
kubectl get ingressclasses

echo
echo "[13] Traefik components"

if kubectl get namespace "$TRAEFIK_NAMESPACE" >/dev/null 2>&1; then
    kubectl get deployments,pods,services \
        -n "$TRAEFIK_NAMESPACE" -o wide

    echo
    echo "[Traefik resource usage]"
    kubectl top pods -n "$TRAEFIK_NAMESPACE" 2>&1 \
        || echo "Traefik metrics not available."
else
    echo "Traefik namespace '$TRAEFIK_NAMESPACE' not found."
fi

echo
echo "[14] Metrics Server API"
kubectl get apiservice v1beta1.metrics.k8s.io 2>&1 \
    || echo "Metrics API not available."

echo
echo "[15] Application namespace events"
kubectl get events -n "$NAMESPACE" \
    --sort-by='.metadata.creationTimestamp'

if [[ "$NAMESPACE" != "$TRAEFIK_NAMESPACE" ]]; then
    echo
    echo "[16] Traefik namespace events"
    kubectl get events -n "$TRAEFIK_NAMESPACE" \
        --sort-by='.metadata.creationTimestamp' 2>&1
fi

echo
echo "======================================"
echo "[DIAGNOSTICS COMPLETED]"
echo "======================================"
