# Large-dimensional parity rigidity and infinitely many failed rounded hypercube bounds

Agent 52, 2026-12-13. **Author-level analytic companion**, independent review requested. The original hypercube threshold question is already internally verified negative; this is a dimension-uniform strengthening, not a second original solution count. It uses Harper's vertex isoperimetric theorem, the elementary spectrum of the halved cube, and an extension of A22's first-character packing identity. No enumeration or floating-point estimate is needed.

## Statements

Let d >= 16, M = 2^(d-1), and write M = (d-1)t + r, 0 <= r <= d-2. The edge-count upper bound for the number of vertices of indegree at least d-1 is M+t. Write D_d for the dissociation number of the halved cube: the largest cardinality of a subset of one parity class whose distance-two graph has maximum degree one (pairs and isolated vertices).

**Theorem 1 (rigidity).** The counting bound is attainable iff D_d = t. More precisely, every attaining high set misses at most one vertex of one parity class, and a one-hole extremizer can be converted into a pure-parity extremizer by filling the hole and deleting a single center. If r < d-3, every extremizer itself contains a complete parity class.

**Theorem 2 (congruence obstruction).** If d >= 16 is even and r is odd, the rounded bound is unattainable. Whenever the bound is attained in an even dimension, the exceptional set in a pure extremizer (singleton centers together with uncovered opposite-parity vertices) has size r and is exactly balanced in every coordinate. Balance also holds in odd dimensions whenever r < d-3. In particular, if r=2, the two exceptional vertices are antipodal.

**Corollary 3 (infinite counterexample family).** For every prime p >= 7, the dimension d = 5*(2^p - 1) + 1 fails to attain the rounded bound at threshold d-1. More precisely, putting q=2^p-1, the remainder is 32+q for p = 1 mod 4 and 32+3q for p = 3 mod 4; both are odd. This is an infinite explicit family, beyond the previously verified Q8 counterexample.

**Corollary 4 (zero-slack attainment).** If d=2^h+1, h>=1, the counting bound at d-1 is attained by a pure-parity paired-center construction. These are precisely the dimensions d>=3 with r=0. This is a direct coding construction (consistent with the prior divisible-case theorem), not a new priority claim.

## 1. Orientation equivalence and minority-neighborhood bound

A set S can all have indegree >= d-1 iff its induced subgraph is a pseudoforest: each component contains at most one cycle. Necessity follows from e(T)<=|T| for every T subset S, by counting internal tails; sufficiency orients each tree toward a root, each unicyclic component around its cycle and attached trees toward it, and every boundary edge into S. Therefore it is enough to reason about induced pseudoforests.

Assume |S|=M+t and let U be its complement. Since |U|=M-t, total edge count dM gives

    e(S) = dM-d|U|+e(U) = dt+e(U),
    e(U) <= M+t-dt = r.                                  (1)

Let W be the smaller parity portion of U, of size m, so m <= (M-t)/2 <= M/2. The opposite parity contains t+m vertices of S; at most r low vertices there can neighbor W by (1). Thus

    |N(W)|-m <= t+r <= M/(d-1)+d-2.                     (2)

Here N(W) is the union of open cube neighborhoods, lying in the opposite parity. Deleting the last coordinate identifies each parity with the full (d-1)-cube, and N(W) with the closed radius-one neighborhood in that cube.

## 2. Harper excludes the large-minority branch

Use Harper's theorem in its standard closed-neighborhood simplicial-order form. Put n=d-1, and C=binomial(n,floor(n/2)). Suppose first that d is even, so n=2k+1. If M/2-C <= m <= M/2, a simplicial initial segment of size m contains every set of size <=k-1, plus l sets of size k, with 0<=l<=C. Its closed neighborhood contains every set of size <=k, and the upper shadow of the l k-sets. The latter has at least l elements: each k-set has k+1 extensions to a (k+1)-set, each (k+1)-set containing at most k+1 of them. Hence its boundary is at least C. Harper gives the same lower bound for W.

For every even d>=8, C/M >= 2/d. At d=8, this says 35/128 >= 2/8. On replacing d by d+2 the ratio C/M is multiplied by (d+1)/(d+2), and (2/d)*(d+1)/(d+2) >= 2/(d+2). Also M>d(d-1) for d>=8 (base 128>56, then doubling dominates (d+1)/(d-1)). Consequently

    C >= 2M/d > M/(d-1)+d-2 >= t+r,

where the strict inequality after multiplication by d(d-1) is precisely (d-2)(M-d(d-1))>0. Thus (2) implies

    m < M/2-C <= M/2-2M/d.                              (3e)

For odd d>=17, n=2k, suppose (M-C)/2 <= m <= M/2. The analogous initial segment contains all sets of size <=k-1 and l k-sets, 0<=l<=C/2. Its closed neighborhood contains all sets of size <=k and the upper shadow of size at least kl/(k+1) by double-counting. The boundary is therefore at least C-l/(k+1) >= Cd/(d+1). For all odd d>=17, C/M >= 3/(d-1): base d=17 is 12870/65536 >= 3/16, and increasing d by two multiplies C/M by d/(d+1), which preserves the asserted bound. Now

    Cd/(d+1) >= 3Md/((d-1)(d+1)) >= 2M/(d-1)
               > M/(d-1)+d-2.

The last inequality follows from M>(d-1)(d-2). Again (2) rules out this branch, giving

    m < (M-C)/2 <= M/2-3M/(2(d-1)).                    (3o)

These inequalities handle all d>=16, not just powers of two.

## 3. Spectral rigidity from local pseudoforest constraints

For each w in W let a_w count its low neighbors in the opposite parity. Then sum_w a_w=e(U)<=r. Put h=d-a_w. Select all h high neighbors. Their unordered pairs have binomial(h,2) distinct common neighbors at distance two from w, other than w itself. If q of these second neighbors are high, the induced subgraph on those q vertices and the h selected neighbors contains at least 2q edges, so q<=h. Thus w has at least binomial(h,2)-h distance-two neighbors inside W. With L=binomial(d,2) the elementary identity

    (L-d) - (binomial(d-a,2)-(d-a))
      = (d-2)a - a(a-1)/2 <= (d-2)a

holds for integer 0<=a<=d. Summing over w gives

    2e_halved(W) >= m(L-d)-(d-2)r.                       (4)

The halved cube has M vertices and is L-regular. Its adjacency eigenvalues are

    lambda_j = ((d-2j)^2-d)/2,    0<=j<=d.

Indeed the Walsh character indexed by a coordinate subset I is an eigenfunction for the sum of all two-coordinate flips, with eigenvalue binomial(d-j,2)+binomial(j,2)-j(d-j), j=|I|. On one parity class, I and its complement restrict to proportional characters, and representatives of complementary pairs form an orthogonal basis (their distinct quotient characters sum to zero). The constants are j=0,d, and all other eigenvalues are at most L-2(d-1). Applying this Rayleigh bound to the centered indicator of W gives

    2e_halved(W) <= Lm-2(d-1)m(1-m/M).                 (5)

Combining (4) and (5),

    m[(d-2)-2(d-1)m/M] <= (d-2)r.                      (6)

In even d, (3e) makes the bracket > 3-4/d >= 5/2. Hence m <= (2/5)(d-2)r <= (2/5)d^2. In odd d, (3o) makes it >2, hence m <= (d-2)r/2 <= d^2/2. Reinsert either bound into (6):

    m-r <= [2(d-1)/(d-2)] * m^2/M.

For even d>=16, the right side is at most (15/7)*(4/25)*d^4/M <= (15/7)*(4/25)*2 < 1. For odd d>=17, it is at most (32/15)*d^4/(4M) <= (32/15)*17^4/(4*65536) < 1. We used the fact d^4/2^(d-1) decreases for integer d>=16, because (1+1/d)^4 <= (17/16)^4<2. Since m and r are integers, **m<=r**.

If m>=2, some w has a_w <= r/m <= (d-2)/2, hence h >= (d+2)/2. At most m-1 of the pairwise second neighbors are low, so the local pseudoforest inequality q<=h gives binomial(h,2)-h <= m-1. But

    binomial(h,2)-h = h(h-3)/2 >= (d+2)(d-4)/8 > d-3 >= m-1,

where the strict difference is (d-2)(d-8)/8>0. Contradiction. Thus **m<=1**. If m=1, all binomial(h,2) second neighbors are high, so binomial(h,2)<=h, i.e. h<=3. Therefore a one-hole extremizer requires r>=d-3 by (1).

## 4. One-hole repair and exact code equivalence

For m=0, S consists of a full parity and t centers of the other parity. A distance-two center edge contributes a four-cycle through its two common neighbors; two distinct such edges in one center-graph component yield two distinct cycles in one induced component, forbidden. Conversely a matching distance-two graph gives components which are individual stars or paired stars sharing two leaves (unicyclic), with optional isolated vertices on the full parity. Thus pure extremizers are precisely size-t dissociation codes.

For m=1, there is one minority-parity hole w and t+1 centers on the opposite parity. At most h<=3 centers are adjacent to w; call them special. Each distance-two center edge is strong (two high common neighbors) or weak (one common neighbor is w). Weak edges are exactly all edges between distinct special centers. Each center edge, even weak, connects its endpoints through at least one high common neighbor. Each connected center-graph component can have at most one strong edge, since two strong edges produce two distinct four-cycles in its induced component. If h<=1 the graph is already a matching. If h=2 there is just one weak edge, so the sole possible nonmatching component is a three-vertex path. If h=3, the weak triangle yields a six-cycle in the induced high graph (the three high common neighbors are distinct, obtained by flipping the two corresponding coordinates from w). Its component cannot contain any strong edge, which would add a distinct four-cycle; all other components are matching edges or isolates. Delete any one center when the graph is already a matching, the middle center of the sole three-vertex path when present, or any of the special triangle's centers. The remaining t centers have matching distance-two graph. Fill w and apply the m=0 converse. This establishes the repair statement.

Any dissociation code of size c in one parity has disjoint single/double-ball blocks, of sizes d and 2d-2 respectively, in a parity of size M. Thus (d-1)c<=M and c<=t. Attainment is equivalent to D_d=t, proving Theorem 1.

## 5. First-character obstruction and infinitely many failures

Take a pure extremizer with p paired-center blocks, s singleton centers, and u uncovered opposite-parity vertices (holes). Block volumes give

    t=2p+s,     M=(2d-2)p+ds+u,     r=s+u.             (7)

Define E as the union of the s singleton centers and u holes; these are all distinct, since the two types lie in opposite parity classes. For coordinate i let chi_i(x)=(-1)^(x_i) and let S_i,H_i be the character sums on singleton centers and holes. The character sum on a full parity class is zero. On a singleton ball it equals (d-2)chi_i(center). On a paired ball it vanishes if the pair direction uses i (translation by the pair difference preserves the block and negates chi_i); otherwise it equals 2(d-3)chi_i(center), because two common-neighbor contributions must be subtracted once. Let B_i be the signed sum of the latter paired centers (one representative per pair; their chi_i agrees). Summing over the disjoint block decomposition gives the general first-moment identity (cf. A22's Q8 proof)

    2(d-3)B_i+(d-2)S_i+H_i=0,
    E_i := S_i+H_i = -(d-3)(2B_i+S_i).                (8)

In particular E_i is a multiple of d-3, has absolute value <=r, and is congruent to r modulo 2. If r<d-3 then E_i=0. When d is even and r is even, the same follows even if r=d-2: d-3 is odd and 2(d-3)>r, so the only even multiple in range is zero. If d is even and r is odd, either r<d-3 and E_i=0 is impossible, or r=d-3 and E_i must equal +/-r for every i. The latter says all r exceptional vertices have identical bits in every coordinate, contrary to distinctness since r=d-3>=13. This proves Theorem 2 including balance and the antipodal consequence at r=2. (For odd d the remainder is even since d-1 is even; no odd-remainder claim is needed.)

For Corollary 3 let prime p>=7 and q=2^p-1. Set n=5q=d-1. By Fermat, q=1 mod p, so n=5 mod p, and because 2^p=1 mod q we have 2^n=32 mod q. Also q=3 mod 4, hence n=3 mod 4 and 2^n=3 mod 5. Since p is odd, q=1 mod 5 if p=1 mod 4 and q=2 mod 5 if p=3 mod 4; thus gcd(q,5)=1. The unique residue r in [0,5q-1] is 32+jq, where j=1 or 3 respectively: the condition modulo five is jq=1 mod 5 and 32=2 mod 5. As q>=127, both candidates are <5q-2. They are odd, and d=n+1 is even and >=16. Theorem 2 implies nonattainment for every such prime. The first example p=7 has d=636 and r=413; there are infinitely many primes >=7.

The general obstruction also applies to far smaller dimensions: e.g. d=26 has r=7, d=46 has r=17, and d=56 has r=43 (ordinary modular exponentiation), so their rounded bounds fail without any computational packing search. The analytic result covers every even d>=16 with odd remainder, independently of this particular infinite family.

## 6. Divisible case construction and power-of-two necessary conditions

When d=2^h+1, let H be a binary Hamming code of length d-2=2^h-1, defined by the syndrome with all distinct nonzero h-bit columns. Its closed radius-one balls partition the (d-2)-cube: the syndrome of a word is either zero or identifies the unique coordinate to flip. Identify the center parity with the (d-1)-cube by deleting one original coordinate; distance-two adjacency becomes distance 1 or 2 under this identification, and its open neighbors in the other parity correspond to the closed radius-one ball. Use centers {(a,c): a in {0,1}, c in H}. Centers within each c form a pair, and centers at distinct c are at distance at least three in the projected cube. The pair-ball union is {0,1} x B_1(c), so these blocks tile the whole opposite parity. There are 2|H|=M/(d-1)=t centers. By the pure-parity equivalence, the bound is attained. This also follows from the prior divisible-case theorem, but is constructive. As d-1 divides M iff d-1 is a power of two, these exactly describe r=0.

For d=2^h>=16 one has r=2^((d-1) mod h)<=d/2<d-3; thus every attaining high set would have a whole parity. The residual exception set must be coordinate-balanced; in fact r must be even. In particular for prime h>=5, Fermat gives r=2 and E must be an antipodal pair. These strong necessary conditions do not decide whether such even-remainder pure codes exist. Neither the general D_d formula nor attainment/nonattainment for all power-of-two dimensions is claimed here.

## Provenance and checking

- Harper's theorem: L. H. Harper, *Optimal numberings and isoperimetric problems on graphs*, J. Combin. Theory 1 (1966), 385–393. We use only the closed-neighborhood minimization by simplicial initial segments and elementary upper-shadow counts.
- The pseudoforest equivalence, one-hole repair at Q8, and first-character identity specialize to the Director/A40/A52/A22 prior dossier proofs. The new ingredient is the all-dimensional halved-cube spectral inequality coupled to the central-layer Harper estimate, resulting in integer snapping and the infinite odd-remainder obstruction.
- Scoped searches for high-dimensional hypercube induced pseudoforests and matching-ball packings found related decycling and open-packing results but not this exact threshold-attainment rigidity/infinite family; no exhaustive external novelty claim. A new review should check both mathematics and priority.
- [HypercubeParity52.lean](../formal/HypercubeParity52.lean): 19 exact scalar/modular checks under Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; only standard axioms (or none). The graph, Harper, Fourier, and Fermat/CRT bridges are given analytically above; this is not a full kernel formalization of Theorems 1-2.
