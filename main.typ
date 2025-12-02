#import "schemes/forces.typ": iso-scheme, scheme_xy, scheme_xz, scheme_yz
#import "schemes/robot_movement.typ": stable_case

= Физическая модель

Будем рассматривать мяч с равномерной плотностью, с постоянными коэффициентами _трения скольжения_ и _трения покоя_ относительно ковролина (поля, на котором находятся робот и мяч) и силикона (материала, из которого отлит дрибблер -- устройство захвата мяча). Валик дрибблера считаем ровным, крутящимся с постоянной скоростью. Также будем считать что мяч касается только валика и пола.

Наша задача - удерживать мяч в захвате, поэтому в теоретической модели будем считать, что мяч находится в центре валика и силы, действующие на него, должны быть скомпенсированы так, чтобы он оставался в этом положении.

#align(center)[
  #pad(left: 0.5cm, right: 0.5cm)[
    #grid(
      columns: 3,
      gutter: 0.5cm,
      figure(
        image("images/robot_with_ball_1.jpeg"),
        caption: [Мяч в захвате, вид со стороны],
      ),
      scale(40%, reflow: true)[
        #iso-scheme()
      ],
      figure(
        image("images/robot_with_ball_2.jpeg"),
        caption: [Мяч в захвате, вид сбоку],
      ),
    )
  ]
]

Таким образом, на мяч действуют 5 сил:
- _Сила реакции опоры_ и _сила трения_ со стороны валика
- _Сила реакции опоры_ и _сила трения_ со стороны пола
- _Сила тяжести_

_Сила трения_ со стороны пола - _сила трения скольжения_, так как мяч явно проскальзывает относительно него. _Силу трения_ со стороны валика будем считать силой трения покоя - так как коэффициент трения высок и момент инерции валика меньше момента инерции мяча. Таким образом управляя скоростью вращения валика, мы будем считать, что мяч не проскальзывает относительно него.

#pagebreak()
== Уравнение сил
=== Векторная форма:

$ sum arrow(F) & = m arrow(a) $

$ arrow(N_1) + arrow(N_2) + arrow(F_(т р 1)) + arrow(F_(т р 2)) + m arrow(g) & = m arrow(a) quad (1) $

- $N_1$ и $F_(т р 1)$ - силы, действующие на мяч со стороны валика
$ |F_(т р 1)| <= |N_1| mu_1 $
- $N_2$ и $F_(т р 2)$ - силы, действующие на мяч со стороны пола
$ |F_(т р 2)| = |N_2| mu_2 $
- $m$ -- масса мяча
- $arrow(g)$ -- ускорение свободного падения, $arrow(a)$ -- ускорение мяча



#align(center)[
  #pad(left: -2cm, right: -2cm)[
    #grid(
      columns: 3,
      gutter: 0.5cm,
      figure(
        scheme_xy(),
        caption: [Проекция на плоскость XY],
      ),
      figure(
        scheme_xz(),
        caption: [Проекция на плоскость XZ],
      ),
      figure(
        scheme_yz(),
        caption: [Проекция на плоскость YZ],
      ),
    )
  ]
]

=== Координатная форма:
$
  (1) =>
  cases(
    N_1 sin alpha + |arrow(F_(т р 1))|_x + |arrow(F_(т р 2))|_x & = m a_x quad & -"проекция на ось x",
    |arrow(F_(т р 1))|_y + |arrow(F_(т р 2))|_y & = m a_y & -"проекция на ось y",
    N_2 - N_1 cos alpha + |arrow(F_(т р 1))|_z - m g & = m 0 & -"проекция на ось z",
  )
$

- $|F|_*$ -- проекция силы на ось $*$
- $alpha$ -- угол между вертикалью и плоскостью через ось вращения дрибблера и центр мяча (обозначено на чертеже). Этот угол нам известен

Сумма проекций сил на ось z равна нулю, так как проекций ускорения мяча на ось z равна нулю (мяч не движется вдоль оси z)

#pagebreak()
== Уравнение моментов сил
=== Векторная форма:

$ sum arrow(M) & = arrow(M_F_(т р 1)) + arrow(M_F_(т р 2)) $

$ sum arrow(M) & = arrow(R_1) times arrow(F_(т р 1)) + arrow(R_2) times arrow(F_(т р 2)) quad (2) $

Разложим момент сил $sum arrow(M)$ относительно текущей оси вращения на две составляющие:

$ sum arrow(M) = arrow(M_∥) + arrow(M_⊥) $

_1)_ $arrow(M_∥)$ - часть момента, параллельная $arrow(omega)$, меняет модуль угловой скорости, но не направление
$ M_∥ = J (d omega) / (d t) quad $
$ (d omega) / (d t) = M_∥ / J $

_2)_  $arrow(M_⊥)$ - часть, перпендикулярная $arrow(omega)$, меняет направление, но не модуль
$ arrow(M_⊥) = arrow(theta) dot |J arrow(omega)| $
$ M_⊥ = theta dot J omega $
$ theta = M_⊥ / (omega J) $


- $arrow(M_*)$ -- момент силы $*$
- $arrow(R_*)$ -- рычаг силы $arrow(F_(т р *))$, то есть вектор из центра мяча к точке ее приложения
- J -- момент инерции мяча
- $arrow(omega)$ -- скорость вращения мяча вокруг своей оси вращения; $(d omega) / (d t)$ - модуль углового ускорения мяча
- $arrow(theta)$ -- скорость изменения оси вращения мяча

В нашем случае считаем, что центр мяча покоится относительно робота, значит через него проходит ось вращения и $J = 2/5 m R^2$ (момент инерции равномерного шара для оси симметрии, проходящей через его центр)

=== Координатная форма:
$
  arrow(M) = arrow(r) times arrow(F)
  =>
  cases(
    M_x = y F_z - z F_y,
    M_y = z F_x - x F_z,
    M_z = x F_y - y F_x,
  )
$

$
  cases(
    R_1_x = - R sin alpha,
    R_1_y = 0,
    R_1_z = R cos alpha,
  ) quad cases(
    R_2_x = 0,
    R_2_y = 0,
    R_2_z = R,
  )
$

Далее $F_(т р 1)$ и $F_(т р 2)$ заменены на $F_1$ и $F_2$ соответственно (для компактности)

$
  (2) =>
  cases(
    |sum arrow(M)|_x & = (R_1_y F_1_z - R_1_z F_1_y) + (R_2_y F_2_z - R_2_z F_2_y),
    |sum arrow(M)|_y & = (R_1_z F_1_x - R_1_x F_1_z) + (R_2_z F_2_x - R_2_x F_2_z),
    |sum arrow(M)|_z & = (R_1_x F_1_y - R_1_y F_1_x) + (R_2_x F_2_y - R_2_y F_2_x),
  ) =>
$


$
  => cases(
    |sum arrow(M)|_x & = (0 dot F_1_z - R_1_z F_1_y) + (0 dot F_2_z - R_2_z F_2_y),
    |sum arrow(M)|_y & = (R_1_z F_1_x - R_1_x F_1_z) + (R_2_z F_2_x - 0 dot F_2_z),
    |sum arrow(M)|_z & = (R_1_x F_1_y - 0 dot F_1_x) + (0 dot F_2_y - 0 dot F_2_x),
  ) =>
$

$
  => cases(
    |sum arrow(M)|_x & = - R_1_z F_1_y - R_2_z F_2_y,
    |sum arrow(M)|_y & = R_1_z F_1_x - R_1_x F_1_z + R_2_z F_2_x,
    |sum arrow(M)|_z & = R_1_x F_1_y,
  )
$

#pagebreak()
= Решение для стационарного случая

"Стационарным случаем" будем считать перемещение робота и мяча, когда их абсолютные скорости неподвижны в рассматриваемых осях XYZ, привязанных к роботу. То есть робот может не только стоять на месте или ехать с постоянной скоростью, но и вращаться вокруг некоторого неподвижного центра вращения (сохраняя угол между направлениями на мяч и на центр вращения)


#align(center)[
  #pad(left: 3cm, right: 3cm)[
    #grid(
      columns: 1,
      gutter: 0.5cm,
      figure(
        stable_case(),
        caption: [Пример вращения робота вокруг неподвижного центра в "стационарном случае"],
      ),
    )
  ]
]


Заметим, что в стационарном случае:

- ускорение мяча $arrow(a)$ является центростремительным ускорением (иначе скорость мяча изменялась бы по модулю) и коллинеарно направлению на центр вращения робота
$ arrow(a) = arrow(r) theta^2 $
- $arrow(M_∥)=0$, так как угловая скорость вращения мяча не меняется по модулю
$ sum arrow(M) = arrow(M_⊥) = arrow(theta) dot J omega $
- $arrow(M_⊥)$ параллельна вертикальной оси, так как $theta$ совпадает с угловой скоростью вращения робота (иначе ось вращения мяча не была бы фиксированной относительно робота)
$ |sum arrow(M)|_x = |sum arrow(M)|_y = 0 $
$ |sum arrow(M)|_z = |arrow(M_⊥)| = |arrow(theta)|_z dot J omega $

Применим для системы со страницы 4:
$
  (3) => cases(
    |sum arrow(M)|_x & = - R_1_z F_1_y - R_2_z F_2_y & =0,
    |sum arrow(M)|_y & = R_1_z F_1_x - R_1_x F_1_z + R_2_z F_2_x & =0,
    |sum arrow(M)|_z & = R_1_x F_1_y,
  ) =>
$


Имея эти уравнения, координатную форму для уравнения сил со стр. 2 получим условия корректности такого движения в "стационарном" случае.

$
  cases(
    N_2 - N_1 cos alpha + F_1_z - m g & = 0,
    R_1_z F_1_y + R_2_z F_2_y & =0,
    R_1_z F_1_x - R_1_x F_1_z + R_2_z F_2_x & = 0,
    ,
    N_1 sin alpha + F_1_x + F_2_x & = m a_x,
    F_1_y + F_2_y & = m a_y,
    R_1_x F_1_y & = |sum arrow(M)|_z,
  )
$

$
  cases(
    mu_2 sqrt(F^2_2_x + F^2_2_y + 0^2) - N_1 cos alpha + F_1_z - m g & = 0,
    R cos alpha dot F_1_y + R F_2_y & =0 & | :R,
    R cos alpha dot F_1_x - (- R sin alpha) dot F_1_z + R F_2_x & = 0 & | :R,
    ,
    N_1 sin alpha + F_1_x + F_2_x & = m a_x,
    F_1_y + F_2_y & = m a_y & | text("вычтем строку 2"),
    - R sin alpha dot F_1_y & = |sum arrow(M)|_z quad,
  )
$

$
  cases(
    mu_2 sqrt(F^2_2_x + F^2_2_y) - N_1 cos alpha + F_1_z - m g & = 0,
    cos alpha dot F_1_y + F_2_y & =0,
    cos alpha dot F_1_x + sin alpha dot F_1_z + F_2_x & = 0,
    ,
    N_1 sin alpha + F_1_x + F_2_x & = m a_x,
    (1-cos alpha)F_1_y & = m a_y,
    - R sin alpha dot F_1_y & = |sum arrow(M)|_z,
  )
$

Рассмотрим связь $a_y$ и $|sum arrow(M)|_z$ через уравнения в последних двух строках:

$
  cases(
    (1-cos alpha)F_1_y & = m a_y,
    - R sin alpha dot F_1_y & = |sum arrow(M)|_z,
  ) quad => quad (m a_y) / (1-cos alpha) = F_1_y = (|sum arrow(M)|_z) / (- R sin alpha)
$

$arrow(a) = arrow(theta) times (arrow(theta) times arrow(r_(о б)))$
- $arrow(theta)$ -- скорость изменения оси вращения мяча $|arrow(theta)|_z = +/\ theta => |arrow(theta)|^2_z = theta^2$
- $arrow(r_(о б))$ -- вектор из центра вращения в мяч
$
  cases(
    |arrow(theta) times arrow(r_(о б))|_x = 0 dot 0 - |arrow(theta)|_z dot r_(о б_y) & = - |arrow(theta)|_z r_(о б_y),
    |arrow(theta) times arrow(r_(о б))|_y = |arrow(theta)|_z dot r_(о б_x) - 0 dot 0 & = |arrow(theta)|_z r_(о б_x),
    |arrow(theta) times arrow(r_(о б))|_z = 0 dot r_(о б_y) - 0 dot r_(о б_x) & =0,
  )
$
$
  cases(
    a_x = 0 dot 0 - |arrow(theta)|_z dot |arrow(theta)|_z r_(о б_x) & = - theta^2 r_(о б_x),
    a_y = |arrow(theta)|_z dot (- |arrow(theta)|_z r_(о б_y)) - 0 dot 0 & = - theta^2 r_(о б_y),
    a_z = 0 dot |arrow(theta)|_z r_(о б_x) - 0 dot (-|arrow(theta)|_z r_(о б_y)) & = 0,
  ) quad <=> quad arrow(a) = - theta^2 arrow(r_(о б))
$

#pagebreak()
$
  cases(
    m a_y dot R sin alpha = - |sum arrow(M)|_z (1 - cos alpha),
    a_y = -theta^2 dot r_(о б_y),
    |sum arrow(M)|_z = |arrow(theta)|_z dot J omega,
    J = 2/5 m R^2
  ) quad =>
$
$
  => quad
  m (-theta^2 dot r_(о б_y)) R sin alpha = - (|arrow(theta)|_z (2/5 m R^2) omega) (1 - cos alpha)
  quad =>
$
$
  => quad
  |arrow(theta)|_z dot r_(о б_y) = omega dot (2 (1 - cos alpha))/ (5 sin alpha) R
$
