# Decisiones de diseño - Urdino Robot

## Última actualización
30 de diciembre de 2026

## Enfoque general

Urdino combina dos modos:

1. **Modo Compañero** (inspirado en LOVOT)
2. **Modo Vigilancia** (inspirado en Enabot Ebo Air 2)

## Decisiones importantes

### Micrófonos
- Se usarán **2× INMP441** (I2S, buena calidad y tamaño reducido)
- Uno **delantero** (debajo de la cara)
- Uno **trasero** (parte posterior alta)
- Esto permite mejor cobertura y posible localización de sonido

### Cámara
- Ubicada en la cuerna superior
- Diseño modular para poder cambiarla fácilmente

### Base de carga (Docking)
- No se renuncia a la carga automática
- Placa de contactos en la parte inferior del robot
- Docking Station con rampa y guías de centrado
- Imanes de 6×2 mm N45 para la tapa inferior

### Sensores de obstáculos
- 1× HC-SR04 frontal (inclinado 5° hacia abajo)
- 2× HC-SR04 laterales (ángulo ~25-50°)

### Interacción
- Motores de vibración tipo coin
- Ojos OLED expresivos
