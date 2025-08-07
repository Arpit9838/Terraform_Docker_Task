# resource "docker_image" "nginx" {
#   name         = "nginx:latest"
#   keep_locally = false
# }

# resource "docker_container" "nginx" {
#   name  = "nginx-server"
#  image = docker_image.nginx.name

#   ports {
#     internal = 80
#     external = 8080
#   }
# }
terraform {
  required_providers {
    docker = {
      source  = "abh80/docker"
      version = "1.0.1"
    }
  }
}

provider "docker" {
  host = "npipe:////./pipe/docker_engine" # for Windows
}

resource "docker_image" "node_app" {
  name = "arpit9838/nodejs-welcome-app:latest"
}

resource "docker_container" "node_app" {
  name  = "node_welcome_app"
  image = docker_image.node_app.name
  ports {
    internal = 3000
    external = 3000
  }
}
