# Estado del proyecto KOMERZA

## Resumen actual
- **Fecha:** 2026-12-10
- **Fase:** Etapa 1 (base técnica) — verificación local completada + preparación externa mínima.
- **Estado general:** monorepo totalmente validado; lint/typecheck/tests/build todos verdes.

## Externo (sesión Chrome, solo lectura/acciones mínimas solicitadas)
- **GitHub:** repo privado creado `abarriossincronatech-dot/komerza`. Push `main` completado.
- **Supabase:** proyecto `komerza-dev` creado en org `ThanPos` (eu-central-1, Nano). Sin migraciones aplicadas. Sin secretos leídos/guardados.
- **Vercel:** proyecto `komerza` no creado. Bloqueo: GitHub App de Vercel requiere verificación sudo por email en GitHub (no completado por seguridad). El repo `komerza` no aparece en Vercel sin ese paso.

## Verificado localmente (TODOS VERDES)
- `pnpm typecheck`: PASS (7/7 proyectos: db, domain, config, ui, auth, app).
- `pnpm test:unit`: PASS (**9 tests**: 7 domain + 2 auth).
- `pnpm lint`: PASS (Next lint: "No ESLint warnings or errors"; todos los paquetes esliner sin errores).
- `pnpm build`: PASS (Next.js build exitoso; 4 rutas generadas: /, /_not-found, /app, /login, /setup).

## Implementado (local, Etapa 1 completada)
- Monorepo (`apps/app`, `packages/domain`, `packages/config`, `packages/db`, `packages/auth`, `packages/ui`).
- Esquema Drizzle (`packages/db/src/schema.ts`) + migración SQL borrador (`0001_init_core.sql`).
- RLS base endurecida (`packages/db/policies/0002_rls_core.sql`) — diseño listo, no aplicada.
- CI GitHub Actions (`.github/workflows/ci.yml`, validado localmente).
- Reglas financieras: sin float para dinero, VES por defecto, tasas `numeric(18,8)` históricas.
- Base auth/contexto local en `apps/app` (setup requerido si faltan env vars; sin secretos, sin llamadas remotas):
  - Rutas `/`, `/setup`, `/login`, `/app` (protegida por guard server-side stub).
  - `src/lib/env.ts`, `src/lib/supabase/{browser,server}.ts`, `src/lib/auth/{context,server}.ts`.
  - `.env.example` actual con vars Supabase públicas (sin secretos).
- ESLint real en todos los `packages/*` y `apps/app` (validado con `pnpm lint`).

## Pendiente (acción mínima tuya / decisión)
- **Vercel:** usuario debe aprobar acceso del repo `komerza` a la GitHub App de Vercel (GitHub Settings > Applications > Vercel > Configure) y luego importar proyecto (Root Directory `apps/app`). Sin esto, Vercel no puede crear el proyecto.
- Conectar entorno Supabase DEV al app (env vars en local/Vercel) una vez tenga credenciales/autorización.
- Ejecutar migraciones SQL en Supabase DEV (`0001_init_core.sql`, luego `0002_rls_core.sql`) con autorización.
- Continuar E1-04..E1-08 con sesiones reales: auth, RBAC backend conectado, CRUD real, auditoría persistida, pruebas integración/E2E cross-tenant.

## Sin acciones productivas
- No migraciones remotas, no deploy, no cambios de credenciales/producción, no modificaciones a proyectos ThanPos.
- No se ejecutaron `git push` a producción ni se expusieron secretos.
- Estado local: totalmente autónomo y validado.

