variable "mssql_virtual_machine_groups" {
  description = <<EOT
Map of mssql_virtual_machine_groups, attributes below
Required:
    - location
    - name
    - resource_group_name
    - sql_image_offer
    - sql_image_sku
    - wsfc_domain_profile (block):
        - cluster_bootstrap_account_name (optional)
        - cluster_operator_account_name (optional)
        - cluster_subnet_type (required)
        - fqdn (required)
        - organizational_unit_path (optional)
        - sql_service_account_name (optional)
        - storage_account_primary_key (optional)
        - storage_account_url (optional)
Optional:
    - tags
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    location            = string
    name                = string
    resource_group_name = string
    sql_image_offer     = string
    sql_image_sku       = string
    tags                = optional(map(string))
    wsfc_domain_profile = object({
      cluster_bootstrap_account_name = optional(string)
      cluster_operator_account_name  = optional(string)
      cluster_subnet_type            = string
      fqdn                           = string
      organizational_unit_path       = optional(string)
      sql_service_account_name       = optional(string)
      storage_account_primary_key    = optional(string)
      storage_account_url            = optional(string)
    })
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.mssql_virtual_machine_groups : (
        length(v.name) >= 1 && length(v.name) <= 15
      )
    ])
    error_message = "must be between 1 and 15 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_virtual_machine_groups : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_virtual_machine_groups : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_virtual_machine_groups : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_virtual_machine_groups : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_virtual_machine_groups : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_virtual_machine_groups : (
        can(regex("^SQL[A-Za-z0-9]*-WS[A-Za-z0-9]*$", v.sql_image_offer))
      )
    ])
    error_message = "should be in the form SQL<SQLversion>-WS<OSversion>, for example SQL2019-WS2019"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_virtual_machine_groups : (
        contains(["Developer", "Enterprise"], v.sql_image_sku)
      )
    ])
    error_message = "must be one of: \"Developer\", \"Enterprise\""
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_virtual_machine_groups : (
        contains(["MultiSubnet", "SingleSubnet"], v.wsfc_domain_profile.cluster_subnet_type)
      )
    ])
    error_message = "must be one of: \"MultiSubnet\", \"SingleSubnet\""
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_virtual_machine_groups : (
        length(v.wsfc_domain_profile.fqdn) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_virtual_machine_groups : (
        v.wsfc_domain_profile.organizational_unit_path == null || (length(v.wsfc_domain_profile.organizational_unit_path) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_virtual_machine_groups : (
        v.wsfc_domain_profile.cluster_bootstrap_account_name == null || (length(v.wsfc_domain_profile.cluster_bootstrap_account_name) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_virtual_machine_groups : (
        v.wsfc_domain_profile.cluster_operator_account_name == null || (length(v.wsfc_domain_profile.cluster_operator_account_name) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_virtual_machine_groups : (
        v.wsfc_domain_profile.sql_service_account_name == null || (length(v.wsfc_domain_profile.sql_service_account_name) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_virtual_machine_groups : (
        v.wsfc_domain_profile.storage_account_url == null || (length(v.wsfc_domain_profile.storage_account_url) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_virtual_machine_groups : (
        v.wsfc_domain_profile.storage_account_primary_key == null || (length(v.wsfc_domain_profile.storage_account_primary_key) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_virtual_machine_groups : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  # Note: 3 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

