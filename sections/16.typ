#import "@preview/fletcher:0.5.8" as f: diagram, edge, node

== Обход в ширину (BFS)

Массив `used[1:n]`. Граф задается списками смежности `Adj[v]`. До начала работы алгоритма

```
for v in V
  used[v] = 0
```

Помечаем начальную вершину и помещаем её в очередь. Извлекаем из очереди
вершину $u$. Всех её непосещённых соседей помечаем и добавляем в очередь.

Обход заканчивается только тогда, когда очередь пуста.

```
void bfs(v) {
  used[v] = 1;
  push (q, v); // q - очередь
  while (!empty[q]) {
    pop(q, u);
    for (w in Adj[u]) {
      if (!used[w]) {
        used[w] = 1;
        push(q, w);
      }
    }
  }
}
```

*Пример.* Начинаем обход из вершины $1$. После её извлечения в очереди
оказываются вершины $2, 3, 8$. При обработке вершины $3$ добавляем $4$
и $7$ в конец очереди, поэтому сначала извлекаем $8$. В столбце `out`
указан порядок извлечения вершин.

#grid(
  columns: (1fr, auto),
  column-gutter: 14pt,
  align: horizon + center,
  diagram(
    node-shape: f.shapes.circle,
    node-stroke: 0.6pt,
    node-inset: 4pt,
    {
      let points = ((0cm, 0cm), (1cm, 1cm), (2cm, 0cm),
        (3cm, 1cm), (4cm, 1cm), (4cm, -1cm),
        (3cm, -1cm), (1cm, -1cm))
      for (a, b) in ((0, 1), (0, 2), (0, 7), (2, 3), (2, 6),
        (3, 4), (4, 5), (5, 6)) {
        edge(points.at(a), points.at(b))
      }
      for (i, p) in points.enumerate() { node(p, str(i + 1)) }
    },
  ),
  table(
    columns: 3,
    stroke: 0.5pt,
    inset: (x: 5pt, y: 2pt),
    align: left,
    table.header([`used`], [Очередь], [`out`]),
    [`00000000`], [---], [---],
    [`10000000`], [1], [---],
    [`11100001`], [2, 3, 8], [1],
    [`11100001`], [3, 8], [1, 2],
    [`11110011`], [8, 4, 7], [1, 2, 3],
    [`11110011`], [4, 7], [1, 2, 3, 8],
    [`11111011`], [7, 5], [1, 2, 3, 8, 4],
    [`11111111`], [5, 6], [1, 2, 3, 8, 4, 7],
    [`11111111`], [6], [1, 2, 3, 8, 4, 7, 5],
    [`11111111`], [---], [1, 2, 3, 8, 4, 7, 5, 6],
  ),
)

== Обход в глубину (DFS)

*Рекурсивный обход*

```
for v in V
  used[v] = 0

void dfs(v) {
  used[v] = 1
  for u in Adj[v] {
    if (!used[u])
      dfs(u)
  }
}
```

*Нерекурсивный обход*

```
void dfs(v) {
  used[v] = 1
  push(s, v)
  while (!empty(s)) {
    top(s, u)
    if exists w in Adj[u] and used[w] = 0 {
      used[w] = 1
      push(s, w)
    }
    else {
      pop(s)
    }
  }
}
```

*Пример.* Обойдём в глубину тот же граф, начиная с вершины $1$.
Верхний элемент стека записан слева.

#align(center)[
  #table(
    columns: 3,
    stroke: 0.5pt,
    inset: (x: 7pt, y: 2pt),
    align: left,
    table.header([`used`], [Стек $s$], [Экран]),
    [`00000000`], [---], [---],
    [`10000000`], [1], [1],
    [`11000000`], [2, 1], [1, 2],
    [`11000000`], [1], [1, 2],
    [`11100000`], [3, 1], [1, 2, 3],
    [`11110000`], [4, 3, 1], [1, 2, 3, 4],
    [`11111000`], [5, 4, 3, 1], [1, 2, 3, 4, 5],
    [`11111100`], [6, 5, 4, 3, 1], [1, 2, 3, 4, 5, 6],
    [`11111110`], [7, 6, 5, 4, 3, 1], [1, 2, 3, 4, 5, 6, 7],
    [`11111110`], [6, 5, 4, 3, 1], [1, 2, 3, 4, 5, 6, 7],
    [`11111110`], [5, 4, 3, 1], [1, 2, 3, 4, 5, 6, 7],
    [`11111110`], [4, 3, 1], [1, 2, 3, 4, 5, 6, 7],
    [`11111110`], [3, 1], [1, 2, 3, 4, 5, 6, 7],
    [`11111110`], [1], [1, 2, 3, 4, 5, 6, 7],
    [`11111111`], [8, 1], [1, 2, 3, 4, 5, 6, 7, 8],
    [`11111111`], [1], [1, 2, 3, 4, 5, 6, 7, 8],
    [`11111111`], [---], [1, 2, 3, 4, 5, 6, 7, 8],
  )
]

== Обход в глубину в три цвета

Цвета вершин: белый (вершина не посещена), серый (посещена, но не обработана
до конца), черный (обработка завершена). Метки времени ($d$ --- вершина $u$
открывается (становится серой), $f$ --- вершина $u$ закрывается
(становится черной)). $pi[u]$ дает нам предшественника вершины.

```
DFS(G):
  for u in V(G):
    color[u] = WHITE
    pi[u] = NIL
  time = 0
  for u in V(G):
    if color[u] == WHITE:
      DFS_VISIT(u)
def DFS_VISIT(u):             // Открыта белая вершина u
    color[u] = GRAY
    time += 1
    d[u] = time
    for v in Adj[u]:          // Исследование ребра (u, v)
        if color[v] == WHITE:
            pi[v] = u
            DFS_VISIT(v)
    color[u] = BLACK          // Завершение
    time += 1
    f[u] = time
```

== Нахождение компонент связности

Для подсчёта компонент связности можно использовать и DFS, и BFS.
$k$ --- число компонент связности.

```
k = 0;
for (v in V)
  if (!used[v]) {
    k++;
    dfs(v);
  }
```

== Поиск кратчайших путей

Поиск кратчайших путей можно реализовать с помощью *обхода в ширину в три
цвета.* При первом посещении вершины $v$ из $u$ записываем расстояние
$d[v] = d[u] + 1$ и предшественника $pi[v] = u$.

```
def BFS(G, s):
    for u in V(G):
        color[u] = WHITE
        d[u] = inf
        pi[u] = NIL

    color[s] = GRAY
    d[s] = 0
    queue = [s]

    while queue:
        u = queue.pop_front()
        for v in Adj[u]:
            if color[v] == WHITE:
                color[v] = GRAY
                d[v] = d[u] + 1
                pi[v] = u
                queue.push_back(v)
        color[u] = BLACK
```

Чтобы вывести путь из $s$ в $v$, сначала выводим путь до предшественника
$pi[v]$, затем саму вершину $v$. Массив `pi` получен при обходе BFS из
источника $s$. Если $v = s$, выводим $s$. Если $v != s$ и
предшественника нет, путь отсутствует.

```
func print_path(G, s, v) {
  if (v == s) {
    print s
  } else if (pi[v] == nil) {
    print "Путь из" s "в" v "отсутствует"
  } else {
    print_path(G, s, pi[v])
    print v
  }
}
```
*Пример.* После обхода в ширину из вершины $1$ получаем массив предшественников.

#align(center)[
  #table(
    columns: 9,
    stroke: 0.5pt,
    align: center,
    [$v$], [1], [2], [3], [4], [5], [6], [7], [8],
    [$pi[v]$], [NIL], [1], [1], [3], [4], [7], [3], [1],
  )
]

Кратчайший путь из $1$ в $6$ --- $1 -> 3 -> 7 -> 6$.

== Топологическая сортировка

Топологическая сортировка ориентированного графа --- линейное упорядочение его
вершин, при котором для любого ребра $(u, v)$ вершина $u$ стоит раньше, чем $v$.
Она возможна только для ориентированных ациклических графов (DAG). Если в графе
есть цикл, порядок построить невозможно.

*Алгоритм топологической сортировки через DFS*

```
func topologicalSortDFS(G):
  WHITE = 0; GRAY = 1; BLACK = 2
  color = массив WHITE размера n
  result = []
  has_cycle = false
  for u in G:
    if color[u] == WHITE:
      dfs(u)
      if has_cycle:
        return "Граф содержит цикл"
  reverse(result)
  return result

func dfs(u):
  color[u] = GRAY
  for v in adj[u]:
    if color[v] == GRAY:
      has_cycle = true
      return
    if color[v] == WHITE:
      dfs(v)
      if has_cycle:
        return
  color[u] = BLACK
  result.append(u)
```

*Алгоритм Кана топологической сортировки*

Сначала в очередь попадают все вершины с нулевой входящей степенью. Извлекаем
вершину $u$, добавляем её в результат и для каждой дуги $(u, v)$ уменьшаем
входящую степень $v$ на единицу. Как только она становится равной нулю,
добавляем $v$ в очередь.

```
func topologicalSort(G):
  in_degree = массив нулей размера n // входящие степени
  for u in G:
    for v in adj[u]:
      in_degree[v] += 1
  queue = все вершины с in_degree == 0
  result = []
  while !queue.empty:
    u = queue.pop()
    result.append(u)
    for v in adj[u]:
      in_degree[v] -= 1
      if in_degree[v] == 0:
        queue.push(v)
  if len(result) != n:
    return "Граф содержит цикл"
  return result
```

Если $"len"("result") != n$, то граф имеет цикл.

*Пример.* Вначале только у вершины $0$ входящая степень равна нулю. После её
обработки в очередь попадают $1$ и $2$. Вершина $3$ попадёт в очередь только
после обработки обеих вершин.

`in_degree = [0, 1, 1, 2, 1, 1]`\
`queue[0]`

#grid(
  columns: (1fr, auto),
  column-gutter: 16pt,
  align: horizon + center,
  diagram(
    node-shape: f.shapes.circle,
    node-stroke: 0.6pt,
    node-inset: 4pt,
    {
      let points = ((0cm, 0cm), (1cm, 1cm), (1cm, -1cm),
        (2cm, 0cm), (3cm, 1cm), (3cm, -1cm))
      for (a, b) in ((0, 1), (0, 2), (1, 3), (2, 3), (3, 4), (3, 5)) {
        edge(points.at(a), points.at(b), "-|>")
      }
      for (i, p) in points.enumerate() { node(p, str(i)) }
    },
  ),
  table(
    columns: 3,
    stroke: 0.5pt,
    inset: 5pt,
    align: left,
    table.header([`queue`], [`in_degree`], [`result`]),
    [1, 2], [0 0 0 2 1 1], [0],
    [2], [0 0 0 1 1 1], [0, 1],
    [3], [0 0 0 0 1 1], [0, 1, 2],
    [4, 5], [0 0 0 0 0 0], [0, 1, 2, 3],
    [5], [0 0 0 0 0 0], [0, 1, 2, 3, 4],
    [---], [0 0 0 0 0 0], [0, 1, 2, 3, 4, 5],
  ),
)

== Построение стягивающего дерева

$ G = (V, E), quad (V, T), quad T subset.eq E $

При обходе в глубину из вершины $u$ переходим в ещё не посещённую вершину $v$.
Запоминаем $u$ как предшественника $v$ и включаем ребро $(u, v)$ в $T$.
Так в связном неориентированном графе получаем стягивающее дерево $(V, T)$.

```
for (w in Adj[u])
  if (!used[w]) {
    T = T + (u, w);
    dfs(w);
  }
```

*Пример.* Для графа из примеров обхода получаем следующие рёбра стягивающего
дерева при старте из вершины $1$.

- DFS: $(1, 2), (1, 3), (3, 4), (4, 5), (5, 6), (6, 7), (1, 8)$.
- BFS: $(1, 2), (1, 3), (1, 8), (3, 4), (3, 7), (4, 5), (7, 6)$.

== Проверка на ацикличность

*Ориентированный граф.* В алгоритме Кана признак цикла является
$"len"("result") != n$, а при обходе в глубину дуга в серую вершину.

*Неориентированный граф.* При просмотре соседей пропускаем родителя, чтобы не
возвращаться по тому же ребру. Если встречаем другую серую вершину, найден цикл.

```
func hasCycleUndirected(G, n):
  WHITE = 0; GRAY = 1; BLACK = 2
  color = массив WHITE размера n
  for u in range(n):
    if color[u] == WHITE:
      if dfs(u, -1):
        return true // цикл найден
  return false       // граф - лес (ацикличен)

func dfs(u, parent):
  color[u] = GRAY
  for v in adj[u]:
    if v == parent:
      continue // не идём обратно по тому же ребру
    if color[v] == GRAY:
      return true // нашли цикл
    if color[v] == WHITE:
      if dfs(v, u):
        return true
  color[u] = BLACK
  return false
```

== Проверка графа на двудольность

Обходим неориентированный граф в ширину, начальную вершину красим в цвет $0$.
Каждого неокрашенного соседа красим в противоположный цвет и добавляем в
очередь. Если концы ребра окрашены одинаково, в графе есть нечётный цикл и граф
не двудольный. Повторяем обход из каждой ещё не окрашенной вершины.

```
func isBipartite(G):
  color = массив из -1 размера n // -1 = не покрашена, 0 и 1 - цвета
  for start in range (n):
    if color[start] != -1:
      continue
    color[start] = 0
    queue = [start]
    while !queue.empty:
      u = queue.pop()
      for v in adj[u]:
        if color[v] == -1:
          color[v] = 1 - color[u] // красим в противоположный цвет
          queue.push(v)
        else if color[v] == color[u]:
          return false // конфликт - есть нечётный цикл
  return true
```

== Построение множества фундаментальных циклов

*Фундаментальный цикл* --- это простой цикл, который образуется, когда
фиксированному остовному дереву связного графа добавляется ровно одно ребро из
самого графа, не входящее в это дерево (хорда).

*Неориентированный граф*

```
func buildFundamentalCycles(G):
  n = число вершин
  adj = список смежности // для каждой вершины - список соседей
  visited = массив из false размера n
  parent = массив из -1 размера n // родитель вершины в дереве
  depth = массив из 0 размера n // глубина вершины в дереве
  treeEdges = пустое множество // рёбра дерева (в виде (min, max))
  cycles = пустой список // сюда соберём фундаментальные циклы

  // строим остовный лес обходом в глубину
  for start in range(n): // граф может быть несвязным
    if visited[start]:
      continue
    visited[start] = true
    parent[start] = -1
    depth [start] = 0
    stack = [start]
    while !stack.empty:
      u = stack.pop()
      for v in adj[u]:
        if !visited[v]:
          visited[v] = true
          parent[v] = u
          depth[v] = depth[u] + 1
          treeEdges.add((min(u, v), max(u, v))) // ребро дерева
          stack.push(v)
          // если v уже посещён - это либо обратное ребро, либо ребро
          // к потомку (его обрабатываем отдельно), пропускаем.

// для каждой хорды строим фундаментальный цикл
  for (u, v) in edges(G):
    if (min(u,v), max(u,v)) in treeEdges:
        continue // это ребро дерева - не хорда
    // (u, v) - хорда. Строим путь между u и v по дереву через LCA.
    // Собираем путь от u вверх до LCA
    path_u = []
    a = u
    while depth[a] > depth[v]:
        path_u.push(a)
        a = parent[a]

    // Собираем путь от v вверх до LCA (пока не встретим a)
    path_v = []
    b = v
    while depth[b] > depth[a]:
        path_v.push(b)
        b = parent[b]

    // Теперь depth[a] == depth[b], поднимаемся к общему предку
    while a != b:
        path_u.push(a)
        a = parent[a]
        path_v.push(b)
        b = parent[b]

    // a == b - это LCA
    lca = a
    // Собираем цикл: u -> ... -> lca -> ... -> v -> u
    cycle = []
    for x in path_u:
        cycle.push(x)
    cycle.push(lca)

    // path_v идёт от v вверх, поэтому разворачиваем
    for i from len(path_v)-1 downto 0:
        cycle.push(path_v[i])
    cycle.push(u)   // замыкаем цикл хордой (v, u)

    cycles.push(cycle)
  return cycles
```

*Ориентированный граф*

```
function buildFundamentalCyclesDigraph(graph):
    n = число вершин
    adj = список смежности // для каждой вершины - список исходящих дуг u -> v
    color = массив WHITE размера n // WHITE / GRAY / BLACK
    parent = массив из -1 размера n // родитель вершины в DFS-дереве
    cycles = пустой список // сюда соберём фундаментальные циклы

    // обход в глубину; граф может быть несвязным
    for start in range(n):
        if color[start] != WHITE:
            continue
        dfs(start)

    return cycles

function dfs(u):
    color[u] = GRAY // u сейчас в стеке рекурсии
    for v in adj[u]:
        if color[v] == WHITE:
            parent[v] = u
            dfs(v) // древесная дуга
        else if color[v] == GRAY:
            // v - предок u в текущем стеке => BACK-дуга u -> v
            cycle = buildCycleByBackEdge(u, v)
            cycles.push(cycle)
        else: // color[v] == BLACK
            // forward или cross - цикл не порождает, пропускаем
            continue
    color[u] = BLACK

function buildCycleByBackEdge(u, v):
    // v - предок u; поднимаемся от u вверх по parent до v
    path = []
    x = u
    while x != v:
        path.push(x)
        x = parent[x]
    path.push(v) // path = [u, ..., v]
    reverse(path) // путь по дереву: v -> ... -> u
    path.push(v) // замыкаем обратной дугой u -> v
    return path
```
