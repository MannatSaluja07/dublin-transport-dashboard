# A fixed public IP for the NAT Gateway
resource "aws_eip" "nat" {
  domain = "vpc"
  tags   = { Name = "dtd-nat-eip" }
}

# The NAT Gateway lives in a PUBLIC subnet (it needs the internet itself)
resource "aws_nat_gateway" "main" {
  allocation_id = aws_eip.nat.id
  subnet_id     = aws_subnet.public[0].id
  tags          = { Name = "dtd-nat" }

  depends_on = [aws_internet_gateway.igw]
}

# App route table: "internet -> go OUT through the NAT"
resource "aws_route_table" "app" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.main.id
  }

  tags = { Name = "dtd-app-rt" }
}

# Attach it to BOTH app subnets (DB subnets still get NO internet at all)
resource "aws_route_table_association" "app" {
  count          = 2
  subnet_id      = aws_subnet.app[count.index].id
  route_table_id = aws_route_table.app.id
}
