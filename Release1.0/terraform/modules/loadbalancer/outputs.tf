output "load_balancer_id" {
  description = "ID of the Load Balancer"
  value       = azurerm_lb.main.id
}

output "load_balancer_name" {
  description = "Name of the Load Balancer"
  value       = azurerm_lb.main.name
}

output "public_ip_address" {
  description = "Public IP address of the Load Balancer"
  value       = azurerm_public_ip.loadbalancer.ip_address
}

output "public_ip_fqdn" {
  description = "FQDN associated with the public IP address"
  value       = azurerm_public_ip.loadbalancer.fqdn
}

output "health_probe_id" {
  description = "ID of the health probe"
  value       = azurerm_lb_probe.health.id
}

output "linux_backend_pool_id" {
  description = "ID of the Linux backend address pool"
  value       = azurerm_lb_backend_address_pool.linux.id
}

output "windows_backend_pool_id" {
  description = "ID of the Windows backend address pool"
  value       = azurerm_lb_backend_address_pool.windows.id
}
