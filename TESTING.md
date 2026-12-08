# TESTING.md — KOMERZA (Estrategia de pruebas / Etapa 0)

> **Estado:** PROPUESTA.

## Niveles
- **Unitarias (Vitest):** reglas de dominio (dinero, impuestos, tasas, stock, permisos).
- **Integración:** API + DB + RLS (aislamiento tenant, idempotencia).
- **E2E (Playwright):** flujos críticos (login, venta, caja, cobro, onboarding).
- **Manuales guiadas:** impresión ESC/POS, offline real, dispositivos.

## Casos críticos mínimos
- Aislamiento multi-tenant (no acceso cruzado).
- Cálculos decimales/IVA/tasas históricas.
- Venta completa + caja + inventario.
- Pagos mixtos y cambio.
- Sync offline sin duplicados.
- Verificación de pago de suscripción (no activar sin confirmación).
- Renovación/suspensión/reactivación.
- RBAC y auditoría.

## Regla
- No declarar etapa terminada sin pruebas.
- No inventar resultados; registrar evidencia en docs/progress o docs/technical-audit.
