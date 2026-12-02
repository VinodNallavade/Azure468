$PSVersionTable.PSVersion


Get-Module -Name AzureRM -ListAvailable   -- No Longer in use


Install-Module -Name Az -Repository PSGallery -Force


Get-InstalledModule -Name Az

Update-Module -Name Az








Connect-AzAccount -Tenant 'Tenant-Id'

#All Subscriptions
Get-AzSubscription  

#Set Subscription
Set-AzContext -SubscriptionId "Subscription-Id"

# Get Current Subscription Details
Get-AzContext



$RGName = "azrg-lab-001"
$Location = "eastus"
$suffix = Get-Random -Minimum 10000 -Maximum 150000
$StorageAccountName = "strpwrshell$suffix"


New-AzResourceGroup -Name $RGName -Location $Location
New-AzStorageAccount -Name $StorageAccountName -ResourceGroupName $RGName -Location $Location