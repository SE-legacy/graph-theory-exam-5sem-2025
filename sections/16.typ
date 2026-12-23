= №16. Обходы графов и их применения.

#show raw.where(block: true): set text(size: 6.5pt)
#let code(title, body) = [
  #strong(title)
  #body
]
#let card(a, b, widths: (1fr, 1fr)) = block(breakable: false, below: 3pt, grid(
  columns: widths,
  column-gutter: 2mm,
  align: top + left,
  a, b,
))

#card(
  code([BFS.], [
    ```
    for v in V
      used[v] = 0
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
  ]),
  code([DFS со стеком.], [
    #show raw.where(block: true): set text(size: 5.7pt)
    ```
    void dfs(v) {
      used[v] = 1
      push(s, v)
      while (!empty(s)) {
        top(s, u)
        if w in Adj[u] and used[w] = 0 {
          used[w] = 1
          push(s, w)
        }
        else {
          pop(s)
        }
      }
    }
    ```
  ]),
  widths: (0.98fr, 1.02fr),
)

#card(
  code([DFS рекурсивный.], [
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
  ]),
  code([DFS в три цвета.], [
    ```
    DFS(G):
      for u in V(G):
        color[u] = WHITE
        pi[u] = NIL
      time = 0
      for u in V(G):
        if color[u] == WHITE:
          DFS_VISIT(u)
    def DFS_VISIT(u):
      color[u] = GRAY
      time += 1
      d[u] = time
      for v in Adj[u]:
        if color[v] == WHITE:
          pi[v] = u
          DFS_VISIT(v)
      color[u] = BLACK
      time += 1
      f[u] = time
    ```
  ]),
)

#card(
  code([Компоненты связности.], [
    ```
    k = 0;
    for (v in V)
      if (!used[v]) {
        k++;
        dfs(v);
      }
    ```
  ]),
  code([Стягивающее дерево.], [
    ```
    for (w in Adj[u])
      if (!used[w]) {
        T = T + (u, w);
        dfs(w);
      }
    ```
  ]),
)

#card(
  code([Кратчайшие пути (BFS).], [
    #show raw.where(block: true): set text(size: 6pt)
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
  ]),
  code([Восстановление пути.], [
    #show raw.where(block: true): set text(size: 5.1pt)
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
  ]),
)

#card(
  code([Топосортировка DFS.], [
    #show raw.where(block: true): set text(size: 5.8pt)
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
  ]),
  code([Топосортировка Кана.], [
    #show raw.where(block: true): set text(size: 5.3pt)
    ```
    func topologicalSort(G):
      // входящие степени
      in_degree = массив нулей размера n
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
  ]),
)

#card(
  code([Ацикличность (неориент.).], [
    #show raw.where(block: true): set text(size: 5.5pt)
    ```
    func hasCycleUndirected(G, n):
      WHITE = 0; GRAY = 1; BLACK = 2
      color = массив WHITE размера n
      for u in range(n):
        if color[u] == WHITE:
          if dfs(u, -1):
            return true // цикл найден
      // граф - лес (ацикличен)
      return false

    func dfs(u, parent):
      color[u] = GRAY
      for v in adj[u]:
        if v == parent:
          // не идём обратно по тому же
          // ребру
          continue
        if color[v] == GRAY:
          return true // нашли цикл
        if color[v] == WHITE:
          if dfs(v, u):
            return true
      color[u] = BLACK
      return false
    ```
  ]),
  code([Двудольность.], [
    #show raw.where(block: true): set text(size: 6pt)
    ```
    func isBipartite(G):
      // -1 = не покрашена, 0 и 1 -
      // цвета
      color = массив из -1 размера n
      for start in range (n):
        if color[start] != -1:
          continue
        color[start] = 0
        queue = [start]
        while !queue.empty:
          u = queue.pop()
          for v in adj[u]:
            if color[v] == -1:
              // красим в
              // противоположный цвет
              color[v] = 1 - color[u]
              queue.push(v)
            else if color[v] == color[u]:
              // конфликт - есть
              // нечётный цикл
              return false
      return true
    ```
  ]),
  widths: (0.92fr, 1.08fr),
)

#card(
  code([Фунд. циклы (неориент.).], [
    #show raw.where(block: true): set text(size: 4.4pt)
    ```
    func buildFundamentalCycles(G):
      n = число вершин
      adj = список смежности
      visited = массив из false размера n
      parent = массив из -1 размера n
      // глубина вершины в дереве
      depth = массив из 0 размера n
      // рёбра дерева (в виде (min, max))
      treeEdges = пустое множество
      cycles = пустой список

      // строим остовный лес обходом в глубину
      // граф может быть несвязным
      for start in range(n):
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
              // ребро дерева
              treeEdges.add((min(u, v), max(u, v)))
              stack.push(v)
              // если v уже посещён - это либо
              // обратное ребро, либо ребро
              // к потомку (его обрабатываем
              // отдельно), пропускаем.
    // для каждой хорды строим фундаментальный
    // цикл
      for (u, v) in edges(G):
        if (min(u,v), max(u,v)) in treeEdges:
          // это ребро дерева - не хорда
          continue
        // (u, v) - хорда. Строим путь между u и
        // v по дереву через LCA.
        // Собираем путь от u вверх до LCA
        path_u = []
        a = u
        while depth[a] > depth[v]:
          path_u.push(a)
          a = parent[a]
        // Собираем путь от v вверх до LCA (пока
        // не встретим a)
        path_v = []
        b = v
        while depth[b] > depth[a]:
          path_v.push(b)
          b = parent[b]
        // Теперь depth[a] == depth[b],
        // поднимаемся к общему предку
        while a != b:
          path_u.push(a)
          a = parent[a]
          path_v.push(b)
          b = parent[b]
        // a == b - это LCA
        lca = a
        // Собираем цикл: u -> ... -> lca -> ...
        // -> v -> u
        cycle = []
        for x in path_u:
          cycle.push(x)
        cycle.push(lca)
        // path_v идёт от v вверх, поэтому
        // разворачиваем
        for i from len(path_v)-1 downto 0:
          cycle.push(path_v[i])
        // замыкаем цикл хордой (v, u)
        cycle.push(u)
        cycles.push(cycle)
      return cycles
    ```
  ]),
  code([Фунд. циклы (орграф).], [
    #show raw.where(block: true): set text(size: 4.4pt)
    ```
    function buildFundamentalCyclesDigraph(graph):
      n = число вершин
      // для каждой вершины - список исходящих
      adj = список смежности
      // WHITE / GRAY / BLACK
      color = массив WHITE размера n
      // родитель вершины в DFS-дереве
      parent = массив из -1 размера n
      cycles = пустой список
      // обход в глубину;
      // граф может быть несвязным
      for start in range(n):
        if color[start] != WHITE:
          continue
        dfs(start)
      return cycles
    function dfs(u):
      // u сейчас в стеке рекурсии
      color[u] = GRAY
      for v in adj[u]:
        if color[v] == WHITE:
          parent[v] = u
          dfs(v) // древесная дуга
        else if color[v] == GRAY:
          // v - предок u в текущем стеке
          // BACK-дуга u -> v
          cycle = buildCycleByBackEdge(u, v)
          cycles.push(cycle)
        else: // color[v] == BLACK
          // forward или cross - цикл не
          // порождает, пропускаем
          continue
      color[u] = BLACK
    function buildCycleByBackEdge(u, v):
      // v - предок u; поднимаемся от u вверх
      // по parent до v
      path = []
      x = u
      while x != v:
        path.push(x)
        x = parent[x]
      path.push(v) // path = [u, ..., v]
      // путь по дереву: v -> ... -> u
      reverse(path)
      // замыкаем обратной дугой u -> v
      path.push(v)
      return path
    ```
  ]),
)
