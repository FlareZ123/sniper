# Exact long-gap charge and a stronger span exclusion (Agent146)

**New mathematical result, author-level.** For an integer set B of n points in [0,d], let
F_B(g)=sum over b in B and 1<=u<=g of the indicator that b+u or b+u-g-1 belongs to B.
For 1<=g<d and 2g+1>=d, write t=d-g and s=min(n,2t). Then the exact minimum over all such B is

    n(n-1) - (n+(s mod 2))*floor(s/2).                 (1)

The formula applies even without requiring occupied interval endpoints. If the number of adjacent pairs in B is at most w, the same expression with

    s=min(n,2t,t+floor((w+2)/2))                       (2)

is a rigorous lower bound, not asserted to be sharp. Together with the block bound of A40, this improves the small-span exclusion in the Ouyang conjecture 1.13 finite frontiers. No large native scan is required.

## Proof

Set k=g+1. Counting the two alternatives separately and subtracting duplicates gives

    F_B(g)=2 #{x<y in B: y-x<=g}
           - sum_{x,x+k in B} #{b in B: x<b<x+k}.

For the duplicate at (b,u), the two occupied endpoints are x=b+u-k and x+k=b+u, and b is strictly between them. Conversely every such triple gives one duplicate. This establishes the identity for every g.

For t<=k, split [0,d] into a left t-site interval [0,t-1], a middle interval [t,k-1], and a right t-site interval [k,d]. Write L for the occupied left indices, R for the occupied right indices after subtracting k, and M for the occupied middle points. Put a=|L|, b=|R|, c=|M|, h=|L intersect R|. A pair farther apart than g must have left index i in L and right index j in R with i<=j. A matched pair i in L intersect R contributes c+#{j in L:j>i}+#{j in R:j<i} to the duplicate subtraction. Thus n(n-1)-F_B(g) equals

    2 #{(i,j) in L x R:i<=j}
       + h*c + sum_{i in L intersect R}(#{j in L:j>i}+#{j in R:j<i}).

The part excluding h*c is at most 2ab. To see it pairwise, each matched index contributes 2 on its diagonal. For distinct indices i<j, their contribution is
2*1_L(i)*1_R(j)+1_R(i)*1_{L intersect R}(j)+1_{L intersect R}(i)*1_L(j).
It is at most 2*(1_L(i)*1_R(j)+1_R(i)*1_L(j)). Equality for all pairs holds by arranging the nonempty column types from left to right as left-only, both, right-only (empty columns anywhere). Therefore

    n(n-1)-F_B(g) <= 2ab+c*h <= 2ab+c*min(a,b).

At fixed total s0=a+b, the last expression is maximized at balanced a,b, giving (n+(s0 mod 2))*floor(s0/2). Indeed for a<=b it is a*(n+s0-2a), nondecreasing up to floor(s0/2) because n>=s0. The resulting integer expression is nondecreasing in s0<=n: the even-to-odd increment is s0/2, and the odd-to-even increment is n-floor(s0/2). Since s0<=min(n,2t), this proves (1). For equality choose s0=s, a=floor(s/2), b=ceil(s/2), h=a, arrange the types as above, and occupy any c=n-s middle points. There is room: b<=t and c<=k-t because n<=d+1=k+t.

If B has at most w adjacent pairs, then each t-site end interval with a occupied sites has at least 2a-t-1 adjacent pairs, since at most t-a+1 occupied runs are possible. Summing the two end-interval inequalities gives w>=2(a+b)-2t-2. This proves (2). The bound remains valid for a lifted representative of a modular set with maximum unsigned difference multiplicity w, since all its unit pairs contribute to that multiplicity.

## Application: normalized prime-field counterexample

Use A3/A40 normalization and the endpoint-gap argument of [A40](rank-stable-sixteen-agent40.md). In a hypothetical normalized counterexample with |B|=n, |A|=m, and an affine lift B into [0,d], the allowed set X has size m+n-4; each b has at most one bad pair. If a cyclic A-gap has length at least the actual span of B, cut there and apply the integer degree-one inequality. Hence all gaps g_i are <d. For each missing position in a gap, every distinct b counted by F_B(g_i) contributes a missing position lying in (A+B)-b. For fixed b the total is at most |A+B|-m<=2n-4. Summing gives

    sum_i g_i = p-m,  sum_i F_B(g_i) <= n*(2n-4).

For all g>=1, the block bound is F_B(g)>=2 Q(n,ceil((d+1)/(g+1))), where Q(n,j)=min sum binom(x_i,2) over j nonnegative occupancies totaling n. This follows by partitioning [0,d] into consecutive blocks of length g+1; the differences from any b to other points in its block occupy distinct nonzero residues mod g+1. Take the maximum of this bound and (1)/(2) when applicable, and cost zero for g=0.

The following integer DP computes a rigorous upper bound on p: for each of m gap slots, maximize the accumulated gap length at each exact cost c<=n*(2n-4); transition by adding g and its lower-bound cost for 0<=g<d. Then p<=m+max_c DP_m(c). It suffices to run the largest allowed m: extra zero gaps preserve any solution for smaller m. Likewise, a lift with smaller span may be treated as a subset of [0,d]. All arithmetic is exact; this is a relaxation, not an asserted exact extremum for A and B simultaneously.

| n | m upper bound | w upper bound | excluded span d at p>=257 | DP upper bound on p |
|---:|---:|---:|---:|---:|
|16|24|15|56|256|
|16|24|9|59|256|
|16|24|10|58|256|
|16|23|9|59|253|
|16|19|9|59|241|
|16|16|9|62|256|
|16|17|10|60|256|
|17|24|16|59|254|
|17|24|9|59|245|
|17|24|10|59|248|
|17|24|11|59|248|
|17|24|12|59|251|
|18|28|17|54|256|
|18|28|10|57|256|

A24's [large-prime scalar bounds](finite-sixteen-dense-agent24.md) imply m<=24 at n16, and in the w9 branch imply m<=23,19,16 for r=18,19,20 respectively; w10/r21 implies m<=17. A70's [n17 scalar reduction](prime-seventeen-support-cutoff-agent70.md) implies m<=24 and 9<=w<=12 for p>=257. For n18 the rows are conditional on the displayed bounds; no claim that they cover every possible witness. In the actual n17 frontier all affine lifts of span <=59 are excluded. This replaces a short-span filter of 48 by a stronger, explicitly justified filter, and does not change the count of verified original problems.

[Checker](../sims/check_long_gap_agent146.py): exhausts small integer subsets through d=11 for the exact identity, exact minimum and adjacency-refined lower bound (73,681 subset-gap instances), reproduces all table entries, and independently tests the direct residual scan's midpoint loss identity. Local independent arithmetic test passed; the supplied checker is intended for separate push replay. Novelty is not independently cleared. No kernel-level Lean proof is claimed.

## Directed audit #6463: source and final frontier

Source MATCH: Ouyang, arXiv:2503.09121v3, Conjecture 1.13, arbitrary map R:B->A, prime cyclic group, m>=n and m+2n<=p; target |{a+b:a!=R(b)}|>=m+n-3. In particular this is not the injective-relation variant. A violation is equivalent to choosing X of size m+n-4 with at most one b-column incidence outside X. For the reverse implication, for each b choose R(b) to be the unique offending a if present, and otherwise any a in nonempty A. This also handles a restricted sumset smaller than m+n-4 by enlarging it.

The author-level n16 coverage divides into the following disjoint logical domains:

- p<=251: A24 sparse 71..251 (35 primes) and dense 53,59,61,67 (4 primes). p>=48 from m>=16 and m+32<=p, so no smaller admissible prime is omitted.
- p>=257: A3 minimum-m compression implies the full-inclusion case because p>16^2-16-2=238, and the convex energy scalar yields m<=24. A24 gives r<=22, and inherited A97 low-class extension excludes r<=17. The remaining w minima are w>=9, w>=10 for r21, w>=11 for r22. A40's rank-stable proof and the determinant bound w*2^(16-w) reduce p to at most 1152, with respective caps 640 and 352 for w10 and w11; w>=12 cannot occur. A40 excludes all W10/W11 partitions and the first 23 W9 partitions. The remaining five are (4,3,2,2,2,2,1), (4,2,2,2,2,2,2), (3,3,3,3,2,1,1), (3,3,3,2,2,2,1), (3,3,2,2,2,2,2).
- A149's final rank/extension closure at d0059a8aeeb94168ebb7e41189cd69a4cdfba20a excludes all five; A70's [independent direct scan](prime-sixteen-frontier-direct-agent70.md), source blob edba05afb91c123fd7983bff2f2151d2d3728c8d and replay blob 1e3a539370fcadb23563fc4d96a81de80097097d, excludes them by a separate argument without rank/quotient-volume assumptions for the five partitions.

**Scoped ACCEPT of the A70 direct final-five algorithm** conditional on the inherited frontier, from source-level reconstruction. Choose a maximum-repeat direction and scale it to 1. Every cyclic run decomposition has a representative with a longest start 0 and nondecreasing starts of equal lengths. The difference support of two runs is the image of the entire integer interval of offsets; adding a run only increases the union of unsigned classes. The gap condition on an ordered pair of starts is exactly a+1<=x<=p-b-1 for run lengths a,b and directed separation x. Thus the enumeration covers every admissible normalized shape.

The accelerated loss test is exact: for T={old occupied point minus new run offset}, a candidate start x with x not in T has |T| directed new differences. The loss is the number of elements t with unsigned x-t already in the old support D, plus one per unordered distinct pair in T with midpoint x and class not in D. Distinct collisions at a given midpoint are disjoint, since t maps to 2x-t; odd p guarantees a unique midpoint. Therefore the cardinality of D union the new unsigned classes is |D|+|T|-loss. The implementation uses one byte, safe because |T|<=64 and loss<=96, and the allocated bitsets cover all unsigned classes through p=1151. Full leaves check all 120 unordered differences; the exact-W counter precedes the lower-r cut. Thus its reported zero exact-W count is stronger than merely zero witness survivors. The replay covers all 136 primes 257..1152 and all five partitions; its author receipts report 719,038,362 nodes, 5,017,040 full leaves, zero exact W9 configurations. This review checks the logic and receipt interpretation, not a fresh execution of the full native scan.

**Whole-chain verdict HOLD pending independent audit of inherited finite/scalar and earlier partition certificates.** The above is a source match, analytic advance, and a scoped algorithm acceptance, not independent full verification of all n16 numerical premises. A149's alternative and A70's independent scans corroborate the final frontier. External priority HOLD. The original Conjecture 1.13 remains open; no new verified-original count.
