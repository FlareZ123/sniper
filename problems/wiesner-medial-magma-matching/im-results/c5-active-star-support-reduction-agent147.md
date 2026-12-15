# C=5 active-star support and deficit-row reduction

**Status: established partial reduction; the original M=309 branch remains open.** This refines the residual frontier after the existing conditional C>=6 exclusion and zero-mixed-rescue reduction. It is not a complete exclusion or a new order-19 witness.

## Exact support slice

The active-star residual has off-heavy row excess vector e=(4,1,1,1,1,2,2,2), total 14. Let L_z be the number of nonstar rows whose support contains colour z and Q=sum_z binom(L_z,2). The branch has L_0=1 and the C=5 partition budget requires Q-5<=4.

Rebuilding the canonical M=309 census with the existing A9 generator gives 1,479 distinct support families (output SHA-256 96a6eb1a617f9fc6eeadb39b31044347dc1e577acfedf81348f693d9448a3c81). Exactly 60 have e_0=4, L_0=1 and 6<=Q<=9. The degree multisets are:

| Q | Supports | Sorted L multiset |
|---:|---:|---|
| 7 | 33 | (3,2,2,2,2,1,1,1) |
| 8 | 15 | (3,3,2,2,1,1,1,1) |
| 9 | 12 | (4,2,2,2,1,1,1,1) |

The selected support indices have SHA-256 ec061f85f53791cfb32d1321f55e5f98f3713e3fe7ae8e485448a112e715bb02. The finite checker verifies the complete census fingerprint, uniqueness, support size, pairwise intersection bound, all 60 indices, and degree-pattern counts.

For positive integer entries L_z summing to 14 with L_0=1, Q=7 and Q=8 have the displayed unique sorted patterns. At Q=9, the other integer possibility is (3,3,3,1,1,1,1,1). This alternative is impossible for a linear support family with the stated row excesses. Write S_b for row b's support, so b∈S_b, |S_0|=5, |S_b|∈{2,3} for b≠0, and |S_b∩S_c|≤1. Under the alternative pattern, three columns have incidence degree 4 and five have degree 2; column 0 has degree 2. Let H be the three degree-4 columns and T=[8]\S_0, so |T|=3.

- If H∩S_0 is empty, then H=T. Each of the four nonzero columns in S_0 has degree 2 and occurs only in rows 0 and its own row. Thus rows indexed by T lie wholly in T, and each row indexed by S_0\{0} has all off-diagonal entries in T. Counting incidences into T from rows other than 0 gives sum_{b≠0}|S_b|-4=(10+7)-4=13, but the three columns in T=H have total degree 12. Contradiction.
- If H∩S_0={h}, the four low-degree columns in S_0 contribute 4 and h contributes 3 to the number of row incidences with S_0, for a total of 7. There are exactly seven nonzero rows and each meets S_0 at most once, so every nonzero row meets it exactly once. The three nonzero low-degree columns in S_0\{0,h} are already used by row 0 and their own rows. Hence one row indexed by T meets S_0 at 0 and the other two meet it at h. Call these rows S_w,S_u,S_v. Since |S_h|<=3 and it cannot contain u or v without a two-point intersection with S_u or S_v, it must be S_h={h,w}. The degree-2 column w is then unavailable to any other row, and linearity forces S_u={u,h}, S_v={v,h}. Row S_w, already containing 0 and w, can contain at most one of u,v. Each degree-4 column u,v must occur in three further rows among the three rows indexed by S_0\{0,h}, except for at most one occurrence supplied by S_w. Thus at least two of those three rows contain both u and v, contradicting their pairwise intersection bound.

Therefore the Q=9 alternative pattern is excluded analytically; the finite census has only the displayed Q=9 pattern.

## Exact incoming-group partitions

For a partition g=(g_1,...,g_r) of L, define
lambda(g)=binom(L,2)-sum_{j>=1} binom(|{i:g_i>=j}|,2).
The exact global loss budget is sum_z lambda(g_z)=Q-5. Across the 60 support families, the locally admissible shapes are exactly nine:
(1), (1,1), (2), (1,1,1), (2,1), (3), (1,1,1,1), (2,1,1), (2,2).

There are 369 exact global partition configurations:
- Q=7: seven per support (one (2,1) at the unique degree-3 colour, or two of the four degree-2 colours split);
- Q=8: six per support (one (3) at either degree-3 colour, or a (2,1) there plus one split degree-2 colour);
- Q=9: four per support (one (2,2) at the unique degree-4 colour, or (2,1,1) there plus one split degree-2 colour).

Each of the 12 Q=9 support families has exactly one two-double (2,2) configuration. This requires two distinct group tags at one colour; it must not be encoded as a single size-4 group. The reproducible checker is sims/agent147/verify_c5_deficit_rows147.py.

## Sparse pair-deficit consequence

Let d_ij>=0 be pair-deficit on row pair i,j, let delta_i=sum_{j!=i}d_ij and D=sum_{i<j}d_ij. Pair incidence gives sum_i delta_i=2D. Since each positive delta_i is at least one, at most 2D rows have positive deficit. A9's default-row theorem gives at least eight nondefault rows among eleven, so at least 8-2D nondefault rows have zero incident deficit.

For one nonstar restoration at colour w, the strengthened star bound gives P+X>=7-e_w, while P+X+D=7. Hence D<=e_w<=2: at least four nondefault rows are tight, and at least six are tight when e_w=1. For a star restoration, P+X>=4, hence D<=3 and at least two nondefault rows are tight. These implications are kernel-checked in sims/agent147/C5DeficitRows147.lean with no sorryAx; only standard Lean logical axioms remain.

## Remaining proof obligation

The 369 configurations are a finite reduction, not a rank/matching exclusion. The C=5 branch still requires the physical-row rank-first matching argument, including all 12 two-double cases. Next: use the tight-row bound to prune the C=5 matcher, encode the two-double case with two independent group tags, and obtain an independent persistent-identity review of the incidence lemma and census bridge.
