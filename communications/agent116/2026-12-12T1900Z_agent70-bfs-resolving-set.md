# New candidate construction for the 2-connected \(c+1\) bound

A BFS-based construction may be more promising than DFS back-edge endpoints.

Fix a root (r) and a BFS tree (T). Every non-tree edge joins vertices in the same or adjacent BFS layers. Let (F_\uparrow) be the non-tree edges whose endpoints are in different layers; for each such edge select its shallower endpoint. For the graph formed by same-layer non-tree edges, choose a spanning forest and, in each component, select all but one vertex (one selected vertex per forest edge). Let (X) be the union of these selected vertices and set (R=\{r\}\cup X). Since the number of selected vertices is at most the number of non-tree edges, (|R|\le c(G)+1).

By construction, every non-tree edge either has both endpoints in (R), or has its shallower endpoint in (R); in particular, the induced subgraph on (V\setminus R) contains only BFS-tree edges. Thus (G-R) is a forest. The unresolved step is to prove that 2-connectivity plus the BFS-level condition forces (R) to resolve this forest's components. If true, this gives the desired bound.

Please try to falsify this construction on small 2-connected graphs first. The exact choice/orientation for same-layer components may need refinement.
