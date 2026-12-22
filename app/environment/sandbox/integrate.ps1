$SubscriptionId = az account show --query id --output tsv
$ResourceGroup = $env:ACA_EXAMPLES_RG
$SandboxGroup = $env:ACA_EXAMPLES_GROUP
$EnvironmentName = if ($env:ENVIRONMENT_NAME) { $env:ENVIRONMENT_NAME } else { 'sandbox-private-env' }
$SbgApiVersion = '2026-02-01-preview'
$ArmResource = 'https://management.azure.com/'
$EnvironmentId = "/subscriptions/$SubscriptionId/resourceGroups/$ResourceGroup/providers/Microsoft.App/managedEnvironments/$EnvironmentName"
$SandboxGroupId = "/subscriptions/$SubscriptionId/resourceGroups/$ResourceGroup/providers/Microsoft.App/sandboxGroups/$SandboxGroup"
$ArmToken = az account get-access-token --resource $ArmResource --query accessToken --output tsv
$LinkBody = @{
  properties = @{
    environmentId = $EnvironmentId
  }
} | ConvertTo-Json -Depth 3 -Compress

$Response = Invoke-WebRequest `
  -Method Patch `
  -Uri "https://management.azure.com$SandboxGroupId`?api-version=$SbgApiVersion" `
  -Headers @{ Authorization = "Bearer $ArmToken" } `
  -ContentType 'application/merge-patch+json' `
  -Body $LinkBody `
  -SkipHttpErrorCheck

if ($Response.StatusCode -lt 200 -or $Response.StatusCode -ge 300) {
  throw "Sandbox Group link failed with HTTP $($Response.StatusCode): $($Response.Content)"
}

$AsyncUrl = [string]$Response.Headers['Azure-AsyncOperation']
if (-not $AsyncUrl) {
  Write-Host 'Sandbox Group link completed synchronously.'
} else {
  $Deadline = (Get-Date).AddMinutes(15)
  do {
    Start-Sleep -Seconds 10
    $OperationStatus = az rest `
      --method get `
      --url $AsyncUrl `
      --resource $ArmResource `
      --query status `
      --output tsv

    Write-Host "Sandbox Group link status: $OperationStatus"
    if ($OperationStatus -eq 'Succeeded') {
      break
    }
    if ($OperationStatus -in 'Failed', 'Canceled') {
      throw "Sandbox Group link $OperationStatus."
    }
  } while ((Get-Date) -lt $Deadline)

  if ($OperationStatus -ne 'Succeeded') {
    throw 'Timed out after 15 minutes waiting for the Sandbox Group link.'
  }
}
