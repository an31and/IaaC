variable "azure_subscription_id" {
  description = "Azure subscription ID"
  type        = string
  sensitive   = true
}

variable "azure_region" {
  description = "Azure region for resource deployment"
  type        = string
  default     = "East US"
}

variable "environment" {
  description = "Environment name (dev, staging, prod)"
  type        = string
  default     = "prod"

  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "Environment must be 'dev', 'staging', or 'prod'."
  }
}

variable "project_name" {
  description = "Project name for resource naming"
  type        = string
  default     = "myapp"
}

# Virtual Network Configuration
variable "vnet_cidr_block" {
  description = "CIDR block for Virtual Network"
  type        = string
  default     = "10.0.0.0/16"
}

variable "frontend_subnet_cidr" {
  description = "CIDR block for frontend subnet"
  type        = string
  default     = "10.0.1.0/24"
}

variable "backend_subnet_cidr" {
  description = "CIDR block for backend subnet"
  type        = string
  default     = "10.0.2.0/24"
}

variable "database_subnet_cidr" {
  description = "CIDR block for database subnet"
  type        = string
  default     = "10.0.3.0/24"
}

# Linux VMSS Configuration
variable "linux_vmss_instance_count" {
  description = "Initial number of Linux VM instances"
  type        = number
  default     = 2

  validation {
    condition     = var.linux_vmss_instance_count >= 1 && var.linux_vmss_instance_count <= 100
    error_message = "Linux VMSS instance count must be between 1 and 100."
  }
}

variable "linux_vm_size" {
  description = "VM size for Linux instances"
  type        = string
  default     = "Standard_B2s"
}

variable "linux_image_publisher" {
  description = "Image publisher for Linux VMs"
  type        = string
  default     = "Canonical"
}

variable "linux_image_offer" {
  description = "Image offer for Linux VMs"
  type        = string
  default     = "0001-com-ubuntu-server-focal"
}

variable "linux_image_sku" {
  description = "Image SKU for Linux VMs"
  type        = string
  default     = "20_04-lts-gen2"
}

variable "linux_image_version" {
  description = "Image version for Linux VMs"
  type        = string
  default     = "Latest"
}

variable "linux_admin_username" {
  description = "Admin username for Linux VMs"
  type        = string
  default     = "azureuser"
}

variable "linux_ssh_public_key_path" {
  description = "Path to SSH public key for Linux VMs"
  type        = string
  sensitive   = true
}

# Windows VMSS Configuration
variable "windows_vmss_instance_count" {
  description = "Initial number of Windows VM instances"
  type        = number
  default     = 2

  validation {
    condition     = var.windows_vmss_instance_count >= 1 && var.windows_vmss_instance_count <= 100
    error_message = "Windows VMSS instance count must be between 1 and 100."
  }
}

variable "windows_vm_size" {
  description = "VM size for Windows instances"
  type        = string
  default     = "Standard_D2s_v3"
}

variable "windows_image_publisher" {
  description = "Image publisher for Windows VMs"
  type        = string
  default     = "MicrosoftWindowsServer"
}

variable "windows_image_offer" {
  description = "Image offer for Windows VMs"
  type        = string
  default     = "WindowsServer"
}

variable "windows_image_sku" {
  description = "Image SKU for Windows VMs"
  type        = string
  default     = "2022-Datacenter"
}

variable "windows_image_version" {
  description = "Image version for Windows VMs"
  type        = string
  default     = "Latest"
}

variable "windows_admin_username" {
  description = "Admin username for Windows VMs"
  type        = string
  default     = "azureuser"
}

variable "windows_admin_password" {
  description = "Admin password for Windows VMs"
  type        = string
  sensitive   = true
}

# Autoscaling Configuration - Linux
variable "linux_autoscale_min_count" {
  description = "Minimum number of Linux VM instances for autoscaling"
  type        = number
  default     = 1
}

variable "linux_autoscale_max_count" {
  description = "Maximum number of Linux VM instances for autoscaling"
  type        = number
  default     = 5
}

variable "linux_autoscale_cpu_threshold_in" {
  description = "CPU threshold percentage to scale in Linux VMs"
  type        = number
  default     = 30
}

variable "linux_autoscale_cpu_threshold_out" {
  description = "CPU threshold percentage to scale out Linux VMs"
  type        = number
  default     = 70
}

# Autoscaling Configuration - Windows
variable "windows_autoscale_min_count" {
  description = "Minimum number of Windows VM instances for autoscaling"
  type        = number
  default     = 1
}

variable "windows_autoscale_max_count" {
  description = "Maximum number of Windows VM instances for autoscaling"
  type        = number
  default     = 5
}

variable "windows_autoscale_cpu_threshold_in" {
  description = "CPU threshold percentage to scale in Windows VMs"
  type        = number
  default     = 30
}

variable "windows_autoscale_cpu_threshold_out" {
  description = "CPU threshold percentage to scale out Windows VMs"
  type        = number
  default     = 70
}

# Load Balancer Configuration
variable "health_probe_path" {
  description = "Health probe path for load balancer"
  type        = string
  default     = "/"
}

variable "health_probe_port" {
  description = "Health probe port for load balancer"
  type        = number
  default     = 80
}

variable "health_probe_interval" {
  description = "Health probe interval in seconds"
  type        = number
  default     = 15
}

variable "health_probe_unhealthy_count" {
  description = "Number of consecutive failures to mark instance unhealthy"
  type        = number
  default     = 2
}

# Common Tags
variable "common_tags" {
  description = "Common tags to apply to all resources"
  type        = map(string)
  default = {
    Managed_By = "Terraform"
    Environment = "production"
  }
}
