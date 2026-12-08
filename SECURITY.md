# SECURITY.md — KOMERZA (Estrategia de seguridad / Etapa 0)

> **Estado:** PROPUESTA. Debe validarse e implementarse por etapas.

## 1. Objetivos
- Aislamiento estricto multi-tenant.
- Protección de datos financieros y personales.
- Trazabilidad completa de acciones sensibles.
- Mínimo privilegio.

## 2. Controles clave
### Autenticación y sesiones
- Auth segura (hash robusto, MFA opcional futuro), recuperación de contraseña segura.
- Sesiones con expiración/rotación; invalidación al cambiar rol/estado.
- Rate limiting en login/recuperación/endpoints sensibles.

### Autorización (RBAC)
- Roles por tenant (owner, admin, cajero, bodeguero, etc.) + permisos granulares.
- Permisos validados en backend; UI solo refleja.
- Superadmin de plataforma separado del tenant.

### Multi-tenant
- `tenant_id` obligatorio en datos de negocio.
- RLS en PostgreSQL + validación server-side + pruebas de aislamiento.
- Archivos y jobs aislados por tenant.

### Datos y secretos
- Secretos solo en variables de entorno/secret manager; nunca en repo.
- Cifrado en tránsito (TLS). Cifrado en reposo según proveedor.
- PII/datos sensibles minimizados y enmascarados en logs.

### Integridad financiera
- Dinero en decimal, no float.
- Tasas históricas inmutables por operación.
- Operaciones críticas idempotentes.
- Pagos de suscripción: nunca activar por solo subir comprobante; verificación con actor/fecha.

### Validación y hardening
- Validación de entrada (schema) en servidor.
- Protección CSRF/XSS/SSRF/SQLi (ORM parametrizado, CSP, escaping).
- Límites de tamaño/tipo para uploads (comprobantes/logos).
- No permitir CSS/JS libre de clientes (Brand Studio con allowlist).

### Auditoría
- Registrar: quién, qué, cuándo, tenant, antes/después, IP/contexto.
- Acciones auditadas: login, permisos, precios, caja, anulaciones, pagos, suscripciones, configuración, exportaciones.

### Backups y recuperación
- Backups automáticos + pruebas de restauración.
- Plan de rollback para migraciones.

## 3. Matriz de permisos (borrador)
| Rol | Ventas/POS | Caja | Inventario | Compras | Clientes/CxC | Reportes | Config tenant | Usuarios/Roles | Suscripción KOMERZA |
|---|---|---|---|---|---|---|---|---|---|
| Owner | Sí | Sí | Sí | Sí | Sí | Sí | Sí | Sí | Ver/gestionar |
| Admin | Sí | Sí | Sí | Sí | Sí | Sí | Parcial | Sí | Ver |
| Cajero | Sí | Abrir/cerrar propio | Ver | No | Ver/abono | Básico | No | No | No |
| Bodeguero | No | No | Sí | Recepción | No | Inventario | No | No | No |
| Superadmin KOMERZA (plataforma) | No (salvo soporte auditado) | No | No | No | No | Global | Global | Global | Sí |

> Ajustar por vertical/plan. Toda acción sensible requiere permiso + auditoría.

## 4. Pruebas de seguridad mínimas
- Aislamiento tenant (IDOR horizontal/vertical).
- RBAC.
- Idempotencia de sync/pagos.
- Validación de uploads.
- Rate limit/auth.
- Restauración de backup.
