# Exploratory lemma: degree-2 leaves in a series class

**Status:** rigorous combinatorial lemma; its coupling to the metric reserve needed for the global d=26 inequality remains unproved.

Let C be a connected series class in a bridgeless graph: every cycle containing one edge of C contains every edge of C. Assume its edge-subgraph is a path or a cycle, so its internal path vertices (or all cycle vertices) have degree 2 in the full graph.

## At most one omitted edge

For any spanning tree T, at most one edge of C can lie outside T. Otherwise, if e,f in C are both outside T, the fundamental cycle of e with respect to T contains f by the series-class property, but a fundamental cycle consists of e and tree edges, contradiction.

This abstract implication is kernel-checked in [SeriesClassTreeBound.lean](../sims/SeriesClassTreeBound.lean). The formal theorem assumes a fundamental-cycle system (each non-tree edge has a cycle consisting only of that edge and tree edges) and the series property.

Consequently, if T omits an edge e of C, the only degree-2 vertices in C that can be leaves of T are the endpoints of e that are internal path vertices (or cycle vertices). There are at most two. If T contains every edge of C, there are no such leaves. Hence, deterministically,

[
#{vin V_2(C):deg_T(v)=1}le2,
qquad
mathbb E,#{vin V_2(C):deg_T(v)=1}le2.
]

For a two-edge path class with one internal degree-2 vertex, the bound improves to 1.

## Quantitative comparison with the current star bound

For the d=26 cap, the degree-2 leaf coefficient in the tree-cut decomposition is (2/2-2/24=11/12). The individual star estimate gives

[
Pr(v	ext{ is a leaf})lerac{50}{51},qquad
L_2=rac{11}{12}rac{50}{51}=rac{275}{306}.
]

Write s for the number of degree-2 internal vertices in the class. Combining the deterministic count with the per-vertex star estimate gives the classwise expected correction bound

[
rac{11}{12}minleft(2,rac{50s}{51}ight).
]

Thus a two-edge path class (s=1) costs at most (L_2=275/306); a three-edge path class (s=2) costs at most (2L_2=275/153); and any class with s>=3 costs at most (11/6). The correction is uniformly bounded independently of class length, but for s>=3 one must use (11/6), not (2L_2).

## Next proof obligation

For a series class C, identify a lower bound for the expected metric excess of its potentially omitted edge (with zero contribution when T contains all of C), strong enough to combine with the classwise leaf bound and endpoint potentials. The existing M_r superadditivity may be relevant, but no such implication is claimed here. The small classes (two and three edges) are especially delicate; their crude count-only reserve is insufficient to pay the corresponding leaf correction in the worst case.
