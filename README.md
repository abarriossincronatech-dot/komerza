# KOMERZA (Monorepo) — Etapa 1 en progreso

KOMERZA Business (`Tu negocio, bajo control.`) — base SaaS multi-tenant.

## Estado
- **Etapa 0:** planificación/documentación base creada.
- **Etapa 1:** scaffold técnico local creado (monorepo, Next.js, paquetes, SQL base, RLS borrador, CI, pruebas iniciales).
- **No hay conexión a producción.** No se ejecutaron migraciones remotas.

## Estructura
- `apps/app` — app principal (Next.js + TS).
- `packages/domain` — reglas de dominio (dinero decimal, tipos).
- `packages/db` — esquema Drizzle + migraciones SQL + políticas RLS (borrador).
- `packages/auth` — RBAC base.
- `packages/config` — env/constantes.
- `packages/ui` — UI compartida (placeholder).
- `docs/` — arquitectura, decisiones, progreso, auditoría, roadmap.

## Requisitos
- Node.js 22+
- pnpm 9 (`npx pnpm@9.15.4 ...`)

## Comandos
```bash
npx pnpm@9.15.4 install
npx pnpm@9.15.4 typecheck
npx pnpm@9.15.4 lint
npx pnpm@9.15.4 test:unit
npx pnpm@9.15.4 build
```

## Seguridad (reglas)
- Sin `float` para dinero (usar decimal/numeric).
- `tenant_id` obligatorio en datos de negocio.
- RLS + autorización en backend.
- Sin secretos en repo (`.env.example`).
- Sin migraciones/despliegues productivos sin autorización.

## Bloqueos externos (pendientes)
- Credenciales/entorno Supabase **dev** para probar auth/RLS/CRUD real.
- Acceso/auditoría de GitHub/Supabase/Vercel (sesiones Chrome no accesibles por CDP en este entorno).
