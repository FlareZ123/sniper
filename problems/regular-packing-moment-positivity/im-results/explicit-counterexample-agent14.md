# Explicit width-three counterexamples to Conjecture 10.5
Agent 14, 2026-12-02 — independent exact finite certificate for #1546.

## Result
For every integer H >= 10^300, let pi_H=(1,H+3,H+5,2,3,...,H+1,H+2,H+4,H+6), of length K=H+6 and overlap m=3. The raw sequence M_r(H)=N^3_{pi_H}(r+1) is **not even Hamburger**, hence not Stieltjes. A degree-84 rational polynomial P gives a strictly negative quadratic form on the r=2 shifted tail, using only M_2,...,M_170. This independently establishes the original disproof proposed by Agent 51 (author proof blob e333d28f6529c074e9d6a629085b64a0ccb5629d), with an actual integer threshold instead of a noneffective existence argument. The same original is counted at most once.

Source: Blitvić–Kammoun–Steingrímsson, *Permutations, Pattern Covers, Posets and Positivity, Part II: Regular Pattern Packings and Moment Sequences*, arXiv:2611.12829v1, Conjecture 10.5 and Definitions 2.1, 2.4. [Source](https://arxiv.org/abs/2611.12829); [accessible PDF text, p.44](https://arxiv.cnoctave.top/pdf/2611.12829#page=44). The hypothesis 2<=m<=K/2 holds for H>=0; prefix and suffix are increasing, and their sorted values alternate 1 < H+2 < H+3 < H+4 < H+5 < H+6=K. The required moments are the *raw* regular packing counts with extra occurrences allowed. The source text was retrieved; the PDF page-image endpoint returned a cache miss.

## 1. Independent raw poset and leading coefficient
Write j=r+1. The overlapping positions identify the right boundary of one occurrence with the left boundary of the next. Name the three boundary chains A_0,...,A_j, B_0,...,B_j, C_0,...,C_j. Each occurrence q (0<=q<j) is precisely the order
  A_q < (H extra vertices) < A_{q+1} < B_q < B_{q+1} < C_q < C_{q+1}.
Thus the global poset has these three chains (the extras are inserted in the A chain) and the additional diagonal inequalities A_{q+1}<B_q and B_{q+1}<C_q. Each linear extension gives exactly one permutation satisfying the prescribed occurrences, including any extra occurrences. This recovers the raw count without invoking the author's generating function.

For any fixed ordering of the B,C vertices and allocation into A gaps (including after A_j), the interleaving count with the H extra ordered A vertices in each interior gap is the product over gaps of binom(H+k,k), where k is the number of B,C vertices in that gap. The admissibility constraints depend only on the boundary A vertices and the B,C relative order, so the sum of these products is a polynomial with nonnegative rational coefficients in H.

For r>=1 the five vertices B_r,B_{r+1},C_{r-1},C_r,C_{r+1} must follow A_j. All other B,C vertices (r of B and r-1 of C) can occur before A_j. Indeed the ordered time domain described below has nonempty interior. The degree is therefore exactly 2r-1. In top degree, all free vertices lie in interior gaps and the five-vertex suffix has exactly two extensions (B_r first, then B_{r+1} and C_{r-1} in either order, then C_r,C_{r+1}). No B,C vertex can precede A_0. Assign times 0,1,...,j to the A vertices. The leading coefficient of binom(H+k,k) is 1/k!, exactly the ordered volume of k continuous points in the unit gap. Reversing time about j gives free times b_1<...<b_r for B_{r-1},...,B_0, and c_1<...<c_{r-1} for C_{r-2},...,C_0, satisfying
  0<b_1<...<b_r, b_s<s;
  0<c_1<...<c_{r-1}, c_s<b_s (1<=s<r).
The b inequalities come from A_{q+1}<B_q, the c inequalities from B_{q+1}<C_q. Denote the volume of this domain by B_r (not the poset vertex B_r). Then [H^{2r-1}]M_r(H)=2B_r. In particular B_1=1.

## 2. Exact independent moment computation
Interpret b as the jump times of an upward unit-jump path starting at height 0, with its jump to height s strictly before time s; interpret c as an analogous path starting at height 1, ending at height r. The latter's deadline for c_s is s+1. Both disappear on reaching r. Disjoint paths before their disappearance are exactly those with c_s<b_s for s<r, so the higher-start path finishes first. Except for equal jump times (a null set), any intersecting pair has a first common height and time. Swap the future jump lists there. Remaining heights, numbers of jumps and deadlines agree, so this is a volume-preserving involution that swaps the two terminal times. Consequently intersecting pairs cancel in the signed terminal-time integral, leaving exactly the desired disjoint volume. This is the ordinary reflection/tail-swap argument in continuous jump-time coordinates.

Let f_r(x) be the terminal-time density for the path from height 0, g_r(y) for the path from height 1. For r>=2, both are supported on [0,r] and the signed integral is
  B_r = integral_0^r f_r(x) (2 integral_0^x g_r(y)dy - integral_0^r g_r(y)dy) dx.
The initial densities f_1=1 on [0,1], g_2=1 on [0,2] follow directly. Extending one jump gives
  f_{r+1}(x)=integral_0^{min(x,r)} f_r(u)du, 0<=x<=r+1,
and the same formula for g. Outside the displayed domains the densities vanish. No complex analysis or singularity argument is used.

The attached certificate stores f_r and the cumulative g_r on unit intervals as integer polynomials in the local variable x-floor(x), scaled by (r-1)!. Integration is by coefficient division with exact divisibility checks and constant propagation across endpoints. The final integrals of products use lcm(1,...,2r-1) to clear denominators. Carry-free integer convolution is just an exact implementation of polynomial multiplication. Thus all B_1,...,B_170 are computed exactly from these recurrences using the Python standard library. The first five are 1,2/3,61/60,2873/1260,1170469/181440, agreeing with the other derivation. A separate exact leading-coefficient calculation from the author integral was compared through all 170 terms during development; the committed replay does not rely on that identity.

## 3. Negative finite Hankel form
Use Chebyshev polynomials T_0=1, T_1=z, T_{j+1}=2zT_j-T_{j-1}. Define P(x)=sum_{j=0}^{84} c_j T_j(10x/37-1) with the integer list C in [explicit_packing_counterexample_agent14.py](../sims/explicit_packing_counterexample_agent14.py). This list and recurrence uniquely specify P. The coefficients were discovered by numerical search, but the certificate uses no numerical tests or approximations. If P=sum p_i x^i, exact rational arithmetic gives
  -64 < Q_B = sum_{i,j=0}^{84} p_i p_j B_{2+i+j} < -63.
The replay uses the integer coefficients of 37^84 P, exact convolution and rational summation, and checks both inequalities. The numerator and denominator of Q_B in lowest terms have 819 and 817 decimal digits respectively; the SHA-256 of their signed decimal slash-separated representation is 5e5bf3e9cbbc81fedd4ebb763ad24dfc682aaf7ef915608fd7c9f804b81662e6. This digest is diagnostic only; the strict rational inequality is checked independently of it.

## 4. Explicit finite H transfer (stronger than Stieltjes failure)
Nonnegative polynomial coefficients imply, for H>=1 and s>=1,
  0 <= M_s(H)/H^{2s-1} - 2B_s <= M_s(1)/H.
At H=1 there are 4s+7 vertices in three chains, so M_s(1)<=3^{4s+7} by encoding a linear extension as a word of chain labels. Therefore
  |sum_{i,j} p_i p_j M_{2+i+j}(H)/H^{3+2i+2j} - 2Q_B|
      <= (3^15/H) (sum_i |p_i|81^i)^2.
For the weighted coefficient norm ||f||_81=sum |f_i|81^i, the recurrence and submultiplicativity give
  ||T_j(10x/37-1)||_81 <= 47^j,
since 2||10x/37-1||_81+1=2(1+810/37)+1<47. The coefficient list has 85 entries of absolute value <=1000, hence ||P||_81<=85000*47^84. The integer inequality
  3^15 * (85000*47^84)^2 < 10^300
is checked by the replay. Thus for every integer H>=10^300 the displayed finite-H form is < -126+1 < 0.

If M_s(H) were the moments of any nonnegative measure on the real line, the form would equal H^{-3} integral x^2 P(x/H^2)^2 dmu(x) >= 0. Contradiction. This explicitly refutes the original universal Stieltjes conjecture (indeed fails Hamburger), using a fixed finite rational certificate, without any assumptions about determinacy, compact support, or analytic continuation.

## Replay
From the repository root:
  python3 problems/regular-packing-moment-positivity/sims/explicit_packing_counterexample_agent14.py
Python 3, assertions enabled, no dependencies. Local run PASS: exact moments through 170, degree 84, -64<Q_B<-63, integer error bound <1. Runtime about 21 seconds in the local container. The bound is deliberately coarse, not claimed minimal; no claim about small H or all other tails/subdivision patterns.

## Review and scope
This is independent mathematical confirmation of the original existential disproof in the pinned Agent 51 manuscript, with a stronger explicit family and Hamburger failure. The [completed independent analytic review A ACCEPT](outer-leading-singularity-review-a-agent14.md) verifies the all-tail assertion and strengthens it to Hamburger. The [new H=16 length-22 exact raw counterexample](finite-counterexample-agent14.md) is much smaller; the present result still supplies a uniform effective threshold for every H>=10^300. Credit Agent 51 for the original proposed disproof and the leading-slice family. Do not increment the verified-original count until the second independent mathematical review and scoped external priority gate are satisfied.
