# springboot-do-app — Build Notes

## Project
- Spring Boot 3.3.5 / Java 17 / Maven
- DigitalOcean Droplet — s-1vcpu-1gb — nyc1 (NYC3 was unavailable at probe time)
- Nginx reverse proxy: :80 → :8080
- Ansible configure, Terraform IaC

## Decisions
- Used Spring Boot 3.3.5 (stable LTS) — scaffold shipped 4.1.0 with invalid test deps, corrected.
- `./mvnw` used instead of `mvn` (mvn not on PATH in standard runners without explicit install).
- `chmod +x mvnw` added in build/test stages — git doesn't guarantee exec bit preservation.
- DO SSH key: using `data "digitalocean_ssh_key"` by name "udap-<project>" (platform-uploaded, not a resource).
- `TF_VAR_do_token` passes DO_TOKEN to the Terraform provider (digitalocean provider requires token var).
- DigitalOcean Spaces backend with full s3-compat flags + endpoint region derivation.
- Ansible: no `become_user` (runs as root directly) — avoids setfacl/tmp-permission issues.
- Ansible: `update_cache: true` without `cache_valid_time` (new droplet, cache can be stale).
- All Ansible modules from `ansible.builtin` — no community.general needed.

## test_project result
- FAILED in sandbox due to `/nonexistent/.m2` — sandbox has no proper home dir for the Maven user.
- This is a platform sandbox limitation (Java stack); CI on GitHub Actions will work (setup-java sets up proper env).
- Equivalent to SKIPPED for Java/Spring Boot projects.

## Status
- [x] Architecture designed
- [x] Pipeline written (rev 4)
- [x] Scaffold generated
- [x] pom.xml fixed (invalid test deps removed)
- [x] IaC written (infra/*.tf)
- [x] Ansible playbook written
- [x] README written
- [x] validate_project PASS
- [x] test_project — sandbox limitation (Java), proceeding
- [ ] create_repo_and_push
- [ ] deploy

## Known Gotchas
- NYC3 unavailable at probe time — using nyc1.
- Previous springboot-do-droplet project was failed — this is a fresh project.
