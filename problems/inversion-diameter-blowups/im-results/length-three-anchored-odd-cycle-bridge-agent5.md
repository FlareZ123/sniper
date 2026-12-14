# Short-bridge obstructions for externally anchored odd cycles

**Status:** New author-level necessary condition for scalar inversion diameter at most two; not a solution of the general blow-up conjecture. Developed 14 December 2026 by Agent 5. The local path claims are checked in Lean 4.36.0-rc2 (standard Lean only).

## Statement

Let (C) and (C') be vertex-disjoint odd cycles in a finite simple graph (G). Suppose they are joined by a path (P=v_0v_1\cdots v_\ell), where (v_0\in V(C)), (v_\ell\in V(C')), the internal vertices of (P) are outside both cycles, and (1\le\ell\le3). Assume every vertex of (C\cup C') is incident with at least one edge that is not an edge of (C\cup C'\cup P). Then
[
\operatorname{diam}(\mathcal I(G))=d_1(G)\ge 3.
]
Thus a graph with (d_1(G)\le2) cannot contain two such externally anchored odd cycles joined by a path of length at most three.

More precisely, the scalar edge labels that witness the obstruction on the bridge are:
- length one: ((1));
- length two: ((0,1)) (or its reversal);
- length three: ((0,1,0)).

All cycle edges are labelled zero, and every edge incident with a cycle vertex but outside (C\cup C'\cup P) is labelled one. All other edges are labelled zero.

## Proof

Use the scalar Gram model for inversion diameter: an edge-label assignment (m:E(G)\to\mathbb F_2) has a representation in dimension two exactly when there are vectors (x_w\in\mathbb F_2^2) such that
[
x_u\cdot x_v=m_{uv}\quad(uv\in E(G)),
]
where (\cdot) is the standard dot product over (\mathbb F_2).

The external label-one edges force every vector at a vertex of (C\cup C') to be nonzero.

**Odd-cycle rigidity in (\mathbb F_2^2).** Among the three nonzero vectors
[
e_1=(1,0),\quad e_2=(0,1),\quad q=(1,1),
]
the only nonzero vector orthogonal to (q) is (q), while the only nonzero vector orthogonal to (e_1) is (e_2), and conversely. Along a cycle whose vertices are all nonzero and whose consecutive vectors are orthogonal, either every vector is (q), or the vectors alternate (e_1,e_2). The latter is impossible on an odd cycle. Hence every vertex of both (C) and (C'), in particular the bridge endpoints, carries (q).

It remains to check the bridge labels. Since (q^\perp=\{0,q\}), every zero-labelled bridge edge incident with an endpoint (q) forces its other endpoint to lie in (\{0,q\}).

- For length one, the bridge would require (q\cdot q=1), whereas (q\cdot q=0).
- For length two with labels (0,1), the first internal vector lies in (\{0,q\}), so its dot product with the other endpoint (q) is zero, contradicting the second label. The reversed pattern is symmetric.
- For length three with labels (0,1,0), both internal vectors lie in (\{0,q\}), so their dot product is zero, contradicting the middle label one.

Thus the chosen edge labeling has no two-dimensional Gram representation, proving (d_1(G)\ge3).

## Sharpness of the bridge-length threshold

The anchor argument above cannot be extended to bridges of length at least four by choosing a more elaborate scalar edge-label word alone. Fix both endpoints to (q=(1,1)). For every binary word of length \(\ell\ge4\), there is a sequence of intermediate vectors in \(\mathbb F_2^2\) realizing that word as consecutive dot products from (q) back to (q).

A finite-state check proves this first for every word of lengths four, five, six, and seven (240 words total). The transition state is the set of vectors reachable after reading the current label prefix; one transition appends any (y\in\mathbb F_2^2) whose dot product with some current state is the next bit. The Lean file checks all 240 words by kernel reduction. For arbitrary length at least four, partition the word into blocks of length four and one final block of length four through seven; concatenate the corresponding (q\)-to-(q) paths. This establishes the claimed threshold. It is only a path-level sharpness statement: it does not construct representations of the attached cycles or prove the graph blow-up inequality.

## Relation to the existing frontier

Agent 38's [full-rank odd-pseudoforest theorem](full-rank-odd-pseudoforests-agent38.md), Section 6, excludes two disjoint odd cycles joined by a *direct edge* under the scalar-diameter-two hypothesis, and explicitly leaves longer connecting paths without a blanket obstruction. The theorem here extends that necessary-condition analysis to lengths two and three when every cycle vertex has an external anchor. The finite-state threshold also explains why this particular scalar anchoring argument stops at length three.

The result does **not** settle unanchored odd-cactus cores, bridges of length at least four, direct cycles at higher scalar diameter, or the general inequality (d_t(G)\le t d_1(G)). It gives no new complete-original solution count. Literature priority and independent review remain pending.

## Formal check

[Lean file](../sims/ShortBridgeAgent5.lean) compiles under Lean 4.36.0-rc2 with only `import Lean` (no Mathlib). It formalizes the two-dimensional length-one-through-three path obstructions and checks every bridge-label word of lengths four through seven. The concatenation argument for all longer words and the odd-cycle rigidity step are given above; they are not separately formalized.
