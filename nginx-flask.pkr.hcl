packer {
  required_plugins {
    yandex = {
      version = "~> 1"
      source  = "github.com/hashicorp/yandex"
    }
    ansible = {
      version = "~> 1"
      source = "github.com/hashicorp/ansible"
    }
  }
}

source "yandex" "hse-cloud-nginx-flask" {
  folder_id           = "b1g2evj2j5l2g32t16ab"
  source_image_family = "ubuntu-2204-lts"
  ssh_username        = "ubuntu"
  use_ipv4_nat        = "true"
  image_description   = "ubuntu nginx flask"
  image_family        = "ubuntu-2204-lts"
  image_name          = "hse-cloud-nginx-flask"
  subnet_id           = "fl86mp4rm6fa586261v4"
  disk_type           = "network-ssd"
  zone                = "ru-central1-d"
}

build {
  sources = ["source.yandex.hse-cloud-nginx-flask"]

  provisioner "ansible" {
    playbook_file = "./site.yml"
    user = "ubuntu"
    extra_arguments = [
      "--verbose"
    ]
  }
}