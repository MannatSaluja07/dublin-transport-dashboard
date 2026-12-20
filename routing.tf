# The Internet Gateway: the main gate to the internet
resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.main.id
  tags   = { Name = "dtd-igw" }
}

# Public route table: the signpost "internet -> this way, through the gate"
resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }

  tags = { Name = "dtd-public-rt" }
}

# Attach the signpost to BOTH public subnets
resource "aws_route_table_association" "public" {
  count          = 2
  subnet_id      = aws_subnet.public[count.index].id
  route_table_id = aws_route_table.public.id
}

# App and DB subnets get NO internet route (yet).
# They use the VPC's main route table, which only has the "local" route.
