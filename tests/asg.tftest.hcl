mock_provider "aws" {}
variables {
  region = "us-west-2"
  ami_id = "ami-0123456789abcdef0"
  subnet_ids = ["subnet-00000000000000001", "subnet-00000000000000002", "subnet-00000000000000003"]
  security_group_id = "sg-00000000000000001"
}
run "capacity_contract" {
  command = plan
  assert {
    condition = aws_autoscaling_group.web.min_size == 2 && aws_autoscaling_group.web.desired_capacity == 2 && aws_autoscaling_group.web.max_size == 4
    error_message = "Expected bounds 2 / 2 / 4."
  }
  assert {
    condition = toset(aws_autoscaling_group.web.vpc_zone_identifier) == toset(var.subnet_ids)
    error_message = "Expected the supplied three private subnets."
  }
  assert {
    condition = aws_launch_template.web.instance_type == "t3.micro" && contains(aws_launch_template.web.vpc_security_group_ids, var.security_group_id)
    error_message = "Expected the dev instance type and security group."
  }
}
run "policy_contract" {
  command = plan
  assert {
    condition = aws_autoscaling_policy.cpu.policy_type == "TargetTrackingScaling" && one(aws_autoscaling_policy.cpu.target_tracking_configuration).target_value == 50
    error_message = "Expected CPU target tracking at 50 percent."
  }
}
