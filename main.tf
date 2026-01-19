resource "random_password" "mysql_user_nopass" {
  for_each = local.mysql_users_nopass

  length           = 10
  special          = true
  lower            = true
  upper            = true
  numeric          = true
  override_special = "%@!&"
  min_numeric      = 2
  min_lower        = 2
  min_upper        = 2
  min_special      = 2

  keepers = {
    "change" = try(each.value.change_pass, "false")
  }
}

resource "mysql_user" "this" {
  for_each = local.mysql_users

  user                 = each.key
  host                 = try(each.value.host, "%")
  plaintext_password   = each.value.password != null ? each.value.password : random_password.mysql_user_nopass[each.key].result
  tls_option           = try(each.value.tls_option, "NONE")
  discard_old_password = true
}

resource "mysql_grant" "db_grants" {
  for_each = local.mysql_db_grants

  user       = each.value.user
  host       = each.value.host
  database   = each.value.database
  privileges = each.value.privileges
}

resource "mysql_grant" "global_grants" {
  for_each = local.mysql_global_grants

  user       = each.key
  host       = each.value.host
  database   = "*"
  privileges = each.value.global_grants
}