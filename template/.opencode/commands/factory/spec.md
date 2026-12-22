---
description: Aprueba la historia del ticket y prepara el plan técnico.
agent: factory
---

Ticket: `$ARGUMENTS`

Exige un único identificador con el patrón `^[a-z0-9]+(-[a-z0-9]+)*$`.
La invocación explícita del usuario aprueba la historia vigente. Lee
`docs/factory/<ticket>/story.md`, `context.md` del mismo ticket y
`.opencode/factory/project.md`. Si faltan archivos o la historia contiene
decisiones bloqueantes, indica lo que falta y detente.

Carga `writing-plans` y llama a `factory/spec-writer`. Guarda el plan completo en
`docs/factory/<ticket>/plan.md` (reemplaza cualquier plan desactualizado solo
cuando el nuevo esté listo), con la ruta de la historia y una copia de los
criterios de aceptación y restricciones vigentes para detectar cambios posteriores.
Conserva la sección «Pruebas necesarias» del `spec-writer`, incluidos los casos,
las interfaces propuestas y las preguntas abiertas. Incluye tareas comprobables,
su responsable y su orden de ejecución, comandos de pruebas y capas que no
aplican. Esta fábrica usa ese archivo como plan único y la etapa `/factory/build`
como su ejecutor.

Presenta el plan y los bloqueos. Si el usuario quiere ajustes técnicos, incorpora
su feedback al plan sin modificar la historia aprobada. Indica
`/factory/build <ticket>` como acto explícito de aprobación del plan vigente y
detente antes de implementar.
