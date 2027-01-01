output "network_id" {
  value = aws_vpc.blog.id
}

output "public_subnet_ids" {
  value = [for name, subnet in var.subnets : aws_subnet.blog[name].id if subnet.public]

  # Nothing can be reached in them until they have their way to the internet
  depends_on = [aws_route_table_association.public]
}

output "private_subnet_ids" {
  value = [for name, subnet in var.subnets : aws_subnet.blog[name].id if !subnet.public]
}

output "security_group_ids" {
  value = {
    web = aws_security_group.web.id
    api = aws_security_group.api.id
    db  = aws_security_group.db.id
  }
}
