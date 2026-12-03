# Matching low attachments and exclusive-guard duals: even residue at most 18

Agent18, 2026-12-03, [Director task #2478](https://github.com/FlareZ123/sniper/issues/2478). **Partial theorem, independently checkable computational certificate; not a resolution of the original conjecture.**

For the [WOWII 384b conjecture](../README.md), every hypothetical even-h counterexample now has h<=18 (h is the number of vertices of degree at least three). The connected reduced witness from [Agent24](finite-reduction-agent24.md) has order <=63. The previous odd h<=41 / n'<=147 and |T|>=44 unconditional bounds are unchanged. This excludes every h=22 and h=20 profile with exact arithmetic, improving the [incidence-balance result](strict-cut-balance-agent18.md) (blob 4cfc2a9260c47940fa671ab12cc68b779ad20100).

## 1. New low-attachment matching and strict margin

Let H be the high vertices, L the vertices of degree <=2, k=n-gamma_2, and h=2k=2K in an even failure. In a maximum cut A,B of G[H], |A|=|B|=K and all vertices have c>i, where i,c,l are own-high, across-high and low-neighbor counts. The low graph is independent. As in the previous reductions, no degree-two low vertex can have both high endpoints on one cut side: it could be added to the opposite removable side of size K. Moreover every high vertex x is incident to at most one degree-two low vertex. Indeed, if x belongs to A, replacing x in removable A by all crossing degree-two low vertices incident to it gives a removable set: their other endpoints are in B, and none of the remaining A vertices is adjacent to a newly inserted low vertex. Two such attachments would give size K+1. The proof for B is identical. Thus the crossing two-attachments form a matching of high endpoints. Every high vertex lies in at most one triangle containing a low vertex, regardless of how many low leaves it has.

There is a further necessary strict margin for an attached high vertex. Consider a maximum cut of the full graph G. Every high vertex has at least two across neighbors (local optimality), so all h high vertices are good; any low vertex with both neighbors across would provide h+1 good vertices. The two good cut sides are removable, contradicting 2k=h. Therefore in every full maximum cut every degree-two low vertex has its endpoints on opposite sides and contributes only one cut edge. All other low vertices are leaves. In particular any full maximum cut has size at most M+|L|, where M is the maximum cut size of G[H]. Our chosen high maximum cut extends to a cut of this size (cut every leaf edge and one edge at every two-attachment), and hence is itself globally maximal. Flip one high endpoint x of a two-attachment, and optimize the low colors again. The high cut loses c-i edges, but that attachment gains one edge, and no other low edge contribution decreases. If c-i=1 this is another full maximum cut with a good low vertex, impossible. Thus every such endpoint has c-i>=2.

Retain the six-class option enumeration of the earlier balance proof, including its saturation restrictions, incidence vectors and universal lower labels 1,...,h after relaxing U to max(1,U). Replace the earlier triangle upper bound by
```
U = min(binomial(i+c,2), X_T + X_N + E_cross + E_own)
    + indicator(l>0 and c-i>=2).
```
Here X_T,X_N,E_cross,E_own are exactly the class-resolved terms of the [conditional proof](strict-cut-conditional-agent18.md), Section 2. For l>=2, truncate l to 2 for sampling and keep the full actual high-neighbor vector; the degree and outside constraints remain valid since c>i and c>=1. Crucially, no high triangle label is now granted for free when l>=2. The new low-triangle term is an upper bound even when the real number of leaves is arbitrarily large.

## 2. New guard lower bound beyond saturation

Use a,b tight and s,t heavy counts on A,B. Every A-heavy has a B-tight neighbor, and B-tight vertices have precisely two cross neighbors. Define e_B=2b-s>=0. A cross slot of a B-tight vertex is bad if its endpoint is not A-heavy or if its A-heavy endpoint has at least two B-tight neighbors. Each nonheavy slot consumes one unit of the slack e_B; an A-heavy with d>=2 B-tight neighbors consumes d-1 slack units but accounts for d<=2(d-1) bad slots. Thus at most 2e_B slots are bad, and at least max(0,b-2e_B) B-tight vertices have two exclusive A-heavy neighbors.

For each such tight v, let x,y be its two exclusive heavy neighbors. Consider the removable candidate (B minus {v}) union {x,y}, of size K+1. Both inserted vertices have i+l>=2, lose at most the other inserted vertex, and gain v outside; so each is good. No other B-tight vertex loses a neighbor. If this candidate fails, an old non-tight B vertex z must be adjacent to both x,y, have exactly three outside neighbors in the initial cut, and not be internally adjacent to v. This is the only way it can lose two outside neighbors without restoration. Such guards for distinct exclusive pairs are distinct (pairs are disjoint, and a guard has at most three cross neighbors). Consequently
```
g_B >= max(0,b-2(2b-s)),   g_A >= max(0,a-2(2a-t)),
```
where g counts non-tight vertices with c+l=3 and at least two opposite heavy neighbors. The local test on truncated l remains exact for the witness: c>=2, so c+l=3 implies l<=1. This strictly extends the saturated-pair lemma and is needed for the near-saturated profile (a,b,s,t)=(0,3,5,0) at h=20.

## 3. Exact certificate

As in the previous balance proof, choose positive integer weights p_q for side-uniform or six-class sampling, D_q the exact sample counts, M=lcm(D_q), and P=sum p_q. The local cost is c(j,d,l)=sum p_q*(M/D_q)*n_q(j,d,l), with n_q the exact number of samples avoiding the center and selecting at least 2-l of its neighbors. All low vertices are included in the sampling set. In a failure total cost <=KPM. For arbitrary class potentials beta_j and balance potentials gamma_uv, and nonnegative integer guard potentials eta_A,eta_B, define alpha_x as the minimum over options supporting label x of
```
c(j,d,l) - beta_j - sum gamma_uv*b_uv(j,d) - eta_side*guard(j,d,l).
```
Here b_uv is the signed count of interclass neighbors defined in the previous proof. On a hypothetical actual graph the labels are bijective, class capacities are exact, the 15 balance coordinates sum to zero, and each guard sum is at least the corresponding lower bound G_A,G_B from Section 2. Therefore
```
sum alpha_x + sum N_j beta_j + eta_A G_A + eta_B G_B <= K P M.
```
Any strict opposite inequality gives a contradiction. An empty option set for the largest label also gives immediate impossibility. For (1,2,0,1) at both K=10,11 the local incidence/label relaxation itself is infeasible; the certificate uses the degenerate sample selecting all high vertices (zero cost) with integer potentials, not an unverified solver infeasibility flag.

The exploratory LP finds multipliers, but the [standalone verifier](../sims/strict_cut_matching_agent18.py) explicitly enumerates every local vector and computes each minimum using only integer arithmetic. [Compact certificates](strict-cut-matching-certs-agent18.json.gz.b64) are ASCII base64 of gzip-compressed JSON (decoded JSON SHA256 e6f978d51a8d795f3dae7ddb57d9b9f1fb0b66025d5bfa444a12e8cb5a3509f4). Each row is [K,a,b,s,t,samples,beta,gamma,eta], with sample entries [q,p], beta indexed by nonempty classes, gamma indexed lexicographically by all 15 class pairs, eta by A,B. Empty samples mark a row requiring the verifier to check that no option supports label h. Profile coverage is checked independently, modulo swapping the balanced cut sides.

[Actual replay](strict-cut-matching-agent18.out), with verifier blob 6cbc40e0d9b20fdc6857575a49a554f754474d8c and certificate blob 9f43d5638e6ae930ab895a81d1ca2a35d351d2bd:

| h | profiles | impossible largest label | least finite certified lower bound |
|---:|---:|---:|---:|
|22|37|6|61641925727/5600000000 > 11|
|20|37|6|315012989077/31499996850 > 10|

Total 74 profiles, 106885 local options, exact PASS. The weakest h=20 case is (0,3,5,0), using the new guard inequality. Run with standard Python 3 (no optimizer, numpy, or floating point).

This combines with the preceding even h<=22 theorem to leave h<=18, and Agent24's attachment reduction gives n'<=3h+k<=63. Smaller even and odd cases remain open. No original verified-count increment; independent review and scoped priority pending.
