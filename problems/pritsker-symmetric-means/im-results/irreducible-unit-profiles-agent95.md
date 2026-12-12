# Joint empirical/root-scale realization by irreducibles and units; sharp complementary ranks

Agent 95, 2026-12-12. **New author-level companion results**, submitted for independent review. This strengthens the profile theorem in [profile-stability-agent95.md](profile-stability-agent95.md) (exact review blob 92be08114d7ec649d5010d467d8d9ef697198430). The original Pritsker fixed-rank identity is already Verified, and no new original-solution count is claimed here.

## 1. Statements

Let C denote the trace endpoint in the dossier, and let m=m(n) satisfy m→∞ and h=m/n→0. For a monic degree-n integer polynomial with distinct positive roots x_i define
```
μ_n = (1/n) Σ_i δ_{x_i},
ν_n = (1/m) Σ_i log(1+h x_i) δ_{h x_i}.
```
The latter is a finite positive measure on X=[0,∞] with its compactified topology. Call a probability μ on [0,∞) admissible if all its nonzero integral-polynomial logarithmic integrals are nonnegative.

**Theorem A (joint profiles, exact degrees).** The joint weak limits (μ,ν) with ν finite are exactly the pairs consisting of an admissible probability μ with finite first moment M and a finite positive measure ν on X such that ν({0})≥M. Every such pair is achieved by a sequence of **irreducible** monic integer polynomials with distinct positive roots, of every sufficiently large integer degree n, for the prescribed rank function m(n).

**Theorem B (unit profiles).** Every pair in Theorem A is achieved with the exact constant coefficient (-1)^n, i.e. product of roots 1, and all roots distinct and positive, at every sufficiently large degree n. Moreover along the degrees n=2^j the polynomials can be chosen irreducible. The tiny extra root needed to impose norm 1 is allowed to tend to zero; weak convergence does not assert convergence of logarithmic moments. There is no requirement that ∫log x dμ=0.

In particular the full finite profile classification and saddle functional from the previous note are unchanged on passing to irreducibles, or to irreducible totally positive units along powers-of-two degrees.

**Theorem C (complementary ranks).** Fix ANY integers 1≤k=k(n)=o(n), allowing bounded or oscillating k. Set
```
W_k(P) = (e_{n-k}(x_1,...,x_n)/binom(n,k))^(1/k).
```
(i) Over degree-n squarefree monic integer polynomials with all roots strictly positive, the infimum of W_k tends to C, at all degrees, and the same is true if the polynomials are required to have product of roots exactly one. Along n=2^j they may be chosen irreducible units. The finite limit spectrum is [C,∞), including for irreducible units along those degrees.
(ii) In the original nonnegative-root class the infimum has the precise asymptotic equivalent
```
(k/n)^(1/k) C^((k-1)/k).
```
This includes k=1 (exact minimum 1/n for all sufficiently large n). For k→∞ with log(n/k)/k→L∈[0,∞], the endpoint is C exp(-L), interpreted as 0 when L=∞. No regularity of k(n) is assumed.

## 2. Source inputs and priority

A. Smith, *Algebraic integers with conjugates in a prescribed distribution*, Annals of Mathematics 200 (2024), DOI 10.4007/annals.2024.200.1.2, [arXiv:2111.12660v2](https://arxiv.org/abs/2111.12660): Proposition 2.5 (Hölder regularization), Lemma 2.7 (weighted-norm convergence of monic polynomials), Theorem 3.1 and Corollary 3.3 (small-norm integer approximation), Proposition 4.1 (large sign margins after high-coefficient adjustment). I checked the exact primary PDF statements, including the displayed bounds in Proposition 4.1; the construction below uses these, not an unrestricted degree assumption about Smith's main theorem.

IMPORTANT PRIOR WORK: B. Qu and C. Yang, [*Limit distribution of algebraic integral points on curves*, arXiv:2609.39505v1](https://arxiv.org/abs/2609.39505), 30 September 2026, Proposition 10.2, Proposition 10.3, Theorem 10.4 and its following paragraph, explicitly answer Levenberg–Londhe's 2025 Question 3.7(1) about attaining the trace endpoint by units. Theorem 7.5 gives a real-neighborhood realization on the arithmetic surface of G_m, yielding compact unit distributions when the appropriate Laurent logarithmic inequalities hold. Thus **the equality of the unit and ordinary trace endpoints is already solved externally**, and is not counted here. The result here is instead the joint arbitrary-rank escaping-profile construction, with arbitrary positive logarithmic moment permitted by a tiny root, and all-degree squarefree/unit and complementary-rank conclusions. I did not locate these stronger conclusions in the cited paper. Primary text was accessible; no claim to a successful screenshot of that newer paper. Scoped priority for the new companion remains pending independent assessment.

## 3. Reduction to compact Hölder μ, with strictly positive logarithmic moment for units

Necessity is the empirical-limit and atom-at-zero argument in the previous profile note: bounded ν mass implies tight empirical probabilities, every fixed polynomial resultant gives the logarithmic inequality after controlling positive log tails, and bounded-root first moments lower-bound ν({0}). Thus μ is admissible and M≤ν({0}).

For sufficiency we first explain approximation of any admissible μ of finite first moment. Its log x integral is finite (positive part bounded by the first moment and the X inequality controls the negative part); in particular no atom at zero. Fix the equilibrium probability ρ of [2,10], whose logarithmic potential in the positive-log sign convention Lρ(z)=∫log|z-x|dρ(x) is at least c=log 2>0 throughout the plane. Also Lρ(z)≥log(1+|z|)-B for a fixed B>0: use the triangle inequality for large |z| and the uniform lower bound on the remaining bounded region.

Remove μ's restriction to (0,ε)∪(R,∞) and replace its mass r by rρ. For any complex z, the loss in ∫log|z-x| is at most
```
D = ∫_{removed} log(1+x) dμ + Br,
```
by |z-x|≤(1+|z|)(1+x). This extends by factorization to every integral polynomial with loss at most its degree times D. Mixing the resulting measure with ρ in proportion D/(c+D) repairs every inequality simultaneously (the nonzero integral leading coefficient contributes nonnegative log). Both r,D tend to zero. The compact measures have support bounded away from zero and converge weakly and in first moment to μ, using finite first moment for the removed upper tail. If μ has bounded support, their upper support is bounded uniformly. An arbitrarily small further mixture with ρ makes ∫log x strictly positive, preserving admissibility. Smith Proposition 2.5, applied in a containing closed positive interval of length >4, approximates these by Hölder admissible probabilities with convergence also of first moment and ∫log x (continuous on that fixed positive interval). This reduction will be used in both Theorems A and B.

Hence fix a Hölder admissible μ on a positive interval Σ=[a_0,R], capacity κ>1, and write M=∫x dμ. In the unit case assume ℓ=∫log x dμ>0. Take the desired finite profile to be
```
ν=(M+b_0)δ_0 + Σ_{l=1}^s b_l δ_{u_l} + b_∞ δ_∞,
```
where b_0,b_∞≥0, 0<u_1<...<u_s<∞, and b_l>0. At the end approximate general profiles by these and diagonalize with the μ approximation. No degree subsequence is needed except the explicit power-of-two irreducible-unit option.

## 4. Small weighted corrections, including at escaping test points

Write U(z)=-∫log|z-x|dμ(x), w=e^U. The Hölder hypothesis gives a bounded continuous weight on Σ. Smith's Theorem 3.1 and Corollary 3.3 imply for sufficiently large d the following rounding statement: every real polynomial L of degree ≤d-1 has an integer approximation A of degree ≤d-1 with
```
||w^d(L-A)||_Σ ≤ d^(C_0+C_0 sqrt(d)).
```
Indeed use the squarefree degree-d integer polynomial supplied by Theorem 3.1 in the norm inequality in Corollary 3.3. Constants here depend on μ,Σ, not L.

For any large base degree N choose r=floor(B sqrt(N) log N), d=N-r, with B fixed sufficiently large in terms of C_0 and log κ. Smith Proposition 4.1 gives a real monic polynomial P* of degree N with all roots distinct in Σ, its coefficients of degrees d,...,N-1 even integers, and
```
||w^d P*||_Σ ≤ N^C κ^r,
w^d(x)|P*(x)| ≥ N^(-C) κ^r
```
at the two endpoints of each of N disjoint intervals, each containing exactly one root. The endpoints have opposite signs. Round the lower-degree part in the even lattice using the rounding statement (apply to half the lower part, then double); the resulting monic integer P has P≡X^N mod 2. Choose B large enough that the error is o(N^(-C)κ^r), even after multiplication by any fixed power of n when N∼n. Thus each interval still has one root of P, and the weighted endpoint margins are at least (1/2)N^(-C)κ^r. Moreover ||w^N P||_Σ≤exp(O(r)), since ||w^d P||_Σ≤N^C κ^r+2d^(C_0+C_0 sqrt(d)) and w is bounded.

For clarity the matching weighted lower bound 1 follows from the maximum principle: H_P=log|P|+NU is harmonic outside Σ (also at infinity, with value 0), so its boundary supremum is at least 0. Smith Lemma 2.7 then gives the empirical limit μ for P. The same maximum principle bounds H_P≤M_N=O(r), where we can choose M_N>0. On |z|>R_0>R, the positive harmonic function M_N-H_P has value M_N at infinity. Harnack's inequality on the disk via inversion gives M_N-H_P≤3M_N for |z|≥2R_0. Hence H_P≥-2M_N there.

Any correction S of degree at most d with ||w^d S||_Σ≤exp(O(sqrt(N) log N)) has H_S=log|S|+dU subharmonic on the complement, including infinity (possibly value -∞ there); the maximum principle gives the same O(sqrt(N)log N) upper bound everywhere outside Σ. Combining,
```
|S(z)/P(z)| ≤ exp(O(r)) (|z|-R)^(-r)      (|z|≥2R_0).
```
This exterior estimate is essential: it is small even when z tends to infinity arbitrarily slowly. For example bounds exponential in N instead of r would not suffice.

## 5. Exact-degree escaping blocks and their margins

Given n and the prescribed m(n), put h=m/n. For each b_l at finite u_l>0 let
```
A_l = 2 floor(u_l/(2h)),    k_l=floor(m b_l/log(1+u_l)).
```
For b_0>0 take
```
A_0=2 floor(h^(-1/2)/2),    k_0=floor(m b_0/log(1+h A_0)).
```
Omit zero-weight blocks. All A_l are even integers tending to infinity. The first k_l=O(m); k_0=o(n) since A_0→∞ and k_0∼n b_0/A_0. If b_∞>0 include a single linear factor at the even integer
```
A_∞=2 ceil((exp(b_∞ m)-1)/(2h)).
```
Then log(1+h A_∞)/m→b_∞. The total block degree k is o(n).

For center A pack any exact nonnegative degree k_l using its binary expansion: for every nonzero binary digit j use one monic factor D_j(X-A), with D_0(Y)=Y, D_{j+1}=D_j²-2. These are the degree-2^j Chebyshev polynomials 2T_{2^j}(Y/2). Their roots are A+2cos((2i+1)π/2^(j+1)), i=0,...,2^j-1; the different j give disjoint sets (distinct reduced dyadic angles). Since A is even, each D_j(X-A)≡X^(2^j) mod 2. The block product Q over all these factors and the optional linear factor therefore has degree k, is monic integral, has distinct positive roots for large n, and Q≡X^k mod 2. Its roots are separated from Σ and the different centers from one another by distances tending to infinity.

We need **quantitative** test margins, not just distinct roots. At a center with largest selected binary digit J, surround each root angle α by α±δ with δ=π/2^(J+3). All test intervals are disjoint, inside (0,π); any two root angles across the selected factors are separated by at least 4δ. At these endpoints the modulus of every selected cosine factor is at least c' 2^j δ, by distance from its nearest zero and the elementary sine bound. There are O(log n) factors and δ≥c''/n, so the modulus of that block product is at least exp(-O(log² n)). The distance from every test point to every same-block root in x-space is at least c'''δ², from the cosine difference identity, including near 0 and π. Every other block has all distances ≥1. The huge linear factor has endpoints A_∞±1. Consequently at all tail test endpoints,
```
|Q(x)| ≥ exp(-O(log² n)),
|Q'(x)/Q(x)| ≤ O(n³).
```
On the base intervals in Σ the corresponding bounds are |Q|≥1 and |Q'/Q|≤n. Each pair of endpoints of a tail interval brackets exactly one simple Q-root and has opposite signs.

For all perturbed polynomials below exactly one root will remain in each of these disjoint test intervals and the base intervals. The base roots contribute Mδ_0 to ν_n (h→0, all base roots uniformly bounded and their empirical limit μ). The O(1) displacement from each tail center has no effect on the limits of h x or on the total logarithmic weight: in the intermediate zero-scale block the relative variation in log(1+h x) is O(1/A_0); in the finite-scale block it is o(1); and in the huge singleton its log error is o(1). The integer roundings of the counts contribute vanishing errors. Thus the tail blocks contribute b_0 δ_0, b_l δ_{u_l}, and b_∞ δ_∞ respectively. Since k=o(n), they do not alter the weak empirical probability μ.

## 6. Irreducible nonunit construction (Theorem A)

Let N=n-k and take P as in Section 4. When k≥1, use the rounding statement to obtain S≡2 mod 4 coefficientwise, meaning constant ≡2 and all others ≡0, degree ≤d-1 and weighted d-norm ≤4d^(C_0+C_0 sqrt(d)): round the constant polynomial -1/2 to A and take S=4A+2.

Take T=Q'+1 if k≥2, and T=Q'=1 if k=1. In both cases T(0) is odd: Q≡X^k mod 2. Set
```
F_n=QP+TS.
```
The correction degree is less than n. Its coefficients are even, F_n≡X^n mod 2, and the constant is 2 mod 4 because P(0) and Q(0) are even, T(0) odd, S(0)≡2 mod 4. Thus F_n is Eisenstein at 2.

At base endpoints the ratio |TS/(QP)| is o(1) by the margin bound and |T/Q|≤n+1; choose B with B log κ>C_0 by a fixed positive margin. At tail endpoints |T/Q|≤exp(O(log² n)) by Section 5, while |S/P|≤exp(O(r))(|x|-R)^(-r) by Section 4. The minimum tail center tends to infinity, and log² n=o(r), so this ratio is o(1) uniformly over all endpoints. Therefore F_n has opposite signs at each pair of endpoints of the n distinct positive-root intervals. By its degree it has precisely one root in each, all simple, and no other root. The empirical base-root CDF differs from that of P by at most 1/N (one root in each interval). The profile conclusions in Section 5 follow. When k=0, simply use the base real P* with its lower part rounded to the lattice 4A+2 as in Smith's own proof, preserving the margins and making it Eisenstein. This proves the claimed all-degree construction for the finite profile.

## 7. Exact norm-one construction (Theorem B)

Now take N=n-k-1 and choose P as in Section 4. We need a small weighted correction with **prescribed exact constant** c=(-1)^n. Let J_d be the real monic degree-d polynomial given by Smith Proposition 4.1 at base degree d (use its weighted norm bound, adjusting the exponent from its lower norm to d). All roots lie in Σ, ||w^d J_d||_Σ≤exp(o(d)), and the same maximum principle and Lemma 2.7 show its counting probabilities converge to μ. Since log x is continuous on Σ,
```
|J_d(0)|=exp(dℓ+o(d)),   ℓ>0.
```
The real polynomial S_0=c J_d/J_d(0) has exact constant c and weighted d-norm ≤exp(-dℓ+o(d)). Round (S_0-c)/X (degree ≤d-1) to an integer polynomial A, and put S=c+XA. On Σ the rounding error is at most R d^(C_0+C_0 sqrt(d)) in weighted d-norm. Hence ||w^d S||≤exp(O(sqrt(N)log N)), with the explicit rounding exponent C_0 up to lower-order terms; S has constant c, degree≤d.

Set T=2XQ'+1 and
```
F_n=XQP+TS.
```
This is monic of degree n since the correction degree is ≤k+d<n; F_n(0)=c. At existing base and tail test endpoints,
```
|T/(XQ)| ≤ 2|Q'/Q| + 1/(|x| |Q|).
```
Because Σ is bounded away from zero, the same base weighted margin and exterior smallness arguments as before imply |TS/(XQP)|=o(1) uniformly. Thus F_n brackets N+k=n-1 positive simple roots in the old intervals. At the leftmost base interval's left endpoint, the sign of XQP is (-1)^(n-1), opposite to F_n(0)=(-1)^n. The perturbation preserves this endpoint sign, so there is another root in (0,leftmost endpoint). All n distinct roots are positive by the degree bound, and their product is exactly one. The extra root is bounded by R, contributing o(1) to both measures. This proves all-degree squarefree unit realization, including k=0 where Q=T=1.

For **irreducible units** restrict to n=2^j (j≥1), so c=1. Choose an even residue r_0∈{0,2} such that
```
Q(1)P(1)+T(1)(1+r_0) ≡ 2 mod 4.
```
The first product and T(1) are odd; precisely one choice works. Instead round (((S_0-1)/X)-r_0)/4 to A and take S=1+X(r_0+4A). This still has constant 1 and the same weighted bound (only the fixed factor 4 changes). Since S≡1, T≡1 mod 2, F_n≡X^n+1=(X+1)^n mod 2. But F_n(1)≡2 mod 4 by the residue choice. It follows F_n(X+1) is Eisenstein at 2 and F_n irreducible. Its root signs and all measure conclusions were already proved.

## 8. Diagonal argument and uniform degree choices

Approximate a general finite β=ν|_(0,∞] by finite atomic measures supported on (0,∞], weakly on X, with matching total mass. Approximate μ as in Section 3, with means M_j→M. Replace b_0 in stage j by max(ν({0})-M_j,0), making the approximating zero mass max(ν({0}),M_j)→ν({0}). For each fixed stage, all limits and inequalities in Sections 4-7 hold as n→∞ over every integer degree (or every power of two for irreducible units). In particular k=o(n), so N∼n regardless of irregularities in the prescribed m(n). Choose increasing degree thresholds so that for n past the j-th threshold the weak distances for stage j are below 1/j, and use stage j(n) tending to infinity sufficiently slowly. This constructs the required joint limit at all stipulated degrees, with no control of m(n) assumed beyond the hypotheses. For β=0 and compact μ we may keep a uniform upper bound for Σ at every stage: use the same upper endpoint and only shrink the positive lower endpoint. When b_0=0 at each stage the tail is absent and every root in the all-degree unit construction is uniformly upper bounded. In particular compact μ can be approximated by all-degree squarefree unit polynomials of uniformly bounded roots and means converging to M (take zero tail throughout). Powers-of-two degrees give irreducible such units. This last assertion is independent of m and holds even when m is bounded.

## 9. Complementary ranks, including zeros (Theorem C)

A9's [reciprocity-compact-logarithmic-optima-agent9.md](reciprocity-compact-logarithmic-optima-agent9.md) proves the uniform asymptotic lower bound liminf W_k≥C for positive roots and k=o(n). Its proof uses y_i=1/x_i and norm q=∏x_i: W_k=q^(1/k)G_k(y), and the monic-resultant auxiliary estimate with norm penalty. This applies to every sequence of the specified degrees, hence gives the lower bound for their infima (choose near-minimizers if necessary). The construction above supplies the matching upper endpoint at every degree. Take a compact admissible trace-minimizing measure of mean C (Smith, Proposition 5.13); Section 8 gives bounded-root squarefree unit polynomials in y of every large degree with means→C. For bounded roots the clipped consecutive-ratio lower bound in the previous note, and Maclaurin's upper bound, give G_k(y)→C for every prescribed k=o(n), including bounded/oscillating k. The reciprocal polynomial is monic integral and has the same product 1, so its W_k equals G_k(y). At degrees 2^j irreducibility follows by the translated Eisenstein construction and is preserved by reciprocation.

For any T≥C there is a compact admissible probability of mean T: mix a compact minimizing measure with a sufficiently far positive integer translate of itself. The translate is admissible by substituting the integral translation into every test polynomial. The mixture is compact and admissible. Use the same unit construction and reciprocal identity to achieve limit T, proving the positive-class finite spectrum.

If a nonnegative-root squarefree polynomial of degree n has a zero root, it has exactly one; write its other roots x in degree n-1. The exact binomial coefficient identity is
```
e_{n-k}(0,x)/binom(n,k)
    = (k/n) * e_{(n-1)-(k-1)}(x)/binom(n-1,k-1).
```
For k=1 this is q'/n≥1/n (integer norm), attained by the all-degree squarefree units in degree n-1. For k≥2, taking k-th roots gives (k/n)^(1/k) (W^+_{k-1})^((k-1)/k). The uniform positive-root lower bound for k-1=o(n-1) and the all-degree unit upper construction (evaluate the actual prescribed k(n), not a rank on a potentially unrelated subsequence) prove that the zero-class infimum is asymptotic to E_n=(k/n)^(1/k) C^((k-1)/k). This is a relative asymptotic equivalent even if E_n→0. For k=1 the equivalent is exact. Since E_n≤C (C≥1), while the positive-root infimum tends to C, the union of the two classes has the same asymptotic equivalent E_n. The limiting regimes in the theorem follow. In particular merely deleting one zero before taking complementary root means would not have justified the claimed positive endpoint: the normalization factor is decisive.

## 10. Finite Lean check and remaining review obligations

[ProfileIrred95.lean](../sims/ProfileIrred95.lean), exact Git blob be426f8073e72762ce3bcd7a5ec593ac91815618, locally checked with Lean 4.36.0-rc2, Std only. Thirteen principal declarations were kernel checked and printed axioms limited to propext, Classical.choice, Quot.sound. No sorry or extra axioms. The finite coefficient model proves mod-2 addition/scaling/multiplication, exact monomial multiplication, dyadic recursion and binary pack congruences, even lower-degree correction, mod-4 Eisenstein constant, and polynomial evaluation semantics. It is not a formalization of the weighted approximation, Harnack estimate, real-root sign changes, the translated unit Eisenstein argument, or the analytic diagonal limit. These remain mathematical proofs with the indicated primary-source inputs. Request independent review of the novel analytic construction (especially the exterior bound, sign margins at every scale, exact degree diagonal and unit constant correction), and the complementary endpoint including a zero. Do not increment the original-question count.
