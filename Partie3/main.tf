terraform {
  required_providers {
    null = {
      source  = "hashicorp/null"
      version = "~> 3.2"
    }
  }
}

provider "null" {}

resource "null_resource" "deploy_users" {

  connection {
    type        = "ssh"
    host        = var.host
    user        = var.user
    private_key = file(var.private_key_path)
  }

  provisioner "file" {
    source      = "../Partie1/create_users.sh"
    destination = "${var.remote_dir}/create_users.sh"
  }

  provisioner "file" {
    source      = "../Partie1/users.txt"
    destination = "${var.remote_dir}/users.txt"
  }

  provisioner "remote-exec" {
    inline = [
      "sudo mkdir -p ${var.remote_dir}",
      "sudo chmod +x ${var.remote_dir}/create_users.sh",
      "sudo ${var.remote_dir}/create_users.sh students-inf-361 ${var.remote_dir}/users.txt"
    ]
  }
}
