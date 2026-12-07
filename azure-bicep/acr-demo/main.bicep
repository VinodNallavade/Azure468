param location string = resourceGroup().location

param storageAccountName string = 'st${uniqueString(resourceGroup().id)}'

module storage 'br/contoso:storage:v1.0' = {
  name: 'storageDeployment'
  params: {
    storageAccountName: storageAccountName
    location: location
    skuName: 'Standard_LRS'
  }
}

output storageAccountId string = storage.outputs.storageId
output blobEndpoint string = storage.outputs.blobEndpoint
