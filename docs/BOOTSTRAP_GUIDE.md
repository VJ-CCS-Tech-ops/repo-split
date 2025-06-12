# Bootstrap Pipeline Guide

This guide explains how to use the automated bootstrap pipeline to clone and customize the exemplar project for new Azure Landing Zone projects.

## Overview

The bootstrap pipeline provides an automated way to:

1. **Clone** the exemplar repository to a new Azure DevOps repository
2. **Customize** all project files with your specific parameters
3. **Setup** the deployment pipeline in the target project
4. **Validate** the configuration

## Prerequisites

### Required Infrastructure
- Linux/Ubuntu build agent pool configured in Azure DevOps
- Azure service connections configured for target subscriptions
- Azure CLI installed on build agents
- Git installed on build agents
- jq utility installed on build agents

### Required Permissions
- **Azure DevOps**: 
  - Project Administrator or Build Administrator rights in target project
  - Repository creation permissions
  - Pipeline creation permissions
- **Azure**: 
  - Contributor access to target subscriptions
  - Access to virtual network resources

## Usage Instructions

### Step 1: Prepare the Bootstrap Pipeline (Already in place - skip this)

1. Navigate to your exemplar repository in Azure DevOps
2. Go to **Pipelines** → **Create Pipeline**
3. Select **Azure Repos Git** and choose your exemplar repository
4. Select **Existing Azure Pipelines YAML file**
5. Choose `/pipelines/bootstrap-pipeline.yaml`
6. Save the pipeline (don't run it yet)

### Step 2: Gather Required Information

Before running the pipeline, collect the following information:

#### Required Parameters
- **Terraform Reference Code**: Terraform code for your project (e.g., "ABC", "AI", "COMPASS")
- **Target Organization**: Azure DevOps organization name (defaults to "ebrd")
- **Target Project**: Azure DevOps project name
- **Target Repository**: Name for the new repository (default to "terraform")
- **Dev Subscription ID**: Azure subscription ID for development
- **Virtual Network ID**: Full resource ID of the virtual network
- **Service Connection Dev**: Name of the Azure service connection for dev
- **Pool Name**: Name of your Linux build pool (defaults to "alz-mgmt")
- **Azure Region**: Target Azure region (defaults to "uksouth")

### Step 3: Run the Bootstrap Pipeline

1. Go to **Pipelines** in your exemplar project
2. Find the bootstrap pipeline you created
3. Click **Run pipeline**
4. Fill in all the required parameters:

```
Terraform Reference Code: ABC
Target Organization: ebrd
Target Project: your-target-project
Target Repository: abc-infrastructure
Dev Subscription ID: 12345678-1234-1234-1234-123456789012
Virtual Network ID: /subscriptions/12345678-1234-1234-1234-123456789012/resourceGroups/rg-abc-dev-uks-net-1/providers/Microsoft.Network/virtualNetworks/vnet-abc-dev-uks-infra-1
Service Connection Dev: azure-abc-dev
Pool Name: linux-agents
Azure Region: uksouth
```

5. Click **Run**

### Step 4: Monitor the Pipeline Execution

The pipeline will execute in 4 stages:

#### Stage 1: Validate Input Parameters
- Validates all required parameters are provided
- Checks GUID format for subscription ID
- Validates virtual network resource ID format
- Skips service connection validation due to permission limitations

#### Stage 2: Clone Repository and Customize
- Creates or validates the target repository exists and is empty
- Clones the exemplar repository
- Runs the customization script to replace all placeholders
- Commits and pushes the customized code

#### Stage 3: Setup Pipeline
- Creates the deployment pipeline in the target project
- Names it `{TerraformReferenceCode}-Infrastructure-Deploy`

#### Stage 4: Validate Setup
- Displays a summary of what was created
- Provides next steps and URLs

## What Gets Customized

The bootstrap process automatically customizes the following files:

### Terraform Files
- **main-function.tf**: Updates resource names and references
- **main-logicapp.tf**: Updates resource names and references
- **locals.tf**: Updates any local values
- **environments/dev.tfvars**: Updates subscription ID, VNet ID, and tfstate key

### Pipeline Configuration
- **pipelines/azure-pipeline.yaml**: Updates all placeholders with your values

### Files NOT Included in Target Repository
The following files from the exemplar are **not** included in the customized target repository:
- `README.md` (the exemplar's README)
- `CUSTOMIZATION_CHECKLIST.md`

### Replacements Made
- All instances of `clp`/`CLP` → your terraform reference code (lower/upper case)
- Subscription ID → your dev subscription ID
- Service connection name → your service connection name
- Virtual network ID → your virtual network ID
- Pool name → your build pool name
- Environment names → your project-specific names

## Post-Setup Steps

After the bootstrap pipeline completes successfully:

1. **Authorize Agent Pool & Pipeline**
   * **Critical Step**: The `alz-mgmt` agent pool and the newly created pipeline (`{TerraformReferenceCode}-Infrastructure-Deploy`) require manual authorization in the target project.
   * Follow these steps precisely:
      1. Navigate to Azure DevOps in your target project: `https://dev.azure.com/{Your-Organization}/{Your-Target-Project}`
      2. Go to **Project Settings** > **Agent pools**.
      3. Click **Add pool**.
      4. Select **Existing** and choose `alz-mgmt` from the dropdown.
      5. Click **Create**.
      6. Once the pool is added, navigate to **Pipelines**.
      7. Find and run the newly created pipeline: `{TerraformReferenceCode}-Infrastructure-Deploy`.
      8. The pipeline will likely fail on its first run, requesting authorization. Click the **Authorize resources** or **Permit** button that appears on the failed run summary or within the logs. This might need to be done for the agent pool and the repository connection.

2. **Review the Target Repository**
   - Navigate to the newly created repository
   - Verify all files have been customized correctly
   - Check the generated documentation

3. **Verify Service Connections**
   - Ensure all referenced service connections exist in the target project
   - Test the connections if needed

4. **Run the Deployment Pipeline**
   - Navigate to Pipelines in the target project
   - Find the `{TerraformReferenceCode}-Infrastructure-Deploy` pipeline
   - Run the pipeline to deploy your infrastructure

5. **Monitor Deployment**
   - Watch the deployment process
   - Verify resources are created in the correct subscription
   - Check for any configuration issues

## Troubleshooting

### Common Issues

#### "Repository already exists and is not empty"
- **Cause**: Target repository contains commits
- **Solution**: Use an empty repository or delete the existing one

#### "Service connection not found"
- **Cause**: Service connection doesn't exist in target project
- **Solution**: Create the service connection before running bootstrap

#### "Permission denied" errors
- **Cause**: Insufficient permissions in target project or Azure
- **Solution**: Verify you have required permissions listed in prerequisites

#### "Virtual Network not found"
- **Cause**: Virtual network resource ID is incorrect or network doesn't exist
- **Solution**: Verify the resource ID format and network exists

#### "Agent demands not met"
- **Cause**: Build pool doesn't have Linux agents or required tools
- **Solution**: Verify pool configuration and tool installation

### Getting Help

If you encounter issues:

1. Check the pipeline logs for specific error messages
2. Verify all prerequisites are met
3. Confirm all parameter values are correct
4. Check Azure DevOps and Azure permissions

## Example Parameter Values

Here's a complete example of parameter values:

```yaml
Terraform Reference Code: XYZ
Target Organization: ebrd
Target Project: xyz-project
Target Repository: xyz-infrastructure
Dev Subscription ID: 11111111-2222-3333-4444-555555555555
Virtual Network ID: /subscriptions/11111111-2222-3333-4444-555555555555/resourceGroups/rg-xyz-dev-uks-net-1/providers/Microsoft.Network/virtualNetworks/vnet-xyz-dev-uks-infra-1
Service Connection Dev: azure-xyz-dev
Pool Name: linux-ubuntu-20-04
Azure Region: uksouth
```

This will create a fully customized infrastructure project ready for deployment. 