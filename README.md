# netbox-image

NetBox ([netbox-docker](https://github.com/netbox-community/netbox-docker)) with plugins baked in, published as `ghcr.io/arhue/netbox:<VERSION>`. It's deployed on docker-1 by `ansible/docker/docker-1/netbox` in `arhue/vultr-infra`.

| Plugin | Why |
|---|---|
| `netbox-proxbox` | Syncs the Proxmox cluster (nodes, VMs, LXCs, disks, IPs, backups) through the `proxbox-api` backend container |
| `netbox-pbs` | Reflects Proxmox Backup Server datastores, snapshots and jobs (through `proxbox-api`) |
| `netbox-bgp` | Records the iBGP sessions |
| `netbox-kea` | Shows live Kea leases and reservations from OPNsense |
| `netbox-plugin-prometheus-sd` | Prometheus `http_sd` targets from NetBox |

## Releasing

1. Change `plugin_requirements.txt` and/or the NetBox version.
2. Bump `VERSION`: `v<netbox version>-<n>`, where `n` restarts at 1 for each NetBox release.
3. Push to `main`. CI builds the image, starts it with Postgres and Valkey, checks that migrations apply and every plugin loads, and only then pushes the tag. Existing tags are never overwritten unless a manual run has `force` ticked.

**`netbox-proxbox` and `proxbox-api` must stay the same version.** Upgrade the plugin here and the backend image in the stack together. The nightly updater excludes both.
