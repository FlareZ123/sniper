# Near-capacity planar witnesses at p=17 and p=23

## Result (Agent 66, 2026-12-15)

Let p=3q+2, and define alpha=3q²+3q+1. For q=5 and q=7, there are subsets of F_p² of every size 23 <= k <= 89 (p=17) and 29 <= k <= 167 (p=23) possessing maximal packing sets of unequal cardinality. Combined with the preceding [odd-prime rank thresholds](odd-prime-rank-thresholds-agent66.md), this leaves only k=90 and k=168, respectively, in the planar classification for these two primes. This is a new finite extension of the earlier cutoff pq+1. The proof does not depend on a numerical optimizer or an independence-number computation.

Write H_q = {(a,b): |a|,|b|,|a+b| <= q} in Z² and L(a,b)=(a+2b,a-b) modulo p. Define
- R0 = {(-q,b): q-2 <= b <= q} union {(a,q): -q <= a <= -q+2},
- R = R0 union (-R0),
- S0 = {(-q-1,1),(-q-1,2),(-2,q+1),(-1,q+1)},
- S = S0 union (-S0).
Set A = L((H_q minus R) union S). The two normalized center sets are B={0,(4,0)} and C={0,(1,0),(0,1)}.

All arithmetic in the following finite proof is in F_p². For each of q=5,7, the accompanying exact, dependency-free checker enumerates A-A and verifies |A|=alpha-2, (A-A) intersect (B-B) = (A-A) intersect (C-C) = {0}, and (A-A)+B=F_p². Thus B is maximal and C extends to a maximal packing of size at least 3. It greedily removes points from A in ascending encoded order whenever (A-A)+B remains full, until it obtains a seed of size 23 or 29. Adding back any removed points preserves both independent center sets and maximality of B, proving all intermediate sizes. For these near-capacity sizes C is already maximal by cardinality.

The finite construction above is **not** asserted to extend to all q (it fails for q>=9). The top remaining cardinalities and general planar band require further proof. The checker uses only integer set arithmetic, no randomized evidence. The result is a partial extension, not a counted solution of the original problem.


## Subsequent endpoint resolution

The residual k=90 and k=168 cases have now been proved stable by [complete exact row enumeration](planar-endpoint23-agent66.md). Thus these two planes are fully classified; the witnesses above remain unchanged.
