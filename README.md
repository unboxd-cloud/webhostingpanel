# OpenPanel Deployment for Coolify

[OpenPanel](https://github.com/stefanpejcic/OpenPanel) is a highly customizable web hosting control panel built around containers.

## Deployment Options

### Option 1: Custom Script (Recommended for Coolify)

1. Create a new **Custom Script** resource in Coolify
2. Use `install.sh` as the start command
3. Configure environment variables:
   - `PANEL_VERSION` - OpenPanel version (default: 1.7.57)
   - `ADMIN_USERNAME` - Admin username (default: admin)
   - `ADMIN_PASSWORD` - Admin password
   - `ADMIN_EMAIL` - Admin email

### Option 2: Docker Build

```bash
# Build the image
docker build -t openpanel .

# Run the container
docker run -d --privileged \
  -p 2087:2087 \
  -p 2083:2083 \
  -p 80:80 \
  -p 443:443 \
  openpanel
```

### Option 3: Docker Compose

```bash
docker-compose up -d
```

## Ports

| Port | Service |
|------|---------|
| 2087 | OpenAdmin (Admin Panel) |
| 2083 | OpenPanel (User Panel) |
| 80 | HTTP |
| 443 | HTTPS |
| 21 | FTP |
| 25 | SMTP |
| 3306 | MySQL |
| 5432 | PostgreSQL |

## Default Credentials

- Username: `admin`
- Password: Set via `ADMIN_PASSWORD` env var or auto-generated

## Environment Variables

| Variable | Description | Default |
|----------|-------------|---------|
| PANEL_VERSION | OpenPanel version | 1.7.57 |
| ADMIN_USERNAME | Admin username | admin |
| ADMIN_PASSWORD | Admin password | auto-generated |
| ADMIN_EMAIL | Admin email | - |
| PANEL_DOMAIN | Domain for panel | - |

## Notes

- OpenPanel requires `--privileged` mode to manage Docker containers
- The container must be able to manage host-level networking
- Recommended: Deploy on a dedicated VM, not inside Coolify's typical sandboxed environment

## Links

- [OpenPanel Official Website](https://openpanel.com)
- [OpenPanel Documentation](https://docs.openpanel.com)
- [GitHub Repository](https://github.com/stefanpejcic/OpenPanel)