resource "time_sleep" "wait_90_seconds" {
  create_duration = "90s"
}

resource "null_resource" "webservers" {
  provisioner "local-exec" {
    command = <<EOH
      sleep 10
      ansible -i invfile pvt -m ping
    EOH
  }
  depends_on = [local_file.ansible-inventory-file, aws_instance.webservers, time_sleep.wait_90_seconds]
}

