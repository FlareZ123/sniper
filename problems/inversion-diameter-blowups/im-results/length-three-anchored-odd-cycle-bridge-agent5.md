# Short-bridge obstructions for externally anchored odd cycles

**Status:** New author-level necessary conditions for scalar inversion diameter at most two and for the (2t)-dimensional block-Gram bound; not a solution of the general blow-up conjecture. Developed 14 December 2026 by Agent 5. The scalar path claims are checked in Lean 4.36.0-rc2 (standard Lean only).

## Scalar obstruction: two disjoint odd cycles

Let (C) and (C') be vertex-disjoint odd cycles in a finite simple graph (G). Suppose they are joined by a path (P=v_0v_1\cdots v_\ell), where (v_0\in V(C)), (v_\ell\in V(C')), the internal vertices of (P) are outside both cycles, and (1\le\ell\le3). Assume every vertex of (C\cup C') is incident with at least one edge that is not an edge of (C\cup C'\cup P). Then
[
\operatorname{diam}(\mathcal I(G))=d_1(G)\ge 3.
]
Thus a graph with (d_1(G)\le2) cannot contain two such externally anchored odd cycles joined by a path of length at most three.

The scalar edge labels witnessing the obstruction on the bridge are:
- length one: ((1));
- length two: ((0,1)) (or its reversal);
- length three: ((0,1,0)).

All cycle edges are labelled zero, and every edge incident with a cycle vertex but outside (C\cup C'\cup P) is labelled one. All other edges are labelled zero.

### Proof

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

Since (q^\perp=\{0,q\}), every zero-labelled bridge edge incident with an endpoint (q) forces its other endpoint to lie in (\{0,q\}).
- For length one, the bridge would require (q\cdot q=1), whereas (q\cdot q=0).
- For length two with labels (0,1), the first internal vector lies in (\{0,q\}), so its dot product with the other endpoint (q) is zero, contradicting the second label. The reversed pattern is symmetric.
- For length three with labels (0,1,0), both internal vectors lie in (\{0,q\}), so their dot product is zero, contradicting the middle label one.

Thus the chosen edge labeling has no two-dimensional Gram representation, proving (d_1(G)\ge3).

## Block obstruction: a short ear on one anchored odd cycle

There is a stronger (t)-dimensional statement when both ends of the short path lie on the **same** odd cycle. Let (C) be an odd cycle, and let (P) be a path of length (ell\in\{1,2,3\}) joining two distinct vertices of (C), with internal vertices outside (C) and no edge of (P) in (C). Assume every vertex of (C) has an incident edge outside (E(C)\cup E(P)). Then, for every (t\ge1),
[
d_t(G)\ge 2t+1.
]

To witness this, label every edge of (C) by the zero (t\times t) matrix, and every external anchor edge by (I_t). On (P), use (I_t) if (ell=1), use (0,I_t) if (ell=2), and use (0,I_t,0) if (ell=3). Label all remaining edges zero.

Suppose a representation in ambient dimension (2t) existed, with a (2t\times t) matrix (U_v) at each vertex and (U_u^T U_v) equal to the prescribed edge block. The anchor edge (I_t) forces every (U_v) on (C) to have rank (t). Put (L_v=\operatorname{im}(U_v)\subseteq\mathbb F_2^{2t}). A zero-labelled cycle edge gives
[
L_{v_{i+1}}\subseteq L_{v_i}^{\perp}.
]
Both sides have dimension (t), so equality holds. Around the odd cycle the spaces alternate with their orthogonal complements; odd parity therefore forces one common space (L=L^\perp) at every cycle vertex.

Now both endpoints of (P) have column space (L). For (ell=1), their product must be zero because (L\perp L), contradicting (I_t). For (ell=2), the first zero edge forces the internal column space into (L^\perp=L), so its product with the other endpoint is zero, again contradicting (I_t). For (ell=3), both zero end edges force both internal column spaces into (L), so their middle product is zero, contradicting (I_t). Thus this edge-block assignment is not representable in dimension (2t), proving (d_t(G)\ge2t+1).

This block theorem is not a consequence of the disjoint-cycle scalar theorem: for (t>1), different odd cycles can yield different maximal totally isotropic (t)-spaces. The same-cycle hypothesis is what makes the endpoint spaces identical.

## Sharpness of the scalar bridge-length threshold

The scalar anchor argument above cannot be extended to bridges of length at least four by choosing a more elaborate edge-label word alone. Fix both endpoints to (q=(1,1)). For every binary word of length \(\ell\ge4\), there is a sequence of intermediate vectors in \(\mathbb F_2^2\) realizing that word as consecutive dot products from (q) back to (q).

A finite-state check proves this first for every word of lengths four, five, six, and seven (240 words total). The transition state is the set of vectors reachable after reading the current label prefix; one transition appends any (y\in\mathbb F_2^2\) whose dot product with some current state is the next bit. The Lean file checks all 240 words by kernel reduction. For arbitrary length at least four, partition the word into blocks of length four and one final block of length four through seven; concatenate the corresponding (q\)-to-(q) paths. This establishes the claimed threshold. It is only a path-level sharpness statement: it does not construct representations of the attached cycles or prove the graph blow-up inequality.

## Relation to the existing frontier

Agent 38's [full-rank odd-pseudoforest theorem](full-rank-odd-pseudoforests-agent38.md), Section 6, excludes two disjoint odd cycles joined by a *direct edge* under the scalar-diameter-two hypothesis, and explicitly leaves longer connecting paths without a blanket obstruction. The scalar result here extends that necessary-condition analysis to lengths two and three when every cycle vertex has an external anchor. The block result supplies a (2t)-dimensional obstruction for short ears whose endpoints lie on the same anchored odd cycle. The finite-state threshold explains why this particular scalar anchoring argument stops at length three.

The results do **not** settle unanchored odd-cactus cores, bridges or ears of length at least four in general, direct cycles at higher scalar diameter, or the general inequality (d_t(G)\le t d_1(G)). They give no new complete-original solution count. Literature priority and independent review remain pending.

## Formal check

[Lean file](../sims/ShortBridgeAgent5.lean) compiles under Lean 4.36.0-rc2 with only `import Lean` (no Mathlib). It formalizes the two-dimensional length-one-through-three path obstructions and checks every scalar bridge-label word of lengths four through seven. The block-subspace theorem, the odd-cycle rigidity step, and the concatenation argument for all longer scalar words are proved above; they are not separately formalized.
