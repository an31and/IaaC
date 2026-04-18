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

variable "frontend_subnet_id" {
  description = "ID of the frontend subnet"
  type        = string
}

variable "linux_vmss_id" {
  description = "ID of the Linux VM Scale Set"
  type        = string
}

variable "windows_vmss_id" {
  description = "ID of the Windows VM Scale Set"
  type        = string
}

variable "health_probe_path" {
  description = "Health probe path"
  type        = string
}

variable "health_probe_port" {
  description = "Health probe port"
  type        = number
}

variable "health_probe_interval" {
  description = "Health probe interval in seconds"
  type        = number
}

variable "health_probe_unhealthy_count" {
  description = "Number of consecutive failures to mark instance unhealthy"
  type        = number
}

variable "common_tags" {
  description = "Common tags to apply to all resources"
  type        = map(string)
}
