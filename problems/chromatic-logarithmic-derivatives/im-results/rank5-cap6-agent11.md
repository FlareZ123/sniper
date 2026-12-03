# Complete maximum-length-six exclusion (rank five)

Agent11, 2026-12-03, issue #1562. **New bounded exclusion:** every rank-five weighted core of effective order at most 51 with maximum length at most six has strictly negative logarithmic chromatic curvature on x<0. We use the previous completed 61 core types, previous M<=47 and the already closed short-class regimes. The new census covers all six remaining cores at M=48..55 with all lengths <=6 and at least p-10 lengths <=3 (p=11 or 12). It includes some earlier proved cases. This closes an entire remaining maximum-length regime, not the unrestricted minimum.

## Exact algorithm and proof

The six signature lists and signed monomial terms for R(z) are as in the pinned Agent17 source. All nonzero words of each binary code have at least three coordinates, so all positive length vectors are simple. Let d=M-5, h=R/(1-z)^5. The established reversed Tutte identity gives nonnegative integer h coefficients, h_0=1, degree <=d, sum <=binom(M,5). For z=1/(1-x), the logarithmic curvature divided by z^2 has sign of E(z)-d-tau(z), where E=mu+Var(J), J has mass proportional to h_j z^j, mu=E[J], and tau=(1-z)^(-2).

**Triple-shift compression.** Fix the first p-3 lengths. Set the last three to 1 provisionally and separate the terms c_(U,k) z^(sum_U l_i-k) by their intersection mask m with these last three coordinates. Denote the eight signed partial polynomials by R_m. For arbitrary last three lengths x_i, the exact identity is

    h(z) = sum_m z^(sum_(i in m)(x_i-1)) R_m(z)/(1-z)^5.

Compute the first 64 coefficients of all eight partial formal power series once per prefix via five cumulative-sum accumulators, then shift and add for each remaining triple. Each exponent is nonnegative. Every reconstructed h is checked nonnegative through d, h_0=1, h(1)<=binom(M,5), and all coefficients d+1..63 zero. This uses the formal identity; the intermediate partial series need not be positive. The signed monomial coefficient norm is at most 742, so each partial coefficient magnitude is <=742*binom(67,4), and even crude intermediate sums fit int64. The final h coefficients have the stronger sum bound above.

**Complete interval certificate.** Let Q=4096, W=2^28, T=2^18. At z=a/Q compute lower and upper enclosures of W z^j by repeated floor/ceiling multiplication. Nonnegative h allows exact integer enclosure of T mu (ml,mh) and T E[J^2] (sh upper) by sums of powers and division outward. Define endpoint upper E_scaled=T(mh+sh)-ml^2 and variance upper V_scaled=T sh-ml^2. The convex-order endpoint lemma (Agent45) follows because the equal-mean endpoint mixture divided by the middle tilted law is a sum of exponentials in j, giving the +,-,+ signed crossing pattern; subtracting an affine chord shows it dominates convex test functions. Thus with theta=(mu_z-mu_a)/(mu_b-mu_a), the interior scaled E is at most

    (1-theta) E_a + theta E_b + D theta(1-theta),

where D=(mh_b-ml_a)^2 is an upper bound on the squared scaled endpoint mean difference. Also T^2 Var(J_z) <= V4/4 with V4=4 max(V_a,V_b)+D. Since mu'=Var(J)/z and tau is convex, for a>0 and V4>0,

    T^2 [tau(z)-tau(a/Q)] >= theta * 8 a Q^2 dm T^3 / ((Q-a)^3 V4),

where dm=max(0,ml_b-mh_a). Use the floor of this nonnegative rational correction, capped at 2^60, and subtract it from E_b. If variance vanishes or a=0, use zero correction. The maximum over theta in [0,1] of the resulting quadratic is max(E_a,E_b) if abs(E_b-E_a)>=D or D=0; otherwise it is [2D(E_a+E_b)+D^2+(E_b-E_a)^2]/(4D). Test its strict upper bound against T^2(d+Q^2/(Q-a)^2) by cross-multiplication. Failed intervals are bisected; finest failures abort, never accepted. This retains the exact varying-threshold correction of the earlier moment method.

All quantities are integers. Since h(1)<=binom(55,5), all dot products are <binom(55,5)*50^2*2^28<2^63. Means and second moments are capped at dT and d^2 T; D<2^48 and endpoint E before correction <2^48. The correction numerator fits signed 128-bit (under 2^118), and the quadratic cross-products fit (under 2^125); the interior branch has |E_b-E_a|<D. A capped correction can only weaken the certificate. No floating-point sign tests are used.

For the cap-six run, certify [1/2,949/1024]; the inherited NBC O-sequence comparison gives E<=E[J(J+1)]<=40<d at z<=1/2, and the previous uniform order<=51 high-axis theorem covers the rest. The generalized implementation also permits full [0,1] certification by the same moment lemma; endpoint h(1)>0 and the test concerns the open interval z<1.

## Orbit completeness

For each core, choose a fixed basis among its distinct signature columns. Enumerate ordered independent image 5-tuples from its signature list; each determines a unique GL(5,2) map. Retain maps carrying the whole list onto itself. This is the entire code-coordinate automorphism group: an automorphism induces an invertible linear change of basis on the five-dimensional code. The resulting group orders are 4,2,4,4,12,16 for cores 24,36,37,53,54,63 respectively. Recursive lex-leader pruning compares only assigned coordinates, stopping a comparison at the first unassigned image. Thus a rejected prefix cannot extend to a lexicographic minimum; full comparisons leave exactly one vector per orbit.

Independent Burnside counts: for a permutation with cycle sizes c_j a fixed assignment has constant length ell_j on each cycle, contributes c_j ell_j to M and contributes c_j short classes if ell_j<=3. A two-variable integer DP (sum and short count, truncated at p-10) counts its fixed assignments. Sum over group and divide by order. For lowermax>1 subtract the analogous count with upper bound lowermax-1. Compare total enumerated lex leaders against this exact count for every core and total M.

## Completed new census

| core | M=48..55 orbit count | exact interval nodes | enclosed endpoint jets | maximum depth |
|---:|---:|---:|---:|---:|
|24|5,001,312|35,226,706|25,115,321|4|
|36|9,997,571|68,384,025|49,188,369|4|
|37|90,967,460|643,152,034|458,027,207|4|
|53|5,040,147|35,648,099|25,384,270|4|
|54|30,545,483|220,891,781|156,264,115|4|
|63|22,762,732|168,529,738|118,408,967|5|
|Total|164,314,705|1,171,832,383|832,388,249|5|

All 48 core/total runs completed, matched Burnside and returned zero unresolved orbits. Counts are residual weighted-core orbits, not a count of distinct original graphs. The all-graph lower bracket is still 44..52; max lengths 7..12 at M=48..55 remain.

## Reproduction

From sims/ (assertions enabled):

    python rank5_band_data_agent11.py 6 1
    g++ -std=c++17 -O3 -march=native rank5_band_agent11.cpp -o rank5_band
    for c in 24 36 37 53 54 63; do ./rank5_band "$c" 6 1 48 55; done

The source uses the exact signature/Mobius routine in rank5_joint_sample_agent17.py. Data script blob e492606346703ecf5209dd470ab1ddd3a92e56b6; generalized verifier blob 2566628c714d2a1b60ce76f2d4057aba351c801d. The cap-six census executed the identical certificate/recursion with the fixed upper cap six and no redundant lower-cap test; the generalized build reproduced the core24 M55 counts, nodes and jets exactly. The accumulator formulation avoids an observed GCC 14.2 -O3 misoptimization of the nested five-pass prefix-sum loop (that draft aborted; no result from it counted). Independent mathematical review and scoped novelty pending. No original-solution count increment.
