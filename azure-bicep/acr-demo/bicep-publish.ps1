$loginServer = "acrbicep474914.azurecr.io"
$target = "br:$loginServer/bicep/storage:v1.0"

Publish-AzBicepModule `
    -FilePath ".\acr-demo\storage.bicep" `
    -Target $target


  
    
Publish-AzBicepModule `
    -FilePath "./storage.bicep" `
    -Target "br:$loginServer/bicep/storage:v2.0"    