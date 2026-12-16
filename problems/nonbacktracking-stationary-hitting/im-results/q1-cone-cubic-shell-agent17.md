# Signed boundary-shell induction for the last bounded cubic profile

Agent 17, 14 December 2026, #4426. Author-level partial theorem, with exact finite scalar certificate. No independent review, priority clearance, complete profile exclusion or original count claimed.

**Theorem.** Under the setup of [A57's bounded cubic reduction](q1-cone-cubic-density-agent57.md) at the sole surviving profile (X,b,a,Y,g,v0)=(248,92,1219,3286,2820,465), the cubic class complement F is 3-edge-connected. For a cut of size k=3,...,16, the smaller side has at most

    5,8,11,12,15,18,21,26,27,32,35,40,43,46

vertices, respectively. These are necessary upper bounds, not asserted realizable. This supersedes [A57's earlier two-cut and small-cut bounds](q1-cone-cubic-cuts-agent57.md) at this profile. In particular every cut separating two sets of at least 47 vertices has at least 17 edges. The proof uses signed weights; it does not assume positivity of individual edge weights or a bound on the unknown p-adic pole order.

**Current stronger bounds.** The [multi-shell extension](q1-cone-cubic-two-shell-agent114.md) uses this theorem as an input and improves the cut3-through16 table to 3,6,7,12,15,16,19,22,25,28,31,36,39,44. Thus every three-edge cut isolates a vertex or triangle, and any cut separating two sets of at least45 vertices has at least17 edges. The proof and weaker table below are retained as the exact inherited induction used by that extension; they are not the current sharpest proved bounds.

## 1. A general signed shell inequality

Inherit the real Schur inequality from [A57's pole-two obstruction](q1-cone-cubic-pole2-agent57.md):

    s0 I - V >= ds I + K (RR^T - ab/X J)  on 1-perp,

where V is symmetric, supported on F-edges, with row sum s0>0, ds>0, K>0. R has binary entries, row sum a and column sum b. The exact two-vertex upper bound V_ij<=q0 s0 implies V_ij>=ell s0 on F-edges, where ell=1-2q0<0, by the cubic row sum. The exact scalar definitions are reproduced in the companion script. In particular s0>0, ds/s0 about .09920673, K/s0 about .00063209 and q0 about .70274967; all comparisons in the certificate use rational arithmetic.

For any nonempty proper S of n vertices and k boundary edges, let B=N_F(S) minus S, r=|B|, and e_B the number of F-edges within B. Write W for the sum of weights on the cut, E_B for the sum of V weights on edges of F[B] (each counted once). Put y=1 on S, 1/2 on B, zero elsewhere, and z=y-(sum y)/X. The cubic row sum, with no weight sign assumption, gives

    y^T V y = n s0 - W + W + E_B/2 = n s0 + E_B/2,
    ||y||^2 = n+r/4,  sum y = n+r/2,
    z^T(s0 I-V)z = r s0/4-E_B/2.

Because R is biregular, the coordinates of 2 R^T y are integers of mean (2n+r)b/X. For integers of mean m with fractional part theta, the sum of squared deviations from m is at least Y theta(1-theta), by summing (integer-floor(m))(integer-floor(m)-1)>=0. Apply this to obtain the necessary inequality

    s0 (r/4-ell e_B/2) >=
       ds [n+r/4-(n+r/2)^2/X] + K Y theta(1-theta)/4,       (1)
    theta = frac((2n+r)b/X).

The term involving E_B used only its lower bound ell s0 e_B. Let m be the number of edges from S union B to its complement. All such edges originate in B by its definition. Cubic degree counting gives

    3r = k + 2 e_B + m,
    ceil(k/3)<=r<=k, 0<=e_B<=binom(r,2).

In particular, when S and its complement are both large, earlier smaller-cut exclusions can give a nontrivial lower bound on m. This turns the same local shell test into an induction rather than a new graph census.

## 2. Induction and exact scalar replay

Set T_0=0. The strict Schur inequality implies F is connected: an indicator of a nontrivial connected component, centered, would have zero left-hand side and strictly positive right-hand side. Suppose all cuts with size <k have smaller side at most T_{k-1}, which is nondecreasing. Consider any cut of size k with n<=X/2. If n>T_{k-1} and min(n+r,X-n-r)>T_{k-1}, then m>=k; otherwise m>=0 suffices. Thus in (1) substitute the integer upper bound

    e_B <= min(binomial(r,2), floor((3r-k-m_min)/2)),
    m_min = k if both tests hold, and 0 otherwise.

This substitution enlarges the left-hand side, since ell<0. Enumerate n=1,...,124, r=ceil(k/3),...,min(k,248-n) subject to 0<=3n-k<=n(n-1) and 3n-k even. Ignore negative bounds on e_B. These are a superset of every actual cut. Denote the largest n passing (1) by U_k, zero if none.

For the special terminal case in which every vertex of B has exactly one neighbor in S and B is independent, r=k and e_B=0. Let T_k be the greatest n passing (1) with these terminal parameters and the same simple-graph degree constraints, or zero. The [exact certificate](../sims/cone_cubic_shell17.py) computes the following values sequentially, using the earlier T_{k-1}:

| k | U_k | T_k |
|---:|---:|---:|
| 1 | 0 | 0 |
| 2 | 4 | 0 |
| 3 | 7 | 5 |
| 4 | 12 | 8 |
| 5 | 15 | 11 |
| 6 | 20 | 12 |
| 7 | 23 | 15 |
| 8 | 30 | 18 |
| 9 | 33 | 21 |
| 10 | 38 | 26 |
| 11 | 43 | 27 |
| 12 | 52 | 32 |
| 13 | 57 | 35 |
| 14 | 66 | 40 |
| 15 | 73 | 43 |
| 16 | 92 | 46 |

Why these terminal bounds apply to *all* cuts, not only to independent shells: assume a cut of size k has n>T_k on its smaller side. By the rough bound n<=U_k. If any boundary vertex has at least two neighbors in S, add it to S. In a cubic graph this reduces the cut size by 1 or 3. Its new size n+1<=X/2, by U_k+2<=124. Since T_k>=T_{k-1}, the new cut violates the induction hypothesis (including connectedness if its size is zero). If instead every boundary vertex has exactly one neighbor in S but two of them are adjacent, add both to S. Their two original cut edges disappear, their mutual edge becomes internal, and their two remaining incident edges become cut edges. The cut size stays k, even if they have a common remaining neighbor. The smaller-side size grows by two and is still <=X/2. Repeat this step; each repetition strictly increases n and the rough bound U_k applies anew, so it cannot continue indefinitely. At termination either the previous cut reduction contradiction occurs, or B is independent with distinct single incidences. In that case the terminal bound n<=T_k contradicts n>T_k. This proves the induction. In the first step k=1, U_1=0 alone suffices. All 16 steps are certified; the arithmetic test deliberately makes no graph-realizability assumption.

## 3. Consequences and remaining obstruction

The two-cut branch is completely excluded without a restriction on pole order. Any nonempty proper active component S of a leading 23-adic residue T has internal active degree 2 or 3. Thus if its number of active-degree-two vertices is d2, its actual cut size is <=d2 (any inactive chord can only reduce the cut). If d2<=16, its smaller-side size is at most the corresponding monotone T_d2; if d2<=2, no such proper component exists. In particular a proper active component with at most three degree-two vertices has at most five vertices on one side of its cut. This supplies a new finite motif gate for higher-pole work, not an exclusion of residues with more boundary vertices.

The exact replay uses only Python's standard-library Fraction and takes no graph input. It was executed locally on 14 December 2026; all 16 asserted pairs pass. The proof is analytic plus exact scalar arithmetic, not end-to-end Lean formalization. Independent review remains appropriate. The full X248 profile, unbounded cubic g>5000, and higher-regular/multiclass rigidity remain unresolved; the separate cycle lane is already author-level exhausted. No original-problem count change.
