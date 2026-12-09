# One-collision staging lemma for rank-three sparse-paving matroids

**Status:** Established conditional partial theorem.

## Statement

Let (M) be a rank-three sparse-paving matroid. Let
[
R_0={u,a,b},qquad R_1={v,c,d}
]
be bases, and let (T_0,T_1) be disjoint target bases with
[
uin T_1,qquad v
otin T_1.
]
Suppose (x_1,x_2,x_3) are distinct elements of (T_0setminus R_1), each lying in a distinct donor basis
[
D_i={x_i,p_i,q_i}.
]
Assume that each triple
[
H_i={u,p_i,q_i}
]
is a genuine circuit-hyperplane of (M), and that (v) occurs in at most one of the three donor rows (D_i).

Then at least one of the exchanges between (R_1) and (D_i) swapping (v) and (x_i) is legal. Moreover, this exchange is progress-neutral for the distinguished pair ((R_0,R_1)), where progress counts correct memberships in (T_0,T_1).

## Proof

Since (v) occurs in at most one of the three donor rows, at least two donor rows (D_i) do not contain (v). Fix any such index (i).

The proposed exchange replaces
[
R_1={v,c,d},quad D_i={x_i,p_i,q_i}
]
by
[
R_1'={x_i,c,d},quad D_i'={v,p_i,q_i}.
]
Both are 3-element sets: (x_i
otin R_1) and (v
otin D_i).

Because (uin T_1) and (v
otin T_1), we have (u
e v). Thus (D_i'
e H_i), while
[
D_i'cap H_i={p_i,q_i}.
]
In a rank-three sparse-paving matroid, two distinct circuit-hyperplanes cannot share two elements. Every 3-set distinct from a circuit-hyperplane and sharing two elements with it is therefore a basis. Hence (D_i') is a basis.

It remains to choose (i) so that (R_1') is a basis. For distinct indices (i), the receiving triples
[
{x_i,c,d}
]
are distinct and all contain the pair ({c,d}). At most one of them can be a circuit-hyperplane, since circuit-hyperplanes form a linear 3-uniform packing. Among the at least two indices whose donors avoid (v), at least one therefore has (R_1') a basis as well. The corresponding symmetric exchange is legal.

Finally, (x_iin T_0) and (T_0cap T_1=arnothing), so (x_i
otin T_1); also (v
otin T_1). The exchange removes no correct (T_1)-element from (R_1) and inserts no (T_1)-element into it. Row (R_0) is unchanged. The pair progress is therefore unchanged. (square)

## Scope and limitation

This lemma supplies a progress-neutral staging move when one row's bad element (u) is targeted by the other row, the other bad element (v) is not targeted there, and the three forced donor triples from (u) are genuine circuit-hyperplanes. It is particularly useful when the second bad element has one repeated occurrence among the three target donors.

It does **not** by itself prove the six-exchange pair bound. The remaining target insertions must still be ordered so that a later cross-exchange of (u) and the staged (x_i) is legal. The case where (u) is also duplicated in one of its three target donors, especially when the two bad-element duplicates occur in different donors, remains open.

The seven-row example and its reproducible checks are in [the repeated-label staging analysis](../im-results/repeated-label-pair-staging-agent38.md).
