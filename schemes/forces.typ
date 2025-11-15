#import "@preview/cetz:0.4.2"

#let iso-scheme() = cetz.canvas({
  import cetz.draw: *

  let circ_radius = 3
  circle((-circ_radius, 0), radius: circ_radius, stroke: black, fill: orange)

  ortho({
    let r = 1
    let h = 10
    let sq = 0.707
    let rq = r * sq
    let dh = 5

    on-xy(z: -h / 2, {
      circle((0, 0), radius: r, stroke: black, fill: gray)
    })

    line(
      (-rq, rq, -h / 2),
      (rq, -rq, -h / 2),
      (rq, -rq, h / 2),
      (-rq, rq, h / 2),
      close: true,
      fill: gray,
      stroke: (thickness: 0.8pt, paint: gray),
    )

    on-xy(z: h / 2, {
      circle((0, 0), radius: r, stroke: black, fill: gray)
    })

    line((-rq, rq, -h / 2), (-rq, rq + 0.001, h / 2), stroke: black)
    line((rq, -rq, -h / 2), (rq, -rq, h / 2), stroke: black)

    let r = circ_radius

    on-xz({
      arc(
        (3, -circ_radius, 5),
        radius: r,
        start: -90deg,
        stop: 90deg,
        stroke: black,
      )
    })
  })
})
