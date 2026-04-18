variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "location" {
  description = "Azure region for resources"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "project_name" {
  description = "Project name for resource naming"
  type        = string
}

variable "backend_subnet_id" {
  description = "ID of the backend subnet"
  type        = string
}

# Linux VMSS Variables
variable "linux_vmss_name" {
  description = "Name of the Linux VM Scale Set"
  type        = string
}

variable "linux_vmss_instance_count" {
  description = "Initial number of Linux VM instances"
  type        = number
}

variable "linux_vm_size" {
  description = "VM size for Linux instances"
  type        = string
}

variable "linux_image_publisher" {
  description = "Image publisher for Linux VMs"
  type        = string
}

variable "linux_image_offer" {
  description = "Image offer for Linux VMs"
  type        = string
}

variable "linux_image_sku" {
  description = "Image SKU for Linux VMs"
  type        = string
}

variable "linux_image_version" {
  description = "Image version for Linux VMs"
  type        = string
}

variable "linux_admin_username" {
  description = "Admin username for Linux VMs"
  type        = string
}

variable "linux_ssh_public_key_path" {
  description = "Path to SSH public key for Linux VMs"
  type        = string
  sensitive   = true
}

# Windows VMSS Variables
variable "windows_vmss_name" {
  description = "Name of the Windows VM Scale Set"
  type        = string
}

variable "windows_vmss_instance_count" {
  description = "Initial number of Windows VM instances"
  type        = number
}

variable "windows_vm_size" {
  description = "VM size for Windows instances"
  type        = string
}

variable "windows_image_publisher" {
  description = "Image publisher for Windows VMs"
  type        = string
}

variable "windows_image_offer" {
  description = "Image offer for Windows VMs"
  type        = string
}

variable "windows_image_sku" {
  description = "Image SKU for Windows VMs"
  type        = string
}

variable "windows_image_version" {
  description = "Image version for Windows VMs"
  type        = string
}

variable "windows_admin_username" {
  description = "Admin username for Windows VMs"
  type        = string
}

variable "windows_admin_password" {
  description = "Admin password for Windows VMs"
  type        = string
  sensitive   = true
}

# Autoscaling Variables - Linux
variable "linux_autoscale_min_count" {
  description = "Minimum number of Linux VM instances for autoscaling"
  type        = number
}

variable "linux_autoscale_max_count" {
  description = "Maximum number of Linux VM instances for autoscaling"
  type        = number
}

variable "linux_autoscale_cpu_threshold_in" {
  description = "CPU threshold percentage to scale in Linux VMs"
  type        = number
}

variable "linux_autoscale_cpu_threshold_out" {
  description = "CPU threshold percentage to scale out Linux VMs"
  type        = number
}

# Autoscaling Variables - Windows
variable "windows_autoscale_min_count" {
  description = "Minimum number of Windows VM instances for autoscaling"
  type        = number
}

variable "windows_autoscale_max_count" {
  description = "Maximum number of Windows VM instances for autoscaling"
  type        = number
}

variable "windows_autoscale_cpu_threshold_in" {
  description = "CPU threshold percentage to scale in Windows VMs"
  type        = number
}

variable "windows_autoscale_cpu_threshold_out" {
  description = "CPU threshold percentage to scale out Windows VMs"
  type        = number
}

variable "common_tags" {
  description = "Common tags to apply to all resources"
  type        = map(string)
}
