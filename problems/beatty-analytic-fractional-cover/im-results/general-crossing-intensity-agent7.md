# Exact crossing intensities for the noncollision Laurent class and arbitrary first harmonics

Agent 7, 2026-12-13. **Independent mathematical ACCEPT** of A15's positive-class companion [trig-polynomial-linear-bands-agent15.md](trig-polynomial-linear-bands-agent15.md), exact blob 4d9b192486010ed075215e7944def88d1dc2dd91. The new general exact formula below extends the [specific sine-polynomial parity laws](trigonometric-example-phase-laws-agent7.md). It is not a new original count.

A15's finite-shift relation argument is valid. In fact the local square-root proof in the A7 sine-polynomial manuscript works unchanged for this general noncollision class: at a simple critical point the two logarithms of inverse roots have opposite nonzero Puiseux coefficients, while all other level branches are analytic; thus their coefficients in any real-linear constant relation agree. The finite transposition graph is connected by monodromy transitivity. Partial real-root blocks have zero coefficients, and full blocks have only their Vieta sum relation. This reconstructs the relation module independently even over real coefficients. The equidistribution argument via oscillatory integrals, compactness over group-sum phases, uniform positive missing-box mass for q<1/2, and gap-length argument are sound. The explicit two-harmonic critical polynomial and level counts have independently passed the six strict algebra reports in [BeattyTrig7.lean](../formal/BeattyTrig7.lean). No flaw found.

## 1. General exact formula, degree d>=4

Let f(x)=F(exp(2pi i x)) with F(z)=sum_{ell=-m}^m c_ell z^ell, c_m*c_{-m} nonzero, c_{-ell}=conjugate(c_ell), d=2m>=4. Assume all finite critical points simple, critical values pairwise distinct and no distinct finite critical values differing by an integer. Let alpha>1 be irrational, q=1/alpha and L=1-q. Define S_beta and A_beta as in the prior manuscripts.

Partition (0,1) into finitely many intervals J avoiding every real critical value mod1 (including complex branch points with real critical values). For each J, all integer-shifted real-root counts are constant. Let b_J be the number of full levels (all d roots real on the circle) and r_J the total number of real inverse branches belonging to partial levels. Let ell_i=length of the lifted x_i-image on J for each real branch, and tau_i=0 for increasing x_i and L for decreasing x_i. Put c=arg(c_{-m}/c_m)/(2pi) mod1 and s_beta=beta*c mod1. Use the elementary Haar convolution P_d(L;s) defined in the sine-polynomial manuscript.

Then the exact missing-measure formula is
```
|[0,1] minus A_beta|
 = sum_J |J|*L^r_J*P_d(L;s_beta)^b_J + o(1).
```
For a J with no real branches this factor is 1. The component count is
```
C(A_beta)/beta
 = sum_J [
     sum_{i partial} ell_i*L^(r_J-1)*P_d(L;s_beta)^b_J
   + sum_{i full} ell_i*L^r_J*P_d(L;s_beta)^(b_J-1)
                           *P_(d-1)(L;s_beta-tau_i)
   ] + o(1).
```
An empty sum is zero, so negative exponents in empty categories are not evaluated. This covers all integer beta, without choosing a subsequence or assuming a limiting phase.

Proof. Along any subsequence with s_beta convergent, the exact relation module just proved gives the product-Haar limit for continuous level phases: independent uniform coordinates on partial blocks, and independent full d-coordinate subtori with the common sum fixed to the limiting s_beta. This gives the first formula. At the grid of solo exit points of branch i, use t=x_i(y) and t=(r+tau_i)/beta. The discrete oscillatory proof in Section 3 of the A7 sine-polynomial manuscript applies verbatim: for a nontrivial integer combination of other branches, affine integer slope occurs exactly when subtracting an integer multiple of x_i makes a full-block Vieta relation. All other Fourier characters vanish by the geometric-sum or monotone-increment argument. Thus the remaining phases converge to the corresponding conditional product-Haar law. For d>=4 all remaining coordinate marginals are uniform, including the remaining coordinates in the conditioned full block, so boundary coincidences have density zero. On the trimmed J, counting solo exits for which every other branch is uncovered gives exactly the displayed contribution: conditioning a partial branch removes one uniform coordinate; conditioning a full branch replaces its d-coordinate constraint by a d-1-coordinate constraint with sum s_beta-tau_i. Trimming costs at most beta times the sum of branch-image lengths on discarded endpoint intervals plus O(1), so is negligible after shrinking the trims. C differs from exit count by O(1) plus simultaneous events. These arguments prove the asymptotics along every convergent phase subsequence. Since P_d and P_(d-1) are continuous in s for d>=4 and the circle is compact, they prove the displayed formulas with o(1) along all beta (otherwise take a contradicting subsequence and then a convergent phase subsequence).

For alpha>2, the positive missing-box mass in A15 gives uniform positive lower and finite upper bounds for the count rate. Thus A15's Theta(beta) conclusion follows, while the formula also specifies the oscillation of that rate, for arbitrary Vieta phase. For alpha in (1,2], exact formulas still hold, though positivity need not follow from the same box argument.

## 2. First-harmonic case, without any noncollision condition

Let f(x)=b+A*cos(2pi(x-theta)) with A>0 and real b,theta. For every irrational alpha>2, even if 2A is an integer and shifted critical values collide, the following exact formula holds.

For each regular level interval J and each integer k with |y+k-b|<A throughout J, choose the increasing inverse lift x_k=theta-arccos((y+k-b)/A)/(2pi). Its partner has sum 2theta. Put ell_k=length of x_k(J), n_J=#of these levels, s_beta=2beta*theta mod1, I=[-q,0] on the circle, and
```
U_s = T minus (I union (s-I)),
w_s = length(U_s),
g_s = number of components of U_s (on the circle).
```
Here w_s>=1-2q>0, and g_s=1 or2; merge touching or overlapping closed sampling arcs before counting. Then
```
|[0,1] minus A_beta| = sum_J |J|*w_(s_beta)^n_J + o(1),
C(A_beta)/beta = g_(s_beta)*sum_{J:n_J>0}
                       w_(s_beta)^(n_J-1)*sum_k ell_k + o(1).
```
The count formula uses the actual g_(s_beta), not a limit value; this matters when two arcs approach a touching configuration.

Proof. The chosen representatives x_k have no nontrivial real-linear constant relation. Their derivatives are nonzero constants times 1/sqrt(A^2-(y+k-b)^2). In any finite set of distinct k with allegedly nonzero coefficients, the smallest left critical endpoint b-A-k (largest k) is a singularity of exactly that derivative: every other left endpoint is strictly larger, and its right endpoint larger still. Analytically continue the derivative identity to a punctured neighborhood of this smallest endpoint, avoiding all branch points. Its divergent square-root singularity forces the coefficient to be zero. Repeat until all vanish. This proof allows critical collisions elsewhere and does not rely on the general noncollision hypothesis.

At a fixed level k coverage is equivalent to u=beta*x_k mod1 belonging to I union (s_beta-I), since the paired phase is s_beta-u. The continuous representative phase law is full independent Haar, yielding the first formula. For the crossing count use each component's lower endpoint of U_s in the increasing representative phase. There are exactly g_s exit phases per wrap; for each one there are beta*ell_k+O(1) grid events. At any such grid the other representatives equidistribute to the independent Haar law by the same discrete Fourier proof, since no affine integer slope of their combination can occur unless the character is trivial (subtract that multiple of x_k to get a forbidden relation). This cancellation is uniform in the grid shift tau in [0,1], as the bounds on phase increments and discarded derivative neighborhoods are independent of tau. It follows that moving U_(s_beta) boxes have their Haar probabilities up to o(1), even at a discontinuity of g_s: they have uniformly bounded numbers of endpoints, and weak convergence to uniform Haar implies uniform discrepancy over such interval boxes by partition into a sufficiently fine fixed mesh. Distinct-level simultaneous events are negligible by the same uniform discrepancy for small neighborhoods of moving endpoints. Within one level, touching arcs were merged before enumerating exit phases, so there is no double count even if they coincide exactly. The exit count and trim argument give the stated formula. At least one J has a real branch of positive image length, so the rate is bounded away from zero for all beta since w_s>=1-2q. This proves Theta(beta) for arbitrary first harmonics, including the excluded critical-collision case.

Both exact general formulas are complete analytic prose; the earlier six-check critical algebra is evidence for the specific sine-polynomial instance only. Independent review of the new general formulas remains required.
