# Windows Server 2019 Container

A disposable, automatically provisioned Windows Server 2019 environment running on Linux through Docker and QEMU/KVM.

Designed for development, Windows-specific integration testing, service installation and deployment validation without dedicated Windows hardware.

## Features

- Unattended Windows Server 2019 installation
- KVM hardware acceleration
- Automated post-installation provisioning
- Git and GitHub CLI
- Eclipse Temurin JDK 17
- Python 3.14
- Chocolatey package management
- OpenSSH Server with PowerShell as the default shell
- Browser-based console and RDP access
- Persistent, disposable virtual disk
- Environment-based configuration

## Prerequisites

- Linux host with hardware virtualization enabled
- Docker Engine and Docker Compose
- Access to `/dev/kvm` and `/dev/net/tun`
- Sufficient RAM and disk space

## Getting started

Clone the repository:

```bash
git clone https://github.com/fiscma/windows-server-2019-container.git
cd windows-server-2019-container
```

Create the local configuration:

```bash
cp .env.example .env
```

Adjust the environment variables, particularly the Windows username, password and resource allocation.

Start the container:

```bash
docker compose up -d
```

Monitor the installation:

```bash
docker compose logs -f
```

Windows installation and toolchain provisioning run automatically.

## Access

| Interface | Default port |
|---|---:|
| Web console | 8006 |
| Remote Desktop | 3389 |
| SSH | 2222 |

Access the web console at `http://HOST:8006`.

Once provisioning has completed, connect via SSH:

```bash
ssh -p 2222 USERNAME@HOST
```

## Configuration

All machine-specific settings are defined in `.env`.

| Variable | Default |
|---|---|
| `WINDOWS_VERSION` | `2019` |
| `WINDOWS_USERNAME` | Configurable |
| `WINDOWS_PASSWORD` | Configurable |
| `WINDOWS_LANGUAGE` | `en-US` |
| `WINDOWS_KEYBOARD` | `en-US` |
| `WINDOWS_RAM_SIZE` | `8G` |
| `WINDOWS_CPU_CORES` | `4` |
| `WINDOWS_DISK_SIZE` | `64G` |
| `WINDOWS_WEB_PORT` | `8006` |
| `WINDOWS_RDP_PORT` | `3389` |
| `WINDOWS_SSH_PORT` | `2222` |
| `WINDOWS_STORAGE` | `./storage` |
| `WINDOWS_OEM` | `./oem` |

## Provisioning

The `oem/` directory contains the automated post-installation scripts.

- `install.bat` — provisioning entry point
- `provision.ps1` — toolchain installation and system configuration

Modify `provision.ps1` to customize the installed software.

Provisioning is performed during initial Windows installation. Changes to provisioning scripts do not automatically affect existing installations.

## Lifecycle

Start:

```bash
docker compose up -d
```

Stop:

```bash
docker compose stop
```

Remove the container while preserving Windows:

```bash
docker compose down
```

Recreate Windows from scratch using the default storage path:

```bash
docker compose down
rm -rf ./storage
docker compose up -d
```

**Warning:** Removing the storage directory permanently deletes the Windows installation and all data stored within it.

## Architecture

This project uses [dockur/windows](https://github.com/dockur/windows) to run Windows Server 2019 as a QEMU/KVM virtual machine managed through Docker Compose.

It is not a native Windows container. Docker manages the lifecycle, networking and storage of the underlying virtual machine.

## Security

- Never commit `.env` or virtual disk files.
- Keep exposed services restricted to trusted networks.
- Change the default Windows credentials before installation.
- Do not store irreplaceable data inside the virtual machine.

## Licensing

This project does not distribute Windows installation media or licenses. Users are responsible for complying with Microsoft's licensing requirements.

## Acknowledgements

Powered by [dockur/windows](https://github.com/dockur/windows).
