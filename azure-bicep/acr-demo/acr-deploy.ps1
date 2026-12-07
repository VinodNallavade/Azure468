#az login --tenant Tenant-Id




$location = "centralindia"
$rg = "azrg-bicepacr-demo"
$suffix = Get-Random -Minimum 100000 -Maximum 999999
$acrName = "acrbicep$suffix"

New-AzResourceGroup `
    -Name $rg `
    -Location $location

$acr = New-AzContainerRegistry `
    -ResourceGroupName $rg `
    -Name $acrName `
    -Location $location `
    -Sku Basic

$loginServer = $acr.LoginServer

Write-Host $loginServer

# To get the repos from acr
az acr repository list --name acrbicep474914 --output table

# to get the versions inside a repo
az acr repository show-tags --name acrbicep474914 --output table --repository bicep/storage


New-AzResourceGroupDeployment `
    -Name "StorageModuleDeployment" `
    -ResourceGroupName $rg `
    -TemplateFile "./main.bicep" `
    -Verbose


    Remove-AzResourceGroup -Name 