
#!/usr/bin/env bash

set -u

echo "======================================"
echo " SRE INTERVIEW - GCP DIAGNOSTICS"
echo "======================================"

echo
echo "[AUTHENTICATED ACCOUNTS]"
gcloud auth list

echo
echo "[ACTIVE CONFIGURATION]"
gcloud config list

echo
echo "[ACTIVE PROJECT]"
PROJECT_ID=$(gcloud config get-value project 2>/dev/null)

if [[ -z "$PROJECT_ID" || "$PROJECT_ID" == "(unset)" ]]; then
    echo "No hay proyecto configurado."
else
    echo "$PROJECT_ID"
fi

echo
echo "[AVAILABLE PROJECTS]"
gcloud projects list --format="table(projectId,name,lifecycleState)"

echo
echo "[REGION CONFIGURATION]"
gcloud config get-value compute/region 2>/dev/null

echo
echo "[GCP DIAGNOSTICS COMPLETED]"
