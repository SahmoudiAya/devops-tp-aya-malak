terraform {
  required_version = ">= 1.5.0"
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}

resource "docker_network" "app" {
  name = "devops-net-${var.environment}"
}

resource "docker_image" "app" {
  name         = var.image
  keep_locally = true
}

resource "docker_container" "app" {
  name  = "devops-app-${var.environment}"
  image = docker_image.app.image_id
  env   = ["SECRET_KEY=${var.secret_key}"]
  ports {
    internal = 5000
    external = var.external_port
    ip       = "127.0.0.1"
  }
  networks_advanced {
    name = docker_network.app.name
  }
  restart = "unless-stopped"
}
