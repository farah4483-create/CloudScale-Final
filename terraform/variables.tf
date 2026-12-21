variable "subscription_id" {
  description = "Azure Subscription ID"
  type        = string
}

variable "resource_group_name" {
  description = "Resource Group Name"
  type        = string
  default     = "cloudscale-final-rg"
}

variable "location" {
  description = "Azure Region"
  type        = string
  default     = "West Europe"
}

variable "acr_name" {
  description = "Azure Container Registry Name"
  type        = string
  default     = "cloudscalefinal4483"
}

variable "aks_name" {
  description = "AKS Cluster Name"
  type        = string
  default     = "cloudscale-final-aks"
}