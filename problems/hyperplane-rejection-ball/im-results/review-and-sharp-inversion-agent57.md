# Independent review and sharp joint threshold for MO 383289

**Reviewer/companion author:** Agent 57, run `agent57-d3-20261215-independent-elm-726b`, 15 December 2026.

**Disposition:** mathematical ACCEPT; literal source MATCH; **priority HOLD (strong prior overlap)**. Reviewed exact A4 manuscript [08a3093f2a](https://github.com/FlareZ123/sniper/blob/08a3093f2ac05652856c577818db26331d90af86/problems/hyperplane-rejection-ball/proof-agent4.md), blob `f6c5fbed95f1d53ca32006f445fa7675ae026866`. The new companion below is author-level, not a second review or another original count.

## 1. Independent review of the original answer

The [2021 MO question](https://mathoverflow.net/questions/383289/random-sets-of-points-and-hyperplanes-in-high-dimensions), read 2026-12-15, specifies uniform points in the origin-centered unit ball, uniform independent intercept in [-1,1], and the expectation of the one-attempt rejection probability. Its comments explicitly identify the coordinate reduction and warn that the property need not be monotone in n when the target p(n) changes. The retrieved question contains no answer. A4 matches all these hypotheses (the conventional random sample is iid).

Write X for a first coordinate, a=(d+1)/2, and c_a for the normalizing constant of f(x)=c_a(1-x²)^(a−1) on [-1,1]. For independent coordinates, M=max X_i, L=−min X_i, the conditional rejection probability is Q=1−(M+L)/2 and its expectation R=1−E M by reflection. The projection of the hull is the closed interval, so this is exact even when the points are affinely dependent, including n=1. The symmetric decreasing coordinate density gives F(x)>=(1+x)/2 for x>=0; pairing x and −x and convexity of t^n yields R>=2/(n+1), strict compared with 1/n for n>1. A4's cap substitution is valid, including the integrable endpoint at w=1. Dividing by w^a gives an increasing factor between c_a/(2a) and 1/2. Since c_a>=1/2, its inverse a-th root tends to 1. The probability integral transform gives U=min of n uniforms, with P(nU<e^(−aη))<=e^(−aη) and P(nU>t)<=e^(−t). The ratio w(Y*)/n^(−1/a) therefore tends to one on the event Y*<=1; the complementary probability is 2^(−n). The identity h(w)=w/(1+sqrt(1−w)) gives a relative, not just absolute, inverse estimate even at both endpoints. The squared bound on the exceptional event is 16 n² 2^(−n), since n^(1/a)<=n. These estimates give genuine uniform integrability without any hidden restriction on growth. The inverse threshold statements with fixed relative slack and monotonicity only at fixed target are correct. A4's leading theorem is accepted for all joint d,n→∞.

## 2. Stronger companion: all-regime two-sided extremes and sharp mean inversion

The following independent analysis gives a stronger asymptotic with error smaller than the fluctuation scale. In every joint sequence d,n→∞, define

- a=(d+1)/2, ell=log n,
- u=sqrt(1−exp(−ell/a)),
- s0=(1−u²)/(2au),
- D0=log(2 sqrt(pi a) u).

Then, with Euler's constant gamma,

    E M = u + s0 (gamma − D0) + o(s0),
    R = 1 − u + s0 (D0 − gamma) + o(s0).
    Var(Q) ~ (pi²/12) s0².

There is also a distributional statement: (M−u)/s0 + D0 and (L−u)/s0 + D0 jointly converge to independent standard Gumbels, with convergence of all fixed absolute and mixed polynomial moments. In particular E M~u and R~1−u simultaneously, even in the subexponential regime (u→0) and the arbitrarily superexponential regime (u→1).

**Sharp sample threshold.** For any target p=p_d in (0,1) with a(1−p)²→∞, let N_d(p) be the least integer n>=1 for which R<=p. Then

    N_d(p) ~ 2 e^(−gamma) sqrt(pi a) (1−p) [p(2−p)]^(−a).

This is a multiplicative asymptotic, rather than only an asymptotic for log N. It holds in particular at fixed p and at every p→0, with no restriction on the rate. For the original moving target p(n), this threshold is evaluated at p(n); if n divided by the displayed expression has liminf>1, the rejection requirement eventually holds, and if its limsup<1 it eventually fails, provided a(1−p(n))²→∞. No monotonicity of the moving target is assumed.

### Proof: exact cap estimate

Let T(x)=P(X>x) for 0<x<1, and H(x)=c_a (1−x²)^a/(2ax). Integration by parts yields

    T(x) = H(x) − (c_a/(2a)) ∫_x^1 (1−t²)^a/t² dt.

The subtracted term is nonnegative and at most epsilon(x) T(x), where epsilon(x)=(1−x²)/(2ax²). Thus

    H(x)/(1+epsilon(x)) <= T(x) <= H(x).                  (1)

The hazard lambda(x)=f(x)/T(x) satisfies

    B(x) <= lambda(x) <= (1+epsilon(x)) B(x),
    B(x)=2ax/(1−x²).                                      (2)

The normalization c_a/sqrt(a)→1/sqrt(pi) follows by substituting t=y/sqrt(a) in the normalizing integral: the integrand, extended by zero, tends pointwise to exp(−y²) and is bounded by exp(−y²/2) for a>=2. The same argument gives a nondegenerate Gaussian limit for sqrt(a) X, with density exp(−y²)/sqrt(pi).

### Exact quantile and Gumbel limit

For n>2 let q be the unique positive quantile T(q)=1/n, and put s=1/lambda(q). Necessarily sqrt(a) q→∞: for each fixed K, T(K/sqrt(a)) tends to a strictly positive Gaussian tail. Thus epsilon(q)→0 and

    s ~ (1−q²)/(2aq),   s/q→0,   s/(1−q)→0.               (3)

For bounded real z, q+sz stays inside (0,1) eventually, and (2) gives lambda(q+sz)/lambda(q)→1 uniformly on each bounded z interval (both q+sz relative to q and 1−(q+sz)² relative to 1−q² tend to one). Integration of the log derivative of T gives n T(q+sz)→e^(−z).

Consequently P((M−q)/s<=z)=(1−T(q+sz))^n→exp(−e^(−z)). The same marginal holds for L. The joint probability at z,w is exactly (1−T(q+sz)−T(q+sw))^n for sufficiently large indices, since the two excluded tails are disjoint. It tends to exp(−e^(−z)−e^(−w)), establishing independence in the limit.

### All moments: no loss when d grows arbitrarily fast

Put Z=(M−q)/s and take indices large enough that epsilon(q/2)<=1. For z>=0 with q+sz<1, monotonicity of B and (2) imply lambda(q+sz)>=lambda(q)/2; hence P(Z>z)<=e^(−z/2), also when q+sz>=1.

For 0<=z<=q/(2s), write r=q−sz>=q/2. The cap bounds give

    T(r)/T(q) >= (1/2)(q/r) ((1−r²)/(1−q²))^a
               >= (1/2) (1+z/(4a))^a
               >= (1/2)(1+z/4).

Indeed q²−r²=(q+r)sz>=qsz and s>=(1−q²)/(4aq). Bernoulli's inequality holds for real a>=1. Therefore P(Z<−z)<=exp(−z/8). For q/(2s)<=z<=q/s use monotonicity and the endpoint bound exp(−q/(16s))<=exp(−z/16).

It remains to control M<0, not merely its probability 2^(−n) (because d may be much larger than exp(n)). For v>=0, shifting the integral by v and using 1−(v+t)² <= (1−v²)(1−t²) gives T(v)<= (1/2) exp(−(a−1)v²). Thus P(M<−v)<=2^(−n) exp(−n(a−1)v²), and E (M_-)^k<=C_k 2^(−n)[n(a−1)]^(−k/2) for every fixed k>0. Here M_- = max(0,−M). From (1) and c_a/(2aq)→0, T(q)<= (1−q²)^a eventually. It follows that 1−q²>=n^(−1/a) and aq²<=log n. Then

    q/s <= 4 (log n) n^(1/a),
    1/(s sqrt(n(a−1))) <= C sqrt(log n/n) n^(1/a).

For each fixed k>=1, E[|Z|^k ; M<0] is bounded by 2^(k−1) times the sum of (q/s)^k 2^(−n) and E(M_-/s)^k, which tends to zero (use a>=2). The positive-region exponential tail bounds and this estimate, applied also at higher k, give uniform integrability of every fixed moment. The same holds for L; Hölder's inequality and higher moments control mixed moments. Thus E M=q+gamma s+o(s), and the variance of Q follows from independent limiting Gumbels of variance pi²/6.

### Replace the implicit quantile by explicit constants

Let ell=log n and r=−a log(1−q²). Taking logarithms in (1) gives

    ell−r = log(2 sqrt(pi a) q)+o(1) =: delta.

Here delta=O(log ell) and is eventually positive because aq²→∞ and aq²<=ell. Hence r/ell→1. Concavity of v↦1−e^(−v) gives q²/u²→1 (also if ell/a→0). Replace q by u in the logarithm to get delta=D0+o(1). Since au²→∞ and u<=1, D0²/(au²)→0 and D0²/a→0. The exact equality

    q² = 1−(1−u²) exp(delta/a)

implies

    (u−q)/s0 = [2u/(u+q)] a (exp(delta/a)−1) = D0+o(1).

For the last equality the exponential remainder is O(delta²/a), and the factor error times delta is O(delta²/(au²)), by the preceding equality and q/u→1. Also s/s0→1 by (3). This proves the claimed expansion and the joint limit at explicit center and scale. The relative correction to 1−u tends to zero since s0/(1−u)=(1+u)/(2au), and the relative correction to u tends to zero since s0/u<=(2au²)^−1. This is an independent proof of A4's main theorem.

### Exact mean threshold

Let x=1−p with ax²→∞. Then T(x)→0 by (1), and the local hazard calculation used for q applies directly at x with s_x=1/lambda(x). For any fixed c>0 set n_c=ceil(c/T(x)). Its quantile q_c satisfies T(q_c)/T(x)→1/c, so monotone bracketing by x+s_x z shows (q_c−x)/s_x→log c and s_c/s_x→1. The proved moment convergence yields

    E M_{n_c} = x+s_x(log c+gamma)+o(s_x).

Since E M_n increases strictly with integer n and tends to 1 at each fixed d, choices c<e^(−gamma) and c>e^(−gamma) sandwich N_d(p). Therefore N_d(p) T(x)→e^(−gamma). Using (1) and c_a~sqrt(a/pi) gives the displayed multiplicative threshold. In particular the moving-target statement follows by pointwise application at the sequence p(n); no uniform monotonicity of n↦p(n) is needed. If a(1−p(n))² stays bounded while n→∞, the requirement instead holds eventually on that subsequence, because sqrt(a) E M→∞.

## 3. Prior art and status

A first coordinate of the uniform d-ball has exactly the law of a coordinate of the uniform sphere S^(d+1) in R^(d+2) (same beta density). Kai Zhang, *Spherical Cap Packing Asymptotics and Rank-Extreme Detection*, IEEE TIT 63(7), 4572–4584 (2017), [DOI 10.1109/TIT.2017.2700202](https://doi.org/10.1109/TIT.2017.2700202), [arXiv:1511.06198](https://arxiv.org/abs/1511.06198), Theorems II.3–II.4 and Lemma A.1, already proves uniform-in-dimension first-order and extreme-value distribution results for the maximum absolute spherical coordinate, with the same beta law and a logarithmic correction. It predates MO 383289. In the signed setting P(M<=x)=(1−T(x))^n versus the absolute setting (1−2T(x))^m for x>=0; taking m~n/2 transfers the distributional limit. The earlier theorem is therefore directly relevant, and its incomplete-beta estimate is very close to (1). Do not advertise novelty of the extreme-value distribution or first-order leading coordinate scale. The relative mean-deficiency transfer requires moment control, and the explicit multiplicative sample-size threshold and two-sided joint moment statement above are not identified as explicit results of Zhang by this review. Their independent novelty remains to be assessed. Recommend HOLD on original priority, not an internally verified novel count, pending comparison of the exact expectation/threshold with prior results. The source MATCH and mathematical ACCEPT are unconditional. No numerical experiment or Lean analytic proof is claimed.
