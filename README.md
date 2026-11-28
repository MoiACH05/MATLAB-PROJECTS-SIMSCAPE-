# MATLAB-PROJECTS-SIMSCAPE-
MATLAB projects hechos en clase de sistemas dinamicos 
# Válvula electrohidráulica y cilindro de doble efecto

Proyecto de Sistemas Dinámicos, UNAQ.

Modelo de una válvula electrohidráulica de accionamiento directo (una etapa) que mueve un cilindro de doble efecto. La señal recorre tres dominios:

circuito RL (Simscape) → carrete (Simulink) → válvula 4/3 y cilindro (Simscape Fluids)

## Requisitos

MATLAB R2025a con Simulink, Simscape y Simscape Fluids.

## Uso

1. En MATLAB, cambia la carpeta actual a la del proyecto.
2. Abre `Servovalvula_modelo.slx`. Los parámetros de `Servovalvula.m` se cargan automáticamente.
3. Presiona **Run** y abre los Scopes.

Para cambiar un parámetro, edítalo en `Servovalvula.m` y ejecuta el script, o asígnalo directamente en la Command Window:

```matlab
V_fin = -0.5;                       sim('Servovalvula_modelo')   % escalón negativo
V_fin = 0; V_amp = 0.2; f_sen = 20; sim('Servovalvula_modelo')   % senoidal de 20 Hz
usar_PID = 1;                       sim('Servovalvula_modelo')   % control de posición
```

## Archivos

| Archivo | Contenido |
|---|---|
| `Servovalvula.m` | Parámetros del modelo |
| `Servovalvula_modelo.slx` | Modelo de Simulink |
| `docs/Reporte_Tecnico.md` | Descripción del modelo, parámetros, funciones de transferencia y resultados |
| `resultados/` | Gráficas, diagramas y `resumen_pruebas.txt` |
| `respaldo/` | Versiones anteriores del proyecto |

El modelo y el script no comparten nombre: Simulink no permite que un modelo tenga el mismo nombre que un archivo `.m` en la ruta.
