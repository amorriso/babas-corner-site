#!/usr/bin/env bash
set -euo pipefail

readonly EXPECTED_ACCOUNT_ID="433617670499"
readonly REGION="ap-southeast-2"
readonly STACK_NAME="babascorner-hosting"
readonly TEMPLATE_FILE="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/template.yaml"

usage() {
  printf 'Usage: %s on|off\n' "$0" >&2
  exit 2
}

[[ $# -eq 1 ]] || usage
case "$1" in
  on) hosting_enabled=true ;;
  off) hosting_enabled=false ;;
  *) usage ;;
esac

if [[ "$hosting_enabled" == false ]]; then
  printf 'This removes the public Amplify app and its deployment history. Continue? [y/N] '
  read -r answer
  [[ "$answer" == [yY] || "$answer" == [yY][eE][sS] ]] || {
    printf 'No changes made.\n'
    exit 0
  }
fi

account_id="$(aws sts get-caller-identity --query Account --output text)"
if [[ "$account_id" != "$EXPECTED_ACCOUNT_ID" ]]; then
  printf 'Refusing to change AWS: expected account %s, got %s.\n' "$EXPECTED_ACCOUNT_ID" "$account_id" >&2
  exit 1
fi

aws cloudformation validate-template \
  --template-body "file://${TEMPLATE_FILE}" \
  --region "$REGION" >/dev/null

aws cloudformation deploy \
  --template-file "$TEMPLATE_FILE" \
  --stack-name "$STACK_NAME" \
  --parameter-overrides "HostingEnabled=${hosting_enabled}" \
  --capabilities CAPABILITY_NAMED_IAM \
  --no-fail-on-empty-changeset \
  --region "$REGION"

if [[ "$hosting_enabled" == true ]]; then
  printf '\nHosting resources are configured. Check the Amplify production deployment before sharing the site URL.\n'
  aws amplifygen3 app get --app babascorner --region "$REGION" --output table
  aws amplifygen3 deployment list --app babascorner --env production --region "$REGION" --output table
else
  printf '\nHosting is disabled by the CloudFormation stack. Verify the public URL returns 404.\n'
fi
