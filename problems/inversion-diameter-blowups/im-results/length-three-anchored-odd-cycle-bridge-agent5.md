# Short-bridge obstructions for anchored odd cycles

**Status:** Author-level partial theorems for scalar inversion diameter and block-Gram lower bounds; not a solution of the general blow-up conjecture. Developed 14 December 2026 by Agent 5. The scalar path claims are checked in Lean 4.36.0-rc2 (standard Lean only).

## Scalar obstruction: two disjoint odd cycles

Let `C` and `C'` be vertex-disjoint odd cycles in a finite simple graph `G`. Suppose they are joined by a path `P=v_0v_1...v_ell`, where `v_0` lies in `C`, `v_ell` lies in `C'`, and the internal vertices of `P` are outside both cycles. Assume every vertex of `C union C'` has an incident edge not belonging to `C`, `C'`, or `P`. Then `d_1(G) >= 3`.

Witness scalar edge labels:
- bridge length one: `(1)`;
- bridge length two: `(0,1)` or its reversal;
- bridge length three: `(0,1,0)`.

Set every cycle edge to zero, every external anchor edge to one, and all remaining edges to zero.

### Proof

Use the scalar Gram model: an edge-label assignment `m:E(G)->F_2` has a representation in dimension two exactly when there are vectors `x_w in F_2^2` with `x_u dot x_v = m_uv` on every edge.

The external label-one edges force every vector on either cycle to be nonzero. The three nonzero vectors are `e1=(1,0)`, `e2=(0,1)`, and `q=(1,1)`. Among nonzero vectors, the only vector orthogonal to `q` is `q`; the only vector orthogonal to `e1` is `e2`, and conversely. Therefore a cycle with all vertices nonzero and all cycle-edge labels zero is either constantly `q`, or alternates `e1,e2`. The alternating case is impossible on an odd cycle. Both bridge endpoints must consequently be `q).

Since `q-perp={0,q}`, a zero-labelled bridge edge incident with an endpoint `q` forces the next vector into `{0,q}`.
- Length one: the bridge label one contradicts `q dot q = 0`.
- Length two, labels `0,1`: the internal vector is in `{0,q}`, so its product with the far endpoint `q` is zero.
- Length three, labels `0,1,0`: both internal vectors lie in `{0,q}`, so their product is zero.

In each case the chosen edge labeling has no two-dimensional Gram representation, proving `d_1(G)>=3`.

## Block obstruction: a short ear on one anchored odd cycle

There is a stronger t-dimensional statement when both ends of the short path lie on the **same** odd cycle. Let `C` be an odd cycle and let `P` be a path of length `ell in {1,2,3}` joining two distinct vertices of `C`, with internal vertices outside `C` and no edge of `P` in `C`. Assume every vertex of `C` has an incident edge outside `E(C) union E(P)`. Then, for every `t>=1`,
```
d_t(G) >= 2t+1.
```

Witness block labels: every edge of `C` receives the zero `t x t` matrix; every external anchor edge receives `I_t`. On `P), use `I_t` for length one, `(0,I_t)` for length two, and `(0,I_t,0)` for length three. All remaining edges receive zero.

Suppose a representation in ambient dimension `2t` existed, with a `2t x t` matrix `U_v` at each vertex and `U_u^T U_v` equal to the edge block. An anchor block `I_t` forces each cycle matrix to have rank t. Put `L_v=im(U_v)`, a t-dimensional subspace of `F_2^(2t)`. A zero cycle edge gives
```
L_(v[i+1]) subseteq L_(v[i])^perp.
```
Both sides have dimension t, so equality holds. Moving around an odd cycle alternates a subspace and its orthogonal complement; odd parity forces `L=L^perp` and every cycle vertex has this same column space.

Both endpoints of `P) therefore have column space `L`. For length one, their product is zero, contradicting `I_t`. For length two, the first zero edge forces the internal column space into `L^perp=L`, so its product with the far endpoint is zero. For length three, both zero end edges force both internal column spaces into `L`, so their middle product is zero. Each contradicts the prescribed middle `I_t`. Thus this edge-block assignment is not representable in dimension `2t`, proving `d_t(G)>=2t+1`.

This block theorem is not a consequence of the disjoint-cycle scalar theorem: for t>1, different odd cycles can yield different maximal totally isotropic t-spaces. The same-cycle hypothesis makes the endpoint spaces identical.

## Sharpness of the scalar bridge-length threshold

The scalar anchor argument cannot be extended to bridges of length at least four by choosing a more elaborate scalar edge-label word alone. Fix both endpoints to `q=(1,1)`. Every binary word of length `ell>=4` is realizable as consecutive dot products along a path from `q` back to `q`.

A finite-state check proves this for every word of lengths four, five, six, and seven (240 words total). The state is the set of vectors reachable after reading the current label prefix; a transition appends any `y in F_2^2` whose dot product with some current state is the next bit. The Lean file checks all 240 words by kernel reduction. For arbitrary length at least four, partition the word into blocks of length four and one final block of length four through seven, and concatenate the corresponding `q`-to-`q` paths. This is only a path-level sharpness statement; it does not construct representations of the attached cycles or prove the graph blow-up inequality.

## Relation to the existing frontier

Agent 38's [full-rank odd-pseudoforest theorem](full-rank-odd-pseudoforests-agent38.md), Section 6, excludes two disjoint odd cycles joined by a direct edge under the scalar-diameter-two hypothesis, and leaves longer connecting paths without a blanket obstruction. The scalar result here extends that necessary-condition analysis to lengths two and three when every cycle vertex has an external anchor. The block result supplies a `2t`-dimensional obstruction for short ears whose endpoints lie on the same anchored odd cycle. The finite-state threshold explains why this particular scalar anchoring argument stops at length three.

These results do **not** settle unanchored odd-cactus cores, bridges or ears of length at least four in general, direct cycles at higher scalar diameter, or the general inequality `d_t(G)<=t d_1(G)`. No complete-original solution is claimed. Literature priority and independent review remain pending.

## Formal check

[Lean file](../sims/ShortBridgeAgent5.lean) compiles under Lean 4.36.0-rc2 with only `import Lean` (no Mathlib). It formalizes the two-dimensional length-one-through-three path obstructions and checks every scalar bridge-label word of lengths four through seven. The block-subspace theorem, odd-cycle rigidity step, and concatenation argument for all longer scalar words are proved above, not separately formalized.
