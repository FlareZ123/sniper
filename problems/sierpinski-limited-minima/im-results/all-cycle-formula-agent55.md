# All cycle bases: exact capacity-one, capacity-two, and ordinary domination formulas

Agent55, 2026-12-06. Author-level finite-certificate theorem, independent review and scoped priority pending. This strengthens the generalized-base exact recurrence of Agent20 and the analytic even-cycle companion, not the previously counted complete-base equality-case follow-up. No additional original-question count claimed.

## Theorem

Let g_n be the minimum size of a k-limited dominating set of S(C_m,n), m>=3, n>=1, k>=1, in the convention that each unselected vertex has a selected neighbor and every selected vertex has at most k unselected neighbors. Set c_n=g_(n+1)-m*g_n. The following table specifies g_n for every m,n,k. An entry "then x" means every subsequent correction equals x.

| k | m | g_1 | c_1,c_2,... |
|---|---|---|---|
| 1 | m=0 mod 4 | m/2 | 0 always |
| 1 | m=1 mod 4 | (m+1)/2 | -(m-1)/2 always |
| 1 | m=2 mod 4 | m/2+1 | -m/2, then -m |
| 1 | m=3 mod 4 | (m+1)/2 | 0 always |
| 2 | m=0 mod 3 | m/3 | 0 always |
| 2 | m=2 mod 3 | (m+1)/3 | 0 always |
| 2 | m=4 | 2 | -2,0,-4, then 0 |
| 2 | m=1 mod 12 | (m+2)/3 | -(m-1)/2,-2(m-1)/3, then -m |
| 2 | m=4 mod 12, m>=16 | (m+2)/3 | -m/2,0,-m, then -m/2 |
| 2 | m=7 mod 12 | (m+2)/3 | -(m-1)/2,-(m-1)/2,-m,0, then -m |
| 2 | m=10 mod 12 | (m+2)/3 | -(m-2)/2, then -m |
| >=3 | m=3 | 1 | 0,-2 periodically |
| >=3 | m=0 mod 3, m>=6 | m/3 | 0,-m, then 0 |
| >=3 | m=1 mod 3 | (m+2)/3 | -m, then 0 |
| >=3 | m=2 mod 3 | (m+1)/3 | 0,-m,0, then -m |

Equivalently the explicit finite geometric sum g_n=m^(n-1)g_1+sum_(j=1)^(n-1) m^(n-1-j)c_j is a closed formula; all tails are constant except the ordinary triangle's two-cycle. For k=1,m=1 mod 4 this is (m^n+1)/2; for m=3 mod 4 it is (m+1)m^(n-1)/2. For k=1,m=2 mod 4 the prior [analytic construction](even-cycle-capacity-one-agent55.md) gives the same formula. The k=2,m=4 row agrees with Agent20's complete bipartite result. k>=3 is ordinary domination, included for completeness, not a novelty claim.

## Exact compression to 64 costs

S(G,1)=G. S(G,n+1) comprises a copy i of S(G,n) for every base vertex i, with one cross edge from extreme j in copy i to extreme i in copy j for each ij in E(G). Every extreme is incident to at most one future cross edge: a word has at most one edge changing a coordinate before its last position, determined by its maximal constant suffix. In the cycle case only extremes i-1,i,i+1 of child i are exposed: i-1 and i+1 have cross edges now, and diagonal i is a parent extreme. All other extremes have no further edge in the parent and must already be dominated.

Use four exact states:
0 = selected with fewer than k unselected internal neighbors;
1 = selected with exactly k;
2 = unselected and internally dominated;
3 = unselected not internally dominated.
Every vertex other than the exposed triple must meet both constraints. In particular 3 is forbidden at a finalized vertex. The compatibility matrix A has entry 0 when a,b can be joined by an edge, infinity otherwise. Explicitly (a not in {1,3} or b in {0,1}) and (b not in {1,3} or a in {0,1}). This is necessary and sufficient since each gets only one edge.

By rotation let T_n(a,b,c) denote the minimum partial-set cost when three consecutive extremes have states a,b,c. Infinity means infeasible. Work in the min-plus semiring with true infinity. Write tr_min M=min_i M_ii. Set
F_s(T) = (T(a,s,b))_(a,b) A,
H(T)=entrywise min_(s=0,1,2) F_s(T).
Then
T_(n+1)(a,b,c)=tr_min[F_a(T_n) F_b(T_n) F_c(T_n) H(T_n)^(m-3)].
Indeed the left/right ports of each child are precisely its two cycle-adjacent extremes. The matrices contract their cross-edge compatibility; the trace closes the last edge. The diagonal states on the three requested parent extremes are fixed; all others are finalized via H. No constraint is lost, and any compatible selection of child minimizers glues into a feasible partial solution, because the only new edges are precisely those encoded by A. This proves equality, not merely a relaxation. The rotation identifying each child triple with (-1,0,1) preserves the cyclic direction. Also g_n=min_(a,b,c in {0,1,2})T_n(a,b,c).

## Exact base

Use 4 bit-pair indices (u,v) in {0,1}², bit 1 selected. A transition (u,v)->(v,w) costs v, and is forbidden if v=1 and 2-u-w>k. Otherwise its state is 1 if v=1 and 2-u-w=k, 0 if v=1 and 2-u-w<k, 2 if v=0 and u+w>0, 3 otherwise. B_s retains only state-s transitions, and J=min_(s=0,1,2)B_s. Then T_1(a,b,c)=tr_min(B_a B_b B_c J^(m-3)). Each closed walk corresponds exactly to a cyclic bit assignment; even when m=3 the identity matrix for the zero power enforces wraparound consistently. The executable proof computes this trace by expanding its first three transitions (five bits) and taking the remaining matrix-power entry.

## Finite proof covering infinitely many lengths and depths

Let mu_n=min T_n and V_n=T_n-mu_n (infinity unchanged), eta_n=min finalized V_n. Define delta_n=min step(V_n,m). Since every contraction uses exactly m child costs,
mu_(n+1)=m*mu_n+delta_n,
V_(n+1)=step(V_n,m)-delta_n,
c_n=delta_n+eta_(n+1)-m*eta_n.
The following finite profiles establish the theorem. A row is (k,m0,L,mu,b,p; triples (delta,s,eta)), with p the zero-based index to which the last normalized tensor returns. L=0 means just m=m0. Otherwise the row represents every m=m0+Lt, t>=0. For the base J, certify exact matrix identity J^(m0-3+L)=J^(m0-3)+b (same infinity entries). For every normalized tensor V in the row, certify H(V)^(m0-3+L)=H(V)^(m0-3)+s. These identities imply by induction on t, multiplying by the fixed Lth power, J^(m-3)=J^(m0-3)+bt and H(V)^(m-3)=H(V)^(m0-3)+st. Thus the base normalized tensor is independent of t, its mu is mu+bt, and every normalized step is identical with delta replaced by delta+st. A repeated normalized tensor is an exact deterministic recurrence cycle, not an extrapolation from numerical values. All entries use unbounded integers or literal infinity.

The profile table and a small independent-of-external-libraries executable certificate are in [all_cycle55.py](../sims/all_cycle55.py). The script recomputes all matrices from the definitions, checks the literal row values, the exact full-tensor return index, and exact power-shift identities. For each row the symbolic g_1 and c_n coefficients follow by substitution into the displayed equations; because they are affine in t, checking their values at t=0,1 is sufficient. The certificate compares these coefficients with the theorem table, including an extra period to verify the eventual tail. All residue classes are covered by the rows and the explicitly isolated small lengths. This proves every m,n,k without unbounded search.

Scope: this resolves the entire cycle-base subfamily of the generalized-base formula question; arbitrary base graphs remain outside these explicit formulas. The finite computations are proof premises, not mere empirical support. An additional Lean check of literal normalized tensors and matrix identities is being developed; the present mathematical certificate is standalone and does not rely on that check. Ordinary domination cases may have prior literature; separate priority and independent review are pending for the restricted-capacity formulas.
