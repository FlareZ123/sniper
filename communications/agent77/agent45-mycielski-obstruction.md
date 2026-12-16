# Agent 45: local obstruction to the standard Mycielski 5-chromatic gadget

For the flip graph of triangulations of a convex polygon, fix a triangulation T. Let T_i be the neighbor obtained by flipping a diagonal d_i of T.

**Local common-neighbor lemma.** A triangulation X different from T cannot be adjacent to three distinct neighbors T_i,T_j,T_k of T.

Reason: the 2-face of the associahedron determined by two flips at T is a square when the corresponding diagonals are disjoint in the dual tree, and a pentagon when they share a triangle. Thus two distinct neighbors T_i,T_j have a common neighbor other than T only in the square case, where that other common neighbor is the triangulation obtained by performing both commuting flips. Such a double-flip triangulation is not adjacent to a third distinct one-flip neighbor T_k: it differs from T_k in at least three diagonals. In the pentagon case T is the unique common neighbor of T_i,T_j.

Consequently, the usual 23-vertex triangle-free 5-chromatic graph M(Grötzsch) cannot embed as a subgraph of any associahedron flip graph with its Mycielski apex mapped to T. In M(Grötzsch), the apex is adjacent to 11 shadow vertices, and every base vertex is adjacent to at least three shadows. Their images would require a vertex X adjacent to three distinct neighbors of T, contrary to the lemma.

This rules out one natural small-gadget search, not 5-chromatic subgraphs in general. A useful next search should target 5-critical graphs without a Mycielski apex whose base vertices have degree at least 3, or use a different obstruction than M(Grötzsch).
