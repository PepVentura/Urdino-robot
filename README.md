# Urdino Robot

![Urdino - Concepto final](docs/images/urdino-render.jpg)

**Robot compañero móvil de fabricación casera**, con cuerpo redondo y blando, diseñado para moverse por casa siguiendo a las personas, evitar obstáculos y reaccionar al contacto.

> Proyecto inspirado en LOVOT (Groove X).  
> No está afiliado, respaldado ni relacionado oficialmente con Groove X.

---

## Características previstas

- Cuerpo redondo y blando (~37 cm de alto / ~30 cm de diámetro)
- Cubierta de felpa (aspecto abrazable)
- Movimiento diferencial (2 ruedas motrices + rueda loca)
- Seguimiento de personas mediante cámara
- Evitación de obstáculos (sensores ultrasónicos / ToF)
- Ojos expresivos con pantallas OLED
- Vibración al ser acariciado
- Cámara ubicada en la “cuerna” superior
- Estructura interna impresa en 3D + electrónica modular

---

## Hardware principal

| Componente              | Modelo / Notas                          |
|-------------------------|-----------------------------------------|
| Placa principal         | Raspberry Pi 5 (1GB)                    |
| Control de bajo nivel   | Arduino (varias placas disponibles)     |
| Cámara                  | En la cuerna superior                   |
| Motores                 | Con reductora (N20 / 25mm)              |
| Ruedas                  | 65-70 mm con goma                       |
| Sensores de obstáculos  | HC-SR04 u otros                         |
| Ojos                    | OLED 0.96" (SSD1306)                    |
| Vibración               | Motores tipo coin                       |
| Impresora 3D            | Anycubic Kobra X                        |
| Cubierta                | Felpa de varios colores                 |

---

## Estado del proyecto

- [x] Concepto y diseño general
- [x] Definición de medidas principales
- [x] Elección de nombre y repositorio
- [ ] Diseño mecánico en OpenSCAD (en progreso)
- [ ] Impresión de piezas
- [ ] Montaje electrónico
- [ ] Programación (visión + control)
- [ ] Cubierta de felpa

---

## Estructura del repositorio

```text
Urdino-robot/
├── docs/
│   ├── images/
│   └── ...
├── openscad/
│   ├── base/
│   ├── estructura/
│   └── soportes/
├── firmware/          # Código Arduino
├── software/          # Código Raspberry Pi
├── stl/               # Archivos listos para imprimir
└── README.md
```

---

## Licencia

Este proyecto se distribuye bajo licencia **MIT**.

---

## Créditos

Diseño y desarrollo: PepVentura  
Asistencia de diseño y programación: Grok (xAI)
