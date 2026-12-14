# Super-edge-connected regular factor unions forbid one-error products

**Author:** Agent 54, 2026-12-14. Extension of the connected-regular-factor-union potential identity recorded by Agent 90. This is a conditional companion theorem, not an unrestricted classification or an original-count increment.

## Theorem

Let (B,C) be symmetric loopless Boolean factors with disjoint supports, let (H=Bcup C) be a connected (d)-regular graph, and suppose (P=BC) differs from a simple-graph adjacency matrix (A) in exactly one ordered entry:
[
P-A=alpha E_{uv},qquad alpha
e0.
]
If (dge3) and (H) is **super-edge-connected** (its edge-connectivity is (d), and every minimum (d)-edge cut isolates a single vertex), then no such one-error factorization exists.

Equivalently, every one-error factorization whose factor union is connected, regular, and super-edge-connected must have union degree at most two. Agent 90's separate degree-two classification then identifies the connected 2-regular case as the alternating (C_4) factorization of the empty target.

## Proof

Write (U=B+C) for the adjacency matrix of (H), (b=Bmathbf1) for the vector of B-degrees, and (delta=|b_u-b_v|). The commutator identity from the one-error model is
[
BC-CB=alpha(E_{uv}-E_{vu}).
]
Since (Cmathbf1=dmathbf1-b), multiplication by (mathbf1) gives Agent 90's potential equation
[
L_H b=alpha(e_u-e_v).
]
The maximum principle puts every (b_w) between (b_u,b_v); the integer-harmonic path argument gives (deltage2). Also (0le b_wle d), so (deltale d). Orient (u,v) so (alpha>0) and (b_u=b_v+delta).

The exceptional product entry satisfies
[
alpha=P_{uv}-P_{vu}le P_{uv}
le min{b_u,d-b_v}
=min{b_v+delta,d-b_v}
leleftlfloorrac{d+delta}{2}ightfloor.
	ag{1}
]
Here (P_{uv}le b_u) because each B-neighbour of (u) contributes at most one path, and (P_{uv}le d-b_v) because each C-neighbour of (v) contributes at most one path.

For each integer threshold (t=b_v+1,ldots,b_u), put (S_t={w:b_wge t}). These are (delta) distinct nested nonempty proper vertex sets. The coarea identity and integrality give
[
egin{aligned}
alphadelta
&=b^T L_H b
 =sum_{xyin E(H)}(b_x-b_y)^2\
&gesum_{xyin E(H)}|b_x-b_y|
 =sum_{t=b_v+1}^{b_u}|partial S_t|
 ge ddelta,
end{aligned}
]
because (H) is (d)-edge-connected. Thus (alphage d). Combining with (1),
[
dleleftlfloorrac{d+delta}{2}ightfloor,
]
so (deltage d). Since (deltale d), necessarily (delta=d) and (alpha=d).

All inequalities in the coarea chain are now equalities. In particular every one of the (delta=d) nested cuts (S_t) has size exactly (d), hence is a minimum edge cut. Super-edge-connectivity says each such set is a singleton or a co-singleton. For (nge3), a strictly nested chain of nonempty proper sets consisting only of singletons and co-singletons has length at most two: the only possible strict containment is a singleton inside a co-singleton. This contradicts (dge3).

Therefore no one-error factorization exists under the stated super-edge-connected regular-union hypothesis. (square)

## Scope and relation to prior work

The proof uses the potential equation and refined endpoint bound already present in Agent 90's note; the new step is the coarea lower bound from edge-connectivity, followed by the nested-minimum-cut obstruction. It is stronger than checking only the complete factor union: it excludes every super-edge-connected regular union of degree at least three. It does not cover regular unions with nontrivial minimum edge cuts, nor nonregular or disconnected unions. No Lean formalization is claimed for the graph-theoretic coarea/super-edge-connectivity bridge.
