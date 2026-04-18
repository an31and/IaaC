terraform {
  required_version = ">= 1.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
  }

  # Uncomment and configure for remote state management
  # backend "azurerm" {
  #   resource_group_name  = "terraform-state-rg"
  #   storage_account_name = "tfstatestg"
  #   container_name       = "tfstate"
  #   key                  = "prod.terraform.tfstate"
  # }
}

provider "azurerm" {
  features {}

  subscription_id = var.azure_subscription_id
}

# Create Resource Group
resource "azurerm_resource_group" "main" {
  name       = "${var.environment}-${var.project_name}-rg"
  location   = var.azure_region
  tags       = var.common_tags
}

# Networking Module
module "networking" {
  source = "./modules/networking"

  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  environment         = var.environment
  project_name        = var.project_name

  # VNet Configuration
  vnet_cidr_block = var.vnet_cidr_block

  # Subnet Configuration
  frontend_subnet_cidr = var.frontend_subnet_cidr
  backend_subnet_cidr  = var.backend_subnet_cidr
  database_subnet_cidr = var.database_subnet_cidr

  common_tags = var.common_tags
}

# Compute Module
module "compute" {
  source = "./modules/compute"

  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  environment         = var.environment
  project_name        = var.project_name

  # Networking
  backend_subnet_id = module.networking.backend_subnet_id

  # Linux VMSS Configuration
  linux_vmss_name             = "${var.project_name}-linux-vmss"
  linux_vmss_instance_count   = var.linux_vmss_instance_count
  linux_vm_size               = var.linux_vm_size
  linux_image_publisher       = var.linux_image_publisher
  linux_image_offer           = var.linux_image_offer
  linux_image_sku             = var.linux_image_sku
  linux_image_version         = var.linux_image_version
  linux_admin_username        = var.linux_admin_username
  linux_ssh_public_key_path   = var.linux_ssh_public_key_path

  # Windows VMSS Configuration
  windows_vmss_name           = "${var.project_name}-windows-vmss"
  windows_vmss_instance_count = var.windows_vmss_instance_count
  windows_vm_size             = var.windows_vm_size
  windows_image_publisher     = var.windows_image_publisher
  windows_image_offer         = var.windows_image_offer
  windows_image_sku           = var.windows_image_sku
  windows_image_version       = var.windows_image_version
  windows_admin_username      = var.windows_admin_username
  windows_admin_password      = var.windows_admin_password

  # Autoscaling Configuration
  linux_autoscale_min_count          = var.linux_autoscale_min_count
  linux_autoscale_max_count          = var.linux_autoscale_max_count
  linux_autoscale_cpu_threshold_in   = var.linux_autoscale_cpu_threshold_in
  linux_autoscale_cpu_threshold_out  = var.linux_autoscale_cpu_threshold_out

  windows_autoscale_min_count         = var.windows_autoscale_min_count
  windows_autoscale_max_count         = var.windows_autoscale_max_count
  windows_autoscale_cpu_threshold_in  = var.windows_autoscale_cpu_threshold_in
  windows_autoscale_cpu_threshold_out = var.windows_autoscale_cpu_threshold_out

  common_tags = var.common_tags

  depends_on = [module.networking]
}

# Load Balancer Module
module "loadbalancer" {
  source = "./modules/loadbalancer"

  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  environment         = var.environment
  project_name        = var.project_name

  # Frontend Configuration
  frontend_subnet_id = module.networking.frontend_subnet_id

  # Backend Pool Configuration
  linux_vmss_id   = module.compute.linux_vmss_id
  windows_vmss_id = module.compute.windows_vmss_id

  # Health Probe Configuration
  health_probe_path            = var.health_probe_path
  health_probe_port            = var.health_probe_port
  health_probe_interval        = var.health_probe_interval
  health_probe_unhealthy_count = var.health_probe_unhealthy_count

  common_tags = var.common_tags

  depends_on = [module.compute]
}
