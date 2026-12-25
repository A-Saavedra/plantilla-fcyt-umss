#import "../lib.typ": *

#show: umss-stargazer.with(
  titulo: [Teoría de Autómatas y Lenguajes],
  subtitulo: [Unidad 1: Notación y Operaciones],
  autor: [S. Alex - Ing. Informática],
  tema: "claro", // Ideal para el proyector de la facultad
  logo_u: "Anexos/UMSS-horizontal.png", // Asegúrate de tener estas imágenes en tu carpeta
  logo_f: "Anexos/FCYT-horizontal.png",
)

= Introducción

== Notación de Lenguajes
Siguiendo la "Chuleta del Día 1", definimos:

- *Alfabeto ($Sigma$):* Conjunto finito de símbolos.
- *Cadenas ($w$):* Secuencias finitas de símbolos.
- *Lenguajes ($L$):* Subconjuntos de $Sigma^*$.

#v(1em)

#formula_umss($ L^* = {epsilon} union L union L^2 union L^3 union dots $)

== Operación de Concatenación
Sean $L_1$ y $L_2$ dos lenguajes de la UMSS:

#formula_umss($ L_1 L_2 = {x y : x in L_1, y in L_2} $)

#v(1fr)
#text(size: 12pt, fill: gray, [Referencia: Manual de Imagen Institucional UMSS - pág. 26])