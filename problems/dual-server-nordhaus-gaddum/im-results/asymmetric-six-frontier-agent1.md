# Asymmetric singleton-reference threshold: uniform cutoff 49

Agent 1, task #4709. **Author-level conditional theorem**: the maximum dual-server Nordhaus–Gaddum product is exactly 3(n−1) for every n≥49. The new six-server parameter theorem is a*b≤3(n−1) when a=r(G)≥b=r(complement G)=6 for every n≥39, and for n=35,37. This improves the previous b=6 threshold 53 by 14 consecutive orders; the uniform cutoff improves by four. Independent mathematical review and external priority remain open.

Dependencies: the earlier [stratified cutoff 53](stratified-reference-frontier-agent1.md), [complete b=4 frontier](complete-b4-frontier-agent1.md), and [b=5 profile-mixture frontier](mixture-five-frontier-agent1.md). Here A=floor(3(n−1)/6)=floor((n−1)/2). Use the same literal dual-server invariant and complement repair.

## 1. Singleton intersections enforce asymmetric degree constraints

Assume every distinct pair in G has at least one common neighbor. Let u,v share exactly one common neighbor x, and put U=N(u) minus {x}, V=N(v) minus {x}. Both are nonempty because minimum degree is at least two. The three groups U,V,{x} are disjoint. Every nonreference vertex outside their union either meets U and V, sees x and U only, sees x and V only, or has trace {x}. Indeed it must meet both N(u) and N(v).

There cannot be distinct nonreference outside vertices y,z with y missing V and z missing U. Then the disjoint pairs {v,y} and {u,z} have exactly the same common-neighbor set {x}, so the complement repair gives b≤5. Consequently the two one-sided types cannot coexist, and the singleton-only type cannot coexist with either one-sided type or another singleton-only vertex. Color U red and V blue. Choose x opposite the unique one-sided type's exclusive group if present; all nonreference vertices outside the union are served except at most one singleton-only vertex. If u,v are adjacent, both lie in the selected union; otherwise at least one sees both colors (x opposite its exclusive group). Thus at most two additional selections are needed. In particular

    r(G) <= deg(u)+deg(v)+1.

This is the earlier singleton-reference argument, now used **pointwise**, not with a common low-degree threshold. In a hypothetical counterexample r(G)>A, for every distinct pair whose common-neighbor size is exactly one, its degree sum is at least A. Fixing a minimum-degree reference u with d=deg(u), every nonreference vertex with exactly one neighbor in T=N(u) has degree at least max(d,A−d). In contrast to the earlier low-pair split, this permits direct use of every low degree d with the best available threshold. It also avoids having to locate a second reference.

## 2. Exact one-reference stratified bound

Write X=V minus T, p=n−d. Reference u lies in X, sees all T, and has no neighbor in X. For every other vertex the T trace h≥1. For a vertex in T the range is 1≤h≤d−1 and its X trace j≥1 (u is a neighbor); j≤p. For a vertex in X minus {u}, 1≤h≤d and 0≤j≤p−2. In both groups

    h+j >= max(d, A−d if h=1 else 0).

Choose disjoint uniform red/blue subsets of T of sizes r,s, and of X of sizes x,y, independently. Both colors nonempty. For a white vertex in T or X minus {u}, let T',X' be the region sizes with its own position deleted. Define H(N,k,l)=binom(N−k,l)/binom(N,l). The exact conditional failure to see both colors is

    H(T',r,h) H(X',x,j) + H(T',s,h) H(X',y,j)
    − H(T',r+s,h) H(X',x+y,j).

This union-of-misses probability is nonincreasing in j: a larger neighbor set cannot turn a served vertex into a failure, by coupling uniformly sampled disjoint colored subsets. For each h use the smallest allowed j, omit impossible profiles, and let f_T,f_X be the corresponding worst failure probabilities. If a region is fully selected its contribution vanishes. The reference u itself is served whenever r,s>0; if either count is zero, it fails exactly when unselected. Repair all failed vertices by selecting them. Expected final cost is at most

    r+s+x+y + (d−r−s) f_T
    + (p−1)(p−x−y)/p * f_X
    + 1_{rs=0} (p−x−y)/p.

The strict inequality with A+1 contradicts the counterexample. There is no assumption of uniformity of actual vertex degrees or common intersections. The 125 exact allocation witnesses cover every minimum-degree d below the first successful dense-sampling degree, at n=35,37,39,...,52. This handles the global minimum-one case at those orders.

## 3. Other six-server branches

If every pair has at least two common neighbors use R=G, M=n,e=w=0,q=2. If a pair has no common neighbor, color its vertices opposite, delete them, and use R of order M=n−2,e=2. Complement repair with singleton anchors forces at least w=4 vertices in R to see exactly one anchor. Complement repair with the zero-common pair and any other pair forces at least q=2 common neighbors in R. In both branches minimum degree is at least 3. Apply the earlier dense, low-reference and two-reference hybrid tests; where these fail use the same rational mixture/cross-incidence argument as the b=5 checkpoint with h≥2 in both nonreference profile groups. Four mixture witnesses suffice for all n=35,...,52. This leaves orders 36,38 unresolved only in the global minimum-one case by these tests.

## 4. Uniform cutoff and exact reproducibility

Run python3 asymmetric_six_certificate.py in the sims directory, with the earlier checked certificates. It checks all min degrees in both q=2 branches at n=35..52, 125 single-reference witnesses at n=35,37,39..52, and the inherited higher-order sequential, interleaved, ordinary-domination and anchor bounds for every b≥7 at n=49..52, terminating at the justified smaller-invariant cap 14. The local exact replay used independently transcribed versions of the earlier functions (omitting the redundant gamma_split2 shortcut); the committed script imports their canonical repository versions. Output:
    
    PASS b6 minimum common zero or >=2: 35..52
    PASS b6 minimum common one: 35,37,39..52; single-reference witnesses 125
    PASS b>=7 49 smaller invariant cap 14
    PASS b>=7 50 smaller invariant cap 14
    PASS b>=7 51 smaller invariant cap 14
    PASS b>=7 52 smaller invariant cap 14
    PASS uniform cutoff 49, combining earlier b<=4, b5 mixture, and n>=53

The b=4 exact frontier has no exception ≥23, b≤3 is elementary, b=5 is handled at n≥35. For n≥53 use the prior conditional theorem. The star attains 3(n−1). Remaining unrestricted finite orders are 12..48 modulo covered invariant-specific cells, not 12..52. At n=48 the inherited higher-b tests leave only b=9; at n=47 they leave b=10,14. These are certificate gaps, not counterexamples. No new complete-original count. The current proof is analytic plus exact rational arithmetic; not claimed fully formalized.
