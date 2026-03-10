output "container_names" {
  value = [for c in values(docker_container.nginx) : c.name]
}
