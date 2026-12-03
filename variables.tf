variable "storage_sync_lookup" {
  description = <<EOT
Map of storage_sync_lookup, attributes below
Required:
    - name
    - resource_group_name
EOT

  type = map(object({
    name                = string
    resource_group_name = string
  }))
  validation {
    condition = alltrue([
      for k, v in var.storage_sync_lookup : (
        can(regex("^[0-9a-zA-Z-_. ]*[0-9a-zA-Z-_]$", v.name))
      )
    ])
    error_message = "can only consist of letters, numbers, spaces, and any of the following characters: '.-_' and that does not end with characters: '. '"
  }
  validation {
    condition = alltrue([
      for k, v in var.storage_sync_lookup : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.storage_sync_lookup : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.storage_sync_lookup : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.storage_sync_lookup : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
}

