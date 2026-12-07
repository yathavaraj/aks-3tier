resource "azurerm_resource_group" "rg" {
  name     = "rg-3tier-aks"
  location = "Central India"
}

resource "azurerm_kubernetes_cluster" "aks" {
  name                = "aks3tiercluster"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  dns_prefix          = "aks3tier"

  default_node_pool {
    name       = "default"
    node_count = 1
    vm_size    = "Standard_D2s_v4"
  }

  identity {
    type = "SystemAssigned"
  }
}
