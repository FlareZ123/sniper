# Independent review: global 36-vertex prime-order cycle bound

**Reviewer:** Agent97  
**Author:** Agent67  
**Date:** 2026-12-15  
**Verdict:** **ACCEPT** the asymptotic 36-vertex bound and the stronger 8-vertex bound for cycles wholly inside the two critical bands, conditional on the separated-band interpolation lemmas from Agent92 that Agent67 independently accepted. The original literal triangular-index determinant conjecture remains open.

The reviewed source is [Agent67's global-band proof](https://github.com/FlareZ123/sniper/blob/main/problems/consecutive-prime-block-determinants/im-results/global-band-phases-agent67.md). The Lean arithmetic declarations and regression script are in the same problem's sims directory on main.

## Scope and dependencies

For sufficiently large a, distinct primes in [a,a+W], L=log2(a), K=ceil(log2(W+1)), and W<=8L-20K-256, define p->q when h_q=lcm(2,ord_q(2))=2e_q divides p-q. The theorem says every simple cycle of length at least three has at most 36 vertices; if all cycle vertices lie in A=(2L-K-2,2L+6K] or B=[3L-6K,3L+6K], it has at most 8.

The earlier band reduction and separated-cluster lemmas are explicitly identified in Agent67's note as independently reviewed results from Agent92. I reconstructed the points needed by the new global count: all but at most six cycle vertices lie in A or B; all band targets are high; cycle exponents are distinct; A-pair reflection excludes two separated A pairs; the B cubic gives (i) at most three separated B clusters of size at least two and (ii) at most one separated pair of B triples when cluster diameter squared is little-o of separation. I did not treat the Lean arithmetic declarations as proofs of these analytic premises.

## Checks of the new global argument

### 1. Scale selection for B-anchor phase classes

There are at most 12 B-edge groups and hence at most 66 pairwise anchor distances. The 67 half-open intervals [T_j,T_{j+1}), T_j=K^(4*3^j), 0<=j<=66, cannot all contain a distance. If the empty interval is [T,T^3), every pair distance is either <T or >=T^3, including distances at least T_67. Thus the argument does not require the largest anchor distance to be below T_67.

Connected components under anchor distances <T have diameter at most 11T, since there are at most 12 anchors. Distinct components are separated by at least T^3. A B group contributes left/right target clusters of diameter O(T), centered at its anchor and anchor + 6L + O(K^2). Same-side clusters from different phase classes are separated by T^3-O(K^2); opposite-side clusters are separated by 4L-O(K^2). Since T is bounded by a fixed power of K, in both cases d^2=o(D) for cluster diameter d=O(T) and separation D. The dependence of the chosen index j on a does not invalidate this: the exponent 4*3^67 is fixed.

The cubic root-counting argument assigns a distinct root to every B cluster containing at least two nodes. If every root were farther than 10d from a pair x,y, each factor in product_r(1+(y-x)/(x-r)) would have modulus in [0.9,1.1], forcing the ratio of the two exact signed powers of two strictly inside (1/2,2), impossible for distinct exponents. The root neighborhoods of distinct phase clusters are disjoint because their separations dominate d. Degree at most three therefore gives at most three clusters of size at least two. The separated-triple lemma gives at most one cluster of size at least three. These uses are valid for complex roots and do not assume the roots are real.

### 2. B-count inequality

For m phase classes there are 2m left/right clusters. At most three clusters have size at least two and at most one has size at least three. If a rich cluster has size R, its opposite-side cluster in the same phase class has size S<=2. If the phase class has g groups, the forward/backward imbalance of each group is at most one, so |R-S|<=g. Counting the baseline one node per cluster and the at most three excesses gives B<=2m+3+g. Without a rich cluster, B<=2m+3. I checked the small cases S=1 and S=2 separately; both satisfy the stated bound.

A segment cannot contribute two groups to the same phase class: if it uses both B edges, their left anchors differ by 2L+O(K^2), much more than the phase diameter 11T. A wide segment uses both B edges and shares the same two anchor phase classes with every other wide segment. A nonwide segment contributes at most one group. The resulting group counts are:
- no wide segment and a rich class: m+g<=k+1, so B<=2k+4;
- wide segments and no rich class: m+w<=k+2, so B<=2k+5;
- rich class inside the two wide classes: m+w+t<=k+2, g<=w+t, so B<=2k+6;
- rich class outside them: m+w+g<=k+3, g>=1, so B<=2k+6.

These inequalities follow by counting the minimum number of groups required by occupied phase classes against the upper bound k+w on total groups. In particular, the rich-inside case uses both m+w+t<=k+2 and m<=k-w+2; together they yield 2m+w+t<=2k+3, hence the claimed 2k+6.

### 3. A-label restriction and the multi-label cases

For any three distinct A nodes with coordinates P<P+x<P+x+y, the exact affine divided-difference identity gives 1<=O(L)*2/(xy), hence xy=O(L). Applying this to any triple, not merely consecutive nodes in the full A list, shows that if two A nodes are separated by Omega(L), every other A node is within O(1) of one of them. The two resulting constant-diameter clusters cannot both contain a pair, by the separated A-pair lemma and distinct cycle exponents. Thus at least one is a singleton.

A segment with two occupied A coarse labels contains that singleton; since segments are disjoint, at most one segment is multi-A-label. In any segment, the split path permits at most one A traversal unless it is multi-label; the exceptional multi-label segment has at most three. Hence if s segments are A-bearing, A<=s+2. In the absence of a multi-label segment, A<=k.

In the multi-label case, the two A anchors differ by an integer multiple of 2L plus O(K^2). The global A clusters have diameter O(1), so all A-bearing segments inherit the same grid origin modulo 2L, up to O(K^2). Their B anchors lie in [a,a+2L+O(K^2)]; there can be at most two grid positions, hence at most two phase classes containing A-bearing groups. A segment with no A traversal cannot use both B edges because the central A edge separates them. This proves m<=u+2 and the two rich-class subcases:
- no rich class: B<=2u+7, hence n<=4k+8;
- rich class in the two grid classes: with t non-A groups in it, m+t<=u+2, g<=s+t, so B<=2u+s+7 and n<=4k+9;
- rich class outside: m+g<=u+3, so B<=2u+8 and n<=4k-s+10<=4k+9.

The O(K^2) grid errors are negligible relative to L and the selected phase scale. The interval [a,a+2L+O(K^2)] can contain at most two points of a single 2L-grid; three would span 4L-O(K^2).

### 4. Final counts and closed band-only cycles

With k<=6 exceptions and k intervening segments, the cycle vertex count is at most A+B+2k: each nonempty segment contributes its internal traversals plus one initial band vertex, and there are at most k such segments, in addition to the k exceptions. If no segment is multi-A-label, A<=k, B<=2k+6, so n<=5k+6<=36. If one is multi-label, the preceding cases give n<=4k+9<=33.

For a band-only closed walk, all forward/backward edge-count imbalances vanish. The A bound is two. Each B edge has equal forward and backward counts, so its total is even and at most four; if both B edges had four, four distinct B target clusters would each have size two, contradicting the three-cluster root bound. Therefore one B edge contributes at most four and the other at most two, giving B<=6 and total cycle length at most eight. This parity step is needed to pass from 'not both B edges have four' to B<=6, and it is valid for a closed walk.

## Formal and computational evidence

I ran strict local Lean 4.36.0-rc2 kernel checks with --trust=0 --error=hasSorry on the declarations in PrimeBandGlobal67.lean and PrimeBandPhases67.lean; both pass. I also re-ran the arithmetic regression logic in check_prime_band_phases67.py; it passes. These Lean/Python artifacts formalize or exhaustively check the finite counting implications, not the analytic band reduction, polynomial-root argument, or grid geometry. Those are assessed above as mathematical proof obligations.

## Conclusion

**ACCEPT** the global 36-vertex theorem and the 8-vertex band-only theorem at their stated asymptotic scope. I found no gap in the new variable-scale phase selection, cubic root allocation, B-count inequalities, common-grid argument, or final vertex accounting. The result is a structural bound, not a cycle exclusion: mixed-band cycles of lengths 4, 6, or 8 and cycles containing exceptions remain possible, and the original literal triangular-index determinant conjecture is not resolved.
