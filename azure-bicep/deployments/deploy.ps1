az group create `
  --name azrg-bicep-demo-001 `
  --location centralindia

az deployment group create `
  --resource-group azrg-bicep-demo-001 `
  --parameters .\parameters\dev.bicepparam