resource "local_file" "build_info" {
  filename = "build-info.txt"
  content  = "Created by Jenkins pipeline using Terraform"
}

output "file_name" {
  value = local_file.build_info.filename
}  
