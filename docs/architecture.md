# JELCO ERP architecture

## Custom domain model (planned)
- Elevator: company, customer, site, serial, capacity, speed, stops, drive, controller, warranty.
- Installation: link to ERPNext Project, milestones, inspection and handover.
- Maintenance: link to Maintenance Schedule and Maintenance Visit; technician, checklist, findings and parts.
- Breakdown: link to Issue; priority, assignment, timestamps and resolution.
- Finance: use Sales Invoice, Payment Entry, Purchase Invoice and GL Entry through standard ERPNext workflows. Never create parallel ledgers.

## Localization
Arabic/English labels and print formats, RTL testing, SAR, Asia/Riyadh. ZATCA phase 2 requires validated integration and onboarding.

## Access
Company-scoped permissions, technician limited access, customer portal isolated by customer, audit logs, no public access to financial documents.

## Integration
Official WhatsApp Cloud API; verified webhook signatures, consent, approved templates, idempotency and retry queue. No secrets in git.

## Release gates
Disposable development site, synthetic data, migration tests, accounting reconciliation, access tests, backup restore and explicit production approval.
