# DATABASE.md — KOMERZA (Modelo de datos propuesto / Etapa 0)

> **Estado:** PROPUESTA. No ejecutada. No crear migraciones sin aprobación.
> **Motor objetivo:** PostgreSQL (Supabase compatible). RLS obligatorio.

## 1. Convenciones
- PK: `id uuid` (default gen_random_uuid()).
- Tenant: `tenant_id uuid not null` en tablas de negocio.
- Tiempos: `created_at`, `updated_at` (timestamptz).
- Auditoría: `created_by`, `updated_by` donde aplique.
- Borrado: soft-delete (`deleted_at`) para entidades críticas; hard-delete solo no críticas con autorización.
- Dinero: `numeric(14,2)` o `numeric(18,4)` según precisión; **nunca float**.
- Tasas: `numeric(18,8)` + fuente + vigencia.

## 2. Núcleo plataforma (global)
- `platform_users` (superadmins KOMERZA)
- `plans` (START/PRO/BUSINESS/VIP; precios configurables)
- `plan_features` (módulos/límites por plan)
- `subscriptions` (tenant_id, plan_id, estado, periodo, trial_end, next_renewal)
- `subscription_payments` (método, monto, moneda, referencia, comprobante_url, estado: pending/approved/rejected, verified_by, verified_at)
- `payment_methods_config` (Pago Móvil/Transferencia/Binance; datos configurables; enabled)
- `leads` (CRM: estado, origen, sector, contacto, notas)
- `support_tickets` (tenant_id opcional, prioridad, estado, responsable)
- `legal_documents` (tipo, versión, contenido, published_at)
- `legal_acceptances` (tenant/user, doc_version, accepted_at, ip/hash)
- `audit_logs` (actor, tenant_id nullable, acción, entidad, before/after, metadata)

## 3. Núcleo tenant (aislado por tenant_id)
### Identidad/config
- `tenants` (id, nombre, país, timezone, idioma, estado)
- `branches` (tenant_id, nombre, dirección)
- `users` (tenant_id, email, nombre, estado)
- `roles` / `permissions` / `role_permissions` / `user_roles`
- `tenant_settings` (moneda base, impuestos, opciones)
- `brand_profiles` (logo, isotipo, colores, tipografías, tema)

### Catálogo/inventario
- `products` (nombre, sku, barcode, tipo, tax_profile, activo)
- `product_variants` (talla/color/otros)
- `categories`, `brands`
- `prices` (product/variant, moneda, monto, vigente_desde)
- `inventory_stocks` (branch_id, product/variant, qty)
- `inventory_movements` (kardex: tipo, qty, costo, ref_venta/compra/ajuste)

### Ventas/POS/caja
- `cash_registers` / `cash_sessions` (apertura/cierre)
- `cash_movements` (ingreso/egreso)
- `sales` (branch, customer, totales, moneda, tasa_id, estado)
- `sale_items` (producto, qty, precio, descuento, impuesto, total)
- `sale_payments` (método, moneda, monto, tasa_id, referencia)
- `returns` / `return_items`

### Clientes/finanzas
- `customers` (datos, límite crédito)
- `receivables` (CxC/fiados, saldo, vencimiento)
- `receivable_payments` (abonos)

### Compras/proveedores
- `suppliers`
- `purchase_orders` / `purchase_order_items`
- `purchase_receipts` / `purchase_receipt_items`
- `payables` / `payable_payments`

### Multimoneda
- `currencies` (VES, USD, etc.)
- `exchange_rates` (moneda_origen/destino, tasa numeric(18,8), fuente, vigente_at, captured_at)

### Documentos/archivos
- `documents` (tipo, entidad, ruta_storage, metadata)

## 4. Reglas críticas
- Toda operación monetaria guarda: moneda, monto original, tasa usada, monto convertido (si aplica).
- Actualizar tasa **no** modifica operaciones históricas.
- Ventas/pagos/movimientos de inventario: inmutables lógicamente; correcciones por documento compensatorio.
- Idempotency key para sync offline y webhooks/pagos.
- RLS: `tenant_id = auth.tenant_id()` (patrón a definir) para tablas tenant; superadmin por política separada auditada.

## 5. Índices mínimos (plan)
- `(tenant_id, created_at)` en tablas transaccionales.
- `(tenant_id, barcode)`, `(tenant_id, sku)` en productos.
- `(tenant_id, status)` en suscripciones/pagos/tickets.
- únicos compuestos por tenant para códigos naturales.

## 6. Migraciones
- Versionadas, reversibles cuando sea posible.
- Sin ejecución en producción sin autorización, backup y plan de rollback.
