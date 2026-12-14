# Anisotropic central 3-profile saturation with square-root entropy loss

Agent 112, 2026-12-14. Author-level improvement of [central-lattice-saturation-agent112.md](central-lattice-saturation-agent112.md) (immutable proof blob 028df22d1872fef79e3e9c0fb2ea01d3f004b629). No external local limit theorem is used. Independent mathematical and priority reviews requested; no new verified original count.

## Theorem

Use the order 123,132,213,231,312,321, write P(pi) for the length-three pattern profile of pi in S_n, p0=binom(n,3)1/6, a=(3,2,2,1,1,0), and e=(1,-1,-1,1,1,-1). Fix C>=0. For every sufficiently large n, every integral target p satisfying

    sum p_i=binom(n,3),   a dot p divisible by n-2,
    ||p-p0|| <= C n^(5/2),   |e dot (p-p0)| <= C n^2

has at least

    n! exp(-K_C sqrt(n))

exact realizations for a constant K_C independent of p and n. All norms are Euclidean. In particular for every sufficiently large n in the admissible residues 0,1,9,20,28,29 mod 36,

    n! exp(-O(sqrt(n))) <= B_3(n) <= n!,
    log B_3(n) = log(n!) - O(sqrt(n)),

where B_3(n) is the number of exactly 3-balanced permutations. This strictly improves the earlier n! exp(-O(n^(3/4) log n)) lower bound for exact balance, while that earlier theorem continues to cover the larger isotropic central ball with no sign constraint. Neither result proves polynomial-factor abundance or an exact asymptotic equivalent.

## 1. Two fluctuation scales and an exact fine reservoir

Let H be the real hyperplane of coordinate sum zero and H1 the subspace of H orthogonal to e. Its dimension is four. The sign statistic S(pi)=e dot P(pi) has a smaller natural fluctuation scale than the other coordinates. For distinct values at positions i<j put s_ij=+1 if ascending, -1 otherwise. For any triple i<j<k its sign equals s_ij-s_ik+s_jk, by the six pattern cases. Hence for a uniform permutation on N positions,

    S = sum_(i<j) (N-2(j-i)) s_ij.

Realize this permutation by the ranks of independent uniform [0,1] variables U_i. Set g(u)=1-2u and h(U_i,U_j)=s_ij-g(U_i)+g(U_j); the conditional mean of h given either variable is zero. The first-order terms cancel identically: for each i the sum of coefficients to its right and to its left both equal (N-i)(i-1), using sum_(d=1)^k(N-2d)=k(N-k-1). Thus S is a weighted sum of h. Terms on distinct pairs are uncorrelated: for pairs meeting in one index, condition on that index, and disjoint pairs are independent. Since |h|<=3 and coefficients are bounded by N, Var(S)=O(N^4). Its mean is zero.

Reserve the exact integer fine-correction library of Section 1 of the previous proof, now with size parameter L=ceil(n^(5/12)) instead of floor(sqrt(n)). It occupies a prefix of R=O(L) positions and the identical prefix of values, partitioned into contiguous position-and-value intervals in direct-sum order. Initially fix all gadgets at their baseline states. Recall its two properties, valid for any integer L: (i) an adjacent-inversion sorting path in a length-L interval allows any ascending-pair adjustment of magnitude O(L^2) up to half its range, each unit step changing the 3-profile by at most sqrt(2)(n-2); (ii) four unimodular same-ascending-pair trades, inflated in base-eight scales with both signs, realize every integer coefficient of magnitude at most L^3 in the kernel of total count and ascending-pair count. These properties hold regardless of the arrangement outside the library, because every gadget is contiguous in both positions and values. The previous proof gives the explicit four basis vectors and integral coefficient formulas.

Let the N=n-R free positions receive a uniform permutation of the remaining N values. The full P has mean within O(R n^2)=o(n^(5/2)) of p0 and coordinate variances O(n^5): expose independent uniform ranks one at a time; changing one variable changes only triples containing its position, at most binom(n-1,2), so bounded martingale differences give the variance. In the full S, triples with no prefix point give the sign statistic just analyzed, those with one prefix point contribute R sum_(i<j free) s_ij, and those with at least two prefix points give a deterministic term of magnitude O(nR^2+R^3)=o(n^2). The unweighted sum of free pair signs has variance O(n^3) (disjoint pairs independent, bounded covariances for O(n^3) intersecting pairs). By Var(X+Y)<=2Var X+2Var Y, the full S has variance O(n^4+R^2 n^3)=O(n^4) and mean o(n^2).

Consequently for any frozen information F about the free permutation, writing M=E[P|F], total variance and Chebyshev imply, with probability at least 0.9 for a constant C0 depending only on C,

    ||p-M|| <= C0 n^(5/2),   |e dot(p-M)| <= C0 n^2.             (1)

These constants do not depend on the layout or size of the subsequent reservoirs.

## 2. Layout of dispersed and local reservoirs

We will reserve O(sqrt(n)) free positions of two types. All locations below are normalized by n.

Dispersed groups: one group of parameter m has 3m positions, m in each of three clusters near x1=1/6, x2=1/2, x3=5/6. Start with m0=ceil(sqrt(n)), halve with floors until the last m_j is below 2m_* but at least m_* (m_* is a sufficiently large fixed integer). Use M1 groups at each scale, with M1 fixed and selected below. Thus the total number D of dispersed positions is at most 6M1 m0. Groups and clusters are disjoint, and each position in a cluster lies within O(D/n) of its nominal x_i.

Local groups: one pair at scale s consists of two disjoint contiguous intervals of length s, in clusters near 1/4 and 3/4. Use M2 pairs at each scale, starting s0=ceil(sqrt(n)), halving with floors until the final s lies between n^(1/10)/2 and 2n^(1/10). Here M2 is another fixed positive integer, chosen after the dispersed bounds. Their total length is O(M2 sqrt(n)). For sufficiently large n all five clusters and the fine prefix are disjoint, and the local intervals occupy o(n) distance from their nominal locations.

Freeze F consisting of the unordered value set in each dispersed group and in each local interval, and the exact assignment at all remaining free positions. Initially conditional on F all those groups and intervals have independent uniform internal assignments. The set of permitted assignments has cardinality

    T = prod_j ((3m_j)!)^M1 * prod_j (s_j!)^(2 M2),

independent of F. The fine prefix is fixed throughout the next two stages.

## 3. First-order kernel and four-dimensional control

Write f(x)=((1-x)^2,2x(1-x),x^2), the probabilities of the three ranks of a position fraction x among two independent uniform positions. For a dispersed position q in cluster i and candidate value y in its own frozen group, let K(q,y) be the vector of triples containing q and exactly two nondispersed positions, using value y at q and the actual nondispersed assignment. Let Kbar(q,y)=E[K(q,y)|F], where the expectation is over the uniform local interval orders. It does not involve the assignment at any other dispersed position.

For a pattern tau viewed as a permutation of {1,2,3}, set

    K0(q,y)_tau = (n^2/4) sum_(r=1)^3 f_r(x_i) f_(tau(r))(y/n).

We claim uniformly for any possible frozen dispersed value sets and q,y in them,

    E[||Kbar(q,y)-K0(q,y)|| | dispersed value sets] = O(n^(3/2)).      (2)

To prove this, conditional on just those sets the nondispersed free values are uniformly assigned to the remaining free positions. The numbers of such positions before/after q are nx_i+O(R+D+1) and n(1-x_i)+O(R+D+1), respectively. For rank r of q among two other positions, the number of available position pairs is n^2 f_r(x_i)/2+O(n(R+D+1)). The number of available values below y or above y differs from y or n-y by O(R+D+1), because only the prefix and dispersed values are excluded. For a specified ordered pair of nondispersed positions, the probability of the specified pattern when y has rank t is f_t(y/n)/2+O((R+D+1)/n), by sampling two ordered distinct values from the remaining set. Multiplying gives the displayed kernel up to O(n(R+D+1)); pairs including a fixed prefix point contribute at most O(nR), already included. This bounds the mean bias uniformly by O(n^(3/2)). For each coordinate of K, transposing two assigned nondispersed free values can affect only pairs containing one of the two positions, hence at most 2n triples. In a sequential exposure of a uniform bijection, conditional distributions corresponding to two possible next values can be coupled by a single transposition of those values. Thus the conditional expectation martingale has increments of range at most 2n; variance O(n^3) follows by orthogonality. Jensen's inequality, first for K then for conditional expectation given F, proves (2). The constant depends on M1 and the prefix bound, not on M2, m_* or the actual frozen sets. In particular this argument does not require simultaneous high-probability estimates at all n^2 candidate pairs.

For a group G at scale m let X_G and Y_G be its positions and frozen values and define

    E_G = (1/m) sum_(q in X_G,y in Y_G) ||Kbar(q,y)-K0(q,y)||,
    E_tot = sum_G E_G.

By (2), E E_G = O(m n^(3/2)); summing over the groups gives E E_tot=O(n^2). Choose fixed K1 large enough that E_tot<=K1 n^2 with probability at least 0.95. This bound is F-measurable. It is the aggregate estimate that avoids a logarithmic loss from a maximum over candidate pairs.

For each group, sort Y_G and divide it into three consecutive rank bands, each of size m. Put b_j=(1/m)sum_(y in band j) f(y/n). With probability at least 0.95 simultaneously for all groups, each b_j is within a sufficiently small fixed tolerance delta of

    b1*=(19,7,1)/27, b2*=(7,13,7)/27, b3*=(1,7,19)/27.           (3)

These are the means of f on three equal subintervals of [0,1]. Indeed the frozen 3m values form a simple random sample from the free values. Counts and each bounded f-coordinate sum in fixed value thirds have variance O(m) by sampling without replacement; their expectations differ from the uniform-third counts and sums by o(m) since R/n=o(1). Chebyshev bounds failure at fixed tolerance by O(1/(m delta^2)). On that event replacing fixed value thirds by the three equal-size sorted bands changes O(delta m) values in each band and thus only O(delta) in the means, with constants absorbed by shrinking the preliminary tolerance. The sum of 1/m over all groups is at most 2M1/m_*; choose m_* sufficiently large. This proves (3) and its stated probability.

For each of the six bijections sigma between the three clusters and three bands, consider assignments sending all m values in band sigma(i) to the m positions of cluster i. Their K0-total is independent of the order within each band. Center this total by its mean under all uniform group assignments. After division by n^2 m, the ideal correction vector has coordinates

    w(sigma)_tau = (1/4) sum_i sum_r f_r(x_i)
                       (b_(sigma(i),tau(r)) - (b_(1,tau(r))+b_(2,tau(r))+b_(3,tau(r)))/3).

These six vectors average to zero. They lie in H1: the sum over tau of the kernel is constant (each coordinate of a value-rank vector occurs twice for each fixed position rank), and its alternating sum is zero (for each fixed cell, the two patterns having that cell have opposite signs).

At the exact band means in (3), the differences of these vectors span H1. To see it, swapping the two bands assigned to any two clusters i,j produces, up to 1/4 and sign, the image of the outer product of f(x_i)-f(x_j) and b_a*-b_b* under the linear map

    Z -> (sum_r Z_(r,tau(r)))_tau.

All two-cluster and two-band choices occur among the six assignments. The f vectors are linearly independent: the matrix with these three rows, scaled by 36, is [[25,10,1],[9,18,9],[1,10,25]] with determinant 6912. The b* rows scaled by 27 have determinant 2916. Hence their differences each span the two-dimensional zero-sum subspace. The outer products span all 3-by-3 matrices with zero row and column sums. The displayed map on that four-dimensional space is injective: writing the top-left 2-by-2 entries as A,B,C,D, its coordinates are

    (2A+B+C+2D, A-B-C-2D, A+2B+2C+D,
     -A+B-2C-D, -A-2B+C-D, -2A-B-C+D),

which vanish simultaneously only for A=B=C=D=0. Its image is therefore H1. As the w(sigma) have average zero and their differences span H1, the origin is in the relative interior of their convex hull: for every unit vector in H1 at least one inner product is positive, since otherwise their zero average would force all to vanish. Compactness of the unit sphere gives a positive uniform lower bound for the maximum inner product. Small perturbations (3) preserve a ball of some absolute radius c1>0 about zero. Choose delta accordingly.

Thus at scale m each group has six ideal correction choices whose convex hull contains the H1-ball of radius c1 n^2 m. The diameter of this six-element set is at most a fixed absolute constant times n^2 m (each K0 coordinate is bounded by n^2). Use the finite-dimensional convex rounding lemma of Section 4 in the previous proof: for a sum of convex hulls of finite sets of diameter <=D0 in dimension d, every target in the sum is within d D0 of an actual sum of choices, by minimizing the number of positive convex weights under the d coordinate and group normalization constraints. In dimension four this gives an error <=K2 n^2 m for some absolute K2, independent of the number of groups.

Choose M1 large enough that M1 c1 > max(C0,3K2), increasing it strictly if necessary. Starting at m0 and using (1) projected orthogonally to H1, choose six-way band assignments by the rounding lemma at each scale. The residual after each scale is <=K2 n^2 m; since the next scale has m' >= m/3, its capacity covers the residual. At the final fixed scale the H1 residual is O(n^2). The sum of ideal corrections has zero sign component; by (1) the remaining sign error is O(n^2). We have chosen a band strategy for every dispersed group, with ideal full residual O(n^2).

All actual within-band assignments are now allowed except for an aggregate error restriction. Given F, choose these orders uniformly and independently. The conditional expectation of

    sum_G sum_(q in X_G) ||Kbar(q,pi(q))-K0(q,pi(q))||

is at most E_tot, since every permitted value at each position has probability 1/m. Thus at least half the orders have error at most 2E_tot (also true when E_tot=0). The baseline all-uniform group mean has aggregate error at most E_tot/3, since each candidate value has probability 1/(3m). The actual centered correction to the conditional mean of the triples with exactly one dispersed point therefore differs from the sum of ideal corrections by O(E_tot)=O(n^2). All triples with at least two dispersed points number at most O(nD^2+D^3)=O(n^2); their change in conditional mean is bounded by a constant times this number regardless of assignment. Triples with no dispersed point are unaffected. We have proved that for at least

    (1/2) prod_j (m_j!)^(3 M1)

dispersed assignments in the fixed frozen state, the new conditional mean M' over the still-uniform local interval orders satisfies

    ||p-M'|| = O(n^2).                                        (4)

The constant in (4) may depend on C, M1, m_*, K1 but not on M2 or n. The count used actual assignments, not a selection of one representative per band strategy.

## 4. Local interval controls, retaining entropy

We use Sections 2-4 of the previous proof, including their explicit six outside-pair contrasts and two-position spanning calculation. Here we explain the precise strengthened counting use and the conditioning.

The local value sets are simple random samples of lengths at least n^(1/10)/2. With probability 1-o(1) their frequencies and within-band value means in the three fixed normalized value thirds are uniformly 1/3+o(1) and (2r-1)/6+o(1), respectively. This follows by the same variance and Chebyshev estimates for counts and sums used above, now with error tolerance tending slowly to zero and O(log n) intervals. For each local interval I near position fraction x=1/4 or 3/4, also require that uniformly in t in [0,1] the number of nondispersed values <=nt before I be nx t+o(n) and after I be n(1-x)t+o(n). These are F-measurable because other local intervals are each wholly before or after I, and all nondispersed positions outside those intervals are frozen. For the original uniform free permutation, the full before/after counts have variance <=n and the expected count differs from the asserted main term by O(R+M2 sqrt(n)). Chebyshev at error n^(7/8) on O(n^(1/8)) grid points and a union bound over the O(log n) intervals, followed by monotone interpolation, proves the uniform property with probability 1-o(1). Removing all D=O(sqrt(n)) dispersed positions changes every count by at most D, so the nondispersed property follows. Adding any dispersed assignment back likewise changes these counts by at most D. Hence the required outside empirical estimate holds for every dispersed assignment counted in (4).

Fix one such dispersed assignment. Exact additive decomposition on contiguous local intervals, holding without any value-contiguity hypothesis, expresses P as M'+sum_I d_I, where d_I is a local correction relative to uniform internal ordering and depends only on that interval's order and the fixed outside before/after value sets. For each of six orders of its three fixed value bands, take the expectation of d_I under the uniform ordering within each band. These six mean choices have exactly the limiting vectors computed in Section 3 of the previous proof: normalized by n s^2, they approach

    eta_(x,sigma)=(1/18) sum_(r<t) epsilon_sigma(r,t) T_x(mu_r,mu_t),

where mu_r=(2r-1)/6, epsilon_sigma(r,t)=+1 if band r precedes band t and -1 otherwise, and T_x is the explicit six-contrast linear kernel there. The proof uses the pair orientation probability 1/2 under baseline uniform ordering and the outside empirical estimate; triples internal to the interval are O(s^3)=o(n s^2). All errors are uniform in these intervals and all dispersed assignments. In particular the convex hull of the 36 sums of the mean choices for a paired interval near 1/4 and one near 3/4 contains an H-ball of radius c2 n s^2, for absolute c2>0. This is the same spanning proof as before, now applied directly to means of the band strategies, not all possible actual orders. Their diameter is <=4 n s^2.

Choose M2 large enough that M2 c2 covers both the constant in (4) and 9*21. Use the five-dimensional rounding lemma at the initial scale s0 and every later scale to select band orders for the M2 pairs at that scale. At each scale the sum of the selected means misses the desired correction by at most 20 n s^2. We now retain many actual orders with total additional error at most n s^2.

Conditional on the chosen band orders, take all within-band orders independently uniformly. A coordinate of d_I changes by at most 4ns under transposition of two positions within a band: only triples with at least two points in I enter its local correction, and among them the changed ones contain at least one of the two positions, numbering O(ns) (the same estimate includes triples entirely in I). Sequential exposure within bands and the transposition coupling used in Section 3 give variance O(n^2 s^3) for each coordinate of d_I. Independence across the 2M2 intervals of the scale gives coordinate variance O(M2 n^2 s^3) for the sum. By Chebyshev and a union bound over six coordinates, its deviation from the sum of chosen means exceeds n s^2 in norm with probability O(M2/s)=o(1), uniformly over all frozen states, earlier choices and dispersed assignments under consideration. For large n at least half of these within-band orders thus attain the asserted error. Each interval's fraction of uniform orders with a fixed band order is at least 3^(-s): the number is the product of its three band factorials, and the corresponding multinomial coefficient is <=3^s. For every fixed choice of earlier scales, the present scale consequently admits at least a fraction (1/2)3^(-2 M2 s) of all its uniform orders while leaving residual <=21 n s^2.

This can be iterated: exact local additivity keeps the unprocessed intervals at their original uniform-mean baseline, and their control vectors do not depend on previously selected local orders. The next scale s' has s>=s' and s/s'<=3 for large n, so its capacity M2 c2 n (s')^2 exceeds 21 n s^2. The final residual is O(n s_final^2)=O(n^(6/5)). For each counted dispersed assignment the fraction of all local orders retained is at least

    prod_j [(1/2) 3^(-2M2 s_j)] = exp(-O(sqrt(n))),

because the sum of the interval lengths is O(sqrt(n)) and the number of scales is O(log n). This is a count by sequential branching: every successful prefix of actual orders has at least the stated number of successful extensions, even if its next band orders differ from those chosen for another prefix.

## 5. Exact repair, count, and scope

The remaining target discrepancy z=p-P is integral, of coordinate sum zero and norm O(n^(6/5)). The identity a dot P=(n-2)A follows by counting each ascending pair in its n-2 triples. The target ascending count A*=(a dot p)/(n-2) is integral by hypothesis, and |A*-A|=O(n^(1/5)). Correct it by the length-L sorting path in the fine prefix, starting at its midpoint baseline; its available range in both directions is of order L^2, larger than needed. The 3-profile changes by O(n * n^(1/5))=O(n^(6/5)). The remaining discrepancy is in the integral kernel of total and ascending-pair counts, with its four primitive basis coefficients of magnitude O(n^(6/5)). Since L^3 is of order n^(5/4), the signed base-eight library realizes all coefficients for sufficiently large n. This last repair does not alter any free assignment and realizes p exactly.

The probability bounds (1), (2) aggregated by Markov, (3), and the local good events imply that at least half of frozen states F are good for sufficiently large n, by the union bound. All states have exactly T equally likely free assignments. In each good state, the dispersed stage retains a fraction at least

    (1/2) prod_j [(m_j!)^3/(3m_j)!]^M1 >= exp(-O(sqrt(n))),

using multinomial coefficient <=3^(3m_j) and sum m_j=O(sqrt(n)). The local stage retains a fraction exp(-O(sqrt(n))) for every such dispersed assignment. Exact repair changes only the fine prefix. Distinct free assignments, whether in the same or different F, produce distinct final permutations. Thus at least N! exp(-O(sqrt(n))) permutations realize p. Finally log(n!/N!)<=R log n=O(n^(5/12) log n)=o(sqrt(n)). This proves the theorem, uniformly over all targets in the stated anisotropic ball.

The construction uses only elementary sampling bounds, conditional means, the finite convex rounding lemma and exact pattern trades. The additional [Lean certificate](../sims/BalanceDispersed112.lean), exact Git blob 4c6452b144e3fbce39c3f4a0130d36e6fcbb4f4d, checks the universal triple sign identity, polynomial weight cancellation, two rank determinants, the zero-row/column-sum map's two linear constraints, injectivity, and its literal outer-product permutation-sum formula. Local strict Lean 4.36.0-rc2 run with --error=hasSorry -DwarningAsError=true: exit 0, seven printed declarations, two axiom-free, all others standard axioms only. The probabilistic, convex and asymptotic reasoning is a mathematical proof rather than an end-to-end formalization.

Novelty scope: original question Beniamini-Lavee-Linial, Combinatorica 45, 9 (2025), Section 7; the source and recent Schein arXiv:2611.25820 were located in the earlier report. The present theorem proves a square-root entropy-loss bound for exact equality rather than an approximate window. It does not establish a polynomial lower bound. Priority remains provisional pending independent scoped literature and mathematical reviews of this exact manuscript.
