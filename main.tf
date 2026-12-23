resource "local_file" "build_info" {
  filename = "build-info.txt"
  content  = "Environment: ${var.env_name}, Jenkins build: ${var.build_number}"
}

output "file_content" {
  value = local_file.build_info.content
}
