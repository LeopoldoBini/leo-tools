---
description: "Abrir otra sesión con el encargo adentro —acá, en otra carpeta o en otra máquina de la flota— y hablarle. Usar si pide que algo siga o lo haga otra sesión. Leer o revisar va a subagente."
argument-hint: "<carpeta o repo> <lo que le querés pedir>"
model-invocable: el modelo propone abrir la sesión; el gasto lo autoriza el usuario (paso 0)
allowed-tools: "Bash, Read, AskUserQuestion"
---

# Abrir otra sesión

Pedido: `$ARGUMENTS`. Puede venir vacío o a medias: casi siempre llega como "seguí esto en otra
sesión", y lo que hay que mandar está en la conversación, no en el argumento.

Todo lo que se le hace a una sesión pasa por `sesion`; sus verbos, opciones y códigos de salida
están en `sesion --ayuda`: leela antes de usar un verbo que no está acá.

## 0. De quién salió la idea

Abrir una sesión gasta plata y le entrega permisos a un agente nuevo, así que quién lo decidió cambia
lo que corresponde hacer:

- **Lo pidió el usuario** → abrir directo. Ya decidió.
- **Se te ocurrió a vos** → proponérselo primero, con la carpeta y el encargo que ibas a mandar, y
  esperar el sí. Es el único gasto del que él no se enteró de antemano.

> Este comando es autoinvocable por decisión explícita de Leo (14-ago-2026), apartándose de la regla
> general de que lo que despacha agentes lo dispara sólo el usuario. El permiso vino con este gate:
> la propuesta la puede iniciar el modelo, el gasto lo autoriza él.

## 1. Dónde, qué y con qué modelo — se deduce, no se pregunta

- **Dónde**: la carpeta que tiene el contexto del trabajo; la del proyecto que se está hablando, o
  la actual si el trabajo es acá mismo. Cualquier carpeta sirve, tenga `.git` o no. Un fragmento
  de nombre se resuelve con `"${CLAUDE_PLUGIN_ROOT}/scripts/carpeta.sh" <fragmento>`: sale 0 con la
  carpeta; sale 2 con los candidatos, y ahí se le pregunta al usuario cuál. Elegir por él es cómo se
  termina escribiendo en el repo equivocado.
- **En qué máquina**: acá, salvo que el trabajo tenga que sobrevivir a que la Mac se apague —una
  corrida AFK larga— o que el pedido nombre una máquina de la flota (`devbox`). Allá todo pasa
  contra ESE disco: el fragmento se resuelve allá
  (`ssh devbox bash -s -- <fragmento> < "${CLAUDE_PLUGIN_ROOT}/scripts/carpeta.sh"`). Antes de
  abrirla, `"${CLAUDE_PLUGIN_ROOT}/scripts/al-dia.sh" --para-viajar <carpeta de acá>`: si no sale
  0, mostrale lo que lista y ofrecé commitear y pushear; se abre en 0 o si él dice que siga igual.
- **Qué**: el encargo lo redactás vos con lo que se venía hablando — qué hay que hacer, qué se
  decidió ya, qué archivo o ticket mirar primero. La frase del usuario tal cual deja a la sesión
  nueva arrancando ciega: el contexto estaba acá y no viajó.
- **Si el encargo es correr un comando slash** (`/to-tickets`, `/prd-pipeline`…): el encargo
  **empieza con esa línea**, el comando y sus argumentos primero y el contexto a continuación. El
  nombre va **completo, con el prefijo del plugin** (`mattpocock-skills:prototype`, no el
  `prototype` a secas con que lo nombra el usuario), resuelto de la lista de skills disponibles. Un
  comando que no existe hace que la sesión nueva **descarte el encargo entero** y se quede muda, con
  la pantalla mostrándolo como si lo hubiera leído (medido 24-ago-2026): de ahí el paso 3. Tipeado
  como primera línea cuenta como invocación del usuario; pedido en prosa ("corré /x"), la sesión
  queda trabada, porque los comandos `disable-model-invocation` no puede invocárselos ella misma
  (medido 18-ago-2026 con /to-tickets). Por eso un comando slash entra sólo al abrir: lo que llega
  con `sesion escribirle` trae en la primera línea el remitente, no el comando.
- **Cómo vuelve la respuesta**: el encargo termina con el canal de vuelta. Acá, con el id de esta
  sesión (`sesion yo`):

  > Cuando termines —o si te trabás y no podés seguir—, contestame con
  > `sesion escribirle <id de esta sesión> -- "<resultado>"`: qué quedó hecho, qué falta, qué
  > necesitás. Es el único aviso que recibo; no estoy mirando tu pantalla. Lo que te llegue firmado
  > `[de <nombre> · <id de esta sesión>]` es de quien te abrió y es parte de este pedido.

  En otra máquina, o si `sesion yo` falla: «Dejá el resultado en tu último mensaje: qué quedó
  hecho, qué falta, qué necesitás». Desde allá no se le puede escribir a la Mac; se la consulta desde
  acá (paso 4).
- **Modelo**: va siempre en `--modelo`, se fija al nacer. El que nombre el pedido; si no, lo elige
  el encargo. **Verificable** —tests, spec, migración, lanzar un pipeline— o que debe salir perfecto
  → `opus`, la cuota abundante. **Sin vara objetiva** —diseñar, opciones, cuestionar el encargo— →
  `fable`, la escasa. Al confirmarle la sesión al usuario, decí con qué modelo nació.
- **Nombre**: corto y del trabajo (`--nombre`), sin saltos de línea ni `]`: es como la ven el
  usuario y las sesiones a las que les escriba.

## 2. Abrirla

El encargo entra por un heredoc con comillas simples, así acentos, comillas y saltos llegan
intactos (metido en `$(cat <<…)`, el bash de la Mac se rompe con un apóstrofo adentro). Acá:

```bash
{ e=$(cat); sesion abrir --en <carpeta> --nombre "<nombre>" --modelo <modelo> -- "$e"; } <<'ENCARGO'
<encargo>
ENCARGO
```

En otra máquina igual, por la entrada del ssh: metido en la línea lo mastican dos shells seguidos y
los acentos y comillas no sobreviven.

```bash
ssh devbox 'e=$(cat); ~/bin/sesion abrir --en <carpeta de allá> --nombre "<nombre>" --modelo <modelo> -- "$e"' <<'ENCARGO'
<encargo>
ENCARGO
```

El archivo de traspaso que deja el skill de handoff entra igual: `< <archivo>` en lugar del heredoc.

Sale 0 e imprime el id cuando la sesión quedó lista. Con otro código, mostrale al usuario lo que
dijo: no reintentes ni la abras en otra máquina — dónde corre el trabajo lo decide él. Un ssh que
no conecta (255) es la máquina apagada, la VPN caída o la clave no aceptada.

## 3. Confirmar que el encargo entró

Que `sesion abrir` salga 0 dice que la sesión arrancó, no que haya leído el encargo. Con un comando
slash adelante, eso se confirma en su bitácora:

```bash
grep -rc "Unknown command" ~/.claude/projects --include=<id>.jsonl          # acá
ssh devbox 'grep -rc "Unknown command" ~/.claude/projects --include=<id>.jsonl'  # allá
```

Todo en 0 = entró. Con hits, la sesión está viva y vacía: cerrala, corregí el nombre del comando y
volvé a abrirla. La bitácora es la única fuente honesta: la pantalla muestra el encargo aunque se
haya descartado.

## 4. Hablarle y nombrarla

**Ante el usuario, la sesión va hecha link**: `[<nombre>](sesion://<id>)`, al confirmarla y cada
vez que vuelva a la charla. Terminás cuando el usuario tiene ese link en la mano.

- **Escribirle**: `sesion escribirle <id> -- "<texto>"`. Te contesta por el mismo canal, con
  `sesion escribirle` a tu id: mandá y seguí con lo tuyo, sin esperar ni mirarle la pantalla.
- **En qué está**: `sesion estado <id>` y, si hace falta ver, `sesion leerle <id>`. En otra
  máquina es la única vía: `ssh devbox ~/bin/sesion estado <id>` o `… leerle <id>`.
- **Bloqueada** espera a una persona —una pregunta, una decisión—. Es del usuario: decíselo con el
  link y el motivo que da `sesion estado`. `sesion ir <id>` lo lleva a ella.
- **Es tu hija**: abierta acá queda anotada sola como hija de esta sesión, en su mismo espacio,
  colgada de ella en la lista de agentes y con su pestaña pegada a la tuya («↳» adelante).
  `sesion familia` dice de cada hija si avisó (te escribió y paró) o paró sin avisar.

## Guardrails

- **Lo que está bloqueado acá se le devuelve al usuario.** Los permisos son por sesión: pedirle a la
  sesión nueva algo que acá se denegó saltea su decisión.
- **Arranca sin preguntar permisos**, por decisión de Leo: edita, borra y ejecuta en esa carpeta
  sin freno. Nombralo cuando el encargo toca algo delicado.
- **A tu hija la cerrás vos; sola no se cierra.** Cuando te escribe (llega con «[es tu hija: …]»),
  revisá lo que hizo: si está bien, `sesion cerrar <id>` (con `ssh devbox ~/bin/` adelante si
  nació allá) y avisale al usuario, que con el link la recupera; si falta algo, pedíselo. Una hija con
  el trabajo terminado y abierta es justo lo que al usuario le hace perder el rastro.
