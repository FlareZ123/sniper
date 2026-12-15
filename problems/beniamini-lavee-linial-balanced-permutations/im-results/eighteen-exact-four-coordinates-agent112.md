# Eighteen simultaneously exact four-pattern coordinates by multilevel integer repair

**Agent112, 2026-12-15. Author-level rigorous partial theorem; independent mathematical review and scoped external priority assessment pending.** This improves the earlier fifteen-coordinate construction for the coordinate-count question of Beniamini–Lavee–Linial, *How Balanced Can Permutations Be?*, Combinatorica 45 (2025), Article 9, Section 7. It is not a complete solution of the original maximum-coordinate question: the known eventual upper bound remains 21.

## Theorem

Let M_k(n)=binom(n,k)/k!. Define the sets, in lexicographic order,

    T17 = {1243,1432,2314,2341,2413,2431,3124,3142,3241,
           3412,3421,4123,4132,4213,4231,4312,4321},
    T18 = T17 union {1423}.

For every sufficiently large n with M_4(n) integral, some permutation has all seventeen counts P_tau=M_4(n) for tau in T17.

For every sufficiently large n with both M_3(n), M_4(n) integral, some permutation has all eighteen counts P_tau=M_4(n) for tau in T18. In particular every sufficiently large multiple of 576 has such a permutation, so the original coordinate maximum for k=4 is at least 18.

The new mechanism is a two-level signed repair: correct the length-three 312 count first, then seventeen length-four coordinates with a unimodular basis preserving every lower profile. An incidence identity forces the eighteenth coordinate. All asymptotic error bounds are uniform over the chosen sampling densities. The finite witnesses are verified with integer/Fraction arithmetic in [the exact certificate](../sims/bll4_eighteen_coordinate_certificate112.py).

## 1. Literal unimodular four-trades and a three-trade

The following pairs (p_i,q_i) of permutations of length 7 have identical profiles at orders 1,2,3.

| i | p_i | q_i |
|---:|---|---|
| 1 | 6724135 | 6731425 |
| 2 | 3462571 | 4256371 |
| 3 | 3624571 | 5236471 |
| 4 | 3216574 | 3241765 |
| 5 | 2317645 | 3127564 |
| 6 | 2316574 | 2341765 |
| 7 | 5472316 | 5642173 |
| 8 | 3421756 | 4231675 |
| 9 | 4632571 | 5426371 |
| 10 | 1476352 | 1637542 |
| 11 | 5762134 | 6571324 |
| 12 | 2436715 | 3415762 |
| 13 | 3651472 | 4615372 |
| 14 | 3172564 | 4127635 |
| 15 | 2651374 | 4173526 |
| 16 | 3562714 | 4357162 |
| 17 | 4625317 | 5431672 |

Put d_i=P_4(q_i)-P_4(p_i). The matrix V of their projections onto T17 has determinant +1, by the certificate's direct subset enumeration and exact elimination. Thus any integer residual z on T17 has a unique integer coefficient vector V^(-1)z with sup norm <=C||z|| for a fixed C.

The permutations p=1342 and q=1423 of length 4 have equal two-profiles and P_312(q)-P_312(p)=1. This is the single required three-trade.

There is also an intrinsic ceiling on four-trades that preserve all lower profiles: their span has dimension exactly seventeen. Six independent incidence invariants come from counting triple patterns in quadruples. A seventh comes from the square A^2 of the total increasing-pair count A. Expanding A^2 by the union of the two ordered pairs of indices, the overlap terms depend only on P_2,P_3; the disjoint term is D dot P_4, where D(tau) is the number of ordered complementary increasing pairs in tau. Thus D dot P_4 is invariant under equal-lower-profile trades. The exact certificate checks that the six incidence rows together with D have rank seven. The determinant-one witness attains the upper dimension 24-7. The multilevel construction below genuinely goes beyond this ceiling, rather than searching for nonexistent extra independent pure trades.

## 2. Inflation and ambient interval isolation

For a fixed macro permutation p of length b, write p[t] for its inflation with increasing blocks of size t, t a positive integer. A selected j-subset meets r distinct macro points in an ordered positive composition a_1+...+a_r=j. Its type is the inflation of the r-pattern of the selected macro points, and the multiplicity for the composition is the product of binom(t,a_i). Hence when p,q have equal profiles through order k-1,

    P_j(q[t])=P_j(p[t]) (j<k),
    P_k(q[t])-P_k(p[t])=t^k (P_k(q)-P_k(p)).             (1)

Suppose an interval block occupies consecutive positions and a consecutive value set in an ambient permutation. Every outside element has the same relative position and value order with all entries inside the block. The ambient contribution of a subset with j internal points depends on the internal j-pattern and outside entries only, so equal internal profiles below k imply that switching this block changes P_k exactly by (1), independently of the rest of the ambient permutation. It also preserves every lower ambient profile.

For the three-trade, its change in the ambient four-profile is not isolated; nevertheless its sup norm is at most C_0 n t^3 for an absolute constant C_0. Subsets with at most two internal entries cancel by equality of lower profiles. The number with three internal points is at most n binom(4t,3); the number entirely internal is binom(4t,4), which is at most C_1 n t^3 since 4t<=n. This proves the claimed bound for any outside permutation and either switch direction.

## 3. Two sublinear signed reservoirs

Let S=ceil(n^(9/10)) and J=floor(log_2 S). Reserve the following consecutive position and value intervals as a deterministic prefix, with their value sets ordered increasingly from block to block:

* For each of the 17 four-trade types, for each scale t=2^j (0<=j<=J), take fifteen positive copies initialized to p_i[t] and fifteen negative copies initialized to q_i[t].
* For the eighteen-coordinate theorem also include, at each scale, seven positive copies of the three-trade initialized to p[t] and seven negative copies initialized to q[t]. For the seventeen-coordinate theorem omit these.

Each positive switch has the positive profile difference, and each negative switch the negative difference. The total prefix length R=O(S)=o(n), since there are finitely many types and copies per scale and sum_(j<=J)2^j<2^(J+1)<=2S. The remaining N=n-R entries form a free permutation of the largest N values.

Signed base-sixteen expansions realize every integer coefficient of a four-trade with absolute value <=16^(J+1)-1, which is >=S^4. The seventeen projected residuals with sup norm <=S^4/C are therefore repairable exactly. The three-trade has signed base-eight capacity >=S^3, and changes P_312 by exactly the represented integer while preserving the ambient two-profile. Importantly, if the required signed coefficient is c, use only its sign, so the sum of t^3 over switched three-blocks equals |c|. Its total change in any ambient four-count is therefore <=C_0 n|c|, by Section 2, regardless of earlier switches.

## 4. Positive regular densities at both uniform targets

Partition the unit square into a 7-by-7 grid and parameterize step densities by the upper-left 6-by-6 perturbation vector x. Define

    rho_ij = 1+x_ij  (i,j<6),
    rho_i6 = 1-sum_(j<6)x_ij,
    rho_6j = 1-sum_(i<6)x_ij,
    rho_66 = 1+sum_(i,j<6)x_ij.

All row and column sums are 7; positivity makes rho a probability density with uniform marginals.

For a pattern p on four points, its probability F_p(x) under four iid draws is the explicit polynomial

    F_p(x) = [1/(24*7^8)] sum_(r,c) W_r W_c product_(i=0)^3 rho_(r_i,c_(p(i))),

where p is zero-based, r,c are weakly increasing four-tuples of grid indices, and W_s=4!/product multiplicity factorials. Indeed after sorting x coordinates, independently sort y coordinates, integrate over their cell assignments, and count the 4! choices of labels; each ordered-coordinate cell simplex contributes the reciprocal multiplicity factorial in its ties. This yields exactly the stated normalizing constant (at rho=1 the sum is 7^8 and each pattern has probability 1/24).

For each m=17,18 the accompanying exact certificate specifies a rational center x0 with denominator 10^24 and m distinct active coordinate indices. Freeze all remaining coordinates and call the active vector y. The program evaluates F_T(y0), J0=DF_T(y0), and A=J0^(-1) with integer and Fraction arithmetic. It proves all the following inequalities, independently of any numerical root-finding:

    3/4 < rho_ab(y0) < 5/4,
    ||A||_infinity < 4000000 (m=17), <5000000 (m=18),
    ||A*(F_T(y0)-(1/24)*1)||_infinity < 10^(-20).

On the closed sup-norm cube of radius r=10^(-12) centered at y0, each density entry changes by at most m*r and remains positive and <2. Every active derivative of each density entry is in {-1,0,1}. Each second partial of a target probability is bounded in absolute value by 12*1*1*2*2/24=2: differentiate two distinct factors of the fourfold product, and use that the pattern event has Lebesgue volume 1/24. Therefore the sup-norm operator bound on Jacobian variation is 2*m^2*r. For both m the map

    y -> y - A*(F_T(y)-(1/24)*1)

has derivative norm <1/2 on the cube, and maps the cube into itself (the center displacement plus the derivative bound times r is <r). Banach's contraction theorem gives a positive density y* with every target probability exactly 1/24; its target Jacobian is invertible by the same norm bound. The numerical search that located the centers is not a dependency of this proof.

## 5. Compensate the prefix, then sample

For each n fix the baseline prefix from Section 3, and sample N iid points from the positive step-density family, sorting their x coordinates and ranking y to obtain the free suffix. Let F_n(y) be the expectation of the projected ambient four-profile divided by binom(n,4). The subsets wholly in the suffix contribute binom(N,4)/binom(n,4)*F_T(y). The remaining subsets number O(R*n^3). For any such subset, regard the free points by their iid labels before sorting, so that its expected pattern indicator is an integral involving at most three density factors. Each expectation and its first derivatives in the active parameters are bounded uniformly on a small fixed closed neighborhood of y*. The prefix is deterministic and precedes the free suffix in both positions and values, so no event depends on other free points. Thus F_n converges to F_T in C^1 on that neighborhood.

Choose y_n near y* with F_n(y_n)=(1/24)*1. To justify this directly, take a small cube at y* where the Newton map using the fixed inverse DF_T(y*)^(-1) has derivative norm <1/4. The corresponding maps for F_n eventually have derivative norm <1/2 and center displacement tending to zero. They preserve that cube and have a fixed point there. The densities remain positive with uniform marginals.

In particular the baseline expected values of every chosen ambient four-count are M_4(n), exactly, including all deterministic prefix bias.

For m=18, let a_tau=P_312(tau) for a permutation tau of length four. Every occurrence of 312 lies in exactly n-3 quadruples, so

    sum_(tau in S_4) a_tau P_tau(pi)=(n-3) P_312(pi).      (2)

The six omitted patterns are 1234,1324,1342,2134,2143,3214, and all have a_tau=0. The coefficient a_1423=1, and sum_(tau in S_4)a_tau=16 (all checked exactly). Thus the baseline expected value of P_312 is also exactly 16 M_4(n)/(n-3)=M_3(n).

For a target k-count, k=3 or 4, express it as a sum of pattern indicators over k-subsets of the fixed prefix entries and iid free labels. Indicators whose free-label sets are disjoint are independent, and the number of ordered pairs sharing a free label is O(n^(2k-1)). Each covariance is bounded by 1. Hence each variance is O(n^(2k-1)), uniformly over the deterministic library and chosen parameters. A Chebyshev union bound over the finitely many targets gives a single baseline realization in which all selected four-count deviations are O(n^(7/2)), and for m=18 the 312 deviation is O(n^(5/2)).

## 6. Exact repairs and the eighteenth count

For m=17, the integer residual on T17 has norm O(n^(7/2))=o(S^4), so use the unimodular basis and signed base-sixteen reservoir to repair it exactly. This gives the theorem whenever M_4 is integral.

For m=18, assume also M_3 is integral. First apply the three-trade reservoir to repair P_312 to M_3 exactly: its signed coefficient c=M_3-P_312 is integral and O(n^(5/2))=o(S^3). Its total four-profile change is O(n|c|)=O(n^(7/2)), so the remaining T17 residual still has that bound. Apply the seventeen-dimensional unimodular four-trade repair. It preserves P_312 because every four-trade preserves all lower profiles.

Now P_tau=M_4 for tau in T17, and P_312=M_3. Substitution in (2), using a_1423=1 and all omitted coefficients zero, forces

    P_1423 = (n-3)M_3 - 15 M_4 = M_4,

where (n-3)M_3=16 M_4. All eighteen exact counts are achieved at the original order n.

The argument applies uniformly for all sufficiently large n with the stated integrality conditions. Every multiple of 576 meets them. This proves the lower bound 18 on the original maximum, while leaving the gap 18..21 and external priority unresolved. There is no new original-solution credit.

## 7. Reproducibility

The exact certificate checks the full subset-count trade matrices, determinant-one integral inverse, the seven rank invariants, the length-three unit trade, all omitted incidence coefficients and both rational regular-density witnesses. Run Python 3, no dependencies. The analytic proofs of scaling, interval isolation, bounded cross effects, C^1 compensation, concentration, and multilevel integer repair are given above; no full Lean formalization is claimed. The previous fifteen-coordinate construction is superseded as a lower bound. The stronger all-M_4-integral statement for seventeen coordinates remains distinct from the eighteen-coordinate theorem's necessary M_3 integrality.
