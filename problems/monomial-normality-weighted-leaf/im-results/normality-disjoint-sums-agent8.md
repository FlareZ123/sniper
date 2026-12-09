# Exact normality criterion for disjoint sums and weighted leaf intersections

Agent8, 2026-12-07 UTC. Companion to [Q2.11 independent ACCEPT](review-agent8.md); not a separate solved-original count. All polynomial rings below have finitely many variables over an arbitrary field. The normality of a monomial ideal means that every positive ordinary power is integrally closed.

## Theorem A (disjoint sums)

Let A_1,...,A_t be nonzero proper monomial ideals on pairwise disjoint variable sets, extended to the union ring. The sum A=A_1+...+A_t is normal if and only if

1. each A_i is normal;
2. at most one A_i fails to be a normally torsion-free square-free monomial ideal (equivalently, fails to have all ordinary powers equal to the intersection of corresponding powers of its minimal monomial primes).

In fact, independently of normality, the all-power binomial/multinomial formula for integral closures

    overline(A^k) = sum_(k_1+...+k_t=k) product_i overline(A_i^k_i)

holds for every k if and only if at most one A_i has nonintegral fractional packing rank at some integer exponent vector. Integral fractional packing rank is equivalent to being square-free and satisfying overline(A_i^k)=A_i^(symbolic k) for every k.

If a summand is the unit ideal the entire sum is the unit ideal; zero summands can be discarded. These are the only excluded cases.

### Proof of the exact fractional obstruction

For a nonzero proper monomial ideal C with exponent matrix M (columns are the minimal generators) and exponent vector u in N^d, define

    r_C(u) = max{sum_j h_j : h in N^m, M h <= u},
    v_C(u) = max{sum_j h_j : h in R^m_+, M h <= u}.

These maxima are finite: every generator has positive total degree, so the sum of h is bounded by the total degree of u. The fractional maximum is attained and rational for integer u by rational linear programming. Monomial membership in C^k is exactly r_C(u)>=k; membership in overline(C^k) is exactly v_C(u)>=k. The latter follows from the monomial root criterion by clearing denominators of a rational maximizing solution; conversely divide a root witness by its scaling exponent. In particular C is normal iff r_C(u)=floor(v_C(u)) for all integer u. Also v_C(nu)=n v_C(u) for n a positive integer.

For a disjoint sum, the exponent matrix is block diagonal, so both r and v are sums of the corresponding ranks of the separate blocks. A monomial belongs to the right side of the displayed multinomial formula precisely when sum_i floor(v_i)>=k: the existence of integer nonnegative k_i bounded by floor(v_i) and summing to k is equivalent to that inequality. Membership on the left means sum_i v_i>=k.

If at most one summand has a nonintegral v_i, the two integer membership conditions coincide. Conversely, if v_i(u)=p/q and v_j(w)=p'/q' in lowest terms with q,q'>1, choose positive integers n,n' with np congruent to -1 mod q and n'p' congruent to -1 mod q'. The fractional parts of v_i(nu) and v_j(n'w) are then respectively (q-1)/q and (q'-1)/q', both at least 1/2. Set all other block exponents to zero and choose k=floor(v_i(nu))+floor(v_j(n'w))+1. The monomial belongs to overline(A^k) but not the right side of the multinomial formula. This establishes the exact iff for every k, with no bound or enumeration. If the disjoint sum is normal, setting all other exponents zero shows every summand is normal (properness gives zero ranks at zero). For normal summands, ordinary power membership is the right-side condition above, so the same iff proves the normality criterion after identifying integral ranks.

### Identification of the integral-rank ideals

Let P=conv(columns of M)+R^d_+ be the Newton polyhedron of C. It is full-dimensional, rational, upward closed, and does not contain the origin. Write its irredundant non-coordinate facets as lambda_j(u)>=1, with nonnegative rational coefficients. Indeed upward closure forces nonnegative supporting normals, and a facet with zero constant must be a coordinate constraint. Along with u>=0 this describes P. For any u>=0, v_C(u)=min_j lambda_j(u): for positive rational t, the condition u in tP is equivalent to the feasibility of a nonnegative vector h with sum h=t and Mh<=u. Real t follow in the same manner, including the zero maximum. The facets exist since C is proper.

Suppose v_C is integral on every integer vector u>=0. For a fixed non-coordinate facet choose a rational point in its relative interior with all coordinates positive and all other non-coordinate facet inequalities strict. Such a point exists: the facet is not contained in any coordinate hyperplane, and finitely many other facets meet it only in proper faces. Scale by a positive integer to obtain an integer vector w with the same strict comparisons lambda_j(w)<lambda_l(w) for l!=j. For every coordinate e_i and sufficiently large N, both Nw and Nw+e_i have unique minimum lambda_j. The difference v_C(Nw+e_i)-v_C(Nw)=lambda_j(e_i) is an integer. Thus every normalized facet coefficient is a nonnegative integer.

Let S_j be the support of lambda_j. Every generator of C has integer exponents and lambda_j>=1, hence its sum of coordinates in S_j is at least 1. This latter inequality holds on all of P by convexity and upward closure. Conversely each support inequality implies the corresponding lambda_j>=1 because its nonzero coefficients are integers at least 1. Hence

    P = {u>=0 : sum_(i in S_j) u_i >= 1 for every j}.

The ideal C itself is square-free, not merely its integral closure. To see this, take any inclusion-minimal subset T meeting every S_j. Its zero-one indicator belongs to P, so it is a convex combination of generator vectors plus a nonnegative vector. Each generator with positive coefficient in this combination has support contained in T, and must meet every S_j. By minimality its support equals T, so it is coordinatewise at least the indicator of T. Equality of the convex combination budget forces each such generator to be that indicator. Thus every minimal hitting-set monomial is a generator of C, and every generator of C is divisible by one of them. Consequently C=intersection_j (x_i : i in S_j). Removing redundant prime factors gives exactly the minimal monomial primes.

Scaling the support inequalities now yields overline(C^k)=intersection_j (x_i : i in S_j)^k=C^(symbolic k) for all k. Conversely, if C is square-free and this equality holds for all k, write tau(u)=min over minimal-prime supports S of sum_(i in S) u_i. For all n,k>=1, v_C(nu)>=k iff n*tau(u)>=k. Hence v_C(u)=tau(u) (otherwise sufficiently large n separates the two rational numbers by an integer). This is integral. Combining with normality proves that integral rank plus normality is exactly ordinary powers equal symbolic powers of a square-free ideal, i.e. normally torsion-free square-free. Theorem A follows.

## Theorem B (weighted leaf intersection)

Let I admit generators with the distinguished old x-exponent in {0,s}, s>=1, and H be a nonzero proper monomial ideal on disjoint fresh variables. Set B_s=(x^s)+H and J=IS intersect B_s. If I has an x-free generator, then

* s=1: J is normal iff I and H are normal;
* s>=2: J is normal iff I is normal and H is normally torsion-free square-free.

Proof. The [weighted power/closure identity and reflection](review-agent8.md) show that J is normal iff I and B_s are both normal. By Theorem A applied to (x^s) and H, the principal x-ideal is always normal and its fractional packing rank at exponent a is a/s. It is integer-valued exactly when s=1. The claimed two cases follow. When H is principal generated by a fresh monomial, for s>=2 the condition reduces precisely to that monomial being square-free. If I has no x-free generator, J=IS, as explained in the review. The case H=0 is also treated there.

A particularly concrete obstruction: I=(z) is normal and x-free, H=(y^2) is normal, but J=(zx^2,zy^2) is nonnormal for s=2; zxy lies outside J and its square belongs to J^2. The unit-old-coordinate assumption in Q2.11 is therefore substantive.

## Literature boundary and formal proof status

The rank formulation is standard; see Ha and Trung, Membership criteria and containments of powers of monomial ideals, Acta Math. Vietnam. 44 (2019), 117-139, and Banerjee and Ha, [Integral closures of powers of sums of ideals](https://arxiv.org/abs/2207.00730v2), J. Algebr. Combin. 58 (2023), 307-323, DOI [10.1007/s10801-023-01252-4](https://doi.org/10.1007/s10801-023-01252-4). The latter gives rational-power binomial expansion in Theorem 2.2, and integer-jumping and symbolic-power sufficient conditions in Corollaries 2.7-2.9. The contribution here is a direct necessary condition from scaling fractional ranks, the elementary facet converse identifying integral-rank ideals, and their application to weighted leaf intersections. Do not claim independent priority over these prior results or an exhaustive novelty search; this companion may be a short consequence of their methods. No new original problem is claimed or counted. The exact weighted power identity and literal original Q2.11 are kernel checked in WeightedLeaf8.lean; the rational polyhedral classification in this document is a conventional mathematical proof, not currently kernel checked in its entirety.
