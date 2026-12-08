# ROADMAP.md — KOMERZA (Etapa 0)

> **Estado:** PROPUESTA. Aprobación requerida antes de construcción completa (Etapa 1+).
> **Regla:** no iniciar todas las etapas simultáneamente. No avanzar con errores críticos.

## Etapa 0 — Análisis y planificación (ACTUAL)
**Objetivo:** arquitectura, modelo de datos, agentes, riesgos, plan.
- [x] Crear orquestador y agentes especializados (base).
- [x] Crear documentación base (ARCHITECTURE/ROADMAP/DATABASE/SECURITY/API/DECISIONS/TESTING/DEPLOYMENT).
- [ ] Validar stack final con evidencia de costos/compatibilidad.
- [ ] Aprobar Etapa 0 con el propietario.
**Salida:** docs aprobadas + estructura de proyecto definida. **No código de producto.**

## Etapa 1 — Infraestructura y núcleo
- Proyecto base (monorepo), lint/test/build CI.
- Auth, tenants, usuarios, roles/permisos (RBAC), auditoría.
- Esquema DB base + RLS + migraciones.
- Configuración de tenant, sucursales, archivos.
**Pruebas:** crear 2 tenants, usuarios por rol, aislamiento, permisos, auditoría.

## Etapa 2 — POS y backoffice
- Catálogo, inventario, compras/proveedores, clientes/CxC, caja, ventas POS, multimoneda/tasas, reportes básicos.
**Pruebas:** operaciones completas de compra->inventario->venta->caja->reporte.

## Etapa 3 — Verticales y personalización
- Brand Studio, módulos por vertical (retail/ferretería/restaurante/barbería/belleza/resto), comprobantes/plantillas.
**Pruebas:** 2+ tenants con branding/vertical distinto sin fuga de datos.

## Etapa 4 — Offline, impresión e IA
- PWA + IndexedDB + cola sync + conflictos. Impresión ESC/POS 58/80mm. OCR/IA asistida con validación.
**Pruebas:** desconexión, reconexión, duplicados, recuperación, impresión.

## Etapa 5 — Ecosistema comercial
- Web comercial, planes, CRM, demo/prueba gratuita, onboarding.
**Pruebas:** registro autónomo y asistido.

## Etapa 6 — Pagos y suscripciones
- Pago Móvil/Transferencia/Binance (configurable), verificación manual, suscripciones, renovaciones, recordatorios, suspensión/reactivación.
**Pruebas:** ciclo completo (pago pendiente->verificación->activación->vencimiento->renovación/suspensión).

## Etapa 7 — Control Center
- Dashboard global, empresas, suscripciones, finanzas, soporte, seguridad/auditoría.

## Etapa 8 — Soporte y academia
- Tickets, centro de ayuda, academia, notificaciones/comunicaciones.

## Etapa 9 — Legal y preparación comercial
- Plantillas legales (revisión profesional), aceptación electrónica, privacidad, facturación fiscal configurable por país.

## Etapa 10 — Pruebas y lanzamiento
- Funcional, seguridad, multi-tenant, rendimiento, concurrencia, pagos, offline, impresión, onboarding, restauración.
- Simular los 15 escenarios del brief. No declarar producción sin superar pruebas críticas.

## Hitos transversales (todas las etapas)
- Documentación actualizada.
- Pruebas y evidencia.
- Revisión de seguridad multi-tenant.
- Sin cambios destructivos de DB sin autorización/plan de rollback.
