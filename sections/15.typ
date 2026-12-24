#import "@preview/fletcher:0.5.8" as f: diagram, edge, node

#let example-graph(incidence: false) = diagram(
  node-shape: f.shapes.circle,
  node-stroke: 0.6pt,
  node-inset: 4pt,
  {
    let p = ((0cm, 2cm), (2cm, 2cm),
      (2cm, 0cm), (0cm, 0cm))
    if incidence {
      edge(p.at(0), p.at(1), [a])
      edge(p.at(0), p.at(3), [b])
      edge(p.at(1), p.at(3), [c])
      edge(p.at(1), p.at(2), [d])
      edge(p.at(3), p.at(2), [e])
    } else {
      for (a, b) in ((0, 1), (1, 3), (3, 2)) {
        edge(p.at(a), p.at(b), "-|>")
      }
      for (a, b) in ((0, 3), (3, 0), (1, 2), (2, 1)) {
        edge(p.at(a), p.at(b), "-|>", bend: 15deg)
      }
    }
    for (i, point) in p.enumerate() { node(point, str(i + 1)) }
  },
)

== Матрица смежности.
$
A_(i j) = cases(
  1 & "если " (v_i, v_j) in E,
  0 & "если " (v_i, v_j) in.not E.
)
$

Преимущество в том, что можно за $O(1)$ определить, являются ли две вершины
смежными. Однако, если матрица смежности слишком разреженная, при этом
граф большой, то память расходуется слишком неэкономно (всегда $O(n^2)$).

#grid(
  columns: (1fr, 1fr),
  align: center + horizon,
  table(
    columns: 5, inset: 5pt, align: center,
    [], [1], [2], [3], [4],
    [1], [0], [1], [0], [1],
    [2], [0], [0], [1], [1],
    [3], [0], [1], [0], [0],
    [4], [1], [0], [1], [0],
  ),
  example-graph(),
)

== Матрица инцидентности
/ Матрицей инцидентности неориентированного графа: называется матрица $I$
  размера $|V| times |E|$, для которой $I_(i j) = 1$, если вершина $v_i$
  инцидентна ребру $e_j$, и $I_(i j) = 0$ в остальных случаях.

Матрица $I$ задаёт отображение из пространства рёбер в пространство вершин.
Каждое кратное ребро имеет свой столбец. Матрица занимает $O(|V| dot |E|)$ памяти.

#grid(
  columns: (1fr, 1fr),
  align: center + horizon,
  table(
    columns: 6, inset: 5pt, align: center,
    [], [a], [b], [c], [d], [e],
    [1], [1], [1], [0], [0], [0],
    [2], [1], [0], [1], [1], [0],
    [3], [0], [0], [0], [1], [1],
    [4], [0], [1], [1], [0], [1],
  ),
  example-graph(incidence: true),
)

== Списки смежности
У каждой вершины есть список соседей. Всего требуется $O(|V| + |E|)$ памяти.
В худшем случае для проверки смежности нужно просмотреть весь список вершины.

#grid(
  columns: (1fr, 1fr),
  align: center + horizon,
  table(
    columns: 2, inset: 5pt, align: center,
    [Вершина], [Соседи],
    [1], [2, 4],
    [2], [3, 4],
    [3], [2],
    [4], [1, 3],
  ),
  example-graph(),
)
