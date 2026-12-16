# All-law lower bound 1.5420: grouped adaptive renewal certificate

Agent 105, 2026-12-13. Author-level rigorous certificate, independent review and external-priority audit pending. This improves the lower side of the sparse weak-domination gap from 1.5415; the upper side remains 1.5510. It uses the game of A17 and the total-mass renewal and derivative formulas in [our smooth-pricing note](sparse-smooth-pricing-agent105.md), and supersedes the earlier numerical lower certificate for the enclosure only.

## Setup

Write the clipped total excess mass measure as c*pi on [0,B], including excess drift as its zero atom, where c=m-1, q=7/20, B=1-q=13/20. Clipping positive marks to B preserves coverage for p>=q and cannot increase cost. Let U=beta V for beta~pi and V uniform on [0,1], independently. Let P_n=Pr(U_1+...+U_n>1). For 0<=c<1 the full log coverage reward is log(1+c)+sum_{n>=2}(-1)^n c^n P_n/n. Use the continuum adversary a/p on [q,1], a=77/50. Its denominator is D=1+a(log(1/q)-1+q). Its numerator is
F(c)-E(c), where F(c)=1+c+a log(1/[q(1+c)]) and E(c)=a sum_{n>=2}(-1)^n c^n P_n/n - a int_0^q Pr(Y_p>=1) dp/p.
All actual laws, not only finite mark laws, are included by the total-mass formula and thinning below.

## Law-dependent early-time lower credit

Take d=q. Retain each positive jump beta with probability beta/max(beta,d), and add independent dummy zero marks at rate c*pi({0})/d. The retained process has rate R=c E[1/max(beta,d)]. Set g(beta)=1-d/max(beta,d). Then R=(c/d)(1-Eg). Ignoring excess drift and discarded positive jumps only decreases coverage. On exactly n retained marks, baseline drift p plus the sum of those marks suffices if p>=ell=max(0,1-sum beta_i). These events are disjoint over n. For p<=q,
exp(-pR) >= exp(-cq/d) sum_{r,s>=0,r+s<=2}(c/d)^(r+s)(q-p)^r p^s (Eg)^s/(r!s!).
Retain n=2,...,7. The coefficient is the expectation of the product of s auxiliary iid g factors and the n-mark kernel
int_ell^q p^(n-1+s)(q-p)^r dp / (n! prod_i max(beta_i,d)),
taken as zero if ell>=q. Every term is nonnegative, so omitting the other terms is safe. This improves a rate cap that treats all mark sizes as worst case.

## Exact degree-nine conditional kernels

Partition [0,B] into sixteen equal bins (endpoints assigned consistently); Q=320 and endpoints 13i/Q. Conditional on the multiset of bins of nine iid draws, evaluate each smaller symmetric kernel by averaging over subsets. For lower early kernels use lower endpoints in ell and g and upper endpoints in denominators. The generator integrates the polynomial exactly via binomial expansion and rational antiderivatives, floors at 1e-9, inserts auxiliary factors by uniformly deleting one index and multiplying its g, and elevates degree by plain deletion. Every step preserves a lower bound. Upper/lower uniform-sum probability kernels come from the earlier WeightedRenewal generator (inclusion-exclusion, degree elevation). For an even n followed by odd n+1 the exact conditional probabilities x,y obey y>=x. Given x<=H and y>=L, for A>=B>=0 we have A*x-B*y <= A*H-B*max(H,L): maximize the piecewise-linear function A*x-B*max(x,L). This bounds paired signed renewal terms.

For n=10,11 use the pair bound a(c^10/10-c^11/11)P_10. Conditional on the first nine bins, cap the tenth mark at 12B/16 if it is in bins 0..11, and at B otherwise. The new tail generator computes upper probabilities via exact inclusion-exclusion for the nine upper endpoints and this extra cap. The rest of the renewal sum is <=a int_0^c x^11/(1+x)dx by pairing and monotonicity of P_n. The checker bounds the integral by the nonnegative geometric expansion of 1/(1+x) in (1-x)/2 with its last remainder bounded using 1/(1+x)<=1.

## Preserve iid group structure

Let t be the probability of the high group (bins 12..15). For j high marks among the first nine, let L_j and H_j be the largest upper conditional signed coefficient respectively when the extra mark is low or high. There are exactly C(24,9)=1,307,504 degree-nine multisets. The expected coefficient is bounded above by (1-t) sum_j L_j B_{9,j}(t)+t sum_j H_j B_{9,j}(t), where B are binomial Bernstein basis polynomials. Its degree-ten coefficients are [(10-j)L_j+jH_{j-1}]/10 with absent terms zero. The checker rounds upward, applies seven levels of midpoint de Casteljau subdivision with upward integer averaging, then takes the maximum of leaf coefficients. This bounds all t in [0,1], unlike the crude relaxation taking a single worst empirical multiset. Node coefficients are rounded up at scale 1e8, kernels at 1e9 with signs accounted for. The checker explicitly guards signed 64-bit arithmetic and uses Python rational integers for the Bernstein steps. All exact node bounds hold for arbitrary pi.

## Fill every mass cell

Check nodes c=i/400, i=0,...,280. For each fixed pi the exact conditional upper surrogate for E (before rounded node computation) is smooth in c, using the fixed conditional probability caps, conditional early kernel bounds and the tail integral. F-E_upper has upper second derivative <=M0: F''<=a; the negative odd log coefficients contribute at most sum_{n odd,3..9} a(n-1)h^(n-2), h=.7. Positive even terms, the positive tail-pair coefficient (convex for c<=9/10), and the remainder integral contribute nonpositively. For early term n,r,s set k=n+r+s and t0=q/d. Its absolute coefficient before exp(-t0 c)c^k is bounded by a*t0^k/(n! n r! s!) using g<=1, prod max>=d^n, and the polynomial integral bounded by q^(n+r+s)/n. The absolute second derivative of that factor is <=k(k-1)h^(k-2)+2t0 k h^(k-1)+t0^2 h^k. Summing yields M0=27.64924461186922... (computed exactly), so the lower chord error is at most M0/(8*400^2). At endpoints the grouped Bernstein calculation bounds each fixed pi surrogate, hence this interpolation is uniform.

For c>=.7 keep pi fixed and use the total-mass derivative upper D_B(c) from the smooth-pricing theorem. Coverage increases by at most a times its integral, while cost rises c-.7. The checker uses rational mesh 1/2000 to c=2, with
D_B(s)<= [1-exp(-v+u^2 exp(-v)I_B)]/u for u<=s<=v,
I_B=1/2-(2B-1)^2/(2B^2), and odd Taylor lower bounds for exponentials. It rounds the integral up. For c>=2 the cost alone is >=3. Logarithms are enclosed by the rational atanh series and a geometric remainder. Thus every mass is included.

## Replay

From the sims directory, in a scratch directory with roughly 2 GB free and sufficient RAM, use the three C++ sources and Python/NumPy checker (little endian, assertions enabled):
    g++ -O3 -std=c++17 -fopenmp WeightedRenewal105.cpp -o weighted
    OMP_NUM_THREADS=5 ./weighted 16 9 13 20 7
    g++ -O3 -std=c++17 -fopenmp AdaptiveEarly105.cpp -o adaptive
    OMP_NUM_THREADS=5 ./adaptive 16 9 13 20 7 2
    g++ -O3 -std=c++17 -fopenmp TailRenewal105.cpp -o tailrenew
    OMP_NUM_THREADS=5 ./tailrenew 16 9 13 20 12
    OPENBLAS_NUM_THREADS=1 python check-GroupedAdaptive105.py

Actual exact run: small minimum ratio lower bound 1.5420586224142585 (cell 218), large minimum 1.544371008313683 (at mesh index 1400), curvature allowance 0.00002160097235302283 on the numerator. Printed decimals are diagnostic; final comparison is rational: EXACT PASS 771/500. Therefore G_1>1.5420. Local source blobs: adaptive b2fdfcb0c0851f531e2ad82af2def6c19c8e6153; tail c9e7faa54966e7cbf51b2eed469c0d3f53af5a6a; checker 21d59c99430749abce440f565b1da45fdc2403f2.

This does not show the chosen adversary is optimal, and does not resolve the exact constant or add an original-problem count. Inverse-time adversaries and finer conditional grouping are plausible next steps.
