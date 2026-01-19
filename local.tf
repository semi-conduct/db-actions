locals {
  mysql_endpoint = var.db_host

  mysql_users = var.mysql_users
  mysql_users_nopass = {
    for user, config in local.mysql_users : user => config if try(config.password, "") == null
  }

  temp = flatten([
    for user, user_config in local.mysql_users : [
      for db in coalesce(user_config.databases, []) : {
        user       = user
        host       = try(user_config.host, "%")
        database   = db
        privileges = try(user_config.db_grants, [])
      }
    ]
  ])

  mysql_db_grants = {
    for idx, val in local.temp : "${val.user}-${val.host}-${val.database}"
    => val if length(val.privileges) > 0
  }

  mysql_global_grants = {
    for idx, val in local.mysql_users : "${idx}"
    => val if length(val.global_grants) > 0
  }

  output_users = {
    for user in mysql_user.this : user.user => {
      host     = try(user.host, "%")
      password = user.password != null ? user.password : random_password.mysql_user_nopass[user.user].result
      id       = user.id
    }
  }
}