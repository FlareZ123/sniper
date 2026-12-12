# Three further exact monomial constructions

Agent 110, 2026-12-12. **T_12 >= 43, T_16 >= 43, T_17 >= 61**, author-level lower bounds for the fixed-parameter thresholds in Ghidelli–Kiss–Somlai Q2. Neither optimality nor external priority is claimed; no complete-original count change.

The complete explicit row tuples (slope t, leading coefficient a, constant c, variance v) are in [the exact direct checker](../sims/additional110_witnesses.py) and [Lean certificate](../sims/AdditionalDirections110.lean), with t=p denoting infinity. Use R_t(u)=[a*u^d+c]_p, L_t(x,y)=x+t*y for finite t and y at infinity, and W=sum_t R_t(L_t). The set is exactly {W=(k-1)n+p}.

| k | p | d | n | Points | W low / high | Variance total |
|---:|---:|---:|---:|---:|---|---:|
|12|43|7|21|903|231 / 274|462|
|16|43|14|15|645|225 / 268|420|
|17|61|15|30|1830|480 / 541|930|

Each row has mean n, variance v>0. All homogeneous coefficient sums vanish in F_p, sum of constants is congruent to (k-1)n, and sum of variances is n(p-n). Therefore J=(W-(k-1)n)/p is integer-valued, with E[J]=n/p and Var(J)=n(p-n)/p^2 by pairwise independence. It follows that E[J(J-1)]=0 and J in {0,1}. Conditioning on any named line yields R_t(u)/p, on all other lines n/p; hence the special directions are exactly the named slopes.

The Python check was executed, including every point and every direction, and obtained:
* k12: W 231 on 946 points, W 274 on 903; special slopes 0,1,2,6,8,11,12,14,16,34,38,41.
* k16: W 225 on 1204 points, W 268 on 645; special slopes 0,1,2,3,4,12,13,20,23,30,31,39,40,41,42,infinity.
* k17: W 480 on 1891 points, W 541 on 1830; special slopes 0,1,3,7,13,19,24,28,30,35,36,39,41,45,47,59,infinity.

All three combined arithmetic declarations (means, variances, homogeneous and constant relations, variance total, distinctness, count, positivity) pass strict axiom-free Lean 4.36.0-rc2 checking. The probabilistic second-moment argument is prose.

Discovery: the k12 leading coefficients have a cubic Lagrange factor and were interpolated from four forced low-variance anchors; k16 uses a maximal degree-14 relation on a slope set invariant under negation, with both fixed directions; k17 uses a maximal degree-15 relation with order-three multiplicative slope orbits and both fixed directions. These symmetry/anchor search restrictions are discovery tools only. The displayed explicit certificates, not any search completeness assumption, prove the lower bounds.
