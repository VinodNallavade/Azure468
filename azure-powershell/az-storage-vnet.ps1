
Connect-AzAccount -Tenant 'Tenant-Id'

#All Subscriptions
Get-AzSubscription  

#Set Subscription
Set-AzContext -SubscriptionId "Subscription-Id"


# Variables
$rg = "rg-powershell-demo"
$location = "centralindia"
$storage = "stps$(Get-Random -Minimum 10000000 -Maximum 99999999)"
$vnet = "vnet-demo"

# Create Resource Group
New-AzResourceGroup `
    -Name $rg `
    -Location $location

# Create Storage Account
New-AzStorageAccount `
    -ResourceGroupName $rg `
    -Name $storage `
    -Location $location `
    -SkuName Standard_LRS `
    -Kind StorageV2 `
    -AllowBlobPublicAccess $false

# Define Subnet Configuration
$subnet = New-AzVirtualNetworkSubnetConfig `
    -Name "subnet-demo" `
    -AddressPrefix "10.0.1.0/24"

# Create Virtual Network
New-AzVirtualNetwork `
    -Name $vnet `
    -ResourceGroupName $rg `
    -Location $location `
    -AddressPrefix "10.0.0.0/16" `
    -Subnet $subnet

# List all resources inside a RG
Get-AzResource -ResourceGroupName $rg |
    Format-Table Name, ResourceType, Location