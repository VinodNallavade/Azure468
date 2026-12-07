param location string = resourceGroup().location
param storageName string
param keyVaultName string
param storageSku string = 'Standard_LRS'

module storage '../modules/storage.bicep' = {
  name: 'storageDeployment'
  params: {
    storageName: storageName
    location: location
    storageSku: storageSku
  }
}

module keyvault '../modules/keyvault.bicep' = {
  name: 'keyVaultDeployment'
  params: {
    keyVaultName: keyVaultName
    location: location
  }
}

output storageId string = storage.outputs.storageId
output blobEndpoint string = storage.outputs.blobEndpoint
output vaultUri string = keyvault.outputs.vaultUri
