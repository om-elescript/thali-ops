output "vpc_id" {
  value = aws_vpc.thali.id
}

output "az_used" {
  value = data.aws_availability_zones.up.names[0]
}