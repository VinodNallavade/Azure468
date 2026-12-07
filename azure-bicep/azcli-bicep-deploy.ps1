#Azure CLI script to deploy the bicep

az login --tenant 91f820e7-a557-448d-8ccf-c7452516ce24

az group create `
  --name azrg-bicep-demo-001 `
  --location centralindia

az deployment group create `
  --resource-group azrg-bicep-demo-001 `
  --parameters .\dev-storage.bicepparam



az deployment group create `
  --resource-group azrg-bicep-demo-001 `
  --parameters .\prod-storage.bicepparam




# Powershell Script to deploy the bicep
Connect-AzAccount

New-AzResourceGroup `
    -Name "azrg-bicep-demo" `
    -Location "centralindia"

New-AzResourceGroupDeployment `
    -ResourceGroupName "azrg-bicep-demo" `
    -TemplateFile "./main.bicep" `
    -TemplateParameterFile "./dev.bicepparam"