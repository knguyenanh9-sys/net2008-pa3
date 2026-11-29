#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

if [ "${1:-}" = "destroy" ]; then
	terraform -chdir=infra destroy -auto-approve
	exit 0
fi

mkdir -p evidence
docker build -t net2008-pa3:1.0 app/
terraform -chdir=infra init -input=false
terraform -chdir=infra apply -auto-approve -input=false -no-color | tee evidence/terraform_apply.txt

STUDENT_ID="$(terraform -chdir=infra output -raw student_id_last4)"
REPORT_URL="$(terraform -chdir=infra output -raw report_url)"

APP_RC="$(docker wait pa3-app)"
if [ "$APP_RC" != "0" ]; then
	echo "pa3-app failed, exit code $APP_RC" >&2
	exit 1
fi

ansible-playbook -i ansible/inventory.ini ansible/site.yml -e "student_id_last4={STUDENT_ID}"
ansible-playbook -i ansible/inventory.ini ansible/site.yml -e "student_id_last4={STUDENT_ID}" | tee evidence/ansible_run2.txt

if ! grep -Eq 'changed=0 .*unreachable=0 .*failed=0' evidence/ansible_run2.txt; then
	echo "Second ansible run was not idempotent" >&2
	exit 1
fi

python3 tools/check_report.py "$REPORT_URL" | tee evidence/check_report.txt
docker exec pa3-report cat /out/summary.json > evidence/summary.json
echo "Finished: $REPORT_URL"
