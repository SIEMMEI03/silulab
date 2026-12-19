# Inventory

## Winbox

| Property | Value                                        |
|----------|----------------------------------------------|
| Hostname | `winbox`                                     |
| Role     | Router / DNS-Server / Gateway                |
| Hardware | Kodiak - Internet-Box 3                      |
| Network  | IP `192.168.0.254/24` (static)               |
| Web UI   | [http://192.168.0.254](http://192.168.0.254) |

## PVE01

| Property | Value                                                                                           |
|----------|-------------------------------------------------------------------------------------------------|
| Hostname | `pve01`                                                                                         |
| Role     | Hypervisor / base OS, runs VMs only, no services directly                                       |
| Hardware | Lenovo ThinkPad L380 (laptop)                                                                   |
| CPU      | Intel Core i7-8550U, 4 cores / 8 threads, up to 4.0 GHz                                         |
| RAM      | 16 GB (15 GiB usable) + 8 GB swap                                                               |
| Storage  | 1× 512 GB NVMe (`nvme0n1`), LVM: 96 GB root, 8 GB swap, ~349 GB `pve-data` (LVM-thin, VM disks) |
| Network  | Ethernet (`nic0`) bridged to `vmbr0`, IP `192.168.0.200/24` (static); Wi-Fi (`wlp2s0`) unused   |
| OS       | Proxmox VE 9.2.2 on Debian 13 (trixie)                                                          |
| Kernel   | `7.0.2-6-pve`                                                                                   |
| Firmware | Lenovo BIOS R0RET56W (1.39, 2025-02-13), VT-x enabled                                           |
| Web UI   | [https://192.168.0.200:8006](https://192.168.0.200:8006)                                        |
| SSH      | `ssh root@192.168.0.200` (key-based)                                                            |

### VM's

| vm_id | hostname       | ip               | RAM  | CPU | Disk  | Access                    |
|-------|----------------|------------------|------|-----|-------|---------------------------|
| 210   | k3s-control-01 | 192.168.0.210/24 | 3 GB | 2   | 30 GB | `ssh silas@192.168.0.210` |
| 215   | k3s-worker-01  | 192.168.0.215/24 | 5 GB | 2   | 60 GB | `ssh silas@192.168.0.215` |
| 216   | k3s-worker-02  | 192.168.0.216/24 | 5 GB | 2   | 60 GB | `ssh silas@192.168.0.216` |
