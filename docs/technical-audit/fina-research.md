# Investigación pública de Fina (referencia competitiva)

> **Fecha:** 2026-12-07  
> **Estado:** Investigación pública parcial (solo páginas accesibles sin login).  
> **URL exacta identificada:** https://www.finapartner.com/  
> **URLs relacionadas inspeccionadas:**  
> - https://www.finapartner.com/funcionalidades  
> - https://www.finapartner.com/funcionalidades/programa-administrativo  
> - https://www.finapartner.com/funcionalidades/sistema-pos-venezuela  
> - https://www.finapartner.com/precios  
> - https://demos.finapartner.com/ (tour público de módulos)  
> - https://landing.finapartner.com/  
> - Páginas por vertical (comercios/bodegas/supermercados/restaurantes/ropa/farmacias/ferreterías, etc.) vía navegación pública.
>
> **No inspeccionado (sin acceso):** app autenticada (`login.finapartner.com` / panel real), flujos internos reales, configuración, permisos, reportes reales, impresión real, comportamiento offline real, base de datos.  
> **Regla:** no se inventan pantallas ni funcionalidades no observadas.

## 1. Qué es Fina (según sitio público)
- Se presenta como "sistema administrativo #1 en Venezuela" para PyMEs.
- Propuesta: ventas, inventario, cuentas y gastos conectados; operación en Bs. y $; enfoque para dueño (no contador).
- Mensajes de confianza: +5.000 negocios, soporte 24/7 por WhatsApp/llamada, configuración acompañada, sin contratos/tarjeta para iniciar.

## 2. Módulos/funcionalidades observadas (público)
| Área | Evidencia pública | Observación |
|---|---|---|
| Ventas/POS | Página POS: "vende en 2 clics", cobro en efectivo/pago móvil/transferencia/Zelle/punto; Bs/$ tasa del día; pagos combinados; vuelto; crédito (cuenta por cobrar); cargos extras/comisión; nota de entrega imprimible (carta/80mm/58mm); inventario se descuenta; cierre de caja por método/moneda. | Flujo POS muy orientado a operación real venezolana. |
| Inventario | "Stock que se descuenta con cada venta", alertas, ubicaciones, carga masiva desde Excel; costos/márgenes mencionados en demo. | Fuerte énfasis en control simple. |
| Cuentas por cobrar/pagar | Módulo cuentas; deudas con vencimiento/alertas; abonos; comisiones como cuenta por pagar. | CxC integrado al POS. |
| Gastos | Gastos fijos/variables, nómina como gasto fijo, comisiones, adjuntos/comprobantes (demo). | Control básico de egresos. |
| Resumen financiero | Ingresos, costos, gastos, utilidad bruta/neta en tiempo real; descarga reporte. | No contabilidad formal (lo declaran). |
| Usuarios/permisos | "Usuarios y permisos" por cargo (ver/modificar). | No se pudo ver matriz real. |
| Marketing/clientes | Demo: ficha cliente, historial órdenes/consumo, clientes frecuentes, segmentar/campañas. | CRM liviano. |
| Multimoneda | Bs/$, tasa del día, IGTF mencionado, caja separada por moneda. | Muy adaptado a Venezuela. |
| Herramientas | Generador notas de entrega, calculadora precio venta, punto de equilibrio, presupuesto. | Lead magnets útiles. |
| Verticales | Comercios, supermercados, bodegas, kioscos, ropa, restaurantes, panaderías, licorerías, barberías, peluquerías, farmacias, ferreterías. | Mensajería por vertical sobre mismo producto. |

## 3. Navegación/UX observada (público)
- **Estructura web:** Home, Funcionalidades, Software para (por vertical), Precios, Tutoriales, Nuestra historia, CTA crear cuenta / hablar ventas / iniciar sesión.
- **Patrón:** landing clara, copy directo orientado a dolor del dueño, prueba social, CTAs repetidos, demos/tour.
- **Demo pública:** navegación por anclas/módulos (Ventas, Inventario, Cuentas, Gastos, Estadísticas, Marketing) en una sola página; enfoque "recorre módulos".
- **Mobile/desktop:** no se realizó prueba en dispositivo real; solo inspección de contenido público. No afirmar comportamiento responsive real.

## 4. Diferenciadores percibidos
- Fuerte adaptación local (Bs/$, tasa del día, IGTF, pago móvil/Zelle/transferencia/punto, caja mixta).
- Onboarding asistido humano (WhatsApp/soporte 24/7).
- Simplicidad para dueño no contador.
- Herramientas gratuitas y contenido educativo (SEO/ captación).
- Mensaje por rubro (verticalización de marketing).

## 5. Brechas/oportunidades para KOMERZA (sin copiar identidad)
KOMERZA puede implementar capacidades equivalentes con identidad propia y mayor alcance SaaS:
- **Núcleo equivalente:** POS rápido, inventario, CxC/CxP, caja Bs/$, gastos, reportes, usuarios/permisos.
- **Diferenciación KOMERZA:** multi-tenant SaaS formal, Control Center, suscripciones/cobros propios, Brand Studio, offline-first robusto con sync idempotente, auditoría fuerte, verticales configurables, multi-sucursal real, API/arquitectura modular, preparación LatAm/fiscal por país.
- **UX:** mantener simplicidad de Fina (pocos clics, lenguaje claro) pero con diseño corporativo propio, estados vacíos/carga/errores y flujos auditables.
- **Riesgo a evitar:** prometer "contabilidad/fiscal automática" sin respaldo; KOMERZA debe separar comprobante comercial vs fiscal.

## 6. Recomendación
Usar Fina como referencia de **expectativas del mercado venezolano** (multimoneda, caja mixta, simplicidad, WhatsApp onboarding), no como blueprint. Las capacidades equivalentes deben diseñarse con aislamiento multi-tenant, auditoría, precisión decimal y escalabilidad desde Etapa 1. 

## 7. Evidencia / limitaciones
- Evidencia: contenido público extraído de las URLs listadas.
- Limitación: no hubo login ni prueba operativa; no se validaron rendimiento, seguridad, RLS/tenant (si aplica), ni flujos internos reales.