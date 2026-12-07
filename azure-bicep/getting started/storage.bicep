//Parameters
@description('The location of the storage account.')
@allowed(['eastus','westus','centralindia'])
param location string = 'centralindia'
@description('Enable public access to the storage account. Default is false.')
param enablePublicAccess bool = false
param skuName string = 'Standard_LRS'
param kind string = 'StorageV2'
param environment string = 'dev'
param utcValue string = utcNow()


//Varaibles
var prefix = 'myapp'
var storageNameWithPrefix = '${prefix}${environment}${uniqueString(resourceGroup().id)}'
var tags = {
  environment: environment
  project: 'bicep-demo'
  owner: 'vinod'
  createdAt: utcValue
}


//Custom Fucntfunctionion
func generateName(prefix string, environment string) string =>
  '${prefix}-${environment}'

//Resource
resource azstorage 'Microsoft.Storage/storageAccounts@2023-05-01' = {
  name: storageNameWithPrefix
  location:  location
  tags: tags
  sku: {
    name: skuName
  }
  kind: kind
  properties: {
    allowBlobPublicAccess: enablePublicAccess
  }
}

//Outputs
output storageAccountName string = azstorage.name
output storageAccountId string = azstorage.id
output blobEndpoint string = azstorage.properties.primaryEndpoints.blob
output queueEndpoint string = azstorage.properties.primaryEndpoints.queue
output tableEndpoint string = azstorage.properties.primaryEndpoints.table
output primaryKey string = listKeys(azstorage.id, azstorage.apiVersion).keys[0].value
