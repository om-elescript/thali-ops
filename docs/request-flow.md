# How a Request Travels (7 Hops)
1. Phone → 2. DNS → 3. Internet → 4. Firewall (443) → 5. Nginx (TLS) → 6. Orders API → 7. Postgres

## Layer → Debugging Tool
- **Application (HTTP/DNS/TLS):** `curl`, `dig`, `openssl`
- **Transport (TCP/UDP/Ports):** `ss`, `nc`
- **Internet (IP/Routing):** `ping`, `traceroute`, `ip route`
- **Link (Ethernet/Wi-Fi):** `ip link`