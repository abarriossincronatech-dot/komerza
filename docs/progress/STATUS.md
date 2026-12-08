# Estado del proyecto KOMERZA

## Resumen actual
- **Fecha:** 2026-12-07
- **Fase:** Etapa 1 (base técnica) — avance local parcial.
- **Estado general:** monorepo y base de dominio/DB/RLS creados localmente; validaciones locales pasan.

## Verificado localmente
- `pnpm typecheck`: PASS (6/6 proyectos).
- `pnpm test:unit`: PASS (9 tests: 7 domain + 2 auth).
- `pnpm lint`: PASS (Next lint limpio; lint de paquetes pendiente de endurecer).
- `pnpm build`: PASS (Next.js build).

## Implementado (local)
- Monorepo (`apps/app`, `packages/domain`, `packages/config`, `packages/db`, `packages/auth`, `packages/ui`).
- Esquema Drizzle + migración SQL borrador (`0001_init_core.sql`).
- RLS base endurecida en borrador (`0002_rls_core.sql`) — no aplicada.
- CI GitHub Actions (sin deploy).
- Reglas: sin float para dinero, VES por defecto, tasas numéricas históricas.

## Pendiente / bloqueado (requiere acceso externo autorizado)
- Conectar entorno Supabase DEV (no productivo) para auth/RLS/CRUD reales.
- Ejecutar migraciones en entorno DEV (con autorización).
- Pruebas de integración RLS cross-tenant en DB real.
- E2E con app+backend reales.
- Auditoría GitHub/Supabase/Vercel por sesión Chrome (CDP no disponible).

## Sin acciones productivas
- No migraciones remotas, no deploy, no git push, no cambios de credenciales/producción.
