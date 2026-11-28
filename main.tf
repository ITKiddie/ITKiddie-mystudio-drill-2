# __generated__ by Terraform
# Please review these resources and move them into your main configuration files.

# __generated__ by Terraform
resource "aws_security_group" "web" {
  description = "drill web sg 3"
  egress = [{
    cidr_blocks      = ["0.0.0.0/0"]
    description      = ""
    from_port        = 0
    ipv6_cidr_blocks = []
    prefix_list_ids  = []
    protocol         = "-1"
    security_groups  = []
    self             = false
    to_port          = 0
    }, {
    cidr_blocks      = ["0.0.0.0/0"]
    description      = ""
    from_port        = 80
    ipv6_cidr_blocks = []
    prefix_list_ids  = []
    protocol         = "tcp"
    security_groups  = []
    self             = false
    to_port          = 80
  }]
  ingress                = []
  name_prefix            = ""
  region                 = "us-east-1"
  revoke_rules_on_delete = null
  tags                   = {}
  vpc_id                 = "vpc-0331e1031a5fdba11"
}

# __generated__ by Terraform
resource "aws_instance" "web" {
  ami                                  = "ami-000d209a4fc9822c4"
  associate_public_ip_address          = true
  availability_zone                    = "us-east-1a"
  disable_api_stop                     = false
  disable_api_termination              = false
  ebs_optimized                        = true
  force_destroy                        = false
  get_password_data                    = false
  hibernation                          = false
  host_id                              = ""
  iam_instance_profile                 = aws_iam_instance_profile.ssm_ec2.name
  instance_initiated_shutdown_behavior = "stop"
  instance_type                        = "t3.micro"
  key_name                             = ""
  monitoring                           = false
  placement_partition_number           = 0
  private_ip                           = "172.31.18.111"
  region                               = "us-east-1"
  secondary_private_ips                = []
  security_groups                      = ["drill-web-sg-2"]
  source_dest_check                    = true
  subnet_id                            = "subnet-0443316485e7a48ab"
  tags = {
    Name = "drill-web-2"
  }

  tenancy                     = "default"
  user_data                   = null
  user_data_replace_on_change = null
  volume_tags                 = null
  vpc_security_group_ids      = ["sg-075f1e2099384353c"]
  capacity_reservation_specification {
    capacity_reservation_preference = "open"
  }
  cpu_options {
    core_count       = 1
    threads_per_core = 2
  }
  credit_specification {
    cpu_credits = "unlimited"
  }
  enclave_options {
    enabled = false
  }
  maintenance_options {
    auto_recovery = "default"
  }
  metadata_options {
    http_endpoint               = "enabled"
    http_protocol_ipv6          = "disabled"
    http_put_response_hop_limit = 2
    http_tokens                 = "required"
    instance_metadata_tags      = "disabled"
  }

  private_dns_name_options {
    enable_resource_name_dns_a_record    = true
    enable_resource_name_dns_aaaa_record = false
    hostname_type                        = "ip-name"
  }
  root_block_device {
    delete_on_termination = true
    encrypted             = false
    iops                  = 3000
    kms_key_id            = ""
    tags                  = {}
    throughput            = 125
    volume_size           = 8
    volume_type           = "gp3"
  }

  lifecycle {
    prevent_destroy = false
  }
}