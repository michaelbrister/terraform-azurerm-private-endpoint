variable "workload" {
  description = "Short workload or application name used in CAF naming (pep-<workload>-<environment>[-<location_short>][-<instance>])."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9](?:[a-z0-9-]*[a-z0-9])?$", lower(var.workload))) && !strcontains(var.workload, "--")
    error_message = "workload must contain only alphanumeric characters and single hyphens, and cannot start or end with a hyphen."
  }
}

variable "environment" {
  description = "Environment identifier used in CAF naming and default tags (e.g., dev, test, stg, prod)."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9](?:[a-z0-9-]*[a-z0-9])?$", lower(var.environment))) && !strcontains(var.environment, "--")
    error_message = "environment must contain only alphanumeric characters and single hyphens, and cannot start or end with a hyphen."
  }
}

variable "location_short" {
  description = "Optional short Azure region code for CAF naming (e.g., eus, eus2, wus2, weu, neu, uks, cac). Omit to keep names shorter."
  type        = string
  default     = null

  validation {
    condition     = var.location_short == null ? true : can(regex("^[a-z0-9]{2,8}$", lower(var.location_short)))
    error_message = "location_short must be 2 to 8 alphanumeric characters (e.g., eus, eus2, weu)."
  }
}

variable "instance" {
  description = "Optional instance suffix for CAF naming when deploying multiple instances (e.g., 001, 01)."
  type        = string
  default     = null

  validation {
    condition     = var.instance == null ? true : can(regex("^[a-z0-9]{1,6}$", lower(var.instance)))
    error_message = "instance must be 1 to 6 alphanumeric characters (e.g., 001)."
  }
}

variable "name_override" {
  description = "Optional explicit name using the pep CAF prefix. Azure length and character limits still apply."
  type        = string
  default     = null

  validation {
    condition = (
      length(var.name_override == null ? local.generated_name : var.name_override) <= 64 &&
      can(regex("^pep-[a-z0-9]+(-[a-z0-9]+)*$", var.name_override == null ? local.generated_name : lower(var.name_override)))
    )
    error_message = "The resolved name must use the pep CAF prefix and contain 5 to 64 characters of lowercase letters and digits separated by single hyphens."
  }
}

variable "resource_group_name" {
  description = "Resource group name for the private endpoint."
  type        = string
}

variable "location" {
  description = "Location for the private endpoint."
  type        = string
}

variable "subnet_id" {
  description = "Subnet id for the private endpoint."
  type        = string
}

variable "connection_name" {
  description = "Connection name for the private endpoint."
  type        = string
}

variable "private_connection_resource_id" {
  description = "Private connection resource id for the private endpoint."
  type        = string
}

variable "subresource_names" {
  description = "Subresource names for the private endpoint."
  type        = list(string)
}

variable "zone_group_name" {
  description = "Zone group name for the private endpoint."
  type        = string
}

variable "private_dns_zone_ids" {
  description = "Private dns zone ids for the private endpoint."
  type        = list(string)
}

variable "enable_default_tags" {
  description = "When true, merges default CAF-aligned tags (Environment, Workload, ManagedBy) with var.tags."
  type        = bool
  default     = true
}

variable "tags" {
  description = "Map of resource tags to apply to the resources. Overrides default tags on matching keys."
  type        = map(string)
  default     = {}
}
