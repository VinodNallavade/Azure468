az login --tenant 'Tenant-Id'
az account list --output table
az account set --subscription "Subscription-Id"
az account show


az account show --output table 


# Subscription ID
az account show --query id -o tsv

# Subscription Name
az account show --query name -o tsv



az account list-locations  --output table



$location = "eastus"
$rgCLI  = "rg-cli-demo-001"
$suffix = Get-Random -Minimum 10000000 -Maximum 99999999
$storageCLI = "stcli$suffix"
$vnet = "vnet-demo"
$subnet = "subnet-demo"


# Create Resource Group

az group create `
    --name $rgCLI `
    --location $location

# Create Storage Account

az storage account create `
    --name $storageCLI `
    --resource-group $rgCLI `
    --location $location `
    --sku Standard_LRS `
    --kind StorageV2 `
    --allow-blob-public-access false

# Create Virtual Network and Subnet

az network vnet create `
    --name $vnet `
    --resource-group $rgCLI `
    --location $location `
    --address-prefixes "10.0.0.0/16" `
    --subnet-name $subnet `
    --subnet-prefixes "10.0.1.0/24"

# List Resources

az resource list `
    --resource-group $rgCLI `
    --output table



