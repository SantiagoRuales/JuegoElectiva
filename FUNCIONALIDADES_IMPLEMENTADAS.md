# 🎮 Funcionalidades Implementadas - Squash the Creeps 3D
Realizadas por Breiner Santiago Romo Ruales

## Resumen del Proyecto
Este documento detalla todas las mejoras y funcionalidades añadidas al juego tutorial "Squash the Creeps 3D" de Godot.

---

## Funcionalidades Implementadas

### 1. 🫀 Sistema de Vida con HUD Visual
**Descripción:** Sistema completo de salud del jugador con representación visual.

**Características:**
- 3 corazones de vida (❤️❤️❤️)
- Cambio visual al recibir daño (corazón negro 🖤)
- Sistema de invencibilidad temporal (1 segundo después de recibir daño)
- Efecto de screen shake (sacudida de cámara) al recibir daño
- Muerte después de perder los 3 corazones


### 2. ⏸️ Menú de Pausa
**Descripción:** Sistema completo de pausa del juego.

**Características:**
- Pausar/reanudar con tecla **ESC**
- Menú visual con fondo semi-transparente
- Botón "Reanudar" - Continúa el juego
- Botón "Reiniciar" - Reinicia la partida desde cero
- Pausa total: enemigos, físicas, timers y power-ups se detienen


### 3. ⚡ Sistema de Power-Ups
**Descripción:** Objetos coleccionables que otorgan habilidades temporales.

**Tipos de Power-Ups:**

#### Power-Up Azul (Velocidad + Doble Salto)
- Velocidad duplicada (de 14 a 28 m/s)
- Habilidad de doble salto activada
- Duración: 8 segundos
- Efecto visual: Esfera azul flotante y giratoria

#### Power-Up Dorado (Escudo)
- Inmunidad total al daño
- Duración: 8 segundos
- Efecto visual: Esfera dorada flotante y giratoria

**Mecánicas:**
- Spawn automático cada 8 segundos
- Posición aleatoria en el área de juego
- Tipo aleatorio (50% cada uno)
- Animación flotante y rotación continua
- Desaparece al ser recogido


### 4. 🔥 Sistema de Score Dinámico con Combos
**Descripción:** Sistema de puntuación que recompensa el juego rápido y efectivo.

**Mecánicas de Combo:**
- **Ventana de tiempo:** 2 segundos para mantener el combo
- **Combo x2:** 2 enemigos eliminados en 2 segundos → Puntos x2
- **Combo x3:** 3 enemigos eliminados en 2 segundos → Puntos x3
- **Combos superiores:** x4, x5, x6... aumentan proporcionalmente

**Feedback Visual:**
- HUD muestra: "Score: 15 (COMBO x5)"
- Mensajes en consola:
  - "💥 Combo x2"
  - "🔥 COMBO x3! +3 puntos"
  - "🎉 ¡COMBO TERMINADO! x5 enemigos"


### 5. 👾 Sistema de Creeps Especiales
**Descripción:** Nuevos tipos de enemigos con características únicas.

**Tipos de Enemigos:**

#### ⚪ Creep Normal (Estándar)
- Velocidad: 10-18 m/s
- Puntos: 1
- Probabilidad: 70%

#### 🔴 Creep Rojo (Rápido)
- Velocidad: 18-28 m/s (casi el doble)
- Puntos: 1
- Probabilidad: 15%
- Desafío: Más difícil de esquivar

#### 💜 Creep Morado (Raro)
- Velocidad: 12-20 m/s
- Puntos: **2** (doble puntuación)
- Probabilidad: 1 por oleada
- Aparece en el mob #6, #16, #26, etc.

**Sistema de Oleadas:**
- Cada 10 enemigos = 1 oleada
- Mensaje: "🌊 Nueva oleada iniciada"
- El Creep Morado aparece en el 6º mob de cada oleada

**Estrategia:**
- Combo x3 + Creep Morado = **6 puntos** en un solo enemigo
