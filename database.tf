# Look up the NTA key secret we created by hand (Terraform never sees the value)
data "aws_secretsmanager_secret" "nta" {
  name = "dtd/nta-api-key"
}

# Which subnets the database may live in: our 2 private DB subnets
resource "aws_db_subnet_group" "main" {
  name       = "dtd-db-subnets"
  subnet_ids = aws_subnet.db[*].id
  tags       = { Name = "dtd-db-subnets" }
}

# The PostgreSQL database
resource "aws_db_instance" "main" {
  identifier        = "dtd-postgres"
  engine            = "postgres"
  instance_class    = "db.t4g.micro"
  allocated_storage = 20
  storage_type      = "gp3"
  storage_encrypted = true

  db_name                     = "transport"
  username                    = "dtdadmin"
  manage_master_user_password = true

  db_subnet_group_name   = aws_db_subnet_group.main.name
  vpc_security_group_ids = [aws_security_group.db.id]
  publicly_accessible    = false

  multi_az                = false
  backup_retention_period = 1
  skip_final_snapshot     = true
  deletion_protection     = false
  apply_immediately       = true

  tags = { Name = "dtd-postgres" }
}
