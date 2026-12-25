// --- 1. DEFINICIÓN DE COLORES Y PALETAS ---
// Fuente: Manual de Marca UMSS [3] y adaptaciones de modo oscuro [4]

#let obtener_paleta(tema) = {
  // Azul Institucional y Rojo Autonomía (1928)
  let azul_umss = rgb("#003670")
  let rojo_umss = rgb("#E30613")
  let gris_umss = rgb("#999999")
  
  if tema == "oscuro" {
    (
      fondo: rgb("#000814"),        // Azul casi negro para descansar la vista
      texto: rgb("#FFF3B0"),        // Crema (alto contraste sin brillar tanto como el blanco)
      titulo: rgb("#FFFFFF"),
      primario: rgb("#003670"),
      //primario: rgb("#4da6ff"),     // Azul aclarado para fondo oscuro
      secundario: rgb("#E30613"),   // Rojo neón
      cajas: rgb("#1a1a1a"),        // Fondo bloques código
      borde_caja: rgb("#999999")
    )
  } else {
    // Modo Claro (Identidad Oficial)
    (
      fondo: rgb("#FFFFFF"),
      texto: rgb("#333333"),
      titulo: azul_umss,
      primario: azul_umss,
      secundario: rojo_umss,
      cajas: azul_umss.lighten(93%),
      borde_caja: azul_umss
    )
  }
}

// Fuentes: Uni Sans (Primaria) o alternativas seguras [5]
//#let fuente_principal = ("Uni Sans")
#let fuente_principal = ("DejaVu Sans")
//#let fuente_principal = ("Roboto")
//#let fuente_principal = ("Arial")

// --- 2. ELEMENTOS GRÁFICOS (FRACTALES) ---
// Genera los triángulos decorativos sin necesitar imágenes externas [2][3]
#let fractal_umss(colores, posicion) = {
  if posicion == "esquina_inf_izq" {
    place(bottom + left, box(width: 0pt, height: 0pt)[
      #place(dx: 0pt, dy: 0pt, polygon(fill: colores.primario.lighten(10%), (0pt,0pt), (120pt,0pt), (0pt,-120pt)))
      #place(dx: 0pt, dy: -40pt, polygon(fill: colores.secundario.lighten(10%), (0pt,0pt), (60pt,0pt), (0pt,-60pt)))
    ])
  } else if posicion == "esquina_sup_der" {
    place(top + right, box(width: 0pt, height: 0pt)[
      #place(dx: 0pt, dy: 0pt, polygon(fill: colores.primario.lighten(10%), (0pt,0pt), (-100pt,0pt), (0pt,100pt)))
    ])
  }
}

// --- 3. FUNCIÓN PRINCIPAL DE LA PLANTILLA ---
#let presentacion_umss(
  titulo: "Título de la Presentación",
  autor: "Nombre del Autor",
  facultad: "Facultad de Ciencias y Tecnología",
  carrera: none, // Opcional
  logo_umss: none,     // Ruta imagen
  logo_facultad: none, // Ruta imagen
  tema: "claro",       // "claro" u "oscuro"
  body
) = {
  
  let colores = obtener_paleta(tema)

  // Configuración de Página
  set page(
    paper: "presentation-16-9",
    margin: (x: 1.5cm, y: 1.5cm),
    fill: colores.fondo,
    
    // Fondo: Fractales geométricos (Marca de agua moderna) [3]
    background: context {
        // No ponemos fractales en diapositivas de título (se manejan aparte)
        fractal_umss(colores, "esquina_inf_izq")
        //fractal_umss(colores, "esquina_sup_der")
    },

    // Encabezado: Logotipo institucional pequeño
    header: context {
      if counter(page).get().first() > 1 {
        grid(
          columns: (1fr, auto),
          align: (left + horizon, right + horizon),
          
          // Barra decorativa superior
          place(right, rect(width: 100%, height: 6pt, fill: colores.primario)),
          
          // Título pequeño de rastreo
          pad(top: 15pt, left: 0cm, text(size: 10pt, fill: colores.primario.lighten(20%), upper(titulo))),
          
          // Logo UMSS pequeño (esquina derecha superior)
          if logo_umss != none {
             pad(top: 10pt, right: 0.5cm, image("template/Anexos/UMSS-horizontal.png", height: 20pt))
          } else {
             pad(top: 10pt, right: 0.5cm, text(weight: "bold", fill: colores.primario, "UMSS"))
          }
        )
      }
    },

    footer: context {
      if counter(page).get().first() > 1 {
        align(right, text(size: 10pt, fill: colores.texto.lighten(40%), counter(page).display("1 / 1")))
      }
    }
  )

  set text(font: fuente_principal, size: 22pt, fill: colores.texto, lang: "es")

  // --- COMPONENTES INTERNOS ---
  
  // Caja de fórmulas (Estilo Ingeniería)
  let formula_box(content) = align(center, rect(
    fill: if tema == "oscuro" { rgb("#ffffff").transparentize(90%) } else { colores.cajas },
    stroke: (left: 4pt + colores.secundario),
    radius: 4pt,
    inset: 1em,
    width: 95%,
    text(fill: if tema == "oscuro" { white } else { black }, content)
  ))

  // Bloque de Código
  let code_block(content) = rect(
    fill: if tema == "oscuro" { rgb("#111111") } else { luma(245) },
    stroke: 1pt + colores.primario.lighten(50%),
    radius: 5pt,
    width: 100%,
    inset: 15pt,
    align(left, text(font: "DejaVu Sans Mono", size: 16pt, fill: if tema == "oscuro" {white} else {rgb("#333")}, content))
  )

  // --- PORTADA (Slide 0) ---
  {
    set page(header: none, footer: none, margin: 0pt, background: none)

    align(center + horizon, rect(width: 100%, height: 100%, fill: colores.fondo, inset: 1.5cm)[
      
      // 1. JERARQUÍA DE LOGOS [1]
      #grid(
        columns: (1fr, 1fr),
        align: (left + horizon, right + horizon),
        gutter: 1cm,
        // Imagotipo UMSS (Dominante)
        if logo_umss != none { image("template/Anexos/UMSS-horizontal.png", height: 2cm) } else { text(size:40pt, weight:"bold", fill:colores.primario, "UMSS") },
        // Logo Facultad (Secundario)
        if logo_facultad != none { image("template/Anexos/FCYT-horizontal.png", height: 1.5cm) } else { text(size:30pt, fill:colores.texto, "Facultad") }
      )
      
      #v(1fr)
      
      // 2. TÍTULOS
      #text(size: 42pt, weight: "bold", fill: colores.titulo, titulo)
      #v(0.2em)
      #text(size: 24pt, fill: colores.secundario, facultad)
      #if carrera != none { linebreak(); text(size: 20pt, fill: colores.texto, carrera) }
      
      #v(1fr)
      
      // 3. FRACTAL CENTRAL (Decorativo)
      #grid(
        columns: (1fr, 1fr, 1fr),
        align(center, polygon(fill: colores.primario, (0pt,0pt), (40pt,0pt), (20pt,30pt))),
        align(center, polygon(fill: colores.secundario, (0pt,30pt), (40pt,30pt), (20pt,0pt))),
        align(center, polygon(fill: colores.primario, (0pt,0pt), (40pt,0pt), (20pt,30pt))),
      )
      
      #v(0.5em)
      #text(size: 18pt, weight: "medium", autor)
      
      // Eslogan Oficial [2]
      #v(1em)
      #text(size: 14pt, style: "italic", fill: colores.texto.lighten(30%), "Ciencia y conocimiento desde 1832")
    ])
  }

  // --- REGLAS DE TÍTULOS ---
  
  // Nivel 1: Portada de Sección (Transición)
  show heading.where(level: 1): it => {
    set page(header: none, fill: colores.primario, background: none) 
    set align(center + horizon)
    
    // Fractal gigante decorativo
    place(center + horizon, rect(width: 100%, height: 10pt, fill: white.transparentize(50%)))
    
    text(fill: white, size: 48pt, weight: "bold", it.body)
    v(1em)
    text(fill: white.transparentize(20%), size: 18pt, style: "italic", "UMSS")
  }

  // Nivel 2: Título de Diapositiva Normal
  show heading.where(level: 2): it => {
    pagebreak(weak: true)
    block(below: 1em)[
      #text(fill: colores.titulo, size: 30pt, weight: "bold", it.body)
      #v(0.2em)
      #line(length: 100%, stroke: 3pt + colores.secundario)
    ]
  }

  // Hack para exponer las funciones auxiliares al documento principal
  show math.equation.where(block: true): it => formula_box(it)
  show raw.where(block: true): it => code_block(it)

  body
}
