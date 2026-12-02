# Variables
$location = "centralindia"
$suffix = Get-Random -Minimum 10000000 -Maximum 99999999

$rg = "rg-storage-kv-demo"
$storage = "stlab$suffix"
$kv = "kv-lab-$suffix"
$secretName = "StorageAccountKey"



#Resource group Create
az group create `
    --name $rg `
    --location $location


# storage account
az storage account create `
    --name $storage `
    --resource-group $rg `
    --location $location `
    --sku Standard_LRS `
    --kind StorageV2 `
    --allow-blob-public-access false


#Fetch Key
$storageKey = az storage account keys list `
    --account-name $storage `
    --resource-group $rg `
    --query "[0].value" `
    --output tsv


#Key Vault Create
az keyvault create `
    --name $kv `
    --resource-group $rg `
    --location $location `
    --sku standard `
    --enable-rbac-authorization true



$userId = az ad signed-in-user show `
    --query id `
    --output tsv


$kvId = az keyvault show `
    --name $kv `
    --resource-group $rg `
    --query id `
    --output tsv



az role assignment create `
    --assignee-object-id $userId `
    --assignee-principal-type User `
    --role "Key Vault Secrets Officer" `
    --scope $kvId



az keyvault secret set `
    --vault-name $kv `
    --name $secretName `
    --value $storageKey `
    --output none



az keyvault secret list  --vault-name $kv


$retrievedKey = az keyvault secret show `
    --vault-name $kv `
    --name $secretName `
    --query value `
    --output tsv