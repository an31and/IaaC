output "resource_group_name" {
  description = "Name of the resource group"
  value       = azurerm_resource_group.main.name
}

output "resource_group_id" {
  description = "ID of the resource group"
  value       = azurerm_resource_group.main.id
}

# Networking Outputs
output "vnet_id" {
  description = "ID of the Virtual Network"
  value       = module.networking.vnet_id
}

output "vnet_name" {
  description = "Name of the Virtual Network"
  value       = module.networking.vnet_name
}

output "frontend_subnet_id" {
  description = "ID of the frontend subnet"
  value       = module.networking.frontend_subnet_id
}

output "backend_subnet_id" {
  description = "ID of the backend subnet"
  value       = module.networking.backend_subnet_id
}

output "database_subnet_id" {
  description = "ID of the database subnet"
  value       = module.networking.database_subnet_id
}

output "frontend_nsg_id" {
  description = "ID of the frontend Network Security Group"
  value       = module.networking.frontend_nsg_id
}

output "backend_nsg_id" {
  description = "ID of the backend Network Security Group"
  value       = module.networking.backend_nsg_id
}

# Compute Outputs
output "linux_vmss_id" {
  description = "ID of the Linux VM Scale Set"
  value       = module.compute.linux_vmss_id
}

output "linux_vmss_name" {
  description = "Name of the Linux VM Scale Set"
  value       = module.compute.linux_vmss_name
}

output "windows_vmss_id" {
  description = "ID of the Windows VM Scale Set"
  value       = module.compute.windows_vmss_id
}

output "windows_vmss_name" {
  description = "Name of the Windows VM Scale Set"
  value       = module.compute.windows_vmss_name
}

# Load Balancer Outputs
output "load_balancer_id" {
  description = "ID of the Load Balancer"
  value       = module.loadbalancer.load_balancer_id
}

output "load_balancer_name" {
  description = "Name of the Load Balancer"
  value       = module.loadbalancer.load_balancer_name
}

output "load_balancer_public_ip" {
  description = "Public IP address of the Load Balancer"
  value       = module.loadbalancer.public_ip_address
}

output "load_balancer_public_ip_fqdn" {
  description = "FQDN associated with the public IP address"
  value       = module.loadbalancer.public_ip_fqdn
}

output "health_probe_id" {
  description = "ID of the health probe"
  value       = module.loadbalancer.health_probe_id
}

output "deployment_summary" {
  description = "Summary of deployed infrastructure"
  value = {
    environment          = var.environment
    region               = var.azure_region
    vnet_cidr            = var.vnet_cidr_block
    linux_instances      = var.linux_vmss_instance_count
    windows_instances    = var.windows_vmss_instance_count
    load_balancer_ip     = module.loadbalancer.public_ip_address
    linux_vm_size        = var.linux_vm_size
    windows_vm_size      = var.windows_vm_size
  }
}
