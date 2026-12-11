
#!/usr/bin/env bash

set -u

echo "======================================"
echo " SRE INTERVIEW - ENVIRONMENT CHECK"
echo "======================================"

echo
echo "[SYSTEM]"
uname -a
lsb_release -ds 2>/dev/null || true

echo
echo "[KUBERNETES]"
if command -v kubectl >/dev/null 2>&1; then
    kubectl version --client
    echo "Context:"
    kubectl config current-context 2>/dev/null || true
else
    echo "kubectl no instalado"
fi

echo
echo "[GOOGLE CLOUD]"
if command -v gcloud >/dev/null 2>&1; then
    gcloud version
    gcloud auth list
    gcloud config list
else
    echo "gcloud no instalado"
fi

echo
echo "[HELM]"
if command -v helm >/dev/null 2>&1; then
    helm version --short
else
    echo "helm no instalado"
fi

echo
echo "======================================"
echo " ENVIRONMENT CHECK COMPLETED"
echo "======================================"
