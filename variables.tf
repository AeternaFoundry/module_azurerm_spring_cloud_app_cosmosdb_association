variable "spring_cloud_app_cosmosdb_associations" {
  description = <<EOT
Map of spring_cloud_app_cosmosdb_associations, attributes below
Required:
    - api_type
    - cosmosdb_access_key
    - cosmosdb_account_id
    - name
    - spring_cloud_app_id
Optional:
    - cosmosdb_cassandra_keyspace_name
    - cosmosdb_gremlin_database_name
    - cosmosdb_gremlin_graph_name
    - cosmosdb_mongo_database_name
    - cosmosdb_sql_database_name
EOT

  type = map(object({
    api_type                         = string
    cosmosdb_access_key              = string
    cosmosdb_account_id              = string
    name                             = string
    spring_cloud_app_id              = string
    cosmosdb_cassandra_keyspace_name = optional(string)
    cosmosdb_gremlin_database_name   = optional(string)
    cosmosdb_gremlin_graph_name      = optional(string)
    cosmosdb_mongo_database_name     = optional(string)
    cosmosdb_sql_database_name       = optional(string)
  }))
  validation {
    condition = alltrue([
      for k, v in var.spring_cloud_app_cosmosdb_associations : (
        can(regex("^([a-z])([a-z\\d-]{2,30})([a-z\\d])$", v.name))
      )
    ])
    error_message = "must begin with a letter, end with a letter or number, contain only lowercase letters, numbers and hyphens. The value must be between 4 and 32 characters long"
  }
  validation {
    condition = alltrue([
      for k, v in var.spring_cloud_app_cosmosdb_associations : (
        contains(["cassandra", "gremlin", "mongo", "sql", "table"], v.api_type)
      )
    ])
    error_message = "must be one of: cassandra, gremlin, mongo, sql, table"
  }
  validation {
    condition = alltrue([
      for k, v in var.spring_cloud_app_cosmosdb_associations : (
        length(v.cosmosdb_access_key) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.spring_cloud_app_cosmosdb_associations : (
        v.cosmosdb_cassandra_keyspace_name == null || (length(v.cosmosdb_cassandra_keyspace_name) >= 1 && length(v.cosmosdb_cassandra_keyspace_name) <= 255)
      )
    ])
    error_message = "must be between 1 and 255 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.spring_cloud_app_cosmosdb_associations : (
        v.cosmosdb_gremlin_database_name == null || (length(v.cosmosdb_gremlin_database_name) >= 1 && length(v.cosmosdb_gremlin_database_name) <= 255)
      )
    ])
    error_message = "must be between 1 and 255 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.spring_cloud_app_cosmosdb_associations : (
        v.cosmosdb_gremlin_graph_name == null || (length(v.cosmosdb_gremlin_graph_name) >= 1 && length(v.cosmosdb_gremlin_graph_name) <= 255)
      )
    ])
    error_message = "must be between 1 and 255 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.spring_cloud_app_cosmosdb_associations : (
        v.cosmosdb_mongo_database_name == null || (length(v.cosmosdb_mongo_database_name) >= 1 && length(v.cosmosdb_mongo_database_name) <= 255)
      )
    ])
    error_message = "must be between 1 and 255 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.spring_cloud_app_cosmosdb_associations : (
        v.cosmosdb_sql_database_name == null || (length(v.cosmosdb_sql_database_name) >= 1 && length(v.cosmosdb_sql_database_name) <= 255)
      )
    ])
    error_message = "must be between 1 and 255 characters"
  }
  # Note: 3 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

