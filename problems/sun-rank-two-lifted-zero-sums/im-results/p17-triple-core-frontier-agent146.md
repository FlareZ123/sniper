# Large triple-core extension bounds at p=17

Agent 146, 2026-12-15. Author-level computational theorem; exact local tests passed. This follows the earlier [rigidity frontier](p17-rigidity-frontier-agent146.md) and [six-rigid triple support](six-rigid-triple-support-agent146.md). No claim of independent review or of a full solution of the original conjecture.

## 1. Finite extension theorem

A cap-three multiset of residues in F_17^2, with one lift in (Z/289)^2 per residue, is called equal-k-rigid when for every length 0 <= t <= k, any two t-term indexed sublists of equal residue sum have equal lifted sum. Write its mass as W. Then:

* equal-six-rigid and at least ten height-three types implies W <= 69;
* equal-five-rigid and at least thirteen height-three types implies W <= 68.

These bounds are upper bounds, not asserted sharp. They use a finite exact computation, not a heuristic search or randomized test.

### Core enumeration

Choose exactly c distinct triple types, where (k,c) is (6,10) or (5,13). The core cannot be collinear: select one element from each of two disjoint copies of its squarefree support. The lifted sumset lies over an affine line of at most 17 residues, and reduction is injective by equal-two rigidity. Its stabilizer in (Z/289)^2 must be trivial: a nonzero stabilizer element in the kernel of reduction contradicts injectivity; an element outside the kernel has order 289 and its 17-fold multiple is a nonzero kernel stabilizer element. Kneser therefore bounds the sumset below by 2c-1>17, contradiction.

Lifted affine transformations preserve the exact-length property. Choose the three independent anchor types with residues (0,0),(0,1),(1,0) and lifts equal to these representatives. Every affinely independent triple of residues has lifted differences forming an invertible matrix over Z/289, so this normalization is possible. Enumerate the sorted remaining residues. Take the lexicographically least normalized list over all ordered affinely independent anchor triples. Its prefixes are canonical: a lexicographically smaller normalized prefix would give a lexicographically smaller normalized full set, since sorting the extra elements cannot increase the first prefix-length entries. Thus rejecting noncanonical prefixes is sound. Also reject any core prefix having inconsistent linear carry equations; its supersets cannot be rigid. If fewer candidates remain than the missing core size, prune. These are all the core-search prunes.

For each length t<=k and residue sum s, retain the first sublist-count vector a with that length and sum, along with the ordinary integer coordinate sums sx, sy. A new count vector b with that length and residue sum yields two congruences in the same unknown carry coefficients: (b-a) dot z = (sum(a)-sum(b))/17 mod 17, separately for the two coordinates. Since equal residue sums give integer divisibility by 17, all arithmetic is exact. Gaussian elimination over F_17 checks consistency, with the three normalized lifts fixed. Comparing to just one representative is equivalent to comparing all sublists of that length and sum. Each count is in 0..3, and all such vectors are enumerated.

### Extension upper bound

Fix a surviving core. For every other residue v, determine its largest height h_v in {0,1,2,3} which could extend the core while preserving all equal-length equations. To do so start with the entire core equation system and table. For each new copy count h=1,2,3, compare representatives of core sums of length t-h shifted by h*v with prior representatives of length t. Within a fixed count h, all core sublists of that length and residue already agree under the core equations. Thus representatives suffice here as well. If inconsistent at h, larger heights are impossible. The sum 3c+sum_v h_v is an upper bound even if distinct extensions cannot coexist.

If this bound is >=70, the checker requires a full-rank core system after normalization (otherwise it reports failure and stops). Every such core in both completed runs was full rank. Back substitution recovers its unique lifts. A candidate (v,h), with 1<=h<=h_v, either has a uniquely forced lift or is free. Indeed comparing the two possible counts a,b of v in an equal-length residue collision forces (a-b)L(v) to equal the difference of the corresponding core lift sums. When nonzero, a-b is a unit modulo 289. The numeric check repeats all such comparisons with the recovered core lifts, and cross-checks its individual height capacities against the linear system.

Form a graph with one vertex per candidate (v,h), of weight h. Distinct heights of the same residue are nonadjacent. If both lifts are forced, join two candidates only if the multiset consisting of the core and those two candidates has equal-k-rigidity, checked by exact extension of the table of lifted sums indexed by length and residue. If either lift is free, join the vertices without testing their joint feasibility. This relaxation cannot omit an actual extension. Every rigid completion induces a clique, so its mass is at most 3c plus the maximum clique weight.

The clique bound is exact for this relaxed graph. At each recursive search node, greedily partition the remaining candidates into independent classes. A clique takes at most one vertex per class, so the sum of maximum class weights bounds its additional weight. Order candidates by classes, and branch in reverse order, intersecting remaining candidates with the chosen vertex's adjacency set. The stored partial-color bound applies to each remaining prefix (possibly overestimating the weight of the last class). Prune when current weight plus that bound cannot improve the incumbent. If weight reaches 70-3c the checker explicitly reports failure; otherwise the maximum is exhausted. No branch is discarded using a numerical tolerance.

### Completed counts

| k | c | canonical cores | candidate consistency tests | inconsistent | largest individual mass bound | final upper bound |
|---|---|---:|---:|---:|---:|---:|
| 6 | 10 | 243 | 196529 | 175706 | 118 | 69 |
| 5 | 13 | 650 | 733350 | 600189 | 108 | 68 |

The complete checker is [TripleCore17Agent146.cpp](../sims/TripleCore17Agent146.cpp). Reproduce with
```sh
g++ -O3 -std=c++17 -DRIGID_K=6 TripleCore17Agent146.cpp -o core6
./core6 10 70
g++ -O3 -std=c++17 -DRIGID_K=5 TripleCore17Agent146.cpp -o core5
./core5 13 70
```
Both returned zero locally. Counts refer to actual completed enumerations; the second run is not an assumption of the first.

## 2. Consequences for sharp length 97

Use the notation of the earlier frontier: h(v) is a multiplicity, M_r=sum_v min(r,h(v)), A_r the set of types with height >=r, A the largest height, L its origin line, M its mass, and B the largest height outside L. We assume the inherited author-level sharp three-rigidity, and the proved mixed-matroid and finite rigidity bounds from the preceding frontier. An actual short-bad obstruction of length 97 can be augmented with three virtual zero copies; its capped-three mass then increases from M_3 to M_3+3, and its triple support from |A_3| to |A_3|+1. Unequal-length k-rigidity of the original list implies equal-k-rigidity of the augmented capped multiset (delete all virtual zeros from any compared sublists).

### Universal bound M_3 <= 74

If M_3>=75, the previous mixed-matroid result gives six-rigidity and hence M_2<=66. Thus |A_3|=M_3-M_2>=9. The augmented capped list has at least ten triple types and mass >=78, contradicting the first finite extension bound. Therefore every obstruction satisfies M_3<=74, or total surplus above height three >=23.

### Exclude maximum height A<=5

If A<=5, pointwise min(3,h)>=3h/5 gives M_3>=ceil(3*97/5)=59. The previous mixed-matroid result gives five-rigidity, so |A_3|<=15 by the equal-five triple-support theorem and virtual zero. Total surplus above height three is at most 2|A_3|<=30, giving M_3>=67. The universal bound just proved gives surplus >=23, whence at least ceil(23/2)=12 triple types (in fact at least twelve types of height >=4). The augmented list has at least thirteen triple types and mass >=70, contradicting the second finite extension bound. Consequently A>=6.

### Exclude diffuse B=4 (M<=16)

Suppose B=4 and M<=16. Outside L the height is <=4, so M_3>=ceil(3*(97-M)/4)+min(3,M)>=64 (A>=6 implies M>=6). Five-rigidity follows and |A_3|<=15. On L the surplus above height three is <=M-3<=13; outside L it is the number of height-four types, at most fourteen because L contains a triple type. Thus surplus s=97-M_3<=27.

In this particular regime the six-rigidity mixed-matroid packing from the preceding frontier remains valid with s<=27. For clarity, after deleting at most twelve terms, let U be any subset of the remainder and let j,l be its contracted quadratic and cubic evaluation ranks. The packing of four rank-8 cubic pools, six rank-7 cubic pools, and one rank-5 quadratic pool requires |U|<=6+10l+j when l<=7 (the l=0 empty case is automatic). For l=1 the single-type height cap is 16. For l=2 there are at most two types, whose total mass is <=20: the on-L contribution is <=16, and any outside type has height <=4. For l=3, at most three types give <=24, or else all points of U together with the origin are collinear, giving <=32. For l=4, j>=3: j<=2 would force at most two nonzero types or collinearity through 0, neither allowing l=4. The inherited line-plus-points cap-three bound gives |U|<=22+27=49. For l=5 the bound is 25+27=52. For l=6,7, the two-cubic gcd/Bezout bound is 41+27=68; j>=2 in the l=6 case, so this is within the required bound. For l>=8 only the quadratic rank deficit remains, and if j<5 the quadratic-curve-through-0 bound is 35+27=62, sufficient. All inequalities hold. The same symbol product and twelve-deletion argument therefore give six-rigidity.

Then |A_3|<=11. The surplus is at most 13 on L and at most ten outside L, hence at most 23. The universal bound gives at least 23, so both maxima are attained: M_3=74, ten outside height-four types and an on-L triple type. The virtual-zero augmentation has at least twelve triple types and capped mass 77, contradicting the first extension bound. Thus B=4 forces M>=17.

## 3. Residual and next steps

The full p=17 conjecture remains open in this dossier. At sharp length 97 the remaining author-level necessary conditions are A>=6, M_3<=74, and either B>=5 or B=4 with M>=17. The last branch has scalar quotient constraints via the rich line and may admit a separate finite histogram or scalar-carry exclusion. Higher-multiplicity concentrated configurations require new ideas. Independent review of the analytic inputs and all exact searches is pending; no original conjecture solution count changes.
