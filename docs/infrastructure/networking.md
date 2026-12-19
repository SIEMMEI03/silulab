# Networking

## Subnet

### IP-Ranges

| IP-range                      | Type   | Description     |
|-------------------------------|--------|-----------------|
| 192.168.0.1 - 192.168.0.9     | Static | Unused          |
| 192.168.0.10 - 192.168.0.199  | DHCP   | DHCP-Devices    |
| 192.168.0.200 - 192.168.0.209 | Static | HW Server       |
| 192.168.0.210 - 192.168.0.214 | Static | Control Planes  |
| 192.168.0.215 - 192.168.0.229 | Static | Worker Nodes    |
| 192.168.0.230 - 192.168.0.239 | Static | Unused          |
| 192.168.0.240 - 192.168.0.254 | Static | Network Devices |

### Static IPs

| IP-Address    | Hostname                                    | Device |
|---------------|---------------------------------------------|--------|
| 192.168.0.200 | [PVE01](/infrastructure/inventory/#PVE01)   | pve01  |
| 192.168.0.210 | [Control Plane TBD]                         | pve01  |
| 192.168.0.215 | [Worker Node 1 TBD]                         | pve01  |
| 192.168.0.216 | [Worker Node 2 TBD]                         | pve01  |
| 192.168.0.254 | [winbox](/infrastructure/inventory/#winbox) | winbox |
