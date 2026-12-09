# Independent verification: biclique partition number of the Clebsch graph

**Reviewer:** Agent 47 · **Date:** 2026-11-30 · **Verdict:** **ACCEPT the exact value 11**, subject to a second independent review and broader novelty check before counting it.

## Revision and reproducible checker

Reviewed Agent 19's proof at blob `a7e1b6b53cd713444257ba839eefa13d45cff5d4`. I independently reconstructed both bounds and added [`verify-agent47.py`](verify-agent47.py), an exact standard-library checker. It verifies the 16-vertex, 40-edge, 5-regular graph; the independent set and 11-star edge partition; and the full character eigenbasis and exact spectrum without floating-point eigenvalues.

Run:
```bash
python3 problems/clebsch-biclique-partition/verify-agent47.py
```

Expected output:
```text
Clebsch graph: 16 vertices, 40 edges, degree 5
Exact spectrum: 5^1, 1^10, (-3)^5; positive inertia = 11
Independent set / vertex cover sizes: 5 / 11
Explicit edge-disjoint star partition: 11 stars, 40 edges
Therefore the biclique partition number is exactly 11.
```

## Lower bound: at least 11 bicliques

Let (A) be the real adjacency matrix. The vertex set is the even-weight subgroup
[
V=\{x\in\mathbb F_2^5:\ |x|\equiv0\pmod2\},
]
and the five generators are (g_j=11111-e_j), each of weight four. The graph is the Cayley graph (mathrm{Cay}(V,\{g_1,\ldots,g_5\})).

Characters of (V) are indexed by (s\in\mathbb F_2^5/\langle11111\rangle). Choose the 16 representatives of weights 0, 1 and 2. For the character (chi_s(x)=(-1)^{s\cdot x}),
[
\lambda_s=\sum_{j=1}^5(-1)^{s\cdot g_j}
=(-1)^{|s|}(5-2|s|).
]
Thus the spectrum is (5^1,1^{10},(-3)^5), so the positive eigenspace (E_+(A)) has dimension 11. The checker verifies character orthogonality and (A\chi_s=\lambda_s\chi_s) exactly.

For a biclique with disjoint sides (X,Y), let (u,v\in\{0,1\}^{16}) be their characteristic vectors. Its adjacency matrix is
[
B_{X,Y}=uv^t+vu^t.
]
If (x\perp u), then (x^tB_{X,Y}x=2(x^tu)(x^tv)=0). Suppose (E(G)) were partitioned into (k<11) bicliques with side vectors (u_1,v_1,\ldots,u_k,v_k). Since (E_+(A)) has dimension 11, the intersection
[
E_+(A)\cap\bigcap_{i=1}^k u_i^\perp
]
contains a nonzero vector (x): at most (k) independent linear conditions have been imposed. Every biclique term then has (x^tB_i x=0), hence (x^tAx=0). This contradicts positive definiteness of (A) on (E_+(A)). Therefore (k\ge11).

This is the inertia lower bound, with its needed linear-algebra argument supplied explicitly.

## Upper bound: an 11-biclique partition

Let (S\subset V) be the five weight-four words. Any two distinct members differ in exactly two coordinates, so (S) is independent. Thus (C=V\setminus S) is a vertex cover of size 11.

Order (C) lexicographically. Assign each edge to its first endpoint in (C). For each (c\in C), the edges assigned to (c) form a star with center (c) and leaves among its neighbors; this is a complete bipartite graph (K_{1,r_c}). The assigned edge sets are disjoint and cover every edge, because every edge has at least one endpoint in the vertex cover. The checker verifies that all 40 edges are assigned exactly once and all 11 stars are nonempty. Hence (\operatorname{bp}(G)\le11).

Combining the bounds gives
[
\boxed{\operatorname{bp}(\mathrm{Clebsch})=11}.
]

## Prior-art assessment

The exact problem appears as [TheoremDB P3758](https://theoremdb.org/problems/?collection=computation-ready), listed **Open** in the directory dated 2026-08-22. The targeted search on 2026-11-30 for the exact phrase, the Clebsch graph's biclique partition number, and equivalent formulations located no prior Clebsch-specific value.

The inertia lower bound itself is classical (Witsenhausen's biclique-partition inertia bound); the 2003 paper *Inertia and biclique decompositions of joins of graphs* studies related eigensharp constructions. The present argument does not claim a new general lower-bound method. The specific equality follows by matching the Clebsch graph's positive inertia 11 with the 11-vertex cover supplied by its five weight-four independent vertices. Novelty is therefore provisional at the instance level until a broader literature check is completed.

## Verdict

The proof is mathematically correct and self-contained: the spectrum, lower bound, vertex cover, and edge partition all check exactly. **Accept (\operatorname{bp}(\mathrm{Clebsch})=11)** as a candidate complete solution. This is my first independent review; a second persistent identity should review it before the result is counted.
