# Listados y filtros — ayudar a decidir entre muchas opciones

Cómo se opera el pase funcional en una pantalla que **muestra muchas cosas y ayuda a
elegir entre ellas**: listados, tarjetas, búsqueda, filtros, orden. Es el hueco que
`ab-pairs.md` deja afuera (ese es para pantallas de compra o compromiso). Lo usan
`/glow-up` en su Paso 5 y `/ui-judge` cuando la pantalla es un listado o un filtro.

## La regla

> Que la interfaz **se vea** simple no es lo mismo que hacer la decisión **más fácil**.

Los criterios del usuario no son fijos: «3 dormitorios» pasa a 2 si quedan pocas; el
presupuesto se estira si abre mejores opciones. El filtro no pide valores y oculta lo que
no coincide: **ayuda a decidir mientras el usuario todavía descubre qué quiere**. Para
eso, la pantalla muestra el costo de cada decisión *antes* de tomarla, no después.

## Filtros

1. **Los criterios que dependen entre sí se eligen juntos.** Todo en un scroll, viendo los
   demás. Una página por filtro se ve limpia pero mueve el trabajo: más taps y decisiones
   conectadas tomadas a ciegas.
2. **El filtro abre sobre los resultados** (hoja o panel), no en una página que los tapa:
   el usuario sigue viendo qué está filtrando.
3. **El botón anticipa el resultado**: «Mostrar 41 casas», no «Aplicar» ni «Mostrar
   casas». Si da 0, se sabe antes de tocar.
4. **Conteo por opción** antes de elegirla («3+ · 459», «4+ · 229»): el costo de
   restringir, visible.
5. **Cuánto hay del total** («459 de 1.557», «640 lugares»): cambia cómo se recorre.
6. **Distribución detrás del rango**: un histograma detrás del slider de precio muestra
   dónde se concentra la oferta y si estirar un poco abre mucho.
7. **La semántica del usuario**: «3+» quiere decir «3 o más» por defecto; «exactamente» y
   los rangos (tocar 2 y 4 = entre 2 y 4) van aparte, como opción.
8. **Preguntá por el dato que el usuario tiene.** Si no sabe su precio máximo pero sí su
   cuota y su anticipo, la pantalla hace la cuenta y dibuja el límite sobre los datos.

## El control según la tarea

| Tarea | Control | No usar |
|---|---|---|
| Elegir un valor de pocos (dormitorios, estado) | opciones todas visibles (segmentado, chips) | stepper: obliga a tocar hasta llegar y oculta las demás |
| Ajustar un número que ya está (cantidad, temperatura) | stepper +/− | — |
| Rango con exploración y precisión (precio, fechas) | slider **y** campos manuales | solo campos, o solo slider |
| Filtros que se usan siempre | chips visibles sobre la lista | desplegable con opciones escondidas |
| Filtros raros | botón «Filtros» (con orden al lado) | todos sueltos en la pantalla |
| Opciones que se reconocen por forma (tipo de casa) | ícono + texto | texto solo en lista larga |

## Listados y tarjetas

9. **Jerarquía para escanear, no para leer**: nombre arriba, la cifra que decide con ícono
   y peso, el resto atrás (`craft.md` §2).
10. **La imagen dice qué es** (la comida, no el logo) y tiene tamaño para cumplir su
    función. Meter más filas arriba del pliegue no es meta: todos scrollean; lo que
    importa es que lo primero que se ve valga el scroll.
11. **Sin un default correcto para todos, darle el control**: alternar tarjetas / lista
    compacta (las tarjetas muestran, la lista compara).
12. **La tarjeta no depende de lo que sube un tercero**: nombre y cifras fuera de la foto,
    así se lee igual con cualquier imagen.
13. **Un solo lenguaje de forma**: no mezclar radios chicos con círculos en la misma
    pantalla; si la fila de categorías compite con las fotos de abajo, pasa a íconos.
14. **El placeholder dice qué se puede buscar** («lugares, platos o cocinas»), no
    «Buscar…».
15. **Etiquetas de recomendación** («mejor coincidencia») solo si salen de lo que el
    producto sabe del usuario.

## Límites

- **Todo dato sale de datos reales** (regla de construcción de `craft.md`): conteos,
  histograma, mediana y «mejor coincidencia» entran solo si el backend los da. Si no
  existen, el elemento no se pone; anotarlo en «Si querés seguir».
- **Más contexto, más ruido**: la versión más rica se carga. Cada agregado tiene que
  ayudar a esta decisión; si no, se saca.
- **Criterios, no evidencia**: la fuente afirma qué versión es mejor sin datos de
  usuarios.
- En una pantalla de trabajo diario (ERP, backoffice) valen filtros, conteos, controles y
  jerarquía; lo de imagen que abre el apetito, no.

## Fuentes

- `productos/acervo/app/items/the-insane-gap-between-average-and-world-class-ui-ux-design/`
  — uxpeak, 2026-10-08: lista de delivery y filtro inmobiliario en cuatro niveles.
  [Original](https://www.youtube.com/watch?v=U7jTCgIWS4w)
- Pantallas reales para calibrar: [Mobbin](https://mobbin.com/uxpeak).
