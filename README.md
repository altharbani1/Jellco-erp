# JELCO ERP | جيلكو للمصاعد

Independent ERPNext/Frappe extension project. Development only; no production deployment or customer data.

## Architecture
ERPNext handles accounting, sales, inventory and purchasing. A separate `jelco_elevator` Frappe app will handle elevator assets, installation, maintenance and service requests. No upstream core modifications.

## Development setup
Use Linux or WSL2 with Docker and the official [frappe_docker](https://github.com/frappe/frappe_docker) repository. Follow its current development instructions and select matching supported Frappe and ERPNext releases. Create a disposable site and install ERPNext before creating the custom app using `bench new-app jelco_elevator`.

## Acceptance gates
- Confirm compatible release versions and reproducible installation.
- Test Arabic and English, RTL, role permissions and company isolation.
- Test backups and restoration before production.
- Validate Saudi accounting and ZATCA integration independently.
- Use official WhatsApp Cloud API with customer consent and approved templates.

## Security
Never commit credentials, real invoices, customer records or database backups. This repository may be public. No production deployment without explicit approval.

## Status
Initial architecture only; runtime and custom modules not yet installed or tested.
