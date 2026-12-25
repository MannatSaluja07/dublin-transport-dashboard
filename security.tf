resource "aws_security_group" "alb" {
  name        = "dtd-alb-sg"
  description = "Load balancer - HTTP from the internet"
  vpc_id      = aws_vpc.main.id
  tags        = { Name = "dtd-alb-sg" }
}

resource "aws_vpc_security_group_ingress_rule" "alb_http_in" {
  security_group_id = aws_security_group.alb.id
  description       = "HTTP from anywhere"
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "tcp"
  from_port         = 80
  to_port           = 80
}

resource "aws_vpc_security_group_egress_rule" "alb_all_out" {
  security_group_id = aws_security_group.alb.id
  description       = "Allow all outbound"
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}

resource "aws_security_group" "app" {
  name        = "dtd-app-sg"
  description = "Dashboard app - only from the load balancer"
  vpc_id      = aws_vpc.main.id
  tags        = { Name = "dtd-app-sg" }
}

resource "aws_vpc_security_group_ingress_rule" "app_from_alb" {
  security_group_id            = aws_security_group.app.id
  description                  = "App port, only from the ALB security group"
  referenced_security_group_id = aws_security_group.alb.id
  ip_protocol                  = "tcp"
  from_port                    = 8000
  to_port                      = 8000
}

resource "aws_vpc_security_group_egress_rule" "app_all_out" {
  security_group_id = aws_security_group.app.id
  description       = "Outbound for NTA API calls, updates and the database"
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}
