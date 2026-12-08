# ARCHITECTURE.md — KOMERZA (Etapa 0 / Propuesta)

> **Estado:** PROPUESTA (Etapa 0). No implementada. Pendiente de validación del propietario.
> **Fuente:** Prompt maestro KOMERZA Business (brief proporcionado por el propietario).
> **Regla:** no asumir componentes implementados; este documento define la arquitectura objetivo.

## 1. Visión
KOMERZA es una plataforma SaaS multisectorial (no solo POS) para administrar operaciones comerciales desde un ecosistema único.
- **Marca/Producto:** KOMERZA / KOMERZA Business
- **Eslogan:** Tu negocio, bajo control.
- **Mercado inicial:** Venezuela. **Expansión:** Latinoamérica e internacional.
- **Modalidad:** SaaS multi-tenant.

## 2. Componentes del ecosistema (objetivo)
| Componente | Dominio propuesto | Propósito |
|---|---|---|
| Página comercial | komerza.com | Captación, planes, demo, prueba, contacto, acceso |
| App empresarial | app.komerza.com | Operación del negocio (POS/backoffice) por tenant |
| Control Center | (privado, subdominio/ruta protegida) | Administración global SaaS (propietario KOMERZA) |
| Academia | academia.komerza.com | Tutoriales, cursos, manuales |
| Centro de ayuda | ayuda.komerza.com | Docs, FAQ, soporte |

> Dominios: propuesta arquitectónica. No asumir registrados.

## 3. Principios arquitectónicos
- **Multi-tenant estricto:** aislamiento por tenant en backend, DB, consultas, archivos y jobs. La UI no es la barrera de seguridad.
- **Núcleo común + módulos configurables:** verticales por configuración, no apps separadas.
- **Offline-first controlado:** operaciones permitidas offline con cola/idempotencia/sync/conflictos; sin doble contabilización.
- **Finanzas confiables:** precisión decimal, tasas históricas inmutables por operación, auditoría.
- **Seguridad por defecto:** RBAC, validación server-side, secretos fuera del repo, trazabilidad.
- **Evolución por etapas:** cada etapa con pruebas, docs y aprobación.

## 4. Arquitectura objetivo (propuesta)
### 4.1. Estilo
- Monorepo (justificado por apps/packages compartidos) con paquetes de dominio.
- Frontend: Next.js (App Router) + React + TypeScript + Tailwind + shadcn/ui.
- Backend: lógica de servidor en Next.js (Route Handlers/Server Actions) + servicios de dominio; extracción a servicio Node separado solo si se justifica.
- DB: PostgreSQL (Supabase como opción de referencia) + ORM (Prisma/Drizzle a decidir en Etapa 1 por compatibilidad con Supabase/RLS/migraciones).
- Auth: proveedor con soporte de sesiones seguras/RBAC (evaluar Supabase Auth vs. Auth.js según modelo multi-tenant).
- Almacenamiento: buckets aislados por tenant (documentos/comprobantes/logos).
- Jobs/colas: colas persistentes para notificaciones, sync, reportes, conciliaciones.
- PWA: service worker + IndexedDB para cola offline.

### 4.2. Estructura propuesta (monorepo)
- `apps/web` — komerza.com (marketing)
- `apps/app` — app.komerza.com (tenant app)
- `apps/admin` — Control Center (privado)
- `apps/academy` — academia.komerza.com (puede iniciar como sección)
- `apps/help` — ayuda.komerza.com (puede iniciar como sección)
- `packages/ui` — componentes compartidos
- `packages/domain` — tipos/reglas de negocio puras
- `packages/db` — esquema, migraciones, cliente
- `packages/auth` — RBAC/permisos
- `packages/config` — configuración/feature flags por plan
- `packages/billing` — suscripciones/pagos
- `packages/printing` — plantillas ESC/POS
- `packages/offline` — cola/sync/idempotencia
- `packages/audit` — auditoría
- `docs/` — arquitectura, decisiones, auditorías, roadmap

> Nota: no crear apps innecesarias en Etapa 1; iniciar con `app` + `packages` y separar cuando haya necesidad real.

## 5. Multi-tenancy (diseño obligatorio)
- **Identidad de tenant:** `tenant_id` (UUID) en todas las tablas de negocio.
- **Aislamiento DB:** RLS en PostgreSQL (Supabase) como barrera primaria; filtros por tenant en todas las consultas como defensa en profundidad.
- **Contexto de tenant:** resuelto desde sesión autenticada (JWT/claims) y validado en servidor; nunca confiar en tenant_id enviado por cliente sin verificación.
- **Archivos:** rutas por `tenant/{tenant_id}/...` + políticas de acceso.
- **Jobs:** cada job porta `tenant_id` y se ejecuta con contexto restringido.
- **Caché/colas:** claves namespaced por tenant.
- **Superadmin:** acceso global solo mediante rol de plataforma con auditoría obligatoria.

## 6. Módulos de negocio (núcleo)
- Identidad y acceso (usuarios, roles, permisos, sesiones).
- Tenants/sucursales/configuración.
- Catálogo y precios.
- Inventario y kardex.
- POS y ventas.
- Caja y movimientos.
- Clientes/CxC/fiados.
- Compras/proveedores/CxP.
- Finanzas/reportes.
- Multimoneda/tasas.
- Suscripciones/pagos/cobros KOMERZA.
- Documentos/comprobantes.
- Notificaciones/soporte.
- IA/OCR (asistido, con validación).
- Auditoría.

## 7. Verticales (núcleo + configuración)
Verticales iniciales: retail, bodegas, abastos, minimarkets, supermercados, ferreterías, farmacias, barberías, centros de belleza, restaurantes, tiendas de ropa, tiendas de zapatos, repuestos, papelerías, distribuidores, mayoristas.
- Implementación: **feature flags + plantillas + campos/flows por vertical** sobre el mismo modelo.
- No crear 16 apps independientes.

## 8. Integraciones (por adaptadores)
- Pagos de suscripción: Pago Móvil, Transferencia, Binance (manual/verificado) + interfaz para pasarelas futuras.
- Fiscal: adaptador por país (Venezuela primero). Sin afirmar cumplimiento automático.
- Mensajería: email/WhatsApp Business API (oficial) / notificaciones internas.
- Impresión: ESC/POS 58/80mm; componente local seguro para impresión silenciosa (cuando aplique).

## 9. Observabilidad y operación
- Logs estructurados, trazas de errores, métricas básicas.
- Auditoría de acciones sensibles.
- Backups/restauración verificados.
- Migraciones versionadas y reversibles.

## 10. Decisiones pendientes (Etapa 1)
- ORM: Prisma vs Drizzle (evaluar RLS, migraciones, DX).
- Auth: Supabase Auth vs alternativa (evaluar multi-tenant/RBAC).
- Monorepo tool: pnpm workspaces / Turborepo (solo si aporta).
- Estrategia de jobs: Supabase/cron/worker dedicado.
- Componente local de impresión silenciosa (Windows) y protocolo seguro.
