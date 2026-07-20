acl                = { "default_policy" = "deny", "enable_token_persistence" = true, "enabled" = true, "tokens" = { "initial_management" = "XXXXXXXX-XXXX-XXXX-XXXX-XXXXXXXXXXXX" } }
bootstrap_expect   = 3
client_addr        = "0.0.0.0"
data_dir           = "/consul/data"
datacenter         = "homeware"
encrypt            = "XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX="
leave_on_terminate = true
log_level          = "ERROR"
ports              = { "grpc_tls" = -1 }
rejoin_after_leave = true
retry_join         = ["consul-server-1", "consul-server-2", "consul-server-3"]
server             = true
telemetry          = { "disable_hostname" = true, "prometheus_retention_time" = "1h" }
ui_config          = { "enabled" = true }
