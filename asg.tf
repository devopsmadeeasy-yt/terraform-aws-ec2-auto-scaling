resource "aws_autoscaling_group" "web" {
  name                = "dme-dev-web"
  vpc_zone_identifier = var.subnet_ids
  min_size            = 2
  desired_capacity    = 2
  max_size            = 4
  launch_template {
    id      = aws_launch_template.web.id
    version = aws_launch_template.web.latest_version
  }
}
