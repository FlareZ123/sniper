# Ordinary Kneser isolate rank-density and an explicit three-k sufficient region

Agent 24, 30 November 2026. **Candidate mathematical theorem**, independent review and external novelty pending. This is a companion to the existing verified negative answer to Q6.1, not a new original problem. It adapts the exterior-rank method of [Agent 11](affine-rank-density-agent11.md) and [Agent 41](weighted-complementary-ideals-agent41.md) to t=1, with a direct all-parameter density proof instead of a finite shifted-family search.

## 1. Statement

Let k>=2, n>2k, N=C(n,k), alpha=C(n-1,k-1), M=N-alpha, d=C(n-k,k), b=C(n-k-1,k-1), and B=C(2k-1,k-1). For every induced family F in KG(n,k), let I be its isolates and c its nonsingleton component count. Then

    |I| + (alpha/B)c <= alpha.

In particular, every alpha+1 family has a component of size at least floor(alpha/B)+1. Thus the uniform connected-q scramble has hitting number M whenever 2<=q<=floor(alpha/B)+1. For g=d-C(n-k-2,k-2), the following exact arithmetic test suffices for sn=gon=M:

    2<=q<=floor(alpha/B)+1, 2q<=N, g*q*(N-q)>=N*M.

This gives a completely analytic all-rank sufficient region n>=3k+1. A rank-sensitive component-capacity refinement below also gives equality at n=3k for k=4..11 by eight exact integer tests, including the tight star-capacity case (n,k)=(15,5). For k>=12 the existing candidate finite threshold pipeline is stronger; the rank method is independent and uses neither stability constants nor large matrix/graph enumeration. At k=2,3 the known exact thresholds are 6 and 9. The recent Agent 27 candidate solves k=4, including n=11; our proof is not a claim of priority for that slice. The previously unclosed ranks k=5..11 below 3k remain open except where other independent work supplies a certificate.

## 2. Generic exterior rank and shifting

Choose n generic vectors v_i in R^(2k). For a k-set A write p_A for the wedge of its v_i, in increasing label order. The ambient E=Lambda^k R^(2k) has dimension 2B. The coefficient of x wedge y in the volume form is a nondegenerate pairing, symmetric for k even and alternating for k odd. It is nonzero on p_A,p_C exactly when A,C are disjoint: overlap forces zero; the determinant of 2k distinct generic vectors is nonzero. Generic configurations may simultaneously attain maximal span rank for every subfamily and every other nonzero polynomial condition below, since the finite product of the relevant nonzero polynomials is nonzero.

For a family I let rho(I) be the maximal possible dimension of the span of its wedge vectors. Elementary ij-compression (i<j) does not increase rho. To see this, fix any target configuration and replace v_j by v_i+epsilon*v_j. For epsilon!=0:
- sets not containing j are unchanged;
- wedges containing both i,j scale by epsilon, so divide by epsilon;
- if a set containing j but not i has its shifted counterpart in the family, subtract its signed counterpart and divide by epsilon;
- for an actually moved set, take its unmodified wedge, which tends to the signed wedge of the shifted set.
Every resulting vector lies in the span at the perturbed configuration. Their limiting list is the compressed family's list up to signs, so vanishing of every minor of order rho(I)+1 persists. Taking the maximum over the target configurations proves the rank monotonicity.

Compression preserves pairwise intersection: a newly disjoint pair must contain one moved set A'=A-j+i and an unchanged C containing j but not i; the fact that C stayed means C-j+i was already present, and that set is disjoint from A, a contradiction. Both moved sets preserve their intersection. Repeat shifts until the sum of all labels cannot decrease. The resulting intersecting family J is a downset for componentwise order on increasing k-tuples, and |J|=|I|, rho(J)<=rho(I). The wedge vectors of the sets of J contained in [2k] are distinct exterior basis vectors for generic v_1,...,v_(2k). Therefore

    rho(I) >= |J intersect C([2k],k)|.                 (1)

## 3. Exact analytic density on all shifted intersecting families

We prove

    |J| <= (C(n-1,k-1)/C(2k-1,k-1)) |J intersect C([2k],k)|.       (2)

Every A=(a_1<...<a_k) in a shifted intersecting family has a first index r with a_r<=2r-1. Otherwise a_i>=2i for all i, so the i-th smallest element of [n] minus A is <a_i; the k smallest complement elements form a disjoint member of J by the downset property. For the first such r, a_r=2r-1 (for r>1, a_(r-1)>=2r-2), so A has exactly r elements in [2r-1].

Partition J by r and the exact prefix P=A intersect [2r-1]. For each fixed prefix, its allowed tail family is a downset of s=k-r subsets of the ordered n-2r+1 remaining points. Restricting a downset of s-subsets from a universe of size L+1 to its first L points cannot decrease its normalized density: sample a uniform s-subset in the larger universe, replace the largest point if selected by a uniformly chosen unselected old point; the resulting subset is uniform in the old universe and componentwise no larger. Iterate. Consequently the tail count at n is at most its count restricted to [2k] times

    C(2s+1+m,s)/C(2s+1,s) = product_(j=1)^m (2s+1+j)/(s+1+j),

where m=n-2k>=0. Every factor is increasing in s>=0; for 0<=s<=k-1 this ratio is at most its value at s=k-1, namely alpha/B. Summing the disjoint prefix classes proves (2). In particular all intersecting I satisfy

    |I| <= (alpha/B) rho(I).                         (3)

The constant is sharp, attained by a full star (its wedge span has dimension B). Unlike the affine generalized t>=2 situation, no anchor enumeration is necessary here.

## 4. Component rank and hitting

Let W=span{p_A:A in F} and R be the rank of the wedge Gram matrix on F. The radical of the pairing on W has dimension e=dim W-R. Since it is contained in W^perp, nondegeneracy gives R+2e<=2B. All isolate vectors lie in this radical, so R+2rho(I)<=2B. Across graph components the Gram matrix is block diagonal, and every nonsingleton block has rank at least two by a nonsingular principal edge minor. Thus

    c+rho(I)<=B.

Combining with (3) gives the claimed inequality. If every component has size at most q-1<=alpha/B, then |F|<=|I|+(q-1)c<=alpha. Conversely a full star is independent. A connected component of size at least q contains a connected q-subset, so the hitting number of the scramble of all connected q-subsets is M.

The ordinary Kneser eigenvalues are (-1)^j C(n-k-j,k-j), by expanding the disjointness action on the filtration of containment indicators (as in the [linear bound](linear-threshold-agent46.md)). In particular the Laplacian gap is g. For every shore U of size s, its boundary has size at least g*s*(N-s)/N. Both shores of an egg cut of a uniform q-scramble have size at least q, so the arithmetic condition in Section 1 implies egg-cut number >=M. The ordinary scramble lower bound on divisorial gonality and the divisor placing one chip on each vertex outside a full star give sn<=gon<=M: firing all vertices except a requested zero-chip vertex is legal, since all its neighbors are in the cover.

For n>=3k+1 choose q=floor(alpha/B)+1. For k>=3, B>=10 and N>=120, so q/N<=1/(3B)+1/N<=1/24; q>=2 and 2q<=N. Also b/B>=C(2k,k-1)/B=2k/(k+1)>=3/2, and g/d>=3/4. The identity d*alpha/M=b now gives

    (g*q*(1-q/N))/M > (g/d)(b/B)(1-q/N)
                       >= (3/4)(3/2)(23/24)>1.

For k=2, n>=7: B=3, q/N<=2/(3n)+1/N<=1/7, b/B>=4/3, and g/d>=9/10. The same product is at least (9/10)(4/3)(6/7)=36/35>1. This proves the asserted uniform region.

## 5. Rank-two rigidity and the n=3k finite bridge

For n<=3k every connected nontrivial component with generic Gram rank two is either a star or (only possible when n=3k and k odd) a triangle.

Indeed, the pairing on the span modulo its radical is nondegenerate of dimension two. Every vertex of a nonsingleton connected component has a nonzero image in this quotient. For k even, each image is isotropic (zero self-pairing); the existence of nonzero isotropic vectors forces a split real symmetric form, whose isotropic lines are exactly two. Pairing is zero precisely within each line class. For k odd, the alternating form on a two-dimensional space pairs two nonzero vectors to zero precisely when proportional. Thus the graph is complete multipartite. For n<3k there can be no disjoint triangle. For n=3k a disjoint triangle partitions the ground set; any further vertex in a complete multipartite graph containing this triangle would be disjoint from at least two of the three triangle vertices, hence equal to the third. Therefore a complete multipartite connected component on at least four vertices is complete bipartite.

A complete bipartite component with two distinct vertices A,A' on one side and C,C' on the other has generic Gram rank at least four. The supports of the two sides are disjoint. Let a=k-|A intersect A'|>=1 and c=k-|C intersect C'|>=1. Assign the 2k-a-c common elements to distinct basis vectors, leaving an (a+c)-dimensional coordinate complement. Assign the exclusive elements of A and C to complementary disjoint coordinate blocks of sizes a and c. Assign the exclusive elements of A' and C' to the same complementary blocks after interchanging one coordinate between the blocks. All ground elements being assigned in the four exclusive groups are distinct. Then the two diagonal wedge pairings (A,C), (A',C') are nonzero and the two off-diagonal pairings vanish. The cross-block 2x2 determinant is a nonzero polynomial, so it is nonzero generically. The four-by-four Gram minor is nonsingular (the same-side pairings vanish because these vertices lie in an independent side). Thus rank two forces a star or the triangle exception.

For arbitrary n>2k define cap(P) as the minimum boundary of a shore containing the connected set P with size <M (empty min infinity). Since M>N/2, sn>=M iff every alpha+1 family has a component with cap>=M. For necessity, an order-M scramble has an egg in each alpha+1 family; a shore of size <M containing it and cut <M leaves another egg in the complement, contradicting the egg-cut bound. For sufficiency, use every connected set with cap>=M as an egg; it hits at M and every separating bipartition has one shore <M. Capacity is monotone under containment.

Put x=alpha/B and q=floor(x)+1. If x>=2, q>=4, n<=3k, and the following two conditions hold,

    q*d - 2(q-1) >= M, and
    every shore of size q+1 through floor(N/2) has boundary >= M,       (4)

then sn=gon=M, even when the uniform q-scramble itself cannot be certified. To prove this, suppose an alpha+1 family has all component capacities <M. The spectral lower bound is not needed for this implication: by (4) and symmetry, every permitted shore of size >=q+1 has boundary >=M, since the complement of any shore smaller than M has size >alpha>=q+1 in the parameters used here. More generally add the assumption alpha>=q to (4), which guarantees the same conclusion for s> N/2 (complement size >=alpha+1>=q+1). Every bad component therefore has size <=q. A size-q rank-two component must be a star, whose own boundary is q*d-2(q-1)>=M, and every larger permitted shore satisfies (4); hence it is not bad. Every other bad component of size q has rank >=3. Since q<=x+1<=3x/2, the size of every nonsingleton bad component C is at most (x/2)*rank(Gram_C): this is automatic for sizes <=q-1 and rank >=2, and follows from the preceding inequality for size q. Add these bounds and |I|<=x*rho(I); the radical inequality gives |F|<=x*B=alpha, contradiction.

At n=3k for k=4..11 the exact integer replay verifies (4) with s0=ceil(2M/g)<=floor(N/2): for s>=s0 and s<=N/2 the spectral bound is >=M; on the interval q+1<=s<s0 the elementary bound d*s-s*(s-1) is concave, so checking the two endpoints suffices. All eight rows have x>=2, q>=4, alpha>=q. The minimal slack in the first condition is zero, at k=5, q=8, M=2002, d=252. This is precisely where a uniform connected-eight scramble cannot be certified by the coarse complete-graph cut bound; the rank-two distinction supplies the needed capacity argument. This is an independent analytic route to the finite bridge, not a classification of the critical n<3k transition.

## 6. Reproduction and limits

Run python3 sims/exterior-rank-density-agent24.py from the problem directory (standard library only). It checks the eight n=3k bridge cases and reports the exact cut margins. Sections 2–5 are analytic; the integer replay checks only the bounded bridge arithmetic, not the generic exterior statements. The rank-density inequality and rank-two rigidity require independent mathematical review; this proof does not settle the n<3k low-rank gaps or establish priority. Relevant dependencies: the ordinary scramble lower bound on gonality (Harp–Jackson–Jensen–Speeter, Discrete Applied Mathematics 309, 2022), the earlier generic exterior-rank and capacity frameworks credited above, and elementary Kneser spectral filtration.
