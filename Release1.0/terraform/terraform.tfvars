azure_subscription_id = "your-subscription-id-here"
azure_region          = "East US"
environment           = "prod"
project_name          = "myapp"

# Virtual Network Configuration
vnet_cidr_block        = "10.0.0.0/16"
frontend_subnet_cidr   = "10.0.1.0/24"
backend_subnet_cidr    = "10.0.2.0/24"
database_subnet_cidr   = "10.0.3.0/24"

# Linux VMSS Configuration
linux_vmss_instance_count = 2
linux_vm_size             = "Standard_B2s"
linux_image_publisher     = "Canonical"
linux_image_offer         = "0001-com-ubuntu-server-focal"
linux_image_sku           = "20_04-lts-gen2"
linux_image_version       = "Latest"
linux_admin_username      = "azureuser"
linux_ssh_public_key_path = "~/.ssh/id_rsa.pub"

# Windows VMSS Configuration
windows_vmss_instance_count = 2
windows_vm_size             = "Standard_D2s_v3"
windows_image_publisher     = "MicrosoftWindowsServer"
windows_image_offer         = "WindowsServer"
windows_image_sku           = "2022-Datacenter"
windows_image_version       = "Latest"
windows_admin_username      = "azureuser"
windows_admin_password      = "ChangeMe!123456"

# Autoscaling Configuration - Linux
linux_autoscale_min_count          = 1
linux_autoscale_max_count          = 5
linux_autoscale_cpu_threshold_in   = 30
linux_autoscale_cpu_threshold_out  = 70

# Autoscaling Configuration - Windows
windows_autoscale_min_count         = 1
windows_autoscale_max_count         = 5
windows_autoscale_cpu_threshold_in  = 30
windows_autoscale_cpu_threshold_out = 70

# Load Balancer Configuration
health_probe_path            = "/"
health_probe_port            = 80
health_probe_interval        = 15
health_probe_unhealthy_count = 2

# Common Tags
common_tags = {
  Managed_By  = "Terraform"
  Environment = "production"
  Project     = "myapp"
}
