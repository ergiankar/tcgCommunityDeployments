vault {
  address = "https://openbao:8200"
  ca_cert = "/openbao/tls/ca.crt"
}

auto_auth {
  method "approle" {
    mount_path = "auth/approle"

    config = {
      role_id_file_path = "/openbao/approle/role-id"
      secret_id_file_path = "/openbao/approle/secret-id"
      remove_secret_id_file_after_reading = false
    }
  }
}

template_config {
  static_secret_render_interval = "5m"
  exit_on_retry_failure = true
}

template {
  source = "/openbao/templates/backend.ctmpl"
  destination = "/secrets/backend.env"
  perms = "0600"
  backup = false
  error_on_missing_key = true
}

template {
  source = "/openbao/templates/frontend.ctmpl"
  destination = "/secrets/frontend.env"
  perms = "0600"
  backup = false
  error_on_missing_key = true
}

template {
  source = "/openbao/templates/postgres.ctmpl"
  destination = "/secrets/db_password"
  perms = "0600"
  backup = false
  error_on_missing_key = true
}
