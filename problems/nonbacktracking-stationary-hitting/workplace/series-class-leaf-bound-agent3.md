# Exploratory lemma: degree-2 leaves in a series class

**Status:** rigorous combinatorial lemma; its coupling to the metric reserve needed for the global d=26 inequality remains unproved.

Let C be a connected series class in a bridgeless graph: every cycle containing one edge of C contains every edge of C. Assume its edge-subgraph is a path or a cycle, so every internal path vertex (or every cycle vertex) has degree 2 in the full graph.

## At most one omitted edge

For any spanning tree T, at most one edge of C can lie outside T. Otherwise, if e,f in C are both outside T, the fundamental cycle of e with respect to T contains f by the series-class property, but a fundamental cycle consists of e and tree edges, contradiction.

Consequently, if T omits an edge e of C, the only degree-2 vertices in C that can be leaves of T are the endpoints of e that are internal path vertices (or cycle vertices). There are at most two. If T contains every edge of C, there are no such leaves. Hence, deterministically,

[
#{vin V_2(C):deg_T(v)=1}le2,
qquad
mathbb E,#{vin V_2(C):deg_T(v)=1}le2.
]

For a two-edge path class with one internal degree-2 vertex, the bound improves to 1.

## Quantitative comparison with the current star bound

For the d=26 cap, the per-vertex star correction at degree 2 is

[
L_2=left(1-rac2{24}ight)
left(2-rac{52}{51}ight)=rac{275}{306}.
]

The classwise correction can therefore be bounded by (2L_2=275/153), independent of the number of internal degree-2 vertices, rather than charging (L_2) independently to every such vertex.

This is a genuine improvement to the leaf side of the metric series-class extension. It does **not** by itself prove the needed reserve inequality: the reserve in the spanning-tree argument weights the unique potentially omitted edge by its metric excess, and a lower bound coupling that missing-edge distribution to the classwise leaf count is still needed. The small classes (two and three edges) are especially delicate; their crude count-only reserve is insufficient to pay (L_2) or (2L_2) in the worst case.

## Next proof obligation

For a series class C, identify a lower bound for the expected metric excess of its omitted edge (with zero contribution when T contains all of C), strong enough to combine with the (2L_2) classwise leaf bound and the endpoint potentials. The existing (M_r) superadditivity may be relevant, but no such implication is claimed here.
