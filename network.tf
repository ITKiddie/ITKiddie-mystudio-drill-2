resource "aws_internet_gateway" "main" {
  vpc_id = "vpc-0331e1031a5fdba11"
}

resource "aws_route" "internet" {
  route_table_id         = "rtb-001228683207a9def" # el que te dé el comando
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.main.id
}