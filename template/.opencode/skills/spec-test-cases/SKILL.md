---
name: spec-test-cases
description: Define casos de prueba observables y vinculados a los criterios de aceptación al redactar o actualizar la sección Pruebas necesarias de una especificación técnica de la fábrica. Úsala antes de implementar para proponer qué probar, desde qué interfaz y en qué orden.
---

# Casos de prueba para el spec

Lee la historia aprobada, los hallazgos de exploración y las convenciones de
pruebas del proyecto. Entrega una sección `## Pruebas necesarias` dentro del
informe. Describe casos; no escribas tests ejecutables ni modifiques archivos.

1. **Vincula casos con criterios.** Usa los IDs de la historia (`AC-1`, etc.).
   Incluye el recorrido principal y los errores, límites o regresiones que
   cambien una decisión relevante. Reutiliza cobertura existente si puedes
   identificarla. Si no puedes verificar un criterio o faltan reglas de negocio,
   marca la brecha como pregunta abierta en vez de inventar la expectativa.
2. **Propón dónde observar el comportamiento.** Elige la interfaz pública más
   pequeña que dé evidencia suficiente: por ejemplo, una función exportada,
   un endpoint o una interacción visible. Explica qué cubre y, cuando importe,
   qué deja fuera. Evita métodos privados, conteos de llamadas y mocks de
   módulos propios. Si necesitas un doble para un servicio externo, reloj
   u otra dependencia de frontera, explica cuál y por qué.
3. **Ordena por valor y riesgo.** Identifica el primer comportamiento útil que
   los agentes puedan hacer funcionar con un ciclo rojo/verde. Después lista
   los demás casos; el orden es una propuesta, no una instrucción para
   escribir todos los tests de golpe. Separa la aceptación final cuando
   compruebe un recorrido que los casos más pequeños no cubren.
4. **Define resultados independientes.** Especifica entradas y resultados
   concretos derivados de la historia, de un contrato existente o de un
   ejemplo acordado. El resultado esperado no debe calcularse con la misma
   lógica que se pretende probar.

## Formato de la sección

Presenta los casos en orden con estas columnas:

| Caso / criterio | Interfaz y razón | Dado / cuando | Entonces | Uso |
| --- | --- | --- | --- | --- |
| P1 · AC-1 | `GET /productos?categoria=libros`: observa el contrato HTTP | Hay un libro y una lámpara; se filtra por `libros` | Devuelve el libro y excluye la lámpara | Primer ciclo TDD |

En **Uso**, distingue `Primer ciclo TDD`, `TDD posterior`, `Aceptación final`
o `Cubierto por una prueba existente` (indica su ruta). Cierra con las
**Preguntas abiertas** que impiden definir el resultado o la interfaz. No
des por aprobada una interfaz propuesta: el usuario la confirma con el plan.
