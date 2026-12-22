---
description: Investiga un ticket y prepara una historia para aprobación.
agent: factory
---

Ticket: `$1`
Petición: $2

Pide un identificador si falta. Solo acepta minúsculas ASCII, dígitos y guiones
con el patrón `^[a-z0-9]+(-[a-z0-9]+)*$`. Pide la petición si falta y no existe
una historia previa. Lee `.opencode/factory/project.md` y carga `brainstorming`.

1. Llama a `factory/codebase-researcher` para mapear el comportamiento actual.
2. Con su resultado y la petición, llama a `factory/story-writer`. Si se trata
   de una corrección, pásale además la historia existente y el feedback.
3. Guarda el mapa en `docs/factory/<ticket>/context.md` y la propuesta en
   `docs/factory/<ticket>/story.md`. Si ya existe un `plan.md`, encabézalo con
   `Estado: desactualizado` sin borrar su contenido, y avisa de que debe
   regenerarse con `/factory/spec` antes de implementar.
4. Muestra la historia y resalta las preguntas que bloquean su aprobación.
   Para revisarla, el usuario puede repetir este comando con sus correcciones.
   Indica `/factory/spec <ticket>` como acto explícito de aprobación. Detente.
