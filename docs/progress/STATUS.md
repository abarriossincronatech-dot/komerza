# Estado del proyecto KOMERZA

## Resumen actual
- **Fecha:** 2026-12-10
- **Fase:** Etapa 1 (base técnica) — preparación externa parcial + base local validada.
- **Estado general:** repo GitHub creado y sincronizado; proyecto Supabase DEV creado; proyecto Vercel pendiente por permiso de GitHub App.

## Externo (verificado por sesión Chrome, solo lectura/acciones mínimas solicitadas)
- **GitHub:** repo privado creado `abarriossincronatech-dot/komerza` (https://github.com/abarriossincronatech-dot/komerza). Push `main` completado.
- **Supabase:** proyecto `komerza-dev` creado en org `ThanPos` (eu-central-1, Nano). Sin migraciones aplicadas. No se leyeron/guardaron secretos.
- **Vercel:** NO creado. Bloqueo: al importar `komerza` aparece "To link a GitHub repository, you need to install the GitHub integration first" y ajustar permisos de Vercel GitHub App requiere verificación sudo por email en GitHub (no ejecutada por seguridad).

## Verificado localmente
- `pnpm typecheck`: PASS (6/6 proyectos).
- `pnpm test:unit`: PASS (9 tests: 7 domain + 2 auth).
- `pnpm lint`: PASS (Next lint limpio; lint de paquetes pendiente de endurecer).
- `pnpm build`: PASS (Next.js build).

## Implementado (local)
- Monorepo (`apps/app`, `packages/domain`, `packages/config`, `packages/db`, `packages/auth`, `packages/ui`).
- Esquema Drizzle + migración SQL borrador (`packages/db/migrations/0001_init_core.sql`).
- RLS base endurecida en borrador (`packages/db/policies/0002_rls_core.sql`) — no aplicada.
- CI GitHub Actions (sin deploy). `vercel.json` para monorepo.
- Reglas: sin float para dinero, VES por defecto, tasas numéricas históricas.

## Pendiente / bloqueado
- **Vercel:** usuario debe conceder acceso del repo `komerza` a la GitHub App de Vercel (GitHub Settings > Applications > Vercel > Configure) y luego importar proyecto (Root Directory `apps/app`).
- Conectar entorno Supabase DEV al app (env vars en local/Vercel) sin exponer secretos.
- Ejecutar migraciones SQL en Supabase DEV (`0001_init_core.sql`, luego `0002_rls_core.sql`) con autorización.
- E1-04..E1-08: auth real, RBAC backend conectado, CRUD real, auditoría persistida, pruebas integración/E2E cross-tenant.
- Pruebas de integración RLS cross-tenant en DB real.

## Sin acciones productivas
- No migraciones remotas, no deploy, no cambios de credenciales/producción, no modificaciones a proyectos ThanPos.
