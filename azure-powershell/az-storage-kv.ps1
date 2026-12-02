
Connect-AzAccount -Tenant 'Tenant-Id'

#All Subscriptions
Get-AzSubscription  

#Set Subscription
Set-AzContext -SubscriptionId "Subscription-Id"


$location = "centralindia"
$suffix = Get-Random -Minimum 10000000 -Maximum 99999999

$rg = "azrg-storage-kv-ps-demo"
$storage = "stps$suffix"
$kv = "kv-ps-$suffix"
$secretName = "StorageAccountKey"


New-AzResourceGroup `
    -Name $rg `
    -Location $location

New-AzStorageAccount `
    -ResourceGroupName $rg `
    -Name $storage `
    -Location $location `
    -SkuName Standard_LRS `
    -Kind StorageV2 `
    -AllowBlobPublicAccess $false


# TO get the keys
$storageKeys = Get-AzStorageAccountKey `
    -ResourceGroupName $rg `
    -Name $storage

$storageKey = $storageKeys[0].Value


New-AzKeyVault `
    -Name $kv `
    -ResourceGroupName $rg `
    -Location $location `
    -Sku Standard `
    -EnableRbacAuthorization


$currentUser = (Get-AzContext).Account.Id

$user = Get-AzADUser -UserPrincipalName "vinod.nallavade_outlook.com#EXT#@vinodnallavadeoutlook.onmicrosoft.com"

$userId = $user.Id



$kvResource = Get-AzKeyVault `
    -VaultName $kv `
    -ResourceGroupName $rg

$kvId = $kvResource.ResourceId


New-AzRoleAssignment `
    -ObjectId $userId `
    -RoleDefinitionName "Key Vault Secrets Officer" `
    -Scope $kvId


    $secureKey = ConvertTo-SecureString `
    -String $storageKey `
    -AsPlainText `
    -Force


Set-AzKeyVaultSecret `
    -VaultName $kv `
    -Name $secretName `
    -SecretValue $secureKey

$retrievedKey = Get-AzKeyVaultSecret `
    -VaultName $kv `
    -Name $secretName `
    -AsPlainText



Get-AzKeyVaultSecret  -VaultName $kv -Name StorageAccountKey -AsPlainText



