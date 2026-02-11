acl         = { "default_policy" = "deny", "enabled" = true, "tokens" = { "default" = "87088ea1-c595-0a0c-a6a0-2e42eadaafc1" } }
client_addr = "0.0.0.0"
data_dir    = "/opt/consul"
datacenter  = "homeware"
encrypt     = "Z68TMY3pjAG+6RptH2nNVVNwNzYHsPlosgPGdmrpMM8="
log_level   = "ERROR"
ports       = { "grpc_tls" = -1 }
retry_join  = ["consul-server-1", "consul-server-2", "consul-server-3"]
ui_config   = { "enabled" = true }
