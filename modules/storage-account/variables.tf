variable "storage_account_name" {
  description = "The name of the storage account (3-24 lowercase alphanumeric characters)."
  type        = string
}

variable "resource_group_name" {
  description = "The name of the resource group."
  type        = string
}

variable "location" {
  description = "The Azure region for the storage account."
  type        = string
}

variable "account_tier" {
  description = "Defines the Tier to use for this storage account (Standard or Premium)."
  type        = string
  default     = "Standard"
}

variable "account_replication_type" {
  description = "Defines the type of replication (LRS, GRS, RAGRS, ZRS)."
  type        = string
  default     = "LRS"
}

variable "account_kind" {
  description = "The Kind of account (StorageV2, BlobStorage, BlockBlobStorage)."
  type        = string
  default     = "StorageV2"
}

variable "public_network_access_enabled" {
  description = "Whether public network access is allowed for this storage account."
  type        = bool
  default     = false
}

variable "containers" {
  description = "Map of container names to create."
  type = map(object({
    container_access_type = optional(string, "private")
  }))
  default = {}
}

variable "tags" {
  description = "A mapping of tags to assign to the resource."
  type        = map(string)
  default     = {}
}