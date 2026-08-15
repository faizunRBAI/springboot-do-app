# springboot-do-app

A production-ready **Spring Boot** application deployed on a **DigitalOcean Droplet** (Ubuntu 22.04, nyc1) with Nginx as a reverse proxy and a fully automated CI/CD pipeline via GitHub Actions.

## Stack

| Layer | Technology |
|---|---|
| Language | Java 17 (Temurin) |
| Framework | Spring Boot 3 / Maven |
| Cloud | DigitalOcean (nyc1) |
| Compute | Droplet — s-1vcpu-1gb |
| Reverse Proxy | Nginx |
| IaC | Terraform |
| Config Mgmt | Ansible |
| CI/CD | GitHub Actions (UDAP pipeline) |

## Local Development

**Prerequisites:** Java 17+, Maven 3.9+

```bash
# Clone the repo
git clone https://github.com/<your-org>/springboot-do-app.git
cd springboot-do-app

# Run locally
./mvnw spring-boot:run

# App is available at http://localhost:8080
```

## Running Tests

```bash
./mvnw test
```

## Building the JAR

```bash
./mvnw package -DskipTests
# Output: target/springboot-do-app-*.jar
```

## Deployment

Deployment is fully automated via the GitHub Actions pipeline on every push to `main`:

1. **build** — Compile and package the JAR
2. **test** — Run unit tests
3. **provision** — Terraform creates/updates the Droplet + Firewall on DigitalOcean
4. **configure** — Ansible installs Java 17 & Nginx, deploys the JAR, and starts the `springboot` systemd service
5. **verify** — Health-check polls `http://<droplet-ip>` until the app responds

The app is reachable at `http://<DROPLET_IP>` after a successful deploy.

## Architecture

```
Internet → Nginx (:80) → Spring Boot (:8080)
```

- Nginx proxies all traffic from port 80 to the Spring Boot process on port 8080.
- Spring Boot runs as a non-root `springboot` system user under systemd.
- Firewall allows inbound TCP 22 (SSH) and 80 (HTTP) only.

## Infrastructure

All cloud resources are managed in `infra/` via Terraform:
- `digitalocean_droplet` — Ubuntu 22.04, s-1vcpu-1gb
- `digitalocean_firewall` — ports 22 and 80 inbound

## Optional Enhancements (Tier 2+)

- HTTPS with Let's Encrypt (certbot)
- Managed PostgreSQL database
- DigitalOcean Reserved IP
- Monitoring with Prometheus + Grafana
- Autoscaling / Load Balancer
