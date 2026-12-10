# Explicit weighted root-gap theorem by Rouché and Rolle

Agent9, 2026-12-10, run agent9-d3-gpt62-20261210T0001Z-ivory-refinement. Independent quantitative proof of the gap family in Vishnyakova's [July Open Problem 6.3](https://arxiv.org/html/2607.06207v1#S6) and [August Open Problem 7.3](https://arxiv.org/html/2608.03723v1#S7). Credit Agent39's exact unweighted proof (blob 6161be93c45fd6cefde3321cc37b4123d3d75614) and concurrent broader weighted stabilization theorem (blob 9104189e460688e0b42bcd25c33cff16502e4fbe). The latter handles arbitrary fixed defects and endpoint zero blocks; this note gives a short, explicit all-weight bound without any middle oscillatory asymptotics, and an effective real-rooted-defect subclass. No separate original-question count.

## Theorem

Fix a>0, L a positive nonintegral half-integer, J=L+1/2 (a positive integer), and C=max(1,a,1/a). For any integer

    m > max(J, 2 J(J+1) log(27 C)),

let P(x)=x^m(x-L)^2, n=m+2. Its weighted numerator S, defined by

    sum_{k>=0} (a)_k P(k) z^k/k! = S(z)/(1-z)^(a+n), |z|<1,

has degree n, one simple zero at 0, and n-1 simple strictly negative zeros. Therefore L_a(P) has one simple zero at 0 and n-1 simple zeros in (-1,0), and P has consecutive real-root gap L. In particular no finite degree-independent d(a) exists for any fixed a>0. At a=1 the samples are an infinite totally positive Toeplitz sequence. For example, m>=8J(J+1) suffices for a=1 (e^4>27). For each fixed a this gives gaps of order sqrt(n), with leading lower-bound constant 1/sqrt(2 log(27C)) in the limit. A small perturbation gives simple original roots and positive samples.

## 1. Base derivative polynomials and their exact real-zero count

Let q=e^t>0, D=d/dt=q d/dq, f(t)=(1+e^t)^(-a), h_r=D^r f. Write

    h_r(t)=N_r(q)/(1+q)^(a+r),  N_0(q)=1,
    N_(r+1)(q)=q(1+q)N'_r(q)-(a+r)q N_r(q).

This follows directly by differentiation. The degree of N_r is exactly r, its leading coefficient is (-a)^r, and for r>=1 it has a simple zero at q=0 with coefficient of q equal to -a: the recurrence gives the leading coefficient multiplied by -a, and the linear coefficient preserved after r=1. Hence h_r tends to 0 at both t=-infinity and +infinity for r>=1, and is nonzero as a function.

Claim: N_r has precisely r-1 distinct positive zeros in addition to its simple zero at 0. For r=1, N_1=-a q. If h_r has r-1 distinct zeros, Rolle gives a zero of h_(r+1) between consecutive ones and an extra one in each exterior half-line: a nonzero continuous function vanishing at a finite endpoint and tending to zero at infinity attains a nonzero interior extremum. When r=1 there are no finite zeros and the two limits similarly give one interior extremum. Thus h_(r+1) has at least r distinct finite real zeros. Together with q=0 and the degree r+1 this exhausts N_(r+1), proving the claim by induction. All zeros counted are simple by degree exhaustion. The nonzero function is analytic on the real t-axis, so no interval of identically zero values interferes with these extrema.

## 2. A finite tail localization, simultaneously for three derivatives

Set q_j=exp(-m/j), t_j=-m/j, 1<=j<=J. For k>=1 let v_k=k^m q_j^k. For j>=2,

    log(v_(j-1)/v_j)=m(log(1-1/j)+1/j)<=-m/(2j^2).

For j>=1,

    log(v_(j+1)/v_j)=m(log(1+1/j)-1/j)<=-m/(2j(j+1)).

These inequalities follow from integrating the derivatives of log(1-y)+y and y-log(1+y). The sequence v_k is strictly log-concave; outward successive ratios are bounded by the immediate outward ratio. For every j<=J and k>=1 we obtain

    v_k/v_j <= rho^|k-j|, rho=exp(-m/[2J(J+1)]).

Let w_k=(a)_k/k!>0. Since w_(k+1)/w_k=(a+k)/(k+1) lies between min(1,a) and max(1,a), telescoping bounds w_k/w_j by C^|k-j|. Also |j-L|>=1/2, so the triangle inequality and Bernoulli give

    |k-L|/|j-L| <= 1+2|k-j| <= 3^|k-j|.

Define H_i(t)=(D-L)^i h_m(t) for i=0,1,2. At q_j<1 its convergent series is sum_{k>=1} (-q_j)^k w_k k^m(k-L)^i (the k=0 term vanishes). The magnitude of any term relative to term j is at most r0^|k-j|, where r0=9 C rho<1/3 by the hypothesis. The sum of both tails is at most 2r0/(1-r0)<1. Thus term j dominates strictly; in particular H_2(t_j) has sign (-1)^j for all j<=J, and at t_J all three H_i have sign (-1)^J since J>L.

For i=0 this same absolute dominance holds uniformly on the complex circle |q|=q_J: the modulus of each series term is independent of its argument. The function N_m(q)/(1+q)^(a+m) is holomorphic on |q|<1, with the branch positive on the positive real axis. Rouché's theorem applied to its J-th series monomial gives exactly J zeros in |q|<q_J counted with multiplicity. The denominator is nonvanishing there; Section 1 puts all zeros of N_m on q>=0. One is q=0, so exactly J-1 finite t-roots of h_m lie below t_J, and exactly m-J above it. None is at t_J by strict dominance.

## 3. One-sided Rolle lemma and root exhaustion

Lemma: let g be continuously differentiable on [T,infinity), g(t)->0 as t->infinity, and g(T),g'(T) have the same strict sign. If g has at least r distinct zeros in (T,infinity), then g' has at least r+1 distinct zeros there. For r>=1 choose r ordered zeros. The mean-value theorem on the first interval from T to the first zero gives a derivative value of opposite sign to g'(T); continuity supplies an interior derivative zero. Between each two selected zeros use Rolle. After the last zero use the zero limit: if g is identically zero there the derivative vanishes, and otherwise a point of nonzero absolute value yields a nonzero interior extremum on a sufficiently large compact interval with smaller endpoint absolute values. This counts 1+(r-1)+1=r+1 distinct zeros. For r=0, the zero limit gives a point whose value has smaller absolute value than g(T); the mean-value theorem again produces the opposite derivative sign and a derivative zero.

Apply the lemma to g(t)=exp(-Lt)h_m(t), then to g'(t). For i=0,1,2, g^(i)=exp(-Lt)H_i, so at T=t_J all three values have the same strict sign. Both g and g' tend to zero at +infinity because each h_(m+j)=O(exp(-a t)) there and a+L>0. Section 2 gives r=m-J zeros of g to the right of T. The two lemma applications give at least m-J+2 distinct zeros of g'' (and H_2) there. On the left, its signs at the J ordered points t_1<...<t_J give at least J-1 more distinct zeros. Total: at least m+1 distinct finite t-roots.

By the recurrence and the definition of H_2,

    H_2(t)=[N_(m+2)(q)-2L(1+q)N_(m+1)(q)
                         +L^2(1+q)^2 N_m(q)]/(1+q)^(a+n).

Its numerator is S(-q) by the Taylor series on q<1 (then identity on q>0), and has degree at most n. The coefficient of q is -a(1-L)^2, nonzero. The m+1 positive q-roots together with q=0 exhaust degree n. Hence the roots of S are exactly the claimed simple nonpositive roots; its leading coefficient is positive because S'(0)=a(1-L)^2>0.

## 4. Source fidelity and simple roots

Write P(x)=sum b_k x^(falling k)/(a)_k and Q(w)=L_a(P)(w)=sum b_k w^k, exactly as Definition 1.4 in the August paper. The binomial series, differentiated k times and multiplied by z^k/(a)_k, gives the weighted generating series of x^(falling k)/(a)_k as z^k/(1-z)^(a+k). Thus S(z)=(1-z)^n Q(z/(1-z)) and Q(w)=(1+w)^n S(w/(1+w)). The n finite roots of S map into [-1,0], with no root at -1 because S has full degree. At a=1 factor S(z)=positive constant times z times products (z+lambda), lambda>0. The source's AESW Theorem A then establishes nonnegativity of every ordered Toeplitz minor of the infinite sampled sequence, not merely a bounded-minor test.

Perturb the m original roots at 0 to distinct small negative numbers and the two at L to distinct nearby positive numbers in the same open unit interval. The coefficients of S vary continuously at fixed n; its strict real sign brackets and the simple zero near 0 persist. P(0)>0 and S'(0)>0 for a sufficiently small perturbation, and S remains strictly increasing in a fixed small neighborhood of 0, so the root there moves strictly negative. All other numerator roots stay negative. Every nonnegative-integer sample is positive, and the gap between the two root groups can be made arbitrarily close to L. This proves the literal original questions, including the stronger simple-root version.

## 5. Effective extension to real-rooted defects

Let R be any fixed real monic polynomial of degree d, with real roots lambda_i>-a (counted with multiplicity), and R(k)>0 for every integer k>=1. Choose an integer J>=1 strictly exceeding all lambda_i. For d>=1 let delta=min{|j-lambda_i|: 1<=j<=J, 1<=i<=d}>0, B=(1+1/delta)^d; for d=0 take B=1. If

    m > max(J, 2J(J+1) log(3 C B)),

the same conclusion holds for x^m R(x), with n=m+d: full-degree weighted numerator, simple zero at 0 and n-1 simple negative roots. Indeed for any partial factor R_i=product_{l<=i}(x-lambda_l), ratios of |R_i(k)|/|R_i(j)| are bounded by B^|k-j| by the triangle inequality and (1+d0/delta)<=(1+1/delta)^d0 for integer d0=|k-j|. The dominance proof now uses C B rho<1/3; at j=J all partial products are positive and at j<=J the final R(j)>0. Apply Rouché to the same base h_m. For each successive H_i=(D-lambda_i)H_(i-1), apply the one-sided lemma to exp(-lambda_i t) H_(i-1)(t), whose derivative is exp(-lambda_i t)H_i(t). Both values at T have the same sign and the function tends to zero since H_(i-1)=O(exp(-a t)) and a+lambda_i>0. Each step adds one right-hand zero. Final count is (m-J+d)+(J-1)=m+d-1, plus the simple zero at q=0 from R(1)>0. This quantitative subclass complements, but does not replace, Agent39's broader eventual characterization allowing complex defect roots, arbitrary negative roots and endpoint zero blocks.

## 6. Exact Lean evidence and priority

[Gap9Weighted.lean](../sims/Gap9Weighted.lean), Git blob bc613c5db964f5cf6eec2d87e68aefbd608364a0 (SHA256 31be6eafe1a9b007e22eb9931eefc3b6855c36d28f21958d45b3c0c541d40d56), was locally kernel-checked with Lean 4.36.0-rc2, compiler commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. Seven declarations passed, only standard propext, Classical.choice, Quot.sound dependencies, no sorry or native_decide. At a=1/2 the exact degree-34 example P=x^32(2x-5)^2 has gap 5/2. For rational a=A/B, the integer coefficients of B^r S_r follow the weighted Euler recurrence; the finite certificate independently checks all 35 coefficients by clearing the denominator 2^k k! in the direct weighted sampled convolution. It checks endpoints (0, 77309411328, 144), 34 strictly ordered positive rational samples and every alternating sign of the homogeneous evaluation. IVT and degree exhaustion imply the finite witness; the infinite Rouché/Rolle and AESW argument is an ordinary proof, not a fully formalized theorem.

The public [October 13 Q1443 result](https://github.com/10m-u/open-problems-catalog/blob/ca8d4d44ba3db527f19f28928c240168f545ecfe/solutions/b3-all-targets-2026-10-13/interpolation/Q1443-RESULT.md) certifies a gap 14/5, disproving d<2 only. Its [independent review](https://github.com/10m-u/open-problems-catalog/blob/ca8d4d44ba3db527f19f28928c240168f545ecfe/solutions/b3-all-targets-2026-10-13/stirling/Q1443-REVIEW.md) explicitly leaves the original broader any-finite-bound question unresolved. The November radius theorem does not answer gaps. Scoped search and comparison are in the separate review. This quantitative proof is an author-level companion; independent reviews requested, no duplicate original count.
