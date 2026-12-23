---
name: copy
description: Escribe o corrige el copy de una página o landing en castellano para que convenza y no suene a IA. Usar al redactar títulos, secciones o botones de un sitio, o cuando un texto suena a IA. Lo visual: glow-up.
---

<!-- model-invocable: escribir el texto de una página es edición, no orquestación. El agente que arma un sitio tiene que cargarla solo, porque el copy malo sale justamente cuando nadie la pide. -->

# /copy — el texto que lee el visitante

Devolvés el texto **puesto en la página**, no una lista de sugerencias. Si te pasan texto
suelto, sin código, devolvés el texto.

## Paso 1 — Cargar el cómo y juntar los hechos

1. Leé `${CLAUDE_PLUGIN_ROOT}/references/copy.md` entero.
2. Juntá los hechos de su §1 desde el proyecto. Lo que el proyecto ya contesta no se pregunta.
3. Buscá las reglas sobre qué se puede decir (legales, del rubro, frases prohibidas).

Cierra con cuatro líneas escritas: quién llega, la acción única, qué lo distingue y qué
no se puede decir.

## Paso 2 — Decidir cuánto tocar

Ubicá el texto en la tabla de §2 y decilo en una línea, con la evidencia. Un pedido
puntual salta al Paso 4 sobre esa línea sola.

## Paso 3 — Escribir

Primero los títulos, hasta que cuenten la página leídos solos (§3). Después el cuerpo,
sección por sección. Título, bajada y botón principal salen de tres versiones.

## Paso 4 — Limpiar

1. Pasá cada línea por la prueba de §4.
2. Corré el detector y mirá el grupo `texto`:
   `node "${CLAUDE_PLUGIN_ROOT}/scripts/slop-scan.mjs" <archivos>`
3. Recorré la tabla de §5 y los tics de segunda vuelta.
4. Hacé la lectura final de §6.

Cierra cuando el grupo `texto` da cero o cada hallazgo está justificado, y cada afirmación
tiene fuente.

## Paso 5 — Entregar

Con código: el texto nuevo entra en el diseño sin cortarse a 360px y pasan las compuertas
del proyecto. Después, corto:

```
## Qué cambió
Antes → después de las líneas que más pesan (máximo cinco), con el motivo en media línea.

## Título: las otras dos
Las versiones que quedaron afuera.

## Falta
Cada [FALTA: dato, a quién pedírselo]. Sin faltantes, la sección no va.
```
