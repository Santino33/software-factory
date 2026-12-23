---
name: feature-factory
description: Coordina una funcionalidad de principio a fin en la fábrica OpenCode. Cárgala al ejecutar /factory/plan, /factory/spec o /factory/build para delegar, registrar evidencia y detenerte en cada aprobación humana.
---

# Feature Factory

Ejecuta solo la etapa que el usuario invocó explícitamente. Si consulta la
skill sin invocar un comando, explica cómo empezar o retomar el ticket sin
delegar ni editar. Cargar la skill, encontrar artefactos en disco o recibir un
check verde no equivale a una aprobación.

Lee `.opencode/factory/project.md` y las instrucciones del repositorio antes de
delegar. Valida el identificador del ticket con `^[a-z0-9]+(-[a-z0-9]+)*$` antes
de construir rutas. Para `spec` y `build`, exige un único identificador.
Guarda los artefactos del coordinador bajo `docs/factory/<ticket>/`.

Usa los IDs exactos de los subagentes. Pásales las rutas, el contexto y los
límites de su encargo. Espera cada trabajo del que dependa el siguiente;
los implementadores comparten el directorio de trabajo y editan en secuencia.
Si falta una skill o un agente requerido, identifícalo y detén la etapa.
Aplica las técnicas de Superpowers indicadas en cada etapa sin iniciar otro
orquestador ni generar un plan paralelo.

## `/factory/plan` · Investigar y proponer la historia

1. Pide el identificador si falta. Pide una petición si falta y no hay una
   historia previa. Carga `brainstorming`.
2. Llama a `factory/codebase-researcher` para mapear el comportamiento actual.
   Pasa el mapa y la petición a `factory/story-writer`. Si el usuario pidió
   cambios, incluye la historia vigente y sus correcciones.
3. Guarda el mapa en `context.md` y la propuesta en `story.md`. Si ya hay un
   `plan.md`, encabézalo con `Estado: desactualizado` sin borrar su contenido
   y avisa de que debe regenerarse antes de implementar.
4. Muestra la historia y las preguntas que bloquean su aprobación. Si el
   usuario pide cambios, puede repetir `/factory/plan` con su feedback.
   Indica `/factory/spec <ticket>` para aprobar la historia y detente.

## `/factory/spec` · Aprobar la historia y preparar el plan

1. La invocación explícita aprueba la historia vigente. Lee `story.md` y
   `context.md`. Si falta un archivo o quedan decisiones bloqueantes en la
   historia, explica qué falta y detente.
2. Carga `writing-plans` y llama a `factory/spec-writer`. Guarda el plan
   completo en `plan.md`; si reemplazas un plan desactualizado, espera a que
   el nuevo esté listo. Incluye la ruta de la historia y copia los criterios
   y restricciones vigentes para detectar si cambian después.
3. Conserva «Pruebas necesarias»: casos, interfaces propuestas y preguntas
   abiertas. Incluye tareas comprobables, responsables, orden, comandos de
   pruebas y capas que no aplican. Este es el único plan que ejecuta `build`.
4. Presenta el plan y sus bloqueos. Si se solicitan ajustes técnicos,
   incorpora el feedback al plan sin modificar la historia aprobada. Indica
   `/factory/build <ticket>` para aprobar el plan y sus interfaces de prueba;
   detente antes de implementar.

## `/factory/build` · Aprobar el plan, implementar y verificar

1. La invocación explícita aprueba el plan vigente y las interfaces de prueba.
   Lee `story.md` y `plan.md`. Detente si faltan archivos o comandos de
   prueba obligatorios, hay bloqueos sin resolver, el plan está desactualizado
   o no coincide con la historia vigente. Usa el directorio de trabajo actual.
2. Si reanudas una ejecución, revisa `result.md` si existe y confirma el estado
   actual. Preserva los cambios existentes, retoma las tareas pendientes y
   vuelve a ejecutar los checks. Conserva la evidencia previa del rojo; si
   no existe, decláralo.
3. Llama a `factory/test-verifier` en modo **línea base**, sin editar archivos.
   Si no se puede ejecutar o hay fallos previos, reporta el bloqueo y espera
   una decisión explícita antes de implementar.
4. Recorre las tareas en orden. Usa `factory/backend-builder` para backend y
   `factory/frontend-builder` para interfaz; omite las capas que no aplican.
   Pasa a cada agente su tarea, las decisiones y las interfaces aprobadas o
   producidas por tareas previas. Si falla una dependencia, no continúes con
   la tarea que la necesita. Para el código de comportamiento, exige la
   evidencia del TDD de Matt Pocock, un comportamiento por ciclo rojo/verde.
   Si cambia una interfaz acordada, devuelve la decisión al usuario antes de
   seguir con el trabajo afectado.
5. Llama a `factory/test-verifier` en modo **final** y luego a
   `factory/implementation-validator`. Pasa las rutas modificadas y los
   resultados de los checks. Si hay un fallo o hallazgo crítico corregible
   dentro del plan, encarga una ronda al implementador responsable y repite
   ambas verificaciones. Escala los bloqueos restantes o cambios de alcance.
6. Carga `verification-before-completion`. Guarda en `result.md` las tareas,
   archivos, comandos, evidencia rojo/verde, estado de cada `AC-*`, hallazgos
   y pendientes. Distingue entre **listo para decisión humana** y
   **bloqueado**. Entrega el resultado y detente antes de cualquier commit,
   push, merge o despliegue.
