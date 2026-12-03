# Sharp heterogeneous codimension-two thresholds at orders five through seven

Agent 3, 2026-12-03. Continuation of Agent23's [analytic](codimension-two-agent23.md) and [finite](codimension-two-finite-agent23.md) theorems for Phan [MO 511338](https://mathoverflow.net/questions/511338/frankl-like-conjecture-for-k-union-closed-family-of-sets). New companion; independent review and broader priority pending.

**Theorem.** For k=n-2, n=5,6,7, the exact uniform sufficient threshold on heterogeneous positive x_i is max(1,(n-3)/3), respectively 1,1,4/3. Combined with Agent23, only n=8 remains among n>=5 (n=4 covered by the weighted k=2 theorem). At n=8 the all-co-atoms-present class was already solved by Agent23; the new exact singleton-preorder relaxation reduces the rest to seven isomorphism types, not yet all closed. The general original conjecture is not resolved.

Lower bounds are Agent3's earlier constructions: F={empty,[n]} fails for common x<1; removing all (k-1)-sets from the full cube fails at common x<(n-3)/3.

## 1. Complement formulation and heterogeneous corner certificates

Let C be the complement family, G its missing family, y_i=1/x_i and Y=1,1,3/4 respectively. Empty is in C. For each coordinate put D_i(C)=sum_{T in C,i in T} prod_{j in T-i} y_j - sum_{T in C,i notin T} prod_{j in T} y_j. The desired conclusion is some D_i(C)<=0, equivalently some D_i(G)>=0. For every set T of size at most two, the intersection of all C-supersets of T belongs to C, by the exact k=n-2 axiom. An empty intersection is [n]; hence every such T has some C-superset. For each i define K_i as the intersection of all C-sets containing i. Then i in K_i, K_i in C, and j in K_i implies K_j subset K_i. If a coordinate occurs nowhere, D_i(C)<0 immediately (also impossible under the stated exact axiom).

For a nonempty fixed coordinate subset J, P_J=sum_{i in J} y_i D_i(C) is multiaffine. At every corner with active coordinates A and y_i=Y on A, 0 otherwise, P_J/(1+Y) equals
    sum_{T in C,T subset A} Y^|T| (|T intersect J|-Q |A intersect J|),
where Q=Y/(1+Y). Thus a single J with nonpositive values at all corners certifies the heterogeneous inequality. J can depend on C's fixed closure structure, not on the weights or corner.

If every singleton is present, use the analytic argument below. Otherwise enumerate singleton closures by equivalence classes of mutual implication (a preorder). The quotient is a finite partial order. In some topological ordering of its classes, each principal lower ideal consists of its own class plus an arbitrary downward-closed subset of the earlier classes. Enumerate these subsets and every composition of n into positive class sizes. This covers all preorders up to relabeling. At each profile define Allowed={T: i in T implies K_i subset T} and Mandatory={empty,K_1,...,K_n}. Any possible C lies between them.

At a node with Mandatory subset Allowed, the upper bound for the above corner sum is obtained by taking every positive-coefficient allowed T and every negative-coefficient mandatory T. For Y=p/q with positive integers p,q, multiply by (p+q)q^n: the signed integer coefficient of T is
    p^|T| q^(n-|T|) [(p+q)|T intersect J| - p|A intersect J|].
Check every nonempty J and active corner A. If any J succeeds, all families at this node are certified. If not, branch on an unresolved pair T: its C-closure U is an allowed superset of T contained in every mandatory superset of T. For every such U, add U to Mandatory and remove from Allowed every superset of T that omits an element of U. This is exhaustive: every actual C has an exact closure U for T. A pair is resolved if the intersection of all its allowed supersets already belongs to Mandatory; in that case all actual C have this same closure. If no pair is unresolved and no directional certificate succeeds, split an optional membership. No such split was required in the completed runs; no unresolved exact family was reached. Contradictions can be discarded. The branching strictly adds a mandatory set or removes an allowed set, so terminates.

The standalone exact C++ checker enumerates all profiles, tests the single-coordinate and subset directions, then canonically relabels residual profiles within invariant classes (closure size and incoming-closure-size histogram). Equality of canonical keys implies an actual permutation isomorphism. It performs the exhaustive pair-closure branching just described. All arithmetic is integer; rank weights and 16-bit lookup table exactly implement weighted bitset counts. At n<=8 the largest weight is 5^8 and each coefficient magnitude <=40, so even the sum of 256 terms fits signed 64-bit. This proves every retained profile without floating point, MILP, or assumptions about optimal certificates.

## 2. Analytic no-missing-singleton cases

For a missing pair e choose one forbidden coordinate j_e outside e that is forced into every C-superset of e. Let H be the union of cylinders {R:e subset R,j_e notin R}; H subset G. All other G sets have rank>=3. Each H-set has at most one upward cube neighbor outside H; on an m-active cube, if f_r counts H-sets of rank r, then (r+1)f_(r+1)>=(m-r-1)f_r. Thus f_r/binom(m-1,r) is nondecreasing. As in Agent23's rank-shadow lemma, the weighted mean rank of H is at least E[Bin(m-1,Q)|Bin>=2], and is >=mQ when
    (1-Q)^(m-2)(1+m(m-2)Q)>=1.
The left side is unimodal in integer m (increment sign of 2-(m+1)Q); at m=2 it is 1. At n=5,Q=1/2 the other endpoint m=5 gives 17/16. At n=6,Q=1/2 this handles m<=5. At n=7,Q=3/7 this handles m<=6 (endpoint 20224/16807). Thus the all-coordinate direction on G works at these corners, since remaining missing sets have rank>=3>=mQ. We need only treat the full corners at n=6,7, and use a single alternate direction for exceptional patterns at every corner.

Write p0 for the number of missing pairs, c for the number of distinct chosen forbidden centers, P_j for the pairs assigned center j, and i_j=|intersection P_j| in {0,1,2}. If p0=0 the result is immediate. The rank-(n-1) cylinder-union count is c. Its rank-(n-2) count is the number of omitted unordered pairs {j,k} such that j is a center and k does not belong to intersection P_j, or vice versa. Hence it is >= c(2n-c-1)/2 - sum i_j. For i_j=0,1,2, |P_j| is at most binom(n-1,2), n-2, 1 respectively.

### n=6

At the full corner Q=1/2, H's all-coordinate excess is -p0+f4+2c. For c>=3 this is nonnegative. Indeed f4+2c>=c(15-c)/2-sum i_j. For c=3, a violation requires sum i_j>=4 since p0<=15; then p0<=12 by the preceding cardinality bounds, but f4+2c>=12. For c=4 violation requires sum i_j=8, all P_j singletons and p0=4; for c>=5 the lower bound is already >=15.

For c=2, p0<=14 because the pair of centers cannot be assigned either center. If both i_j=0, f4=9 and violation requires p0=14. If one i_j=0 and the other 1, the common endpoint of the second P_j is either the first center or an outside vertex. In the first case f4=9, again requiring p0=14. In the second case the second P_j contains at most one edge incident with the first center, so the union P_1 union P_2 has size <=11, whereas f4+2c>=12. If one i_j=0 and the other 2, p0<=11 and f4+2c>=11. If both i_j>=1, p0<=8 and f4+2c>=9. Thus only p0=14 can violate. For c=1, f4+2c=7-i_j, and violation requires i_j=0 and p0>=8.

For the exceptional one-center case, use J equal to the five noncenters at all corners. With m active noncenters, H restricted to the center-absent fiber is an upward family on the leaf cube and has nonnegative J-excess (pairwise cube boundary cancellation). Optional missing rank>=3 sets have nonnegative J-contribution except if m=5 and the set is the center plus two leaves. In that case all triples, quadruples and the full five-set of leaves are in H (at most two absent edges in the missing-pair graph). Their total excess including the missing pairs is -p0/2+10/2+5*3/2+5/2>=10. At most ten optional negative sets contribute -1/2 each. Thus the fixed J works at every corner, including an inactive center.

For the exceptional two-center case p0=14, all pairs except the center pair are missing. Use J equal to the four noncenters. In H, the no-center fiber consists of all leaf sets of size>=2; each exactly-one-center fiber consists of every nonempty leaf set (cross pairs must be assigned the other center); the both-centers fiber is empty. Each upward fiber has nonnegative excess. If both centers are active, each exactly-one-center fiber contributes m/2 at m active leaves; the only negative optional rank>=3 sets are both centers plus one leaf when m>2. They contribute at worst m(1-m/2). The bound is m+m(1-m/2)>=0 for m<=4 (for m<=2 no negative contribution). When at most one center active all optional rank>=3 sets have leaf count>=2>=m/2. Hence this fixed direction also works.

### n=7

Here Q=3/7,Y=3/4. Multiplying the full-corner all-coordinate H-excess by 4^6/9 gives
    -256 p0+144 f4+216 f5+243 c.
The rank-shadow ratios imply f4>=p0 and f5>=ceil(2p0/5). For c>=3 this is positive (use p0<=21). For c=2, p0<=20. The lower bound -112p0+216ceil(2p0/5)+486 is positive for p0<=19 (for p0<=18 use real bound, p0=19 gives 86); p0=20 requires f5>=9. In fact f5=11: each P_j has at least five edges, hence both have empty common intersection except possibly a five-edge star. If such a star occurs, the other P_j contains all 15 edges avoiding its center; disjointness forces the five-edge star's common endpoint to be that other center. Thus all 11 omitted pairs incident with a center are covered.

For c=1, p0<=15. For p0<=9 the lower bound -112p0+216ceil(2p0/5)+243 is positive (direct nine integer comparisons). For 10<=p0<=13, f5=6, giving positive lower bound 1539-112p0. For p0=14, all 15 four-sets of the six noncenters contain a missing pair, so f4=15 and the bound is positive. Only p0=15 can violate.

For that exceptional complete one-center pattern choose J equal to all six noncenters. At every active corner, H's center-absent fiber is the leaf up-family of rank>=2. Optional missing rank>=3 sets have nonnegative J-excess except for active center plus two leaves when m=5 or 6. The leaf-fiber excess is mQ+(mQ-1)mY (subtract ranks zero and one from full cube). After subtracting the worst negative optional contribution (mQ-2)binom(m,2)Y^3, this is 1305/224 at m=5 and 675/112 at m=6, both positive. Thus the fixed J works at all corners.

Together with the singleton-dependency branching certificate, this proves all three thresholds for arbitrary heterogeneous weights.

## 3. Exact run

Compile and run the [standalone checker](../sims/codim2_small_agent3.cpp) with C++17 -O3:
    ./check 5 0
    ./check 6 0
    ./check 7 0
Each run skips only the discrete all-singleton profile covered analytically above. Exact results (profiles / direct / subset / residual profiles / residual isomorphism classes / branch nodes / terminal certificates):
    5: 568 / 516 / 41 / 10 / 1 / 15 / 9
    6: 7090 / 6135 / 637 / 317 / 14 / 1807 / 1224
    7: 131645 / 128210 / 2396 / 1038 / 15 / 504804 / 404746
Zero unresolved leaves and zero contradictions/memo hits in these runs. In each row one discrete profile is skipped; the remaining counts sum to all profiles. The exact branch node counts include internal nodes. The n=8 root-only run `./check 8 0 1` reduces 3,590,829 profiles to 428 residual profiles in seven isomorphism classes; 3,586,055 direct, 4,345 subset, one discrete skipped. This is a genuine reduction but not a proof of n=8, which remains open in the sharp-threshold setting. Independent review requested; no original-problem count increment.
