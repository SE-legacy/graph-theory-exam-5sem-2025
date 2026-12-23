#import "@preview/fletcher:0.5.8": diagram, edge, node, shapes

= №2. Прикладные задачи. Веб-граф, сети, кластеризация, де Брёйн, дороги, деревья решений, автоматы.

*3 дома и 3 колодца.*
Можно ли соединить каждый дом с каждым колодцем без пересечений?
Нет: $K_(3,3)$ непланарен.\
*Веб-граф.*
Вершины --- сайты, дуга $A -> B$ --- ссылка из $A$ в $B$. Разрежен:
$abs(E) <= c abs(V)$ ($c = "const"$); характерны неравномерное распр-е степеней
и короткие пути между достижимыми вершинами.\
*Граф де Брёйна.*
Кратч. циклич. послед-ть $B(n,k)$ над $n$ буквами со всеми $n^k$ $k$-мерами.
Длина $>= n^k$ (один $k$-мер на позицию). Де Брёйн (1946): длина $n^k$
достижима; кол-во послед-тей --- $(n!)^(n^(k-1)) \/ n^k$.\
*Два построения:*
$k$-меры --- вершины, связаны дугой при совпадении их суффикса и префикса
длины $k-1$ $=>$ гамильтонов цикл. У *де Брёйна* вершины --- $(k-1)$-меры,
$k$-мер --- дуга от его префикса к суффиксу $=>$ эйлеров цикл. Он сущ.,
т.к. вход. и исход. степени равны $n$.

#grid(
  columns: (1fr, 1fr),
  column-gutter: 2mm,
  align: center + top,
  text(size: 6.5pt, diagram(
    node-shape: shapes.circle, node-stroke: .45pt, node-inset: 1pt,
    {
      let words = ("101", "010", "001", "000", "100", "110", "111", "011")
      let points = words.enumerate().map(((i, word)) => {
        let angle = (i - .5) * 45deg
        (14mm * calc.sin(angle), 11mm * calc.cos(angle))
      })
      for (word, pos) in words.zip(points) { node(pos, word, name: label("h" + word)) }
      let arc(a, b, ..style) = edge(label("h" + a), label("h" + b), "-|>", ..style)
      let cycle = ("000", "001", "010", "101", "011", "111", "110", "100", "000")
      for (a, b) in cycle.slice(0, -1).zip(cycle.slice(1)) { arc(a, b, stroke: .9pt) }
      for (a, b) in (("001", "011"), ("011", "110"), ("110", "101"), ("010", "100"), ("100", "001")) {
        arc(a, b, stroke: .35pt)
      }
      arc("101", "010", bend: -31deg, stroke: .35pt)
      arc("111", "111", bend: 125deg, loop-angle: 205deg, stroke: .35pt)
      arc("000", "000", bend: -125deg, loop-angle: 155deg, stroke: .35pt)
    },
  )),
  text(size: 6.5pt, diagram(
    node-shape: shapes.circle, node-stroke: .45pt, node-inset: 1pt,
    edge-stroke: .55pt,
    {
      node((0mm, 10mm), [10], name: <d10>)
      node((13mm, 0mm), [00], name: <d00>)
      node((0mm, -10mm), [01], name: <d01>)
      node((-13mm, 0mm), [11], name: <d11>)
      edge(<d00.south-east>, <d00.north-east>, "-|>", [000], bend: -150deg, label-side: left, label-sep: 1.5pt)
      edge(<d00>, <d01>, "-|>", [001], label-side: left, label-sep: 1.5pt)
      edge(<d01>, <d10>, "-|>", [010], bend: 22deg, label-side: left, label-sep: 1.5pt)
      edge(<d10>, <d01>, "-|>", [101], bend: 22deg, label-side: left, label-sep: 1.5pt)
      edge(<d01>, <d11>, "-|>", [011], label-side: left, label-sep: 1.5pt)
      edge(<d11.north-west>, <d11.south-west>, "-|>", [111], bend: -150deg, label-side: left, label-sep: 1.5pt)
      edge(<d11>, <d10>, "-|>", [110], label-side: left, label-sep: 1.5pt)
      edge(<d10>, <d00>, "-|>", [100], label-side: left, label-sep: 1.5pt)
    },
  )),
)

*Биоинформатика.*
Сборка генома из ридов (коротких строк над A,C,G,T): в графе, где риды --- вершины, ищут гамильтонов цикл; П. Певзнер (1986) на основе графа де Брёйна ускорил процесс сборки. В совр. подходе $k$-меры обычно значительно короче исходных ридов.\
*Граф дорог.*
Цифровая карта из топологич. связанных дуг и узлов, св-ва которых передают маршруты и движ-е транспорта.\
*Дерево решений.*
Внутр. узлы --- проверки признаков, ветви --- исходы, листья --- прогноз (класс/значение).\
*Автомат.*
Вершины --- состояния, помеченные дуги --- переходы по символам; слово принято, если путь из нач. состояния кончается в допускающем.
