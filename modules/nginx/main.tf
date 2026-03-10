resource "docker_image" "nginx" {
  name = "nginx:latest"
}

resource "docker_container" "nginx" {
  for_each = var.instances

  name  = "nginx-${each.key}-${terraform.workspace}"
  image = docker_image.nginx.image_id

  ports {
    internal = 80
    external = each.value
  }
}