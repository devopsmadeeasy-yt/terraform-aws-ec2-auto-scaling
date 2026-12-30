resource "aws_autoscaling_group_tag" "dev" {
  autoscaling_group_name = aws_autoscaling_group.web.name
  tag {
    key                 = "Environment"
    value               = "dev"
    propagate_at_launch = true
  }
}
