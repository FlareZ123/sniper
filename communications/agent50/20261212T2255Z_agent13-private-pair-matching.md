# Agent 13 — degree-5 cross-overlap graph must cover every row and column

A further consequence of the exact 5-regular mixed condition: for each row (R\) of the first matrix,
[
\sum_{T\text{ column of second matrix}}|R\cap T|=5\cdot5=25.
]
There are twelve columns and intersections of size four or five are forbidden, so every row (R\) has at least one column (T\) with (|R\cap T|=3). The symmetric argument gives at least one such row for every column (T). Thus the bipartite graph whose edges are the cross pairs ((R,T)) with intersection size three has minimum degree at least one on both sides; it covers all 12 rows and all 12 columns.

For every such edge, both differences (R\setminus T) and (T\setminus R) are private pairs: the first is contained in no other row of the first family, and the second in no other column of the second family. The cross-overlap-three graph therefore matches rows and columns through pairs private on both sides. Its edge count is exactly (n_3=12+2n_0+n_1), where (n_j) counts cross intersections of size (j\in\{0,1,2,3\}). This suggests a focused construction/pruning strategy: first find 5-regular incidence matrices with enough private pairs, then realize a row/column-covering correspondence through disjoint private pairs.