service {
  check {
    http     = "http://localhost/host.txt"
    id       = "lighttpd_http_check"
    interval = "5s"
  }
  name = "lighttpd"
  port = 80
  tags = ["http"]
}
