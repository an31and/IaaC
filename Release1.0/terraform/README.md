# Azure VM Infrastructure with Terraform

This Terraform configuration deploys a production-ready multi-tier infrastructure on Azure with:
- Virtual Network (VNet) with multiple subnets (Frontend, Backend, Database)
- Network Security Groups (NSGs) with configured security rules
- Linux VM Scale Set (Ubuntu 20.04 LTS) with autoscaling
- Windows VM Scale Set (Windows Server 2022) with autoscaling
- Azure Load Balancer with health probes and routing rules
- Autoscaling policies based on CPU metrics

## Prerequisites

1. **Terraform** (>= 1.0) - [Install Terraform](https://www.terraform.io/downloads)
2. **Azure CLI** - [Install Azure CLI](https://docs.microsoft.com/en-us/cli/azure/install-azure-cli)
3. **Azure Subscription** - Active Azure subscription with appropriate permissions
4. **SSH Key Pair** - For Linux VM access (generate with `ssh-keygen`)

### Authenticate with Azure

```bash
az login
az account list
az account set --subscription "your-subscription-id"
```

## Project Structure

```
terraform/
├── main.tf                          # Main configuration and provider setup
├── variables.tf                     # Input variable definitions
├── outputs.tf                       # Output value definitions
├── terraform.tfvars                 # Variable values (customize for your environment)
├── .gitignore                       # Git ignore rules
├── README.md                        # This file
└── modules/
    ├── networking/
    │   ├── main.tf                 # VNet, Subnets, NSGs
    │   ├── variables.tf            # Networking module variables
    │   └── outputs.tf              # Networking module outputs
    ├── compute/
    │   ├── main.tf                 # Linux & Windows VMSS, Autoscaling
    │   ├── variables.tf            # Compute module variables
    │   └── outputs.tf              # Compute module outputs
    └── loadbalancer/
        ├── main.tf                 # Load Balancer, Health Probes
        ├── variables.tf            # Load Balancer module variables
        └── outputs.tf              # Load Balancer module outputs
```

## Configuration

### 1. Update `terraform.tfvars`

Edit `terraform/terraform.tfvars` with your specific values:

```hcl
azure_subscription_id = "your-subscription-id"
azure_region          = "East US"
environment           = "prod"
project_name          = "myapp"

# SSH key path for Linux VMs (required)
linux_ssh_public_key_path = "~/.ssh/id_rsa.pub"

# Windows admin password (use a strong password)
windows_admin_password = "ChangeMe!123456"

# Customize VM sizes, instance counts, scaling policies as needed
linux_vmss_instance_count = 2
windows_vmss_instance_count = 2
```

### 2. Generate SSH Key (if you don't have one)

```bash
ssh-keygen -t rsa -b 4096 -f ~/.ssh/id_rsa
```

## Deployment

### Initialize Terraform

```bash
cd terraform
terraform init
```

### Validate Configuration

```bash
terraform validate
```

### Preview Changes

```bash
terraform plan -out=tfplan
```

### Apply Configuration

```bash
terraform apply tfplan
```

## Outputs

After successful deployment, retrieve outputs with:

```bash
terraform output
terraform output load_balancer_public_ip
terraform output deployment_summary
```

## SSH Access to Linux VMs

```bash
# Get the Load Balancer public IP
LB_IP=$(terraform output -raw load_balancer_public_ip)

# SSH to a Linux VM (port 22 via NAT rule)
ssh -i ~/.ssh/id_rsa azureuser@$LB_IP
```

## RDP Access to Windows VMs

```bash
# Get the Load Balancer public IP
LB_IP=$(terraform output -raw load_balancer_public_ip)

# Use Remote Desktop Protocol (RDP) on port 3389
# On Windows: mstsc.exe /v:$LB_IP:3389
# On Mac/Linux: rdesktop $LB_IP:3389
```

## Autoscaling

The configuration includes CPU-based autoscaling:
- **Scale Out** (increase instances): When CPU > 70%
- **Scale In** (decrease instances): When CPU < 30%
- **Min/Max Instances**: Configurable in `terraform.tfvars` (default: 1-5)

Monitor autoscaling in Azure Portal:
1. Navigate to your VMSS
2. Go to **Scaling** > **Run history**
3. Verify scaling events based on CPU metrics

## Load Balancer Rules

| Protocol | Frontend Port | Backend Port | Purpose |
|----------|---------------|--------------|---------|
| HTTP     | 80            | 80           | Web traffic |
| HTTPS    | 443           | 443          | Secure web traffic |
| SSH      | 22            | 22           | Linux VM management |
| RDP      | 3389          | 3389         | Windows VM management |

## Health Probes

- **Port**: 80 (HTTP)
- **Path**: / (configurable)
- **Interval**: 15 seconds
- **Unhealthy Threshold**: 2 consecutive failures

## Destroy Infrastructure

To remove all resources:

```bash
terraform destroy
```

## Troubleshooting

### Issue: SSH key path not found
**Solution**: Ensure the path in `terraform.tfvars` matches your SSH key location:
```bash
ls -la ~/.ssh/id_rsa.pub
```

### Issue: Authentication failed
**Solution**: Verify Azure authentication:
```bash
az account show
```

### Issue: Insufficient permissions
**Solution**: Ensure your Azure account has required permissions (Contributor or Owner role on subscription)

## Security Best Practices

1. **Never commit `terraform.tfvars` to version control** - Use `.gitignore`
2. **Use strong passwords** for Windows VMs
3. **Rotate SSH keys** periodically
4. **Restrict NSG rules** - Update source IP ranges in production
5. **Use Azure Key Vault** for sensitive credentials
6. **Enable Azure Monitor** for VM metrics and logs
7. **Implement Azure Bastion** for secure VM access without internet exposure

## Advanced Configuration

### Remote State Management

Migrate to Azure Storage for team collaboration:

1. Create a storage account:
```bash
RESOURCE_GROUP="terraform-state-rg"
STORAGE_ACCOUNT="tfstate$(date +%s)"
CONTAINER="tfstate"

az group create --name $RESOURCE_GROUP --location "East US"
az storage account create --name $STORAGE_ACCOUNT --resource-group $RESOURCE_GROUP
az storage container create --name $CONTAINER --account-name $STORAGE_ACCOUNT
```

2. Uncomment and update the backend configuration in `main.tf`:
```hcl
backend "azurerm" {
  resource_group_name  = "terraform-state-rg"
  storage_account_name = "tfstate1234567890"
  container_name       = "tfstate"
  key                  = "prod.terraform.tfstate"
}
```

3. Re-initialize Terraform:
```bash
terraform init
```

### Add Azure Bastion

For secure VM access without direct internet exposure, add to `main.tf`:

```hcl
module "bastion" {
  source = "./modules/bastion"
  
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  vnet_id             = module.networking.vnet_id
  # ... other configuration
}
```

## Useful Commands

```bash
# Format Terraform code
terraform fmt -recursive

# List all resources managed by Terraform
terraform state list

# Show detailed state of a resource
terraform state show 'module.compute.azurerm_linux_virtual_machine_scale_set.linux'

# Plan with specific variables
terraform plan -var="linux_vmss_instance_count=3"

# Refresh state without applying changes
terraform refresh

# Lock and unlock state
terraform force-unlock LOCK_ID
```

## Support & Documentation

- [Terraform Azure Provider](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs)
- [Azure VM Scale Sets Documentation](https://docs.microsoft.com/en-us/azure/virtual-machine-scale-sets/)
- [Azure Load Balancer Documentation](https://docs.microsoft.com/en-us/azure/load-balancer/)

## License

This Terraform configuration is provided as-is for infrastructure deployment purposes.
