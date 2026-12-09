# Elevator master specification | سجل المصعد

Proposed Frappe DocType: JELCO Elevator. Naming series: JEL-EL-.#####. Required: company (Link Company), customer (Link Customer), site name, serial number, capacity kg (positive integer), rated speed m/s (positive float), stops (positive integer). Optional: project (Link Project), manufacturer, model, drive type, controller, commissioning date, warranty end date. Status: Planned, Installing, Commissioned, Out of Service, Retired.

Validation: project and customer must match company context where applicable; warranty end must not precede commissioning; serial uniqueness scoped to company; permissions must enforce company and assigned technician restrictions server-side. No customer portal exposure until authorization tests pass.

Arabic labels: المصعد، الشركة، العميل، الموقع، الرقم التسلسلي، الحمولة، السرعة، عدد الوقفات، المشروع، الشركة المصنعة، الكنترول، تاريخ التشغيل، نهاية الضمان، الحالة.

Acceptance tests: reject invalid numeric values, duplicate serial within company, unauthorized cross-company reads and writes; allow legitimate service staff access; verify Arabic RTL and print output. This is a specification, not an installed DocType.
