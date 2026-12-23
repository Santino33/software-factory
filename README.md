# Fábrica de software para OpenCode

Plantilla instalable para OpenCode V2 con un flujo de historia, plan técnico e
implementación con TDD. Cada proyecto recibe una copia que puede adaptar de
forma independiente. Usa **Superpowers v7.1.0**, fijado al commit de esa
versión, y una adaptación de los siete roles de
[freeCodeCamp](https://www.freecodecamp.org/news/how-to-build-software-factory-with-claude-code/).

## Instalar en un proyecto

Con Bash y OpenCode V2 (2.0.4 o posterior según Superpowers), instala en un
repositorio Git con al menos un commit:

```bash
bash ~/Proyectos/software-factory/install.sh /ruta/al/proyecto
```

Completa `.opencode/factory/project.md` con los comandos y restricciones reales
del repo. Abre ese proyecto en OpenCode. La primera carga del plugin requiere
acceso a GitHub; en OpenCode, puedes comprobarlo pidiendo que enumere las skills
`brainstorming`, `writing-plans` y `verification-before-completion`. Las skills
`feature-factory`, `spec-test-cases`, `tdd`, `codebase-design` y
`playwright-best-practices` se instalan desde la plantilla.

El instalador copia archivos al proyecto; si encuentra alguno de sus destinos
ocupado, se detiene antes de copiar. No depende de un repositorio remoto propio
ni cambia tu configuración global de OpenCode.

### Configuración existente

Si el proyecto ya tiene `.opencode/opencode.json(c)`, agrega la entrada de
Superpowers de `template/.opencode/opencode.jsonc` a su arreglo `plugins`,
salvo que el plugin ya esté configurado. Después instala el resto con:

```bash
bash ~/Proyectos/software-factory/install.sh --skip-plugin-config /ruta/al/proyecto
```

## Ejecutar un ticket

Abre OpenCode desde la raíz del repo en que quieres trabajar. Para llevar dos
tickets a la vez, usa un `git worktree` por ticket. Prepara el worktree con la
fábrica instalada antes del primer comando y realiza todas las etapas de ese
ticket en el mismo directorio.

```text
/factory/plan filtros-al-volver Conservar los filtros al volver a la lista
/factory/spec filtros-al-volver
/factory/build filtros-al-volver
```

Revisa los archivos de cada etapa en `docs/factory/<ticket>/` antes de
continuar:

| Comando | Aprobación y resultado |
| --- | --- |
| `/factory/plan` | Investiga el código y propone la historia. Guarda `context.md` y `story.md`. |
| `/factory/spec` | Aprueba la historia vigente y genera `plan.md`, con tareas, dependencias e interfaces de prueba propuestas. |
| `/factory/build` | Aprueba el plan y sus interfaces de prueba, ejecuta las tareas y registra la evidencia en `result.md`. |

La ejecución termina antes de hacer commit, push, merge o despliegue.

| Etapa | Agentes |
| --- | --- |
| Historia | `codebase-researcher` localiza el contexto; `story-writer` redacta los criterios de aceptación. |
| Plan | `spec-writer` convierte los criterios en tareas, dependencias y comprobaciones. |
| Implementación | `test-verifier` comprueba la línea base; `backend-builder` y `frontend-builder` ejecutan las tareas que aplican con TDD. |
| Entrega | `test-verifier` comprueba la aceptación; `implementation-validator` contrasta el resultado con lo acordado. |

El agente principal `factory` coordina los siete perfiles con IDs bajo
`factory/`. Los tres comandos cargan
[`feature-factory`](template/.opencode/skills/feature-factory/SKILL.md), que
define el orden de las delegaciones, los artefactos y las pausas de aprobación.
Superpowers se usa para explorar el problema, redactar el plan y verificar los
resultados antes de cerrar el ticket. Las tareas de implementación se ejecutan
una a la vez porque comparten el directorio de trabajo.

### Pruebas y verificación

`spec-writer` usa `spec-test-cases` para definir en «Pruebas necesarias» los
casos observables, los criterios que cubren y las interfaces por las que se
comprueban. Las pruebas ejecutables se escriben durante la implementación o la
verificación final.

Los implementadores de backend y frontend cargan las skills originales
[`tdd`](https://github.com/mattpocock/skills/tree/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/tdd)
y su referencia `codebase-design`, copiadas con sus archivos de apoyo y licencia.
Para cada comportamiento, usan la interfaz pública acordada, comprueban que
la prueba falla por el motivo esperado y hacen el cambio mínimo para que pase.
Si la interfaz necesita cambiar, devuelven la decisión al coordinador. El
refactor queda para la revisión.

`test-verifier` ejecuta los checks de línea base antes de implementar, sin
editar archivos. Al final reutiliza las pruebas existentes, añade solo las de
aceptación que falten y reporta cada criterio `AC-*` como **cubierto**,
**fallido** o **sin verificar**, con su evidencia.

Si el plan usa Playwright para la aceptación, `test-verifier` puede cargar
[`playwright-best-practices`](template/.opencode/skills/playwright-best-practices/SKILL.md)
para escribir o diagnosticar pruebas. La plantilla incluye una adaptación
para pruebas funcionales de la [skill de Currents, versión 1.2](https://github.com/currents-dev/playwright-best-practices-skill/tree/0b75b5835a87de1fdd202ba965f3bc5a27738fdf/playwright-best-practices),
con sus referencias y licencia MIT. El instalador copia la guía; Playwright
se configura en cada proyecto que lo use.

## Estado actual

En una instalación nueva se comprobó que OpenCode descubre las skills locales
y registra `factory`, `factory/spec-writer`, `factory/backend-builder`,
`factory/frontend-builder` y `factory/test-verifier`. Los perfiles
`codebase-researcher`, `story-writer` e `implementation-validator` están en
la plantilla, pero no aparecieron en el catálogo de esa instalación. Queda
pendiente resolver su registro y ejecutar un ticket de principio a fin.

Diagramas: [flujo de un ticket](docs/diagramas/flujo-ticket.html) y
[organización de la plantilla y los proyectos](docs/diagramas/organizacion.html).

## Adaptar la fábrica

- `.opencode/factory/project.md`: requisitos y comandos del proyecto.
- `.opencode/agents/factory/`: instrucciones de cada rol.
- `.opencode/skills/feature-factory/SKILL.md`: secuencia y puntos de pausa.
- `.opencode/commands/factory/`: comandos de entrada para cada etapa.

Edita la copia instalada para las excepciones de un repo. Cuando una mejora
sirva a varios, aplícala también en `template/` para futuras instalaciones.
Los proyectos instalados conservan su copia; puedes incorporar después cambios
de la plantilla mediante un diff.
