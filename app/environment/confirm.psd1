$SandboxGroup = $env:ACA_EXAMPLES_GROUP
$SandboxName = if ($env:SANDBOX_NAME) { $env:SANDBOX_NAME } else { 'demo-port' }

$env:SANDBOX_PORT_FQDN = aca sandbox get `
  --group $SandboxGroup `
  -l "name=$SandboxName" `
  --query portUrl.fqdn `
  --output tsv

Write-Host "Migrated port FQDN: $($env:SANDBOX_PORT_FQDN)"
