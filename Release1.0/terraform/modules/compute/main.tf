terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
  }
}

# Linux VM Scale Set
resource "azurerm_linux_virtual_machine_scale_set" "linux" {
  name                = var.linux_vmss_name
  location            = var.location
  resource_group_name = var.resource_group_name
  upgrade_policy {
    mode = "Automatic"
  }

  sku {
    name     = var.linux_vm_size
    tier     = "Standard"
    capacity = var.linux_vmss_instance_count
  }

  os_disk {
    storage_account_type = "Premium_LRS"
    caching              = "ReadWrite"
  }

  source_image_reference {
    publisher = var.linux_image_publisher
    offer     = var.linux_image_offer
    sku       = var.linux_image_sku
    version   = var.linux_image_version
  }

  computer_name_prefix = "linuxvm"
  admin_username       = var.linux_admin_username

  admin_ssh_key {
    username   = var.linux_admin_username
    public_key = file(var.linux_ssh_public_key_path)
  }

  network_interface {
    name                      = "linux-nic"
    primary                   = true
    network_security_group_id = ""

    ip_configuration {
      name                                   = "linux-ip-config"
      primary                                = true
      subnet_id                              = var.backend_subnet_id
      load_balancer_backend_address_pool_ids = []
    }
  }

  tags = var.common_tags

  depends_on = []
}

# Windows VM Scale Set
resource "azurerm_windows_virtual_machine_scale_set" "windows" {
  name                = var.windows_vmss_name
  location            = var.location
  resource_group_name = var.resource_group_name
  upgrade_policy {
    mode = "Automatic"
  }

  sku {
    name     = var.windows_vm_size
    tier     = "Standard"
    capacity = var.windows_vmss_instance_count
  }

  os_disk {
    storage_account_type = "Premium_LRS"
    caching              = "ReadWrite"
  }

  source_image_reference {
    publisher = var.windows_image_publisher
    offer     = var.windows_image_offer
    sku       = var.windows_image_sku
    version   = var.windows_image_version
  }

  computer_name_prefix = "winvm"
  admin_username       = var.windows_admin_username
  admin_password       = var.windows_admin_password

  network_interface {
    name                      = "windows-nic"
    primary                   = true
    network_security_group_id = ""

    ip_configuration {
      name                                   = "windows-ip-config"
      primary                                = true
      subnet_id                              = var.backend_subnet_id
      load_balancer_backend_address_pool_ids = []
    }
  }

  tags = var.common_tags

  depends_on = []
}

# Linux VM Autoscale Settings
resource "azurerm_monitor_autoscale_setting" "linux_autoscale" {
  name                = "${var.linux_vmss_name}-autoscale"
  location            = var.location
  resource_group_name = var.resource_group_name
  target_resource_id  = azurerm_linux_virtual_machine_scale_set.linux.id

  profile {
    name = "default"

    capacity {
      default = var.linux_vmss_instance_count
      minimum = var.linux_autoscale_min_count
      maximum = var.linux_autoscale_max_count
    }

    rule {
      metric_trigger {
        metric_name        = "Percentage CPU"
        metric_resource_id = azurerm_linux_virtual_machine_scale_set.linux.id
        time_grain         = "PT1M"
        statistic          = "Average"
        time_window        = "PT5M"
        operator           = "GreaterThan"
        threshold          = var.linux_autoscale_cpu_threshold_out
      }

      scale_action {
        direction = "Increase"
        type      = "ChangeCount"
        value     = "1"
        cooldown  = "PT1M"
      }
    }

    rule {
      metric_trigger {
        metric_name        = "Percentage CPU"
        metric_resource_id = azurerm_linux_virtual_machine_scale_set.linux.id
        time_grain         = "PT1M"
        statistic          = "Average"
        time_window        = "PT5M"
        operator           = "LessThan"
        threshold          = var.linux_autoscale_cpu_threshold_in
      }

      scale_action {
        direction = "Decrease"
        type      = "ChangeCount"
        value     = "1"
        cooldown  = "PT1M"
      }
    }
  }
}

# Windows VM Autoscale Settings
resource "azurerm_monitor_autoscale_setting" "windows_autoscale" {
  name                = "${var.windows_vmss_name}-autoscale"
  location            = var.location
  resource_group_name = var.resource_group_name
  target_resource_id  = azurerm_windows_virtual_machine_scale_set.windows.id

  profile {
    name = "default"

    capacity {
      default = var.windows_vmss_instance_count
      minimum = var.windows_autoscale_min_count
      maximum = var.windows_autoscale_max_count
    }

    rule {
      metric_trigger {
        metric_name        = "Percentage CPU"
        metric_resource_id = azurerm_windows_virtual_machine_scale_set.windows.id
        time_grain         = "PT1M"
        statistic          = "Average"
        time_window        = "PT5M"
        operator           = "GreaterThan"
        threshold          = var.windows_autoscale_cpu_threshold_out
      }

      scale_action {
        direction = "Increase"
        type      = "ChangeCount"
        value     = "1"
        cooldown  = "PT1M"
      }
    }

    rule {
      metric_trigger {
        metric_name        = "Percentage CPU"
        metric_resource_id = azurerm_windows_virtual_machine_scale_set.windows.id
        time_grain         = "PT1M"
        statistic          = "Average"
        time_window        = "PT5M"
        operator           = "LessThan"
        threshold          = var.windows_autoscale_cpu_threshold_in
      }

      scale_action {
        direction = "Decrease"
        type      = "ChangeCount"
        value     = "1"
        cooldown  = "PT1M"
      }
    }
  }
}
