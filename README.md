# AKS Workload Identity Documentation & Script Generator

An interactive HTML documentation and script generator for setting up Azure Kubernetes Service (AKS) Workload Identity. This tool provides comprehensive guidance and generates ready-to-use PowerShell scripts and Kubernetes YAML manifests based on your configuration.

## 📋 Overview

This project helps you set up AKS Workload Identity, which enables your Kubernetes workloads to securely access Azure resources without storing credentials. The interactive documentation includes:

- **Complete setup guide** with step-by-step instructions
- **Interactive script generators** for PowerShell and YAML files
- **Dark/Light mode** for comfortable viewing
- **Form validation** to ensure all required fields are filled
- **Variable reference table** with detailed descriptions

## 🚀 Features

- **Interactive Forms**: Fill in your Azure and Kubernetes configuration details through user-friendly forms
- **Automatic Script Generation**: Generate customized PowerShell scripts and YAML manifests instantly
- **Copy-to-Clipboard**: One-click copying of generated scripts
- **Theme Toggle**: Switch between dark and light modes with persistent preference
- **Field Synchronization**: Common values (namespace, service account name) auto-sync across forms
- **Input Validation**: Prevents generation with empty required fields
- **Comprehensive Documentation**: Detailed explanations of each step and variable

## 📁 Project Files

```
aks-workload-identity-docs/
├── aks-workload-identity-documentation.html  # Main interactive documentation
├── create-federated-identity.ps1             # Example PowerShell script
├── ServiceAccount.yml                        # Example Service Account manifest
├── WorkloadWithIdendity.yml                  # Example Deployment manifest
└── README.md                                 # This file
```

## 🎯 How to Use

### Option 1: Interactive Documentation (Recommended)

1. **Open the HTML file**:

   - Simply open `aks-workload-identity-documentation.html` in any modern web browser
   - No web server or installation required

2. **Read the documentation**:

   - Learn about AKS Workload Identity benefits and architecture
   - Review the 7-step setup process
   - Understand variable relationships

3. **Generate your scripts**:
   - Navigate to the "Interactive Script Generator" section
   - Use the tabs to switch between:
     - PowerShell Script
     - Service Account YAML
     - Workload YAML
   - Fill in your configuration values
   - Click "Generate" to create customized scripts
   - Use the "Copy" button to copy scripts to clipboard

### Option 2: Use Example Files Directly

1. **Edit the PowerShell script**:

   ```powershell
   # Edit create-federated-identity.ps1
   # Update the variables at the top
   $subscriptionId = "your-subscription-id"
   $resourceGroup = "YourResourceGroup"
   # ... etc
   ```

2. **Run the PowerShell script**:

   ```powershell
   .\create-federated-identity.ps1
   ```

3. **Update YAML files**:

   - Edit `ServiceAccount.yml` with the Client ID from the script output
   - Edit `WorkloadWithIdendity.yml` with your application details

4. **Deploy to Kubernetes**:
   ```bash
   kubectl apply -f ServiceAccount.yml
   kubectl apply -f WorkloadWithIdendity.yml
   ```

## 📚 Setup Steps

The setup process consists of 7 main steps:

1. **Create User-Assigned Managed Identity** - Create an Azure managed identity
2. **Get Identity Details** - Retrieve the Client ID for configuration
3. **Configure Azure Resource Access** - Grant permissions (e.g., Key Vault access)
4. **Retrieve AKS OIDC Issuer URL** - Get the OIDC issuer from your AKS cluster
5. **Create Federated Identity Credential** - Establish trust between Azure AD and Kubernetes
6. **Deploy Kubernetes Service Account** - Create the service account with proper annotations
7. **Deploy Your Workload** - Deploy your application using the service account

## ✅ Prerequisites

Before using this tool, ensure you have:

- **Azure CLI** installed and authenticated (`az login`)
- **kubectl** configured to access your AKS cluster
- **AKS cluster** with OIDC issuer enabled
- **Azure subscription** with appropriate permissions to:
  - Create managed identities
  - Assign permissions to Azure resources
  - Create federated credentials

## 🔧 Configuration Variables

### PowerShell Script Variables

| Variable                   | Description                           | Example                                |
| -------------------------- | ------------------------------------- | -------------------------------------- |
| `subscriptionId`           | Azure subscription ID                 | `xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx` |
| `resourceGroup`            | Resource group containing AKS cluster | `MyResourceGroup`                      |
| `clusterName`              | AKS cluster name                      | `MyCluster`                            |
| `aksNamespace`             | Kubernetes namespace                  | `default`                              |
| `location`                 | Azure region                          | `westus2`                              |
| `userAssignedIdentityName` | Managed identity name                 | `MyFederatedIdentity`                  |
| `serviceAccountName`       | Kubernetes service account name       | `my-service-account`                   |
| `keyVaultName`             | Key Vault name                        | `MyKeyVault`                           |
| `keyvaultResourceGroup`    | Key Vault resource group              | `MyKeyVaultResourceGroup`              |

### YAML Variables

- **Service Account**: Requires the Client ID from the created identity
- **Workload**: Requires deployment name, namespace, and container image

## 🎨 Interface Features

### Theme Toggle

- Click the theme toggle button in the top-right corner
- Choose between light and dark modes
- Preference is saved in browser local storage

### Form Validation

- Required fields are marked with asterisks (\*)
- Empty fields are highlighted in red when attempting to generate
- Alert messages guide you to fill missing fields

### Auto-Sync

- Namespace and service account name sync across all forms
- Deployment and container names auto-sync for consistency

## 🔗 Resources

- [Azure AKS Workload Identity Overview](https://learn.microsoft.com/en-us/azure/aks/workload-identity-overview)
- [Deploy and Configure Workload Identity](https://learn.microsoft.com/en-us/azure/aks/workload-identity-deploy-cluster)
- [Workload Identity Federation](https://learn.microsoft.com/en-us/azure/active-directory/develop/workload-identity-federation)

## 🛡️ Security Best Practices

- Use separate managed identities for different applications
- Follow the principle of least privilege when assigning permissions
- Use Kubernetes namespaces to isolate workloads
- Regularly audit and rotate access policies
- Test in non-production environments first

## 📝 Notes

- The PowerShell script includes automatic pauses (`Start-Sleep`) between Azure CLI commands to allow Azure time to process and propagate changes
- The Key Vault can be in a different resource group than the AKS cluster
- All generated scripts include helpful status messages and color-coded output

## 🤝 Contributing

This is a documentation and tooling project. To contribute:

1. Review the HTML structure and JavaScript functions
2. Test changes in multiple browsers
3. Ensure dark mode compatibility
4. Validate generated scripts work correctly

## 📄 License

This project is provided as-is for educational and practical use in setting up AKS Workload Identities.

---

**Last Updated**: January 6, 2026  
**Compatible with**: Azure CLI 2.x, Kubernetes 1.20+, Modern web browsers
