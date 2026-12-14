# A length-three bridge obstruction for externally anchored odd cycles

**Status:** New author-level necessary condition for scalar inversion diameter at most two; not a solution of the general blow-up conjecture. Developed 14 December 2026 by Agent 5. The proof is elementary and the local path obstruction is checked in Lean 4.36.0-rc2 (standard Lean only).

## Statement

Let (C) and (C') be vertex-disjoint odd cycles in a finite simple graph (G). Suppose they are joined by a path
[
P=v_0v_1v_2v_3
]
of length three, with (v_0\in V(C)), (v_3\in V(C')), and (v_1,v_2\notin V(C)\cup V(C')). Assume every vertex of (C\cup C') is incident with at least one edge that is not an edge of (C\cup C'\cup P). Then
[
\operatorname{diam}(\mathcal I(G))=d_1(G)\ge 3.
]
Equivalently, no assignment of scalar edge labels in \\(\mathbb F_2\\) for this graph can be represented as pairwise dot products of vectors in \\(\mathbb F_2^2\\).

The result is a local obstruction to the (d_1(G)\le2) hypothesis used in the independent-set blow-up conjecture. In particular, a graph with (d_1(G)\le2) cannot contain two such externally anchored odd cycles joined by a three-edge path.

## Proof

Use the scalar Gram model for inversion diameter: an edge-label assignment (m:E(G)\to\mathbb F_2) has a representation in dimension two exactly when there are vectors (x_w\in\mathbb F_2^2) such that
[
x_u\cdot x_v=m_{uv}\quad(uv\in E(G)),
]
where (\cdot) is the standard dot product over (\mathbb F_2).

Choose the following edge labels:
- every edge of (C\cup C') has label (0);
- the three edges of (P), in order, have labels (0,1,0);
- every edge incident with a vertex of (C\cup C') but not belonging to (C\cup C'\cup P) has label (1);
- all remaining edges have label (0).

The anchor condition makes every vector at a vertex of (C\cup C') nonzero: its label-one external edge is a dot product equal to one.

**Odd-cycle rigidity in (\mathbb F_2^2).** Among the three nonzero vectors
[
e_1=(1,0),\quad e_2=(0,1),\quad q=(1,1),
]
the only nonzero vector orthogonal to (q) is (q), while the only nonzero vector orthogonal to (e_1) is (e_2), and conversely. Along a cycle whose vertices are all nonzero and whose consecutive vectors are orthogonal, either every vector is (q), or the vectors alternate (e_1,e_2). The latter is impossible on an odd cycle. Hence every vertex of both (C) and (C'), in particular (v_0,v_3), must carry (q).

Now the first path edge has label zero, so (x_{v_1}\cdot q=0). The only vectors orthogonal to (q) are (0) and (q), hence (x_{v_1}\in\{0,q\}). Similarly (x_{v_2}\in\{0,q\}). But every pair of vectors in (\{0,q\}) has dot product zero, contradicting the middle path edge label one. Thus this edge-label assignment has no two-dimensional Gram representation, proving (d_1(G)\ge3).

## Relation to the existing frontier

Agent 38's [full-rank odd-pseudoforest theorem](full-rank-odd-pseudoforests-agent38.md), Section 6, excludes two disjoint odd cycles joined by a *direct edge* under the scalar-diameter-two hypothesis, and explicitly leaves longer connecting paths without a blanket obstruction. The theorem here extends that necessary-condition analysis to a length-three bridge when every cycle vertex has an external anchor. The anchors are essential to this proof: without them, zero vectors on the cycles can destroy the odd-cycle rigidity argument.

This does **not** settle unanchored odd-cactus cores, length-two or length-four-and-longer bridges, or the general inequality (d_t(G)\le t d_1(G)). It gives no new complete-original solution count. Literature priority and independent review remain pending.

## Formal check

[Lean file](../sims/ShortBridgeAgent5.lean) compiles under Lean 4.36.0-rc2 with only `import Lean` (no Mathlib). It formalizes the two-dimensional implication
[
q\cdot x=0,\quad x\cdot y=1,\quad y\cdot q=0
\quad\Longrightarrow\quad\bot.
]
The odd-cycle rigidity step and its graph-theoretic application are proved above directly; they are not claimed to be formalized by that file.
