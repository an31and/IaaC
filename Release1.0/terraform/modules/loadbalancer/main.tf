terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
  }
}

# Public IP Address
resource "azurerm_public_ip" "loadbalancer" {
  name                = "${var.project_name}-lb-pip"
  location            = var.location
  resource_group_name = var.resource_group_name
  allocation_method   = "Static"
  sku                 = "Standard"
  tags                = var.common_tags
}

# Load Balancer
resource "azurerm_lb" "main" {
  name                = "${var.project_name}-lb"
  location            = var.location
  resource_group_name = var.resource_group_name
  sku                 = "Standard"
  tags                = var.common_tags

  frontend_ip_configuration {
    name                 = "${var.project_name}-frontend-ip"
    public_ip_address_id = azurerm_public_ip.loadbalancer.id
  }
}

# Backend Address Pool - Linux
resource "azurerm_lb_backend_address_pool" "linux" {
  loadbalancer_id = azurerm_lb.main.id
  name            = "${var.project_name}-linux-backend-pool"
}

# Backend Address Pool - Windows
resource "azurerm_lb_backend_address_pool" "windows" {
  loadbalancer_id = azurerm_lb.main.id
  name            = "${var.project_name}-windows-backend-pool"
}

# Associate Linux VMSS with Backend Pool
resource "azurerm_lb_backend_address_pool_address" "linux" {
  backend_address_pool_id = azurerm_lb_backend_address_pool.linux.id
  load_balancer_id        = azurerm_lb.main.id
  virtual_machine_id      = var.linux_vmss_id
  ip_address              = "10.0.2.1"
}

# Associate Windows VMSS with Backend Pool
resource "azurerm_lb_backend_address_pool_address" "windows" {
  backend_address_pool_id = azurerm_lb_backend_address_pool.windows.id
  load_balancer_id        = azurerm_lb.main.id
  virtual_machine_id      = var.windows_vmss_id
  ip_address              = "10.0.2.2"
}

# Health Probe
resource "azurerm_lb_probe" "health" {
  loadbalancer_id = azurerm_lb.main.id
  name            = "${var.project_name}-health-probe"
  protocol        = "Http"
  port            = var.health_probe_port
  request_path    = var.health_probe_path
  interval_in_seconds = var.health_probe_interval
  number_of_probes    = var.health_probe_unhealthy_count
}

# Load Balancing Rule - HTTP
resource "azurerm_lb_rule" "http" {
  loadbalancer_id                = azurerm_lb.main.id
  name                           = "${var.project_name}-http-rule"
  protocol                       = "Tcp"
  frontend_port                  = 80
  backend_port                   = 80
  frontend_ip_configuration_name = "${var.project_name}-frontend-ip"
  backend_address_pool_ids       = [azurerm_lb_backend_address_pool.linux.id, azurerm_lb_backend_address_pool.windows.id]
  probe_id                       = azurerm_lb_probe.health.id
  enable_floating_ip             = false
  idle_timeout_in_minutes        = 15
}

# Load Balancing Rule - HTTPS
resource "azurerm_lb_rule" "https" {
  loadbalancer_id                = azurerm_lb.main.id
  name                           = "${var.project_name}-https-rule"
  protocol                       = "Tcp"
  frontend_port                  = 443
  backend_port                   = 443
  frontend_ip_configuration_name = "${var.project_name}-frontend-ip"
  backend_address_pool_ids       = [azurerm_lb_backend_address_pool.linux.id, azurerm_lb_backend_address_pool.windows.id]
  probe_id                       = azurerm_lb_probe.health.id
  enable_floating_ip             = false
  idle_timeout_in_minutes        = 15
}

# NAT Rule for SSH Access to Linux VMs
resource "azurerm_lb_nat_rule" "ssh" {
  resource_group_name            = var.resource_group_name
  loadbalancer_id                = azurerm_lb.main.id
  name                           = "${var.project_name}-ssh-nat"
  protocol                       = "Tcp"
  frontend_port                  = 22
  backend_port                   = 22
  frontend_ip_configuration_name = "${var.project_name}-frontend-ip"
}

# NAT Rule for RDP Access to Windows VMs
resource "azurerm_lb_nat_rule" "rdp" {
  resource_group_name            = var.resource_group_name
  loadbalancer_id                = azurerm_lb.main.id
  name                           = "${var.project_name}-rdp-nat"
  protocol                       = "Tcp"
  frontend_port                  = 3389
  backend_port                   = 3389
  frontend_ip_configuration_name = "${var.project_name}-frontend-ip"
}

# Outbound NAT Rule
resource "azurerm_lb_outbound_rule" "outbound" {
  loadbalancer_id         = azurerm_lb.main.id
  name                    = "${var.project_name}-outbound-rule"
  protocol                = "Tcp"
  backend_address_pool_id = azurerm_lb_backend_address_pool.linux.id

  frontend_ip_configuration {
    name = "${var.project_name}-frontend-ip"
  }

  allocated_outbound_ports = 1024
  idle_timeout_in_minutes  = 15
}
