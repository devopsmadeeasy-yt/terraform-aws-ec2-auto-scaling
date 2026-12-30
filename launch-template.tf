resource "aws_launch_template" "web" {
  name_prefix = "dme-dev-web-"
  image_id = var.ami_id
  instance_type = "t3.micro"
  vpc_security_group_ids = [var.security_group_id]
  metadata_options { http_tokens = "required" }
  monitoring { enabled = true }
  tags = { Environment = "dev" }
}
