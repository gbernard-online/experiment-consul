service {
  check {
    id       = "sshd_tcp_check"
    interval = "15s"
    tcp      = "localhost:22"
  }
  name = "sshd"
  port = 22
  tags = ["ssh"]
}
