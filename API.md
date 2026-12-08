# API.md — KOMERZA (Contrato inicial propuesto / Etapa 0)

> **Estado:** PROPUESTA. Se definirá en detalle en Etapa 1.

## Convenciones
- Base: `/api/v1` (app) y `/api/admin/v1` (Control Center).
- Auth: sesión/JWT validada en servidor; tenant derivado de sesión.
- Respuestas JSON; errores con código, mensaje seguro y `request_id`.
- Idempotencia: header `Idempotency-Key` en operaciones de creación sensibles (ventas, pagos, sync).
- Paginación: cursor/limit.
- Multi-tenant: nunca aceptar `tenant_id` del cliente para recursos tenant (excepto superadmin en rutas admin auditadas).

## Dominios (borrador)
- Auth: login/logout/refresh/password reset/me.
- Tenants/branches/settings/branding.
- Users/roles/permissions.
- Products/categories/prices/stock/movements.
- Sales/returns/payments/cash sessions.
- Customers/receivables.
- Suppliers/purchases/payables.
- Exchange rates.
- Reports/exports.
- Subscriptions/payments (KOMERZA billing).
- Support tickets / notifications.
- Sync offline: `POST /sync/batch` (idempotente, con conflictos).

## Criterios
- Validación server-side (schema).
- RBAC por endpoint.
- Auditoría en mutaciones sensibles.
- No exponer datos de otros tenants.
