#!/bin/bash

set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"
EVIDENCE_DIR="$PROJECT_DIR/evidence"

mkdir -p "$EVIDENCE_DIR"

cd "$PROJECT_DIR"

echo "Stage A: Building Docker image"

docker build -t net2008-pa3:1.0 ./app

echo "Stage B: Deploy Terraform"

cd infra

terraform init

terraform apply -auto-approve | tee "$EVIDENCE_DIR/terraform_apply.txt"

REPORT_URL=$(terraform output -raw report_url)
STUDENT_ID=$(terraform output -raw student_id_last4)

cd "$PROJECT_DIR"

echo "Stage C: Configure Ansible"

ansible-playbook -i ansible/inventory.ini ansible/site.yml

echo "Stage C: Idempotency check"

ansible-playbook -i ansible/inventory.ini ansible/site.yml \
    | tee "$EVIDENCE_DIR/ansible_run2.txt"

echo "Saving summary.json"

curl -fsS "$REPORT_URL/summary.json" \
    -o "$EVIDENCE_DIR/summary.json"

echo "Stage D: Report validation"

if [[ -f "$PROJECT_DIR/tools/check_report.py" ]]; then
    python3 tools/check_report.py "$REPORT_URL" \
        | tee "$EVIDENCE_DIR/check_report.txt"
else
    echo "WARNING: check_report.py is missing."
    echo "Report validation skipped."
    echo "Obtain the original assessment script before final submission."
fi

echo "Pipeline completed"

echo "Report URL: $REPORT_URL"
echo "Student ID: $STUDENT_ID"
