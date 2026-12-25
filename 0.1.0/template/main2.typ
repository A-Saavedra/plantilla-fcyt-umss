#import "../fcyt.typ": *

// Configuración de la presentación
// NOTA: Si no tienes los archivos de imagen (.png), comenta las líneas de 'logo_'
// y la plantilla usará texto automáticamente.
#show: presentacion_umss.with(
  titulo: "Presentaciones con Typst",
  autor: "Univ. Alex Saavedra",
  facultad: "Facultad de Ciencias y Tecnología",
  carrera: "Ingeniería Informática",
  
  // Rutas a tus imágenes (deben estar en la misma carpeta)
  logo_umss: "Anexos/UMSS-horizontal.png",
  logo_facultad: "Anexos/FCYT-horizontal.png",
  
  tema: "oscuro" // Cambia a "claro" para proyectores antiguos
)

// --- INICIO DEL CONTENIDO ---

= Introducción
// (Esto crea una diapositiva azul de transición de sección)

== Contexto Institucional

Esta plantilla respeta la nueva identidad visual de la UMSS [6]:

- *Colores:* Azul (`#003366`) y Rojo (`#D32F2F`).
- *Logos:* Jerarquía clara en la portada (UMSS izquierda, Facultad derecha).
- *Fractales:* Triángulos geométricos en las esquinas como marca de agua moderna [3].

== Planteamiento del Problema

El análisis de datos requiere ecuaciones complejas. La plantilla las formatea automáticamente en cajas de alto contraste:

$
  L(theta) = - sum_(i=1)^N (y_i log(hat(y)_i) + (1-y_i) log(1-hat(y)_i))
$

Si cambias a `tema: "claro"`, la caja se volverá azul pálido. En `tema: "oscuro"`, será translúcida para legibilidad.

= Desarrollo Técnico

== Implementación en Python

El código se encierra automáticamente en un bloque estilizado al usar las comillas triples:

```python
import torch
import torch.nn as nn

class RedUMSS(nn.Module):
    def __init__(self):
        super().__init__()
        self.capa = nn.Linear(10, 1)
        
    def forward(self, x):
        return torch.sigmoid(self.capa(x))
```
== Conclusiones
1. Profesional: Diseño limpio similar a LaTeX/Beamer.
2. Institucional: Incluye el eslogan "Ciencia y conocimiento desde 1832".
3. Flexible: Cambio instantáneo entre modo claro y oscuro.

