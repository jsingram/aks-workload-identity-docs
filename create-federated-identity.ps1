# Example script. Use the documentation in aks-workload-identity-documenation.html
# to generate a script tailored to your environment.

# Subscription ID and Resource Group containing the cluster
$subscriptionId = "example-subscription-id"
$resourceGroup = "MyResourceGroup"
$clusterName = "MyCluster"
$aksNamespace = "default"
$location = "westus2"

# Federated Identity Information
$userAssignedIdentityName = "MyFederatedIdentity"

# AKS Service Account Information
$serviceAccountName = "my-service-account"

# 1. Create a user assigned identity. This will be associatd to the workload
az identity create `
    --name $userAssignedIdentityName `
    --resource-group $resourceGroup `
    --location $location `
    --subscription $subscriptionId

# 2. Get the details of the created user assigned identity
$userAssignedClientID = az identity show `
    --name $userAssignedIdentityName `
    --resource-group $resourceGroup `
    --subscription $subscriptionId `
    --query clientId `
    --output tsv

# 3. Create access policy on key vault to allow the user assigned identity to get and list secrets
$keyVaultName = "MyKeyVault"
$keyvaultResourceGroup = "MyKeyVaultResourceGroup"
az keyvault set-policy `
    --name $keyVaultName `
    --resource-group $keyvaultResourceGroup `
    --subscription $subscriptionId `
    --object-id $userAssignedClientID `
    --secret-permissions get list

# 4. Retrieve the OIDC issuer URL for the AKS cluster
$aksOIDCIssuer = az aks show `
    --name $clusterName `
    --resource-group $resourceGroup `
    --subscription $subscriptionId `
    --query "oidcIssuerProfile.issuerUrl" `
    --output tsv

# 5. Establish federated identity credential between the user assigned identity and the AKS OIDC issuer
az identity federated-credential create `
    --name "MyFederatedCredential" `
    --identity-name $userAssignedIdentityName `
    --resource-group $resourceGroup `
    --subscription $subscriptionId `
    --issuer $aksOIDCIssuer `
    --subject "system:serviceaccount:$($aksNamespace):$($serviceAccountName)" `
    --audiences "api://AzureADTokenExchange"
