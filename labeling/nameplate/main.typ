#let display_position_marks = sys.inputs.at("regmarks", default: "false") == "true"
#let inverted = sys.inputs.at("inverted", default: "true") == "true"

// above C14 socket: max. 40mm height
#let page_size = (
  width: 80mm,
  height: 40mm,
  trim: 2mm,
)

// A5 paper
#let page_size_print = (
  width: 297mm/2,
  height: 210mm,
)

#let regmark = (
  margin: 10mm,
  page_margin: (
    x: (page_size_print.width - page_size.width) / 2,
    y: (page_size_print.height - page_size.height) / 2,
  ),
  overlap: 0mm,
)


#set page(
  width: if display_position_marks == true { page_size_print.width } else { page_size.width + 2*page_size.trim },
  height: if display_position_marks == true { page_size_print.height } else { page_size.height + 2*page_size.trim },
  margin: if display_position_marks == true { regmark.page_margin } else { 0mm },
)

#let position_mark() = {
  let line_width = 0.3mm
  let size = 20mm

  place(
    right + top,
    line(length: size, stroke: (paint: cmyk(0%, 0%, 0%, 100%), thickness: line_width)),
  )

  rotate(90deg, place(
    left + top,
    line(length: size, stroke: (paint: cmyk(0%, 0%, 0%, 100%), thickness: line_width)),
  ))
}


#let render_page() = {
  // page background color
  place(
    top + left,
    rect(
      width: page_size.width + 2*page_size.trim,
      height: page_size.height + 2*page_size.trim,
      fill: if inverted == true { black } else { white },
    ),
  )

  if display_position_marks == true {
    let mark_square = 5mm

    // cut outline
    place(
      top + left,
      dx: page_size.trim,
      dy: page_size.trim,
      rect(
        width: page_size.width,
        height: page_size.height,
        stroke: (paint: cmyk(50%, 100%, 0%, 0%), thickness: 0.1mm)
      ),
    )

    // plotter registration marks
    place(
      top + left,
      dx: -regmark.page_margin.x + regmark.margin,
      dy: -regmark.page_margin.y + 10mm,
      square(size: mark_square, fill: cmyk(0%, 0%, 0%, 100%)),
    )

    place(
      top + left,
      dx: -regmark.page_margin.x - regmark.margin,
      dy: -regmark.page_margin.y + 10mm,
      position_mark(),
    )

    place(
      top + left,
      dx: -regmark.page_margin.x + regmark.margin,
      dy: -regmark.page_margin.y + page_size_print.height - 10mm,
      rotate(180deg, position_mark()),
    )

    // manual cutting registration marks
    let cut_mark_len = 10mm
    let cut_mark_width = 0.3mm
    let cut_mark_margin = 3mm

    place(
      top + right,
      dx: -cut_mark_margin,
      dy: page_size.trim,
      line(length: cut_mark_len, stroke: (paint: cmyk(0%, 0%, 0%, 100%), thickness: cut_mark_width)),
    )
    place(
      top + left,
      dx: page_size.width + 2*page_size.trim + cut_mark_margin,
      dy: page_size.trim,
      line(length: cut_mark_len, stroke: (paint: cmyk(0%, 0%, 0%, 100%), thickness: cut_mark_width)),
    )

    place(
      top + right,
      dx: -cut_mark_margin,
      dy: page_size.trim + page_size.height,
      line(length: cut_mark_len, stroke: (paint: cmyk(0%, 0%, 0%, 100%), thickness: cut_mark_width)),
    )
    place(
      top + left,
      dx: page_size.width + 2*page_size.trim + cut_mark_margin,
      dy: page_size.trim + page_size.height,
      line(length: cut_mark_len, stroke: (paint: cmyk(0%, 0%, 0%, 100%), thickness: cut_mark_width)),
    )

    place(
      top + left,
      dx: page_size.trim,
      dy: -cut_mark_margin,
      rotate(-90deg, place(
        left + top,
        line(length: cut_mark_len, stroke: (paint: cmyk(0%, 0%, 0%, 100%), thickness: cut_mark_width)),
      ))
    )
    place(
      top + left,
      dx: page_size.trim,
      dy: page_size.height + 2*page_size.trim + cut_mark_margin,
      rotate(-90deg, place(
        right + top,
        line(length: cut_mark_len, stroke: (paint: cmyk(0%, 0%, 0%, 100%), thickness: cut_mark_width)),
      ))
    )

    place(
      top + left,
      dx: page_size.trim + page_size.width,
      dy: -cut_mark_margin,
      rotate(-90deg, place(
        left + top,
        line(length: cut_mark_len, stroke: (paint: cmyk(0%, 0%, 0%, 100%), thickness: cut_mark_width)),
      ))
    )
    place(
      top + left,
      dx: page_size.trim + page_size.width,
      dy: page_size.height + 2*page_size.trim + cut_mark_margin,
      rotate(-90deg, place(
        right + top,
        line(length: cut_mark_len, stroke: (paint: cmyk(0%, 0%, 0%, 100%), thickness: cut_mark_width)),
      ))
    )
  }

  // actual content
  let margin = 3mm
  let logo_w = 17mm
  let border_color = if inverted == true { white } else { black }

  set text(
    font: "Elms Sans",
    size: 12pt,
    fill: if inverted == true { white } else { black },
  )
  set par(
    leading: 0.80em,
    spacing: 0.80em,
  )

  place(
    left + top,
    block(
      height: page_size.height,
      width: page_size.width,
      place(
        dx: page_size.width - logo_w - margin + page_size.trim,
        dy: margin + page_size.trim,
        image(
          width: logo_w,
          height: auto,
          if inverted == true { "assets/chaosknoten-white.svg" } else { "assets/chaosknoten-black.svg" },
        ),
      )
    )
  )

  place(
    left + top,
    block(
      height: page_size.height,
      width: page_size.width,
      place(
        left + top,
        dx: margin + page_size.trim + 4mm,
        dy: margin + page_size.trim - 2.5mm,
        [
          #text(
            font: "Birthstone",
            size: 24pt,
            "Chaos-Manufaktur",
          )
        ],
      )
    )
  )

  place(
    left + top,
    block(
      height: page_size.height,
      width: page_size.width - 2*margin,
      place(
        left + top,
        dx: margin + page_size.trim,
        dy: margin + page_size.trim + 8.5mm,
        [
          #set par(leading: 0.6em)
          #text(
            weight: "semibold",
            size: 15pt,
            "c3lingo Interpreter Desk",
          )
        ],
      )
    )
  )

  place(
    left + top,
    block(
      height: page_size.height,
      width: page_size.width,
      place(
        left + top,
        dx: margin + page_size.trim + 0mm,
        dy: margin + page_size.trim + 15mm,
        [
          #set par(leading: 0.6em, spacing: 0.6em)
          #set box(stroke: border_color, outset: 3pt)
          #table(
            columns: 2,
            gutter: 0.3em,
            stroke: none,
            inset: (x: 0em, y: 0.3em),
            [Power:#h(0.4em)], [#box(width: 12em, [120--230 V\~, 50 VA max.])] ,
            [Audio:#h(0.4em)], [#box(width: 12em, [Balanced line (+4 dBu)])] ,
          )
          Mfg. Date: #box(width: 3.5em, height: 0.7em, fill: white)
          #h(0.4em) Serial: #box(width: 4em, height: 0.7em, fill: white)
        ],
      )
    )
  )
}



#if display_position_marks == true {
  place(
    left + top,
    dx: 0mm,
    render_page(),
  )
} else {
  render_page()
}
