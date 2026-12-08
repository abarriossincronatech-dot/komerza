# DEPLOYMENT.md — KOMERZA (Despliegue / Etapa 0)

> **Estado:** PROPUESTA. No ejecutar despliegues sin autorización.

## Objetivo inicial
- Bajo costo operativo, seguro, escalable.
- Separar entornos: dev / staging / prod.

## Propuesta
- Frontend/apps: Vercel (o equivalente) por app.
- DB/Auth/Storage: Supabase/PostgreSQL gestionado.
- CI: GitHub Actions (lint, typecheck, test, build).
- Secrets: gestor de entorno del proveedor (nunca en repo).

## Requisitos antes de producción
- Migraciones controladas + rollback.
- Backups y restauración probada.
- Monitoreo/alertas.
- Dominios/TLS.
- RLS y pruebas multi-tenant aprobadas.
- Revisión legal/fiscal profesional.

## Rollback
- Versionado por release.
- Migraciones reversibles o plan compensatorio.
- No desplegar cambios destructivos sin ventana y respaldo.
