---
description: Aprueba el plan, lo ejecuta con TDD y entrega evidencia del resultado.
agent: factory
---

Ticket: `$ARGUMENTS`

Exige un único identificador con el patrón `^[a-z0-9]+(-[a-z0-9]+)*$`.
La invocación explícita del usuario aprueba el plan vigente. Lee la historia y
el plan en `docs/factory/<ticket>/` y `.opencode/factory/project.md`. Si faltan
archivos, faltan comandos de pruebas obligatorios, hay bloqueos sin resolver,
el plan dice `Estado: desactualizado` o no coincide con la historia actual,
detente y explica qué se debe completar. Usa el directorio de trabajo actual;
el usuario puede preparar una rama o worktree antes de empezar el ticket.

Si reanudas una ejecución, inspecciona `result.md` si existe y confirma el
estado actual. Preserva cambios existentes, reanuda las tareas pendientes y
vuelve a ejecutar los checks. Conserva la evidencia previa del rojo; si no
existe, decláralo en lugar de fingir que se comprobó.

1. Llama a `factory/test-verifier` en modo línea base. Si no se puede ejecutar o
   hay fallos previos, reporta el bloqueo y espera una decisión explícita.
2. Recorre las tareas en el orden del plan: usa `factory/backend-builder` para
   backend y `factory/frontend-builder` para interfaz. Omite capas que no
   aplican. Pasa a cada agente su tarea, las decisiones ya tomadas y las
   interfaces producidas por tareas anteriores. No continúes si una dependencia
   falló. Exige evidencia del ciclo TDD para el código de comportamiento.
3. Llama a `factory/test-verifier` en modo final y después a
   `factory/implementation-validator`, con las rutas modificadas y el resultado
   de los checks. Si hay un fallo o hallazgo crítico corregible dentro del plan,
   encarga una ronda de corrección al agente responsable y repite los dos
   pasos de verificación. Escala cualquier cambio de alcance o bloqueo restante.
4. Carga `verification-before-completion`. Guarda `docs/factory/<ticket>/result.md`
   con los resultados observados: tareas, archivos, comandos, rojo/verde,
   criterios verificados, hallazgos y pendientes. Distingue «listo para decisión
   humana» de «bloqueado». Entrega el resultado al usuario sin publicar cambios.
