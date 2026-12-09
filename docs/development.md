# Development environment | بيئة التطوير

Use Docker Desktop with WSL2 on Windows or Docker Engine on Linux. Allocate at least 8 GB RAM to the development environment if available.

1. Clone this repository.
2. Review https://github.com/frappe/frappe_docker and choose a compatible, reviewed commit and ERPNext/Frappe release pair.
3. Run `FRAPPE_DOCKER_REF=<full-reviewed-sha> bash scripts/bootstrap-dev.sh` in Linux/WSL. This checks prerequisites and checks out upstream; it does not start services.
4. Follow the development instructions in that pinned upstream checkout. Use a disposable site and non-production credentials. Bind services to localhost or restrict access with a firewall.
5. In the development bench, install ERPNext and run `bench new-app jelco_elevator`, then `bench --site <dev-site> install-app jelco_elevator`.
6. Verify login, Arabic locale, worker health and database backup/restore before adding real workflows.

Do not commit the runtime checkout, site files, credentials or database backups. No production deployment is authorized.

Status: instructions and bootstrap script only; runtime not yet verified.
