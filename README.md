# silulab

My homelab, managed as code.

With this repo I want to learn and maintain services using Infrastructure as Code (IaC).
It is not meant to be as efficient as possible. It is my playground for getting to know
new technologies, getting used to maintaining a system, and steadily expanding and
replacing its services on the same platform.

## Hardware

The whole homelab runs on a single Lenovo ThinkPad L380:

- CPU: Intel Core i7-8550U (4 cores / 8 threads)
- RAM: 16 GB
- Storage: 512 GB
- Hypervisor: Proxmox VE

## Stack

| Layer              | Tool                             | Status  |
|--------------------|----------------------------------|---------|
| Hypervisor         | Proxmox VE                       | running |
| VM provisioning    | OpenTofu                         | planned |
| Configuration      | Ansible                          | planned |
| Kubernetes         | k3s (1 control plane, 2 workers) | planned |
| GitOps             | Argo CD                          | planned |
| Dependency updates | Renovate                         | planned |

## Services

Nothing is deployed yet. Services will be added here as they go live.
