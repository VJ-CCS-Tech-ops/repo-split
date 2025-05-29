# Template Environment Variables
# Copy this file and rename it for your environment (e.g., dev.tfvars, test.tfvars, prod.tfvars)
# Update all values with your environment-specific settings

# Azure subscription ID where resources will be deployed
tf_subscription_id = "<your-subscription-id>"

# Full resource ID of the virtual network to attach resources to
# Format: /subscriptions/{subscription-id}/resourceGroups/{rg-name}/providers/Microsoft.Network/virtualNetworks/{vnet-name}
virtual_network_id = "<your-virtual-network-resource-id>"

# Terraform state file name for this environment
tf_key = "<your-project>-<environment>.tfstate"

# Optional: Override default location if needed
# location = "<your-preferred-azure-region>"
