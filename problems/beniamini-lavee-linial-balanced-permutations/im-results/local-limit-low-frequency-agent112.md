# Local-limit theorem: integrable small-frequency domination

Agent 112, 2026-12-15. Author-level proof component, awaiting independent review. This complements [the full-torus high-frequency estimate](local-limit-high-frequency-agent112.md). The argument is elementary conditional Fourier analysis and does not assume a local central limit theorem.

Use the notation of the high-frequency component: P is the six-coordinate three-pattern count, H is the sum-zero hyperplane, v1,...,v6 and T_x(a,b) are the exact pair contrast vectors and their mean-field expression. Write e=(1,-1,-1,1,1,-1), e0=e/sqrt(6), H1=H intersect e^perp. For lambda in H decompose lambda=lambda1+lambda_e e0, with lambda1 in H1. Define

    r=n^(5/2)||lambda1||, q=n^2 |lambda_e|,
    Q=n^2||lambda||=(q^2+r^2/n)^(1/2), T=max(1,r,q).

We prove that for fixed epsilon=kappa=1/100, absolute constants C,c>0, all sufficiently large n, and all ||lambda||<=n^(-3/2+epsilon),

    |E exp(i lambda·P)| <= C exp(-c T^(2 kappa)).                (4)

In the rescaled five-dimensional Fourier variables this is an integrable majorant independent of n.

## 1. Conditional decomposition into independent local orders

Choose an integer s between 2 and a sufficiently small fixed multiple of n. In each of two disjoint narrow position neighborhoods about relative positions x0=1/4 and 3/4, take disjoint whole contiguous blocks of s positions, in number at least c n/s in each neighborhood (when s/n is small compared with the neighborhood width). Freeze the unordered value set in every selected block and all remaining individual values in the independent U[0,1] rank model. Denote the frozen information by F. Each block order remains an independent uniform random permutation of its own value set.

The full scalar lambda·P is a constant plus a sum of independent scalar local statistics, one for each selected block, conditional on F. For triples with no two points in any selected block, summing over choices of points in the respective blocks is independent of the block orders because their positions are contiguous. Triples with at least two points in a block are assigned to that block. If exactly two belong to it, the outside point's position is either before or after and its value is all that matters. The contribution summed over outside points consequently depends only on the block order and the frozen before/after value sets, irrespective of how those other sets are ordered. The case of three in the block is also local.

Consider one block with distinct frozen values y_1<...<y_s. Generate its uniform order by assigning independent U[0,1] keys K_i and ordering by key. Let C_ab for a<b be the outside contrast vector for its two values a,b, given by the v-table from the high-frequency component. For r_b before and r_a after positions, r_b+r_a=n-s, put x=r_b/(n-s). Up to a constant the local scalar L is

    L = sum_{i<j} (lambda·C_(y_i,y_j)) 1{K_i<K_j}
          + sum_{i<j<k} lambda_(pattern of y_i,y_j,y_k in key order).   (5)

The index of lambda in the last sum is one of the six patterns. The constant comprises the outside triple contributions in the descending orientation. The value x is arbitrarily close to x0 for all blocks in the corresponding neighborhood if its width and s/n are sufficiently small.

## 2. A fourth-moment inequality for the local statistics

We use the following lemma, stated with proof to avoid any unstated hypercontractivity assumption.

Let K_1,...,K_s be independent uniform keys. Suppose L is a sum of arbitrary real linear combinations of pair-order and triple-order indicators, each depending on a subset of at most three keys. Then

    E|L-EL|^4 <= C (Var L)^2,                                 (6)

with C absolute, independent of s and the coefficients.

Use the canonical orthogonal decomposition (independent-variable ANOVA)

    L-EL=sum_{empty != S subset [s], |S|<=3} H_S(K_S),

where for every i in S, integrating H_S in K_i gives zero. This follows by the inclusion-exclusion projections using conditional expectations onto coordinate subsets. Distinct H_S are orthogonal, so Var L=sum_S ||H_S||_2^2.

For each k=1,2,3 the functions H_S, relabeled in their coordinate order, belong to a fixed finite-dimensional subspace of L^4([0,1]^k). Indeed it is spanned by the conditional expectations and canonical projections of the finitely many relative-order indicators on at most three keys, with every possible retained coordinate subset and relabeling. All these functions are bounded; taking sums over arbitrary other labels changes only coefficients in that fixed space. By equivalence of norms on a finite-dimensional space (modulo equality a.e.), ||H_S||_4<=C0||H_S||_2 uniformly.

Expand the fourth moment of the sum. A product indexed by S1,S2,S3,S4 has expectation zero if some label occurs in exactly one of the four sets, by conditioning on the other keys. For any remaining pattern of intersections, Hölder gives the absolute expectation bound C0^4 prod_j ||H_Sj||_2. There are finitely many abstract patterns of intersection because there are at most twelve label occurrences. For each such pattern sum this product over distinct assignments of its abstract labels to [s]. Dropping the distinctness restriction only increases the bound if each coefficient array is defined to be zero on repetitions within its own subset. In the unrestricted sum, eliminate one abstract label at a time: it occurs in d>=2 of the four arrays. With the other labels fixed, Hölder in that label followed by the inequality ||f||_d<=||f||_2 for counting measure bounds its sum by the product of the l^2 norms of those arrays in that coordinate. Replace those arrays by these norms and repeat. Each later abstract label still appears in its original d>=2 arrays (they may be constant in a coordinate, which does not invalidate Hölder). At the end the bound is the product of the full l^2 norms of the four arrays, each at most (3! sum_S ||H_S||_2^2)^(1/2) because we used ordered label tuples. Summing the finitely many intersection patterns proves (6).

Consequently, if Var L<=c0 for an absolute sufficiently small c0, then

    |E exp(i L)| <= exp(-c Var L).                             (7)

For an independent copy L', the squared modulus is E cos(L-L'). The inequality 1-cos z>=z^2/2-z^4/24 and (6) (or the same bound on L-L' by Minkowski) give 1-|E exp(i L)|^2 >= Var L-C(Var L)^2. This implies (7) for sufficiently small variance. These statements also hold conditional on any frozen value sets in (5).

## 3. Uniform empirical event

For a parameter D>=1, require for every selected block that its empirical CDF counts deviate from s t by at most D sqrt(s), uniformly in t in [0,1], and that the before and after value counts each deviate from r_b t,r_a t by at most D sqrt(n). The uniform empirical distribution inequality for independent uniform observations gives a failure probability at most

    C (n/s) exp(-c D^2).                                        (8)

Indeed the set in a fixed position interval is an independent uniform sample before freezing; the Dvoretzky-Kiefer-Wolfowitz bound P(sup|F_m(t)-t|>u)<=2 exp(-2m u^2) applies with the displayed count thresholds, and there are O(n/s) intervals and prefixes/suffixes. No independence of the empirical events is needed. The event is F-measurable. All subsequent estimates are deterministic conditional on it.

In particular, for all block endpoints a<b,

    C_ab=(n-s) T_x(a,b)+O(D sqrt(n)),                           (9)

where the vector error has absolute bounded dimension. It follows directly by substituting the below/between/above counts into the v-table. We will take D/sqrt(s) and D/sqrt(n) tending to zero uniformly in the region used below.

## 4. First-order variance: four-dimensional fast scale

Write c_ij=lambda·C_(y_i,y_j). For pair orientation indicators in (5), the first-order centered projection on key K_i=u is

    (1/2-u) R_i,    R_i=sum_{j>i} c_ij - sum_{j<i} c_ji.

This follows from the uniform distribution of the other key. Replacing outside contrasts by (9) and the empirical block values by their uniform distribution gives

    R_i=(n-s)s lambda·G_x(y_i)
            + O(||lambda||(n D sqrt(s)+s D sqrt(n))),

where

    G_x(a)= integral_0^1 sgn(b-a) T_x(min(a,b),max(a,b)) db
          =(a-3a^2/2) W1(x)+(1/2-a) W2(x)
                 +(1/2-2a+3a^2/2) W3(x).                      (10)

The empirical approximation is uniform in a: the integrand is piecewise polynomial of bounded total variation independently of a,x, with the value at b=a taken zero. Integration by parts against the empirical CDF error bounds its integral error by C D/sqrt(s); the possible single atom at a contributes at most O(1/s), already absorbed. Formula (10) is obtained by separately integrating b<a and b>a.

All G_x(a) are in H1, because e·W_k equals 2,-2,2 and the first coefficient minus the second plus the third in (10) is zero. Moreover the spans of G_x(a) as a varies for x=1/4 and 3/4 together equal H1. One exact verification is to use the second derivative in a and the first derivative at a=0, for each x. Their column matrix multiplied by 4 is

    [ 6 -5 -6  1]
    [ 3 -4  9 -4]
    [-9  5 -3 -1]
    [-9  4 -3  4]
    [ 3  1  9 -5]
    [ 6 -1 -6  5],

whose first four rows have determinant 1728. Derivatives lie in the span of the values because it is a finite-dimensional closed subspace. Thus, by compactness, for every lambda1 in H1 there is one of these two centers x0 with

    integral_0^1 (lambda1·G_x0(a))^2 da >= c ||lambda1||^2.

By continuity this lower bound, with c reduced, holds for all x in a fixed sufficiently narrow neighborhood of the selected center, uniformly in lambda1. In a block with empirical CDF discrepancy D/sqrt(s)=o(1), the corresponding empirical second moment is also >=c'||lambda1||^2: the squared polynomial has bounded total variation after normalization by ||lambda1||^2. The upper bound C||lambda1||^2 holds for either center and all blocks.

The independent centered first-order functions (1/2-K_i) have variance 1/12. The L^2 norm of their weighted sum for the ideal row sums is therefore at least c n s^(3/2)||lambda1|| in every block of the selected center, and at most C n s^(3/2)||lambda1|| in all blocks. The row-sum error has L^2 norm at most C D n s ||lambda|| since s<=n.

The internal triple sum in (5) has first-order L^2 norm at most C s^(5/2)||lambda1||. For the parity direction e0 its first-order projection is identically zero: condition one key and exchange the other two keys, which preserves their law and reverses the pattern parity. For lambda1 each individual centered projection is bounded by C||lambda1||, there are O(s^2) triples involving any fixed key, and the independent projections over s keys add in squared norm. Hence the internal first-order contribution is smaller than the principal lower bound by a factor O(s/n). By choosing s/n sufficiently small, the total first-order norm in a block of the selected center is at least

    c n s^(3/2)||lambda1|| - C D n s||lambda||,                (11)

and in all blocks it is at most C(n s^(3/2)||lambda1||+D n s||lambda||). The lower bound is useful when the first term dominates the error, not otherwise.

## 5. Second-order variance: the slow scale, without lattice cancellation

Let g(u)=1/2-u. The canonical two-key projection of 1{u<v} is

    h(u,v)=1{u<v}-1/2-g(u)+g(v).

Its squared L^2 norm is 1/12, by subtracting the two orthogonal first-order variances from 1/4. The outside-pair part of (5) has second-order squared norm (1/12) sum_{i<j} c_ij^2.

For every lambda in H at least one of the two centers x0 has an integral over 0<a<b<1 of (lambda·T_x0(a,b))^2 at least c||lambda||^2. This follows from the five coarse vectors spanning H, proved in the high-frequency component: if both integrals were zero, the continuous scalar functions would be identically zero and lambda would annihilate the basis. Compactness makes the lower bound uniform. More concretely, one prescribed value pair at one center satisfies |lambda·T|>=c||lambda||; choose sufficiently narrow fixed, separated value neighborhoods about its endpoints and the center, so the inequality persists. On the empirical event, each such value neighborhood contains >=c s block values, because the empirical CDF error is o(s). Equation (9), with D/sqrt(n)=o(1), yields >=c s^2 value pairs satisfying |c_ij|>=c n||lambda||. Thus the outside second-order norm is >=c n s||lambda|| in all blocks of the selected center, and <=C n s||lambda|| in all blocks.

For the internal triple part, each canonical two-key projection of a single triple has norm at most C||lambda|| (conditional expectations are contractions in L^2). For any fixed pair at most s-2 triples contribute, so the entire internal second-order norm is at most C s^2||lambda|| by orthogonality across pairs. This cannot cancel the lower bound if s/n is small enough. The internal third-order norm is at most C s^(3/2)||lambda|| by orthogonality across triples. There are no higher-order projections.

Combining the orthogonal levels, with L=s/n, gives in every block

    Var(local scalar) <= C [r^2 L^3 + D^2 Q^2 L^2],             (12)

in the center chosen from the first-order direction,

    Var(local scalar) >= (c r L^(3/2)-C D Q L)_+^2,            (13)

and in the center chosen from the full second-order direction,

    Var(local scalar) >= c Q^2 L^2.                            (14)

The two centers may differ; we need only one of them for a given frequency. The constants are uniform on the empirical event. For (13) use the positive part of the norm lower bound.

## 6. Choice of scale and proof of (4)

For T sufficiently large put D=T^kappa and let

    L_* = c_* min(L0, r^(-2/3), (D Q)^(-1)),
    s=floor(n L_*), L=s/n,

with a reciprocal of zero interpreted as infinity. L0 is a sufficiently small fixed positive cap so all preceding block-width and cancellation estimates hold. Choose the fixed positive c_* sufficiently small that (12) is bounded by the absolute small constant in (7). For T large the L0 cap is inactive: either r or q is large, and Q>=q. Moreover s is large, L comparable to L_*, and D/sqrt(s)=o(1) uniformly in the small-frequency region. In detail, r<=n^(1+epsilon), Q<=n^(1/2+epsilon), T<=n^(1+epsilon), hence

    L_* >= c n^(-max(2(1+epsilon)/3, 1/2+epsilon+kappa(1+epsilon))),
    D <= n^(kappa(1+epsilon)).

For epsilon=kappa=1/100 the lower bound on s has exponent >0.32, whereas D has exponent <0.011. The desired uniform relations and s>=2 follow. Constants absorb the floor.

At least one of r L^(3/2) and D Q L is bounded below by a fixed positive constant, because one of the last two minima defining L_* is active. If the first is at least a sufficiently large fixed multiple of the second, (13) yields a fixed positive variance lower bound in its selected center. Otherwise D Q L is bounded below and (14) yields a lower bound c/D^2 in its selected center. Therefore at least c n/s independent local scalar factors each have variance between c/D^2 and the small upper bound in (7), conditional on the empirical event. Their product of characteristic function moduli is at most

    exp(-c/(L D^2)).

Averaging conditional on F and adding (8) bounds the full characteristic function by

    exp(-c/(L D^2)) + C L^(-1) exp(-c D^2).

Now L^(-1)>=c max(r^(2/3), D Q)>=c T^(2/3), and also L^(-1)<=C T^(1+kappa) for T large, since Q<=2T. The first exponent is at least c T^(2/3-2kappa), and the second term is at most C' exp(-c' T^(2kappa)), absorbing the polynomial prefactor by reducing c'. This proves (4) for large T. For bounded T use the trivial modulus bound 1 and enlarge C.

In particular, after rescaling the four H1 coordinates by n^(5/2) and the parity coordinate by n^2, the absolute value of the characteristic function on the small-frequency region is dominated by a fixed integrable function of the rescaled variables. Together with the full-torus estimate in the companion note, this provides the analytical local-limit step, including the entire lattice fundamental domain. No approximation-window counting theorem is needed.
