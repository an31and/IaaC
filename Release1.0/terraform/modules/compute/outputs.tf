output "linux_vmss_id" {
  description = "ID of the Linux VM Scale Set"
  value       = azurerm_linux_virtual_machine_scale_set.linux.id
}

output "linux_vmss_name" {
  description = "Name of the Linux VM Scale Set"
  value       = azurerm_linux_virtual_machine_scale_set.linux.name
}

output "windows_vmss_id" {
  description = "ID of the Windows VM Scale Set"
  value       = azurerm_windows_virtual_machine_scale_set.windows.id
}

output "windows_vmss_name" {
  description = "Name of the Windows VM Scale Set"
  value       = azurerm_windows_virtual_machine_scale_set.windows.name
}
