# Urdino Robot

![Urdino - Concepto final](docs/images/urdino-render.jpg)

**Robot compañero móvil de fabricación casera**, con cuerpo redondo y blando, diseñado para moverse por casa siguiendo a las personas, evitar obstáculos, reaccionar al contacto y realizar rondas de vigilancia remota.

> Proyecto inspirado en LOVOT (Groove X) y con funciones de vigilancia tipo Enabot Ebo.  
> No está afiliado, respaldado ni relacionado oficialmente con Groove X ni Enabot.

---

## Características previstas

### Modo Compañero (cuando estás en casa)
- Cuerpo redondo y blando (~37 cm de alto / ~30 cm de diámetro)
- Cubierta de felpa (aspecto abrazable)
- Movimiento diferencial (2 ruedas motrices + rueda loca)
- Seguimiento de personas mediante cámara
- Evitación de obstáculos (sensores ultrasónicos)
- Ojos expresivos con pantallas OLED
- Vibración al ser acariciado
- Cámara ubicada en la cuerna superior

### Modo Vigilancia (cuando no estás en casa)
- Ronda automática por la casa
- Streaming de cámara en tiempo real
- Control remoto desde el móvil
- Posible detección de movimiento y avisos
- Preparado para base de carga automática (docking)

---

## Hardware principal

| Componente              | Modelo / Notas                          |
|-------------------------|-----------------------------------------|
| Placa principal         | Raspberry Pi 5 (1GB)                    |
| Control de bajo nivel   | Arduino                                 |
| Cámara                  | Modular (en la cuerna) - preparada para mejoras |
| Micrófonos              | Previstos (frontal y/o laterales)       |
| Motores                 | Con reductora (N20 / 25mm)              |
| Ruedas                  | 65-70 mm con goma                       |
| Sensores de obstáculos  | HC-SR04 (frontal + laterales)           |
| Ojos                    | OLED 0.96" (SSD1306)                    |
| Vibración               | Motores tipo coin                       |
| Imanes                  | 6×2 mm N45 (tapa inferior)              |
| Impresora 3D            | Anycubic Kobra X                        |
| Cubierta                | Felpa de varios colores                 |

---

## Estado del proyecto

- [x] Concepto y diseño general
- [x] Definición de medidas principales
- [x] Estructura mecánica principal (base + anillos + columnas)
- [x] Plataforma de electrónica y caja de batería
- [x] Tapa superior + cuerna (cámara)
- [x] Soportes de ojos OLED + placa de la cara
- [x] Soportes de sensores ultrasónicos
- [x] Soportes de motores de vibración
- [x] Tapa inferior con imanes
- [ ] Zona de contactos para base de carga
- [ ] Soportes de micrófonos
- [ ] Impresión de piezas
- [ ] Montaje electrónico
- [ ] Programación (visión + control + vigilancia)
- [ ] Cubierta de felpa
- [ ] Base de carga (docking station)

---

## Estructura del repositorio

```text
Urdino-robot/
├── docs/
│   ├── images/
│   ├── concepto.md
│   └── decisiones.md
├── openscad/
│   ├── base/
│   ├── estructura/
│   ├── soportes/
│   ├── cara/
│   ├── sensores/
│   └── electronica/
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
