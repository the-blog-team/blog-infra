resource "aws_vpc" "blog" {
  cidr_block = var.cidr

  tags = { Name = "${var.name}-vpc" }
}

resource "aws_subnet" "blog" {
  for_each = var.subnets

  vpc_id            = aws_vpc.blog.id
  cidr_block        = each.value.cidr
  availability_zone = each.value.zone

  tags = { Name = "${var.name}-${each.key}" }
}

resource "aws_internet_gateway" "blog" {
  vpc_id = aws_vpc.blog.id

  tags = { Name = "${var.name}-igw" }
}

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.blog.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.blog.id
  }

  tags = { Name = "${var.name}-public" }
}

resource "aws_route_table_association" "public" {
  for_each = { for name, subnet in var.subnets : name => subnet if subnet.public }

  subnet_id      = aws_subnet.blog[each.key].id
  route_table_id = aws_route_table.public.id
}
