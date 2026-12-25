resource "aws_security_group" "db" {
  name        = "dtd-db-sg"
  description = "PostgreSQL - only from the app servers"
  vpc_id      = aws_vpc.main.id
  tags        = { Name = "dtd-db-sg" }
}

resource "aws_vpc_security_group_ingress_rule" "db_from_app" {
  security_group_id            = aws_security_group.db.id
  description                  = "PostgreSQL, only from the app security group"
  referenced_security_group_id = aws_security_group.app.id
  ip_protocol                  = "tcp"
  from_port                    = 5432
  to_port                      = 5432
}
