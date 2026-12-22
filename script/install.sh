SUBSCRIPTION_ID="$(az account show --query id -o tsv)"
RESOURCE_GROUP="${ACA_EXAMPLES_RG}"
SANDBOX_GROUP="${ACA_EXAMPLES_GROUP}"
ENVIRONMENT_NAME="${ENVIRONMENT_NAME:-sandbox-private-env}"
SBG_API_VERSION="2026-02-01-preview"
ARM_RESOURCE="https://management.azure.com/"
ENVIRONMENT_ID="/subscriptions/${SUBSCRIPTION_ID}/resourceGroups/${RESOURCE_GROUP}/providers/Microsoft.App/managedEnvironments/${ENVIRONMENT_NAME}"
SANDBOX_GROUP_ID="/subscriptions/${SUBSCRIPTION_ID}/resourceGroups/${RESOURCE_GROUP}/providers/Microsoft.App/sandboxGroups/${SANDBOX_GROUP}"
ARM_TOKEN="$(az account get-access-token --resource "${ARM_RESOURCE}" --query accessToken -o tsv)"
HEADERS_FILE="$(mktemp)"
RESPONSE_FILE="$(mktemp)"
trap 'rm -f "${HEADERS_FILE}" "${RESPONSE_FILE}"' EXIT

HTTP_STATUS="$(curl --silent --show-error \
  --request PATCH \
  --url "https://management.azure.com${SANDBOX_GROUP_ID}?api-version=${SBG_API_VERSION}" \
  --header "Authorization: Bearer ${ARM_TOKEN}" \
  --header "Content-Type: application/merge-patch+json" \
  --data "{\"properties\":{\"environmentId\":\"${ENVIRONMENT_ID}\"}}" \
  --dump-header "${HEADERS_FILE}" \
  --output "${RESPONSE_FILE}" \
  --write-out "%{http_code}")"

if (( HTTP_STATUS < 200 || HTTP_STATUS >= 300 )); then
  cat "${RESPONSE_FILE}" >&2
  exit 1
fi

ASYNC_URL="$(awk 'tolower($1) == "azure-asyncoperation:" { gsub(/\r/, "", $2); print $2 }' "${HEADERS_FILE}")"
if [[ -z "${ASYNC_URL}" ]]; then
  echo "Sandbox Group link completed synchronously."
else
  DEADLINE=$((SECONDS + 900))
  LINK_COMPLETED=false
  while (( SECONDS < DEADLINE )); do
    OPERATION_STATUS="$(az rest \
      --method get \
      --url "${ASYNC_URL}" \
      --resource "${ARM_RESOURCE}" \
      --query status \
      --output tsv)"

    case "${OPERATION_STATUS}" in
      Succeeded)
        echo "Sandbox Group link completed."
        LINK_COMPLETED=true
        break
        ;;
      Failed|Canceled)
        echo "Sandbox Group link ${OPERATION_STATUS}." >&2
        exit 1
        ;;
      *)
        echo "Sandbox Group link status: ${OPERATION_STATUS:-InProgress}"
        sleep 10
        ;;
    esac
  done

  if [[ "${LINK_COMPLETED}" != true ]]; then
    echo "Timed out after 15 minutes waiting for the Sandbox Group link." >&2
    exit 1
  fi
fi
