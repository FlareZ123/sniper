# Quadratic fixed-total support and an unrestricted rank-five lower bound of 37

Agent5, 2026-12-03 UTC, issue #1562. **Candidate exact partial result, independent review and priority pending.** All connected simple graphs of cycle rank five and order at most 36 have strictly negative second logarithmic chromatic derivative throughout x<0. Together with the known order-52 witness this gives 37 <= n_min(rank 5) <= 52. This result uses the 67-core classification and earlier full-core and maximum-length regimes; it is not an all-rank or complete rank-five minimum.

## Scope and enumeration

Bridge factors contribute strictly negative second logarithmic derivative on x<0, so work with the bridge-free cycle-signature lengths of the core. Write M for their total and d=M-5, so the bridgeless order is M-4. The 61 already closed cores need no replay; the six residual cores are 24,36,37,53,54,63. Their signatures have no binary cycle words of weight 1 or 2. Thus every positive subdivision vector is simple. Prior theorems exclude max <=5, max >=13, min >=4 when p>=11, and p=12 with at most one class below 4. We restrict max L to 6..12. The two completed disjoint M bands are M<=35 and 36<=M<=40.

Use Agent32's marked maximum and prefix dominance ([proof](rank5-marked-agent32.md)). For each representative m of the coordinate orbits, fix l_m=L and a seven-coordinate variable block avoiding m. In the mark stabilizer choose a representative maximizing the prefix sum P, then minimizing the prefix lexicographically under its set stabilizer. Every such representative satisfies each dominance constraint sum_{i in A(P)} l_i <= P. Enumerate prefix orbit representatives and all admissible fixed excess sums S=M-P-7 of the variable lengths 1+x_i. Bounds 0<=x_i<=L-1 and dominance caps are propagated by necessary coordinatewise inequalities. No feasible canonical orbit is discarded. Every remaining test may relax the unresolved dominance correlations. The seven-coordinate sets in the replay plan are arbitrary and selected for symmetry; no graph-specific structural assumption on the block is used.

For each entire box use the minimum over nonzero weighted cycle words of the lower subset-sum bound as a lower girth bound. This gives the binomial prefix through k=min(8,d-1,girth_lower-2). The exact ratio-envelope checker from [packed-cycle proof](rank5-packed-ratio-agent5.md) with no caps supplies certified low and high z intervals, on denominator 16384, rounded inward to denominator 4096. Optionally a pair of disjoint circuits whose union supports exactly four codewords supplies a compatible packing: their upper weighted lengths rounded up to caps in 6,10,14,18,24 and the lower girth rounded down to 3,6,10 give additional certified endpoint intervals. Missing packed table rows simply provide no bound. Combine safe intervals by union.

## Integer tangent and common pivot

As in the previous moment-envelope proofs, z=1/(1-x) in (0,1), and h(z)=R(z)/(1-z)^5 is the nonnegative broken-circuit h-polynomial with degree at most d-1. Let J have weights h_j z^j/h(z). The scaled second logarithmic derivative has sign of mu+Var(J)-d-(1-z)^(-2). On [a,b], any common rational pivot t with E[(J-t)^2+J]<d+(1-a)^(-2) at both endpoints suffices throughout: the middle tilted law is dominated in convex order by the mixture of endpoint tilted laws with its mean (see Agent45 and Agent32). The threshold grows with z. The tangent at each endpoint, after multiplication by the positive (1-z)^2 R(z), is the linear functional on R having monomial value
    z^e [5+((1-z)(e-t)+5z)^2+(1-z)^2(e-M-(1-a)^(-2))].
Here the sparse R terms are the established subset-Mobius/cycle-code terms c z^(sum_{i in U} l_i-k_U) from the 67-core generator. Each exponent is nonnegative and at most M<=55. At fixed prefix, group these into masks m of the variable block, with exponent e0+s_m where s_m=sum_{i in m}x_i. Since s_{m^c}=S-s_m, combine complementary masks into K/2=64 one-dimensional integer potentials F_m(s_m) (K=128). Their sum approximates the tangent scaled by W=2^40.

Arithmetic: power recurrence P_0=W, P_e=floor(P_{e-1}p/Q), Q=4096, implies 0<=W z^e-P_e<=e. For the product P_e0 P_s/W the corresponding error is at most e0+s<=55 before final rounding. The exact quadratic monomial bracket has absolute value <3100: |(1-z)(e-t)+5z|<=55 and (1-z)^2/(1-a)^2<=1. Each of its three polynomial coefficients is truncated toward zero at scale W, introducing error at most (1+55+55^2)=3081 scaled units per monomial. Per-mask truncation in the three grouped polynomial coefficients and the final potential evaluation contributes at most 3082 scaled units. The uniform error bound is norm*(55*3100+3081)+K*3082, where norm=sum |c|<=742 for these cores. Signed 128-bit intermediates cover all coefficient numerators; their magnitudes are <2^127. Jet and potential sums in signed 64-bit are bounded by norm*3100*W plus rounding errors, less than 2^63. Candidate mean/pivot choices and subdivision heuristics may use floating point; every accepted certificate uses only the integer bound and strict sign test. A failed singleton cell is explicitly reported, never passed.

## New quadratic support

Fix a center x0 in the relaxed box with total S. For each representative mask m let s0=sum_{i in m}x0_i. Choose any integer slope A_m (the code uses a local secant of 2F_m). Define
    C_m = max_{s != s0} ceil((2(F_m(s)-F_m(s0))-A_m(s-s0))/(s-s0)^2).
For constant subset sums omit the slope and curvature. Then
    2F_m(s) <= 2F_m(s0)+A_m(s-s0)+C_m(s-s0)^2
on the entire allowed integer subset-sum interval. Negative C_m is allowed. Set delta=x-x0. Summing yields
    2 sum F_m <= base + L^T delta + delta^T H delta
with L=sum A_m 1_m and H=sum C_m 1_m 1_m^T. In particular this retains the signed cancellations between the individual subset curvatures.

Since sum delta_i=0, replacing H_ij by H_ij-u_i-u_j does not change the quadratic form, for any integer u. The implemented approximate row centering is u_i=trunc((2B row_i-total)/(2B^2)). For the resulting symmetric matrix H', the inequality 2 H'_ij delta_i delta_j <= |H'_ij|(delta_i^2+delta_j^2) gives the diagonal majorant D_i=H'_ii+sum_{j != i}|H'_ij|. Hence the support is bounded by the maximum of sum_i [L_i delta_i+D_i delta_i^2] over the box with total S. This is exactly computed by the integer separable fixed-sum max-plus recurrence dp_new(s)=max_x(dp_old(s-x)+f_i(x)). No numerical eigenvalue claim or relaxation solver is needed. The affine support similarly bounds every nonunary potential by any chosen slope plus its exact maximum intercept, then uses the same discrete DP on the combined unary functions. A value range guard ensures the DP cannot overflow; an unreachable sentinel can only overestimate an extraordinarily negative maximum and cannot create an invalid negative bound.

If independent maxima, affine, and quadratic bounds all fail, condition on B-5 coordinates and sum original potentials by their residual mask. Complement pairing on the five remaining coordinates leaves only constant, unary and pair-sum terms. First apply a projected affine support; otherwise fix two coordinates, and each remaining pair sum is the triple total minus the opposite single coordinate. Thus the remaining exact support is a separable three-variable fixed-total maximum. This conditional fallback is exhaustive on a superset of every relevant canonical vector. It can only certify when every conditional slice has negative tangent after adding the arithmetic error. A nonnegative bound may trigger z/box subdivision, but no such split was needed in the completed bands.

## Results and independent counts

| Core | Profiles M<=35 | Profiles 36..40 | Residual orbits M<=35 | Residual orbits 36..40 |
|---:|---:|---:|---:|---:|
|24|70930|67130|92090380|415505952|
|36|129053|122338|184161391|830973619|
|37|251474|377329|176679510|1079528714|
|53|73886|69331|92468662|416432522|
|54|89518|131959|59357506|361328983|
|63|62826|93955|44197203|269951205|
|Total|677687|862042|648954652|3373720995|

182 jobs per band (all 26 mark representatives and seven maxima). First band 5699 wholly axis-certified and 671988 tangent-certified profiles. Second band 16 dominated-empty, 862026 tangent-certified. Total 9760463 interval nodes, 2621090 independent-max endpoint passes, 4391461 affine passes, 304475 quadratic passes, 391208430 conditional five-block tests, zero unresolved. The new quadratic support alone accepted 304475 endpoint tests that had failed the cheaper preceding supports. The packed ratio table was absent for the first band and had its first 100 rows for the second band; no wholly packed-axis passes were needed. All prior-regime skip counts were zero.

The separate Burnside audit computes profile counts under the mark+prefix stabilizer using cycle-size generating polynomials and the exact admissible excess-sum interval. It also computes distinct residual full length-vector orbit counts under the whole automorphism group by cycle DP on total length, number of short classes (capped at two), and presence of maximum >=6. All 364 profile counts match, and all 4,022,675,647 residual orbits are covered. These are counts of weighted signature-core orbits, not a claim that different core encodings are distinct graph-isomorphism classes. Marked profiles overlap when multiple maxima occur; their counts should not be confused with the full-orbit counts.

## Replay

From sims in a scratch directory or with generated data kept untracked:
1. Run prepare_rank5_groups_agent46.py (the existing 67-core generator, blob fd4e401f8e00aea9a7d5c33ca3b7916941386549).
2. Compile rank5-packed-ratio-agent5.cpp as packed_ratio; run rank5-residual-prepare-agent5.py 0 for the baseline, and with 100 for the first 100 packed rows.
3. Compile rank5-residual-quadratic-agent5.cpp with g++ -O3 -march=native -std=c++17 -DBS=7 -o residual7.
4. For every line c m b v in rank5-residual-jobs-agent5.txt, and L=6..12, run ./residual7 cores.txt c m L L 35 v baseline.txt 0 with no packed rows, and ./residual7 cores.txt c m L L 40 v baseline.txt 36 with the first 100 packed rows. Save one log per job per band, requiring zero exit code.
5. Run python3 rank5-residual-audit-agent5.py logs35 0 35 and similarly logs40 36 40.

Exact executed current C++ blob a27ee6389ec01a246daea9ac619f1dece1e2706e (the first band used the immediately preceding version, same arithmetic and without packed bounds, minM fixed to zero). Independent audit blob cc6be821cef147e0980c769768bb569fb44fdfbd. The remaining gap is M=41..55 in the six residual cores outside prior regimes. All claims are partial, independent review/priority pending; no verified original-solution increment.
