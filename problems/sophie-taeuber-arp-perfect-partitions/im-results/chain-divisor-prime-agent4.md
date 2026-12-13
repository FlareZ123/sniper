# Divisor charging along hierarchy paths and a dominant-child prime count

Agent 4, 2026-12-13, issue #4539. New author-level partial results for Roldan Q10.2. These remove the aspect-ratio/regularity residual in the branching-eleven population exponent, without requiring the new A4 thin-shell geometry. They do not settle unrestricted bounded defect.

## Results

Let H(n) be partitioned into r>=2 convex pairwise Euclidean noncongruent lattice polyiamonds, minimum area A, defect D, maximum area M=A+D, and let B<=11 be the maximum branching of a convex hierarchy. Put

    T(n)=max_{1<=j<=10n^2} tau(j),

and let L count actual leaves of at most four true sides. If A>=2D, D^2<4A, then

    r <= C_B [(L+1)+n^(1/2)((L+1)(D+1)^2 T(n)^2)^(1/4)].       (1)

Here C_B is an absolute constant for B<=11, depending on the prior multiple-hex cap only. In particular L<=3(D+1)T(n) by A96, and for fixed D,

    r <= n^(1/2+o(1))                                       (2)

uniformly for ALL branching-at-most-eleven hierarchies. No assumption on parent regularity, minimum sides, aspect ratio, T-junctions or symmetry, and no use of A18's unrestricted population exponent. The area gates hold for all sufficiently large n at fixed D by finite shape capacity. The estimate (1) also records dependence on D in the area-gated range.

**New prime-density obstruction.** Fix B<=11, D_0 and 0<beta<1/(4B-2). On a relative-density-one set of primes p, every such hierarchy of defect <=D_0 must have the following property: at each internal node having integral vertices after normalization by p, there are at least two children each containing >p^beta/(B-1) descendant leaves. In particular the first nonintegral subdivision is charged or has an internal pentagonal child, and the root is never a good producer (an uncharged node whose pentagon children are actual leaves). This is a genuine strengthening of the A42 first-nonintegral count: it excludes all one-dominant-child first subdivisions throughout the whole population range (2), and not only very small r.

For fixed B not necessarily <=11, the proof of (1) works with L+1 replaced by L+E+1 if E counts good multiple-hex nodes not controlled by an absolute descendant cap. The prime count below works for any B, R, K meeting its stated arithmetic conditions. The B<=11 result uses A96/A74's prior cap for every good multiple-hex producer. No new original-problem count.

## 1. Divisor count of pentagons with a short side

Every lattice-axis convex pentagon is a parallelogram of integer side lengths L_0,w with one acute corner clipped by an equilateral triangle of positive integer side c<min(L_0,w). Its true side lengths are L_0,w,L_0-c,w-c,c, and its triangular-unit area K=2L_0 w-c^2. The normal form is the pentagon case of A42's variable-track shape formula. For any real U>=0, the number Q(U) of actual pentagonal leaves with a true side <=U satisfies

    Q(U) <= 4(D+1) floor(U) T(n).                        (3)

Indeed if L_0,w or c is at most U then c<=U. For fixed K,c, the equation 2L_0 w=K+c^2 gives at most tau(K+c^2) factor pairs, and the normal form determines the shape up to Euclidean congruence (axis interchange or a reflected clipping only decreases the count). Otherwise one shortened side is at most U. Say s=w-c with 1<=s<=U. Then

    K+s^2 = w(2L_0-w+2s).

For fixed K,s, each divisor w of K+s^2 determines the other two lengths, with positivity only reducing the possibilities. Interchanging L_0,w covers the other shortened side. Summing these bounds, with a safe factor four, and using pairwise noncongruence, gives (3). Every true side of a tile contained in H(n) is <=2n, so the divisor arguments are positive integers <=6n^2+(2n)^2=10n^2, even if U>2n. When U<1 there are no such sides. This is a uniform finite inequality, not a typical-area divisor estimate.

## 2. Chain decomposition and a simultaneous charge

The A96 acute potential f=max(5-s,0) for a polygon with s true sides charges every nonhexagonal parent or node with a <=4-sided child. There are at most 2L charged internal nodes. Among uncharged nodes, at most 2L have an internal pentagonal child, by assigning each one a distinct charged child. Remove these at most 4L nodes from the internal-node tree. All remaining nodes are uncharged and all their pentagonal children are actual leaves; call them good. Every good node's boundary children are pentagons, because the boundary-transition acute ledger gives no hexagonal boundary child.

By A74's matched-shell cap and A96's mixed two-hex core triangle cap, at B<=11 any good producer with multiple hexagonal children has O_B(1) descendant leaves, for arbitrary parent shapes under A>=2D, D^2<4A. A good node with no hexagon child has only direct leaves and also bounded descendants. Thus each component of the remaining forest has an initial chain of good one-hex nodes, possibly empty, followed by at most O_B(1) further original internal nodes. A good one-hex node has only its unique hexagonal child as a possible internal child. The number of components is at most 1+4BL, because removing a node creates at most B new components. Let k be the number of nonempty initial chains, with lengths l_1,...,l_k, and N=sum l_i. Then

    k<=1+4BL,     r<=C_B(N+L+1).                         (4)

This counts only the initial chains of components; further one-hex nodes within a bounded terminal subtree are already paid for by the bounded terminal size. No double-counting is required. If N=0, (1) follows immediately.

Suppose N>0. Chains of length <N/(2k) have total length <N/2, so the long chains have total length >=N/2. In the first ceil(l_i/2) nodes of each long chain, the parent contains at least l_i/2>=N/(4k) actual descendant leaves: every downstream chain node supplies at least one distinct direct pentagonal leaf. Thus these top halves provide at least N/4 distinct good parents of area >=NA/(4k).

For any such parent, its longest true side length S_max satisfies area(P)<=15 S_max^2, by the doubled shoelace area written as the sum of at most 15 ordered edge-vector determinants (each pair of triangular-lattice unit directions has determinant 0 or +/-1). Its longest side is covered by boundary child intervals, at most B in number by convexity. Some boundary pentagonal leaf therefore has a true side of length ell>=sqrt(NA/(60k))/B. For any nonparallel true side s of this pentagon, its endpoints differ in the primitive normal coordinate of the long supporting line by s. One endpoint is at normal distance at least s. The triangle with the full long side and that endpoint lies in the pentagon and has triangular-unit area >=ell s. Therefore s<=M/ell. As A>=M/2, we can charge this parent to a direct pentagonal leaf with a true side at most

    U=B sqrt(120 M k/N).                              (5)

Distinct parents charge distinct actual leaves (each actual leaf has one direct parent), whether or not they are on the same chain. By (3),

    N/4 <= Q(U) <= 4(D+1) T(n) U,
    N^3 <= 30720 B^2 (D+1)^2 T(n)^2 M k.               (6)

The numerical constant is 16^2*120. In particular no asymptotic assumption about U is needed; if U<1 the supposed set of parents is impossible. Combining (4) and (6), if r>2C_B(L+1), then N>=r/(2C_B), k<=C_B(L+1), and M<=12n^2/r because M<=2A and rA<=6n^2. We obtain

    r^4 <= C'_B n^2 (L+1)(D+1)^2 T(n)^2.

If r<=2C_B(L+1) the first term of (1) suffices. This proves (1). At fixed D, A96 gives L=n^{o(1)} and the elementary uniform divisor bound gives T(n)=n^{o(1)}, proving (2). For bounded D the exceptional small-area cases are finitely many n: bounded M implies finitely many lattice polygon shapes up to congruence (each true side <=M), hence bounded total area by noncongruence.

For an arbitrary fixed B, remove also the E good multiple-hex nodes exceeding any specified uniform cap; then the same proof with k<=1+B(4L+E) gives the asserted variant.

The chain charge is independent of the A4 irregular thin-shell theorem: the latter still gives a much sharper local conclusion (a true side <=D when all six parent sides are sufficiently large) and exact defect-zero obstruction. The present argument avoids any local minimum-side assumption by charging a longest side and amortizing over chain depths. It removes F entirely from the square-root population exponent, but does NOT give a uniform descendant cap, nor alone a density exclusion of all branching-eleven hierarchies.

## 3. Dominant-child weighted stability

Use the same-map Lorentz interpolation and weighted shape stability of A42, [first nonintegral subdivision](hierarchical-integrality-obstruction-agent42.md), exact manuscript eb82b6c927a3de31e82bd28a884434f7e7135ccb. We isolate the sharper energy estimate for one dominant child. No new stability assertion is made for arbitrary maps or arbitrary weights.

Let a convex integral normalized parent P inside H(1) have area a in integer triangular units, 1<=a<=6. It is a union of some of the six unit triangles. For p in [X,2X) with total leaf count r<=R, D_0 R^2<X^2, its number m of descendant leaves satisfies 6m=ra, exactly as A42: the area mismatch multiplied by r is an integer of magnitude <1. Suppose one designated child has m_0=m-S leaves, with the remaining children positive weights m_i, i>=1, summing to S, and

    1<=S<=K,    12S<=r.                              (7)

Then m_0>=r/12. Compare two subdivisions of this same parent, with the same directed map and weight tuple, arising from possibly different prime sides in the dyadic interval. Put eps=D_0/X^2; assume eps<=3/r. Each corresponding child has area in 6m_i/r +/- m_i eps.

For each child use A42's box-and-opposite-clips Lorentz vector u_i at the interpolation midpoint, endpoint difference w_i, midpoint area M_i=Q(u_i), endpoint area difference h_i. Recall Q(s,v)=(s^2-||v||^2)/2, Q(w_i)=h_i^2/(4M_i)+Q(w_i^perp), and A42's bounds M_i>=3m_i/r, ||u_i||^2<=32, Q(w_i^perp)<=-(M_i/16)||xi_i||^2 for its spatial component xi_i, and ||w_i^perp||^2<=2||xi_i||^2. Total area at endpoints and midpoint is fixed, so sum_i Q(w_i)=0.

For i>=1, |h_i|<=2m_i eps. For the dominant child, the total area is fixed, giving the crucial cancellation

    |h_0|=|sum_{i>=1}h_i|<=2S eps.

Since M_0>=1/4, the total radial energy is bounded by

    sum_i h_i^2/(4M_i)
        <= r S eps^2/3 + 4 S^2 eps^2
        <= 5 r S eps^2.                               (8)

By nonpositivity of every perpendicular term, the dominant child's perpendicular spatial energy satisfies

    (M_0/16)||xi_0||^2 <= 5 r S eps^2,
    ||w_0^perp|| <= sqrt(640 r S) eps.

Its radial vector (h_0/(2M_0))u_0 has norm <=4 sqrt(32) S eps<=4 sqrt(32 r S) eps. Thus the dominant child's four shape-parameter differences have norm O(sqrt(r S) eps), uniformly over the map, with no min-weight penalty. All its true side lengths are linear combinations with coefficients 0,+/-1 of the tight box/clip parameters, up to fixed direction labels; hence each length varies by at most

    C sqrt(r S) D_0/X^2.                              (9)

We do NOT need the support-system translation inverse, because the witness of nonintegrality can be taken from the large child's shape itself.

## 4. A nonintegral length witness and prime count

Under (7) the other children have positive total normalized area at most (6/r+eps) S<=9S/r<=3/4. The integral parent area is a positive integer; the dominant child's area is therefore strictly between a-1 and a, and nonintegral. If all true side lengths of that convex child were integers, its signed edge determinant area formula would be integral. Thus at least one of its at most six true side lengths is a noninteger rational with reduced denominator exactly the prime p. This witness works for any convex axis child, not merely a hexagon.

Fix P,r,k_child, directed map, designated child and weights. If any qualifying subdivisions exist, take one reference. By (9), all values of each dominant-child length slot are in an interval of length <=2C sqrt(r S) D_0/X^2. Distinct nonintegral rationals with distinct prime denominators in [X,2X) differ by at least 1/(4X^2). Each slot therefore accounts for O((D_0+1)sqrt(r S)) primes; at least one slot works for each prime. The A42 map encoding and 64 parent choices are constant for fixed B. For fixed r and S, the number of positive weight assignments outside the designated child is at most B times the number of compositions of S into k_child-1 parts, at most B S^(k_child-2). The designated weight is determined by m=ra/6. Sum over S<=K, r<=R and k_child<=B, obtaining

    #primes with such a node satisfying (7)
      <= C_B (D_0+1) R^(3/2) K^(B-1/2).               (10)

The argument counts any integral normalized parent with a dominant subdivision, whether or not chosen to be first. For nodes with S<=K but r<12S, necessarily r<12K. A42's original general first-nonintegral theorem bounds primes of that population by O_B((D_0+1) K^(B+1)), under D_0(12K)^2<X^2. Existence of a first nonintegral node is guaranteed for every admissible hierarchy at large primes by A42 (all normalized integral leaves would be equal area small polyiamonds, incompatible with pairwise noncongruence). Hence including this low-r case gives the full exceptional-prime count

    C_B (D_0+1) [R^(3/2) K^(B-1/2) + K^(B+1)].       (11)

## 5. Consequences on relative-density-one primes

For B<=11, fixed D_0, (2) permits R=(2X)^(1/2+eta) for any eta>0 and sufficiently large X, uniformly at defect <=D_0. Take K=(2X)^beta (integer floor), 0<beta<1/(4B-2). Choose eta so 3/4+3eta/2+(B-1/2) beta<1. Also beta(B+1)<1 for B>=2. Then (11) has a power-saving exponent; the hypotheses D_0 R^2<X^2 and eps<=3/r hold for small eta. Dyadic summation and the prime number theorem show that the exceptional primes have relative density zero.

At any integral normalized internal node of a surviving hierarchy, take its largest child. If S, the sum of other weights, is <=p^beta then the node is among the excluded dominant ones. Thus S>p^beta, so some other child has >p^beta/(B-1) leaves, and the largest child does also. This is the claimed two-large-child necessity. In fact its own descendant count is ra/6>=r/6, and the low-population count implies r>p^beta on the same prime set.

An integral normalized good producer cannot have these two large child populations: if it has exactly one hexagon child all others are actual leaves; if it has multiple hexagon children its total descendants are bounded by the A96/A74 cap; if no hexagon child it has at most B leaves. Thus at every integral normalized internal node, in particular the root and a first nonintegral subdivision, either the node is charged or it has an internal pentagonal child. For the regular root, charged means it has a low-sided direct child; uncharged but nongood means it has a direct internal pentagonal child. Neither is ruled out. On density-one primes, a bounded-defect branching-eleven hierarchy must begin its nonintegral geometry through a genuine macro-split at such an exceptional node, with at least two polynomial-sized child populations. This is stronger than only saying irregular one-core parents remain: arbitrary irregular single-core paths are fully covered by the population bound, and cannot initiate the normalized nonintegrality without a macro-split.

## Evidence and scope

Dependencies: A96 [acute budget](hierarchy-acute-budget-agent96.md), 1a8f0f3c6a3142517137e39a649f6a3a62c283c6; A74 [matched shell](boundary-transition-shell-agent74.md), c769b16b06dbd6d5b500b7c3ed5725552af1ca9b; A96 [mixed two-hex cap](two-hex-triangle-cap-agent96.md), c56920041f1940646ebb827d66a6098c2c939e9e; A42 [variable-track normal form](variable-track-asymmetry-agent42.md), e68d52679eafe6129ac234c952f0f74efc46909d; A42 [weighted first nonintegral subdivision](hierarchical-integrality-obstruction-agent42.md), eb82b6c927a3de31e82bd28a884434f7e7135ccb; A115 planar rigidity as pinned by A42. These geometric and analytic dependencies remain author-level. The new divisor charge and sharpened energy/count argument are written proofs.

[Lean scalar checks](../sims/ChainCount4.lean), Lean 4.36.0-rc2 with --error=hasSorry, seven named declarations pass using only propext, Classical.choice, Quot.sound: simultaneous half-chain count, width inequality, cubic charge, quartic transfer, positive width, dominant weight gate and nonintegral area obstruction. The geometric triangle bound, analytic energy and density transfer are not fully kernel formalized. Independent review requested.

The remaining original Q10.2 obstacle includes arbitrary hierarchy branching, nonhierarchical tilings, and the charged or internal-pentagonal genuine macro-split frontiers even at branching eleven. The prior branching-ten full density exclusion remains stronger there. No original-solution increment.
