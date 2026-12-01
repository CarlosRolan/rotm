# Plan de trabajo

Una conversación por fase, una cosa cada vez, probarla en el juego y commit cuando guste.

## Fases

| Fase | Objetivo | Se da por terminada cuando |
|---|---|---|
| 1. Movimiento básico | Andar, correr, saltar, escalones y rampas, con el modelo `Running` | Se juega sin ver fallos |
| 2. Estilo y modelos | Decidir polígonos y texturas | Hay un modelo de muestra elegido |
| 3. Modelo base | Un cuerpo definitivo de una raza, con esqueleto | Se mueve bien en la escena de pruebas |
| 4. Animaciones e interacción | Ajustarlas a ese cuerpo | Cuadran con el entorno |
| 5. Creador de personajes | Variaciones | Se eligen opciones en el selector |

- La escena de pruebas se mantiene básica: sin partículas ni vegetación. Los gráficos
  cuidados van en los menús.
- Primer paso de la fase 1: quitar el ajuste automático de piernas y dejar solo la animación.
- Estilo (propuesta sin decidir): comparar el mismo personaje a unos 1.500, 5.000 y 15.000
  triángulos, con texturas pixeladas de 256–512 px.
- El creador de personajes empieza por los Tiemblatierras.

## Creador de personajes: enfoque

Un cuerpo base por raza y las variaciones encima. No se genera un modelo por variación,
porque cada generación de Meshy tiene una malla distinta.

| Variación | Cómo se hace |
|---|---|
| Peso y definición | Shape keys sobre el cuerpo base (Blender) |
| Posición y tamaño de la cabeza | Huesos (Godot) |
| Crestas, cuernos, placas | Piezas sueltas enganchadas a un hueso |
| Escamas | Texturas, más piezas para las que sobresalen |
| Cabezas distintas | Lo más difícil por la unión del cuello; al final |

## Pendiente

- Quitar el ajuste automático de piernas (fase 1).
- Revisar los cambios sin guardar en git de `scenes/test_level.tscn`.
- Decidir si `graphify-out/` se sube a git.
