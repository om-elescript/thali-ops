# Thali VPC & Subnet Plan

## CIDR Reference
- `10.0.0.0/16` → 65,536 addresses (whole VPC)
- `10.0.1.0/24` → 256 addresses (one subnet)
- `10.0.1.0/28` → 16 addresses (tiny subnet)
- `10.0.1.5/32` → 1 address (single host)

## Private Ranges (RFC 1918)
`10.0.0.0/8` · `172.16.0.0/12` · `192.168.0.0/16`

## Thali VPC: `10.20.0.0/16`
- **Public (`10.20.1.0/24`):** Load balancer, NAT gateway
- **Private (`10.20.11.0/24`):** Orders API, Worker, Postgres, Redis