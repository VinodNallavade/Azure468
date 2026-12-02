#Connect-AzAccount

$rg = "rg-arm-demo-prod-001"
$location = "centralindia"

New-AzResourceGroup `
    -Name $rg `
    -Location $location

New-AzResourceGroupDeployment `
    -Name "StorageDeployment" `
    -ResourceGroupName $rg `
    -TemplateFile "./mainwithparamters.json" `
    -TemplateParameterFile "./prod-parameterfile.json"