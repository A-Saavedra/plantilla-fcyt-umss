// lib.typ - Plantilla Institucional UMSS (Fiel al Manual de Marca)
#let theme-state = state("tema", "claro")

#let umss-stargazer(
  titulo: "",
  subtitulo: none,
  autor: "",
  facultad: "Facultad de Ciencias y Tecnología",
  logo_u: none, 
  logo_f: none, 
  tema: "claro", // "claro" u "oscuro"
  body
) = {
  theme-state.update(tema)

  // 1. COLORES OFICIALES (Manual de Marca)
  let paleta = if tema == "oscuro" {
    (
      fondo: rgb("#000814"),
      texto: rgb("#FFF3B0"),
      primario: rgb("#004A99"),   // Azul UMSS
      secundario: rgb("#E30613"), // Rojo Autonomía
      gris: rgb("#D1D3D4")       // Gris claro para contraste
    )
  } else {
    (
      fondo: rgb("#FFFFFF"),
      texto: rgb("#212121"),
      primario: rgb("#004A99"),   // Azul UMSS
      secundario: rgb("#E30613"), // Rojo Autonomía
      gris: rgb("#58595B")       // Gris institucional
    )
  }

  // 2. CONFIGURACIÓN DE PÁGINA (Respetando áreas de protección)
  set page(
    paper: "presentation-16-9",
    fill: paleta.fondo,
    margin: (top: 3cm, bottom: 1.8cm, x: 2cm),
    
    header: context {
      let headings = query(heading.where(level: 1).before(here()))
      let sec_actual = if headings.len() > 0 { headings.last().body } else { [] }
      
      block(width: 100%, inset: (top: 0.8cm))[
        #grid(
          columns: (1fr, 2fr, 1fr),
          align: horizon,
          // Área de protección para el logo de la Universidad
          if logo_u != none { align(left, image("template/Anexos/UMSS-horizontal.png", height: 35pt)) } else { [] },
          align(center)[
            #set text(size: 11pt, fill: paleta.primario, weight: "bold")
            UNIVERSIDAD MAYOR DE SAN SIMÓN
            #v(-0.6em)
            #text(size: 9pt, fill: paleta.gris, weight: "regular", facultad)
          ],
          // Área de protección para el logo de la Facultad
          if logo_f != none { align(right, image("template/Anexos/FCYT-horizontal.png", height: 35pt)) } else { [] }
        )
        #v(0.3em)
        #line(length: 100%, stroke: 1.5pt + paleta.primario)
        #set text(size: 10pt, fill: paleta.primario.lighten(20%))
        #h(1fr) #sec_actual
      ]
    },

    footer: context {
      block(width: 100%, inset: (bottom: 0.8cm))[
        #line(length: 100%, stroke: 0.5pt + paleta.gris)
        #set text(size: 10pt, fill: paleta.gris)
        #autor #h(1fr) #titulo #h(1fr) #counter(page).display("1 / 1", both: true)
      ]
    }
  )

  // 3. REGLAS TIPOGRÁFICAS (Basado en Uni Sans / DejaVu)
  set text(font: "DejaVu Sans", fill: paleta.texto, size: 22pt, lang: "es")

  // Título de Diapositiva (Nivel 2)
  show heading.where(level: 2): it => {
    pagebreak(weak: true)
    block(width: 100%, inset: (bottom: 0.5em))[
      #set text(fill: paleta.primario, size: 26pt, weight: "bold")
      #it.body
      #v(-0.4em)
      #line(length: 100%, stroke: 2pt + paleta.secundario)
    ]
  }

  // Portada Institucional
  if titulo != "" {
    set page(header: none, footer: none)
    align(center + horizon)[
      #if logo_u != none { image("template/Anexos/UMSS-horizontal.png", height: 90pt); v(1.5em) }
      #text(fill: paleta.primario, size: 40pt, weight: "bold", titulo)
      #v(0.2em)
      #text(fill: paleta.secundario, size: 24pt, weight: "medium", subtitulo)
      #v(3em)
      #text(size: 20pt, autor)
      #v(0.5em)
      #text(size: 14pt, fill: paleta.gris, "Cochabamba - Bolivia")
    ]
  }

  body
}

// Bloque para Fórmulas de Ingeniería (Contraste reforzado)
#let formula_umss(body) = context {
  let t = theme-state.get()
  let accent = if t == "oscuro" { rgb("#00B4D8") } else { rgb("#004A99") }
  align(center, block(
    fill: accent.lighten(95%),
    stroke: (left: 5pt + accent),
    inset: 1.2em, radius: 4pt, width: 90%,
    text(fill: black, body)
  ))

  
}
