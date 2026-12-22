RESOURCE_GROUP="${ACA_EXAMPLES_RG}"
LOCATION="${ACA_EXAMPLES_REGION}"
ENVIRONMENT_NAME="${ENVIRONMENT_NAME:-sandbox-private-env}"

az containerapp env create \
  --name "${ENVIRONMENT_NAME}" \
  --resource-group "${RESOURCE_GROUP}" \
  --location "${LOCATION}" \
  --environment-mode Express \
  --public-network-access Enabled \
  --output none

az containerapp env show \
  --name "${ENVIRONMENT_NAME}" \
  --resource-group "${RESOURCE_GROUP}" \
  --query "{mode:properties.environmentMode,state:properties.provisioningState,domain:properties.defaultDomain,publicAccess:properties.publicNetworkAccess}"
