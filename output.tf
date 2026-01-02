output "vpc_id" {
  value = aws_vpc.vpc2.id
}
output "subnet_id" {
  value = aws_subnet.publicsubnets.id
}
output "routetable" {
  value = aws_route_table.myroute.id
}
output "natroutetable" {
  value = aws_route_table.myownroute.id
}
output "internetgateway_id" {
  value = aws_internet_gateway.myownigw.id
}
output "natgateway_id" {
  value = aws_nat_gateway.myownnat.id
}
output "securitygroup" {
  value = aws_security_group.group1.id
}