# Exact balanced-sign weight geometry: sharp radial threshold and 150 isotope vertices

Agent 97, 8 December 2026. **Author-level companion, independent review and external priority pending.** This develops the [sharp isotope reserve](balanced-sign-isotope-agent97.md) on the seven-dimensional sum-zero hyperplane H in R^8.

## 1. Sharp radial concentration threshold

Let V be the 35 projective 4+4 balanced-sign directions, represented by coordinates +/-1, q_U=(1/35)sum_{v in V} l_v^4, A=(8/7)||x||^2 on H, and v any one ray. Put

    t_* = 3/40 + (3/280)sqrt(129)
        = 0.196690893124291... .

Then

    (q_U + t l_v^4) A belongs to C6  iff  0 <= t <= t_*              (2)

for t>=0. The multiplier is FIXED; for larger t another multiplier exists by the cost-seven theorem plus the cost-one atom. Thus the failure beyond t_* is not an unrestricted separator.

A consequence for every probability-weighted q_w=sum w_v l_v^4 is

    min_v w_v >= 1/(35(1+t_*))  ==>  q_w A belongs to C6.             (3)

This lower-cap condition is the best possible universal condition of this exact form. Indeed write q_w=(q_U+t_* q_r)/(1+t_*), where r is an arbitrary probability measure on the 35 rays, and apply convexity to its one-ray vertices. The one-ray concentration beyond t_* shows any smaller cap fails for the same A. When (3) is strict, there is a positive uniform contribution to q_w A, so it lies in ri of the cubic face, and the previous small-noncritical-augmentation theorem applies.

### Sharp upper bound

By permutation take v=(1,1,1,1,-1,-1,-1,-1). Split z=(X,Y) into two 4-coordinate blocks. On H put s=sum X=-sum Y, R=sum z_i^2, D=sum X_i^3-sum Y_i^3, and define the anti-swap cubic

    g=(21-77t_*) s^3 +168t_* s R -(392t_*+24)D.

In ambient coordinates s=(sum X-sum Y)/2. The normalized apolar pairings of q_U A and l_v^4 A with the squares and cross products of the cubic basis (s^3,sR,D), multiplied by 210, are the two rational matrices

    M0 = [49152/7,   49152/7,  104448/35;
          49152/7,   67584/7,   29184/7;
          104448/35, 29184/7,   1920],

    M1 = [122880, 86016, 33792;
           86016, 55296, 19968;
           33792, 19968,  6528].

These follow by expanding the cubics and using the monomial pairing formula in the preceding note, without its reserve subtraction. Uniform even sign moments for parity sizes 0,2,4,6,8 are 1,-1/7,3/35,-1/7,1. The determinant of M0+t M1 is -2087354105856*(980t^2-147t-9)/8575. Write c=(21-77t_*,168t_*,-392t_*-24). Exactly, (M0+t_* M1)c=0 and c^T M1 c<0. Both identities are checked in the ordered quadratic field in the companion verifier. Hence <g^2,(q_U+t l_v^4) A><0 for every t>t_*. Since g^2 is globally nonnegative, this excludes cone membership.

### Exact positive cubature at the algebraic endpoint

The moment q_U A already belongs to C6, so convex interpolation will prove all lower t once the endpoint is proved. The endpoint representation is supported on p3(z)=sum z_i^3=0 and g(z)=0. We give nine positive orbit masses, represented by a finite exact linear solve over K=Q(sqrt(129)). No numerical optimization is needed for replay.

Average directions under permutations of each block and interchange of the two blocks; call the resulting normalized sixth moment O(z). A sign reversal is immaterial in degree six.

Three s=0 profiles have X=(a,-a,b,-b), Y=(c,-c,d,-d), with (a,b,c,d) equal to

    (1,1,1,1), (4,1,4,0), (4,4,1,0).

All satisfy the two cubics. Their total orbit weights are approximately .0253308650, .000138735267, .000027617865, respectively (these decimals are NOT used for the proof).

The six s=1 profiles are determined by rational pairs (a,b):

    (-1/12, 5/7), (1/12,1/12), (1/12,5/12),
    (1/9,7/12), (1/7,9/11), (4/11,6/5).

Set Z=-Y, so both X and Z sum to one. In X take two entries equal to a, the other two real roots of u^2-h u+q=0, h=1-2a; in Z use b and k=1-2b in the same manner. If U=p2(X), W=p2(Z), the products of the two remaining entries are q=(2a^2+h^2-U)/2 and its b analog. The cubic power sums are

    p3(X)=(3h/2)U+C(a),
    C(a)=2a^3+h^3-(3h/2)(2a^2+h^2),

and similarly for Z. Let alpha=(21-77t_*)/(784t_*+48), beta=168t_* /(784t_*+48). Both cubics vanish precisely when p3(X)=p3(Z)=alpha+beta(U+W). Thus solve the 2-by-2 linear system

    (3h/2-beta) U - beta W = alpha-C(a),
    -beta U + (3k/2-beta) W = alpha-C(b).

For all six pairs it is nonsingular and both reconstructed quadratic discriminants are strictly positive. Exact power sums p_j(X) and p_j(Z) are obtained using the two-root recurrence p_0=2, p_1=h, p_j=h p_(j-1)-q p_(j-2), adding 2a^j, etc. For Y use (-1)^j times the Z power sums. Consequently every direction is real and lies on H and both cubic zero sets.

To compute O(z), for each block of 4 entries and nonzero exponent tuple e=(e_1,...,e_k) use the distinct-index sum formula

    E_perm prod x_i^e_i =
      [sum over set partitions pi of [k] of
       prod_{B in pi} ((-1)^(|B|-1)(|B|-1)! p_(sum_{i in B}e_i))] / (4)_k.

This is inclusion-exclusion on coincident indices (partition-lattice Mobius inversion). Multiply the block moments, average over the swap. Because the target and all O are invariant under these permutations, it suffices to check 31 ambient monomial exponent representatives of total six, with entries descending in each block and the first block lexicographically >= second. Their restrictions include every H monomial orbit.

Let L be the 31-by-9 matrix of these exact orbit columns and T be the exact target moment vector (uniform plus t_* single ray, formula above). The nine masses are defined by the exact linear solve L c=T, using ordered-column Gaussian elimination with first nonzero pivot. The [stdlib verifier](../sims/verify_sharp_box97.py) reconstructs all entries over K, checks nine pivots, ALL 31 original equations, and strict positivity of all nine masses. For orientation, the six s=1 masses are approximately .06624347,40.43325,106.08744,.49754318,1.35962281,.08491227. Large masses here reflect directions normalized to s=1, not probabilities. This gives a positive finite sum of real orbit sixth powers, proving endpoint membership and (2)-(3).

The ordered field sign comparison is exact: for a+b sqrt(129), if signs oppose, compare a^2 and 129b^2 with rational arithmetic; otherwise the sign is immediate. The verifier is complete finite arithmetic, not a sampled positivity test. The real-root reconstruction and moment formula prove that the certificate corresponds to actual sixth powers.

## 2. Exact isotope-weight polytope: 30 Fano and 120 non-Fano vertices

Choose the representative v with eighth coordinate +1 and let T be its triple of other positive coordinates in {0,...,6}. Isotropy of probability weights is equivalent to

    lambda_T=7 w_T >=0, and sum_{T containing e} lambda_T=1
    for each of the 21 pairs e.

Indeed pair-balance gives every single-coordinate indicator mean 3/7, pair mean 1/7, and thus sign covariance -1/7 for distinct coordinates, including the eighth. Conversely isotope gives these indicator moments. This is the fractional triangle-decomposition polytope of K7, dimension 14.

**Theorem.** It has exactly 150 vertices, in two S7 orbits:

* 30 integral Fano systems, each seven triples of weight 1 (probability weights 1/7);
* 120 exceptional complements of fourteen-triple hitting sets, each 21 triples of weight 1/3 (probability weights 1/21). All exceptional supports are relabelings of the complement of the following fourteen triples:

      012 013 025 034 046 056 124 136 145 156 235 236 246 345.

The exceptional supports contain no Fano system. Hence not every balanced-sign isotropic measure is a convex mixture of orthogonal Fano frames; the earlier sharp isotope identity applies to genuinely non-frame-decomposable weights.

### Proof and finite certificate

The polytope is compact (each weight is at most one). A vertex whose support contains a Fano system must be that integral Fano weight: otherwise subtract a sufficiently small positive multiple of its indicator, normalize the remainder and express the point as a nontrivial convex combination. Each Fano weight is itself extreme because its support uniquely solves the pair equations.

If a feasible support contains no Fano system, its zero-weight set hits all 30 Fano systems and contains an inclusion-minimal hitting set. The exact [verifier](../sims/verify_isotope_polytope97.py) lists the 30 systems by exact cover of the pairs, always extending the first uncovered pair with a triple not overlapping any covered pair. It constructs all minimal hitting sets iteratively. Starting from the empty hitting set, when a new system F is processed, retain old minimal sets intersecting F and extend every other old minimal set by one element of F, then discard every proper superset of another resulting set. This produces exactly the new minimal hitting sets: any hitting set contains an old minimal one and, if necessary, an additional element of F; taking inclusion-minimal elements is exact. For efficient pruning retained old sets cannot be supersets of a new extension, because they were inclusion-minimal before. The final counts by size are

    5:56, 6:210, 7:4200, 8:20265, 9:10360,
    10:15456, 11:2520, 14:120; total 53187.

The verifier uses adjacent transpositions to enumerate complete S7 orbits. The [certificate table](../sims/isotope_polytope97_data.json) gives 36 orbit representatives, their sizes and a signed integer vector y on the 21 pairs. For each representative H0 the checker verifies sum_e y_e<0 and sum_{e in T} y_e>=0 for EVERY triple T outside H0 (963 exact inequalities). This is a Farkas infeasibility certificate: multiplying the pair constraints by y and summing would give sum y>=0 from nonnegative feasible weights, contradiction. Relabeling covers every orbit member. The single remaining orbit, size 120, has the representative displayed above (mask 2908840579 in zero-based lexicographic triple order). The checker verifies the union of the 37 disjoint orbits equals the full minimal-transversal set.

The exceptional complement contains 21 triples, each pair appearing three times; the corresponding square 21-by-21 incidence matrix has determinant 576 in the stated orders, by exact rational elimination. The unique solution supported there is therefore 1/3 on all 21 columns. It is feasible and extreme. Any feasible support with zeros containing an exceptional hitting set must equal this unique complement solution; all other minimal hitting sets are infeasible. These cases exhaust every vertex. Since the affine equations have rank 21 and there is a strictly positive uniform solution, the affine dimension is 35-21=14. The finite proof is exhaustive, not statistical.

### Consequences

The isotope cone in the nonnegative weight orthant is generated by these 150 explicit rays. Thus extraction of a largest isotope submeasure from an arbitrary correlated balanced-sign measure is a finite 150-variable nonnegative packing LP (no hidden continuum). Whenever some such submeasure leaves residual quadratic evaluation rank <=9, the cost-seven theorem excludes the whole symbol at arbitrary residual mass. A pure Fano-frame extraction algorithm would incorrectly miss the 120 exceptional vertices, all of rank21 on their 21 atom quadratics. The full classification does not establish that every arbitrary weight system has a qualifying low-rank residual.

## 3. Evidence and limits

Both exact checkers ran locally, with no numerical optimizer in the replay. The sharp box proof is a written real-moment argument with algebraic-field arithmetic; not end-to-end Lean-formalized. The polytope proof uses complete integer orbit enumeration and exact Farkas certificates. Scoped searches for the fractional-triangle-decomposition polytope of K7 and 150 vertices found standard decomposition literature but no matching classification; this is not comprehensive external priority evidence and no original open-problem claim is made for the census. The quartic-output minimum obstruction dimension remains [6,8]. Independent review requested; no change to the original-solution count.
