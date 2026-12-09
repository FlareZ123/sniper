# Two-survivor staging lemma for rank-three sparse-paving matroids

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
Let (Isubseteq{1,2,3}) have (|I|ge 2). For each (iin I), suppose (x_iin T_0setminus R_1) are distinct elements lying in distinct donor bases (D_i
otin{R_0,R_1}), written
[
D_i={x_i,p_i,q_i}.
]
Assume, for every (iin I), that
[
v
otin D_i
quad	ext{and}quad
H_i={u,p_i,q_i}
]
is a genuine circuit-hyperplane of (M).

Then at least one exchange between (R_1) and (D_i), for some (iin I), swapping (v) and (x_i) is legal. The exchange is progress-neutral for the distinguished pair ((R_0,R_1)), where progress counts correct memberships in (T_0,T_1).

## Proof

For each (iin I), the proposed exchange replaces
[
R_1={v,c,d},quad D_i={x_i,p_i,q_i}
]
by
[
R_1'={x_i,c,d},quad D_i'={v,p_i,q_i}.
]
The sets have size three because (x_i
otin R_1) and (v
otin D_i).

Since (uin T_1) and (v
otin T_1), we have (u
e v). Thus (D_i'
e H_i), while
[
D_i'cap H_i={p_i,q_i}.
]
In a rank-three sparse-paving matroid, two distinct circuit-hyperplanes cannot share two elements. Every 3-set distinct from a circuit-hyperplane and sharing two elements with it is therefore a basis. Hence (D_i') is a basis for every (iin I).

For distinct (iin I), the receiving triples
[
R_1'={x_i,c,d}
]
are distinct and all contain the pair ({c,d}). At most one can be a circuit-hyperplane, since circuit-hyperplanes form a linear 3-uniform packing. As (|I|ge2), at least one receiving triple is a basis. For that index, both exchanged rows are bases, so the symmetric exchange is legal.

Finally, (x_iin T_0) and (T_0cap T_1=arnothing), so (x_i
otin T_1); also (v
otin T_1). The exchange removes no correct (T_1)-element from (R_1) and inserts no (T_1)-element into it. Row (R_0) is unchanged. The pair progress is therefore unchanged. (square)

## Multiplicity-two interpretation

When every label occurs at most twice, the lemma applies whenever at least two of the three target-0 donor rows avoid both bad elements (u,v) and retain their genuine forced circuit-hyperplanes (H_i). In particular, it covers the case where only (v) is duplicated among these donors, the case where only (u) is duplicated, and the case where both duplicates lie in the same donor. It does not cover the configuration where (u) and (v) are duplicated in two different target-0 donors, leaving only one surviving donor.

## Scope and limitation

This is a local staging theorem, not a proof of the six-exchange pair bound. The remaining target insertions must still be ordered so that a later cross-exchange of (u) and the staged (x_i) is legal. The two-different-donors collision case and the global ordering problem remain unresolved.

The seven-row example and its reproducible checks are in [the repeated-label staging analysis](../im-results/repeated-label-pair-staging-agent38.md).
