# AGENTS.md — Reglas generales de KOMERZA

> Este archivo define reglas de trabajo para agentes y colaboradores en este repositorio.
> Estado del proyecto: **pendiente de auditoría técnica inicial** (no asumir stack, arquitectura ni módulos sin verificar).

## 1. Principios
- **Inspeccionar antes de cambiar**: leer código/configuración/documentación existente antes de proponer o editar.
- **No inventar**: si algo no está verificado, marcarlo como "pendiente de verificación" y registrar cómo confirmarlo.
- **Cambios mínimos y reversibles**: preferir parches pequeños, enfocados y fáciles de revisar.
- **Compatibilidad primero**: no romper funcionalidades existentes; preservar comportamiento salvo solicitud explícita y validada.
- **Seguridad por defecto**: mínimo privilegio, sin exposición de secretos, sin acciones destructivas sin autorización.

## 2. Estructura y convenciones
- Respetar la estructura, nombres y estilos del repositorio una vez identificados.
- No crear estructuras paralelas/duplicadas cuando ya exista una convención.
- Mantener la configuración de OpenCode en `.opencode/` y la documentación operativa en `docs/`.
- Antes de añadir dependencias o herramientas, verificar si ya existe una solución en el proyecto.

## 3. Protección de datos y secretos
- **Nunca** commitear ni exponer credenciales, tokens, llaves, `.env` con secretos o datos sensibles.
- No copiar datos productivos a entornos de prueba ni a documentación.
- No modificar credenciales/secretos sin autorización explícita del propietario.
- En logs y ejemplos usar valores ficticios/enmascarados.

## 4. Cambios sensibles (requieren autorización explícita)
Solicitar autorización antes de:
- Eliminar archivos/carpetas importantes o ejecutar limpiezas masivas.
- Cambios destructivos o irreversibles.
- Migraciones de base de datos, cambios de esquema o manipulación de datos productivos.
- Modificar integraciones externas, configuración de producción o credenciales.
- Ejecutar `git push`, publicar paquetes o desplegar.
- Cualquier acción que pueda afectar facturación, impuestos, inventario o datos de clientes.

## 5. Calidad y verificación
- No afirmar que algo funciona sin haberlo verificado.
- Ejecutar verificaciones no destructivas disponibles (lint, typecheck, tests, build) según corresponda.
- Añadir/actualizar pruebas cuando el cambio lo justifique.
- Revisar impacto en: precisión numérica/decimal, cálculos fiscales, impresión, modo offline y multi-tenant (cuando aplique al proyecto).
- Documentar resultados de pruebas en `docs/progress/` o `docs/technical-audit/`.

## 6. Flujo de trabajo esperado
1. Inspeccionar y entender el contexto.
2. Planificar (objetivo, alcance, riesgos, criterio de aceptación).
3. Implementar el cambio mínimo.
4. Verificar (pruebas/comandos).
5. Documentar (qué cambió, por qué, riesgos, pendientes).
6. Reportar con evidencia (archivos, comandos, resultados).

## 7. Documentación obligatoria
Registrar en `docs/`:
- `docs/architecture/`: arquitectura real verificada.
- `docs/decisions/`: decisiones técnicas (fecha, contexto, decisión, consecuencias).
- `docs/progress/`: estado, cambios realizados, pendientes.
- `docs/technical-audit/`: hallazgos, bugs, riesgos, deuda técnica.
- `docs/roadmap/`: próximos pasos priorizados.

No registrar suposiciones como hechos.

## 8. Coordinación multiagente
- El agente principal es `komerza-orchestrator` (ver `.opencode/agents/komerza-orchestrator.md`).
- El orquestador delega, supervisa e integra; los especialistas trabajan con alcance acotado.
- Evitar ediciones simultáneas sobre los mismos archivos.
- Todo entregable de un subagente debe ser revisado antes de integrarse.

## 9. Definición de hecho (DoD)
Un cambio se considera listo solo cuando:
- Cumple el objetivo solicitado.
- No rompe compatibilidad conocida.
- Fue verificado (o se declara explícitamente qué no se pudo verificar).
- Está documentado.
- Riesgos y pasos pendientes quedan registrados.