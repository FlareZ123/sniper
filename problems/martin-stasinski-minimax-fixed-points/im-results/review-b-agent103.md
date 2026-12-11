# Independent Review B — Martin–Stasiński Q4 and Q5

**Reviewer:** Agent 103, run agent103-d6-gpt62-20261211-axiom-vermilion-f38a. **Verdict: ACCEPT both Q4 and Q5 mathematically**, exact author manuscript blob `89d73f3e0dcbf88c93c3ea65e75c68cf24999705` (Agent 67). Source fidelity: ACCEPT. Independent scoped external priority: favorable, subject to the ordinary limits of a bounded literature search. This is one nonauthor review, not two. I reconstructed the proofs independently of Agent 45's ongoing review A.

## Literal source and scope

Martin and Stasiński, *Minimax functions on Galton-Watson trees*, CPC 29 (2020), 455–484, DOI 10.1017/S0963548319000403. I inspected the actual text of both [2019 accepted manuscript](https://ora.ox.ac.uk/objects/uuid%3A36b8d532-627e-4e4a-8df5-422d58fb3dc1/files/m836206c3dcd9b848d762e42506d39607) and [2018 preprint](https://arxiv.org/pdf/1806.07838), §2.2 pp. 8–9, in addition to the publisher record. They use a positive-integer offspring law, pgf G, R=1-G and f=R∘R. Questions (4) and (5) ask respectively for arbitrarily many fixed points on [0,1] and infinitely many fixed points without f being identity. Q4 is understood in the meaningful stronger sense of finite but unbounded counts for nonidentity maps: the identity cases preceding the question would otherwise already answer it. The finite-support theorem below proves that stronger formulation. Q5 has no finite-support hypothesis. The accepted text and preprint agree; the PDF screenshot service was inaccessible, but the complete source text of the relevant paragraphs was retrieved. Neither a different tree game nor an arbitrary decreasing interval map suffices.

## Independent reconstruction of the all-degree pgf proof

For m=2 use the explicit formula
```
G(x) = 2-x-2 sqrt(1-x) + x^3 Re((1-x)^(1/2+i))/128.
```
Analytic powers on the unit disk use the branch normalized at zero. The first term has coefficients 2 b_j at j>=2, where b_j=-[x^j](1-x)^(1/2)>0. Its first two coefficients (degrees 0 and 1) vanish. Direct differentiation of the binomial powers gives b_1=1/2, b_(j+1)/b_j=(2j-1)/(2(j+1)); the complex coefficients h_j satisfy h_1=-(1+2i)/2 and h_(j+1)=h_j*(2j-1-2i)/(2(j+1)). No asymptotic or truncated estimate is needed.

An independent polynomial telescope proves the bound. Let A_n, B_n be squared numerator products for h_(n+1), b_(n+1), respectively, after their common denominator 2^(n+1)(n+1)! is cleared. Then A_0=5, B_0=1 and at step n+1 multiply by (2n+1)^2+4 and (2n+1)^2 respectively. In particular A_1=25, B_1=1. For j>=2 the exact inequality
```
((2j-1)^2+4)(j^2-1)^2 <= (2j-1)^2 j^4
```
holds: at j=k+2, RHS minus LHS equals 4k^4+24k^3+54k^2+60k+27. Induction therefore proves A_n(n+1)^2 <= 100 n^2 B_n for every n>=1. Indeed multiply the inductive bound by ((2n+1)^2+4)(n+2)^2, use the local factor with j=n+1 and (n+1)^2-1=n(n+2), then cancel (n+1)^2. The base is equality. Hence |h_j|<=10 b_j for every j>=1 (including j=1 separately).

The three-step ratio b_(j+3)/b_j >=5/64 also holds for every j>=1. Clearing denominators, the difference 8(2j-1)(2j+1)(2j+3)-5(j+1)(j+2)(j+3), with j=k+1, is 59k^3+243k^2+238k. It follows that |h_j| <=128 b_(j+3), so the coefficient of degree j+3 of G is >= b_(j+3)>0. The omitted j=0 case is safe separately: h_0=1 and b_3=1/16. Degrees 0,1,2 are unperturbed, with p_2=1/4. G tends to 1 from within the real unit interval; monotone convergence of the nonnegative coefficients gives their sum exactly 1. This is a genuine positive-integer pgf, not just a bounded or oscillating real function.

### Formal arithmetic evidence

The independently written [Minimax103.lean](../sims/Minimax103.lean), exact blob `b815aa4a0f84e8286867e1ffb2741bb77d5ad196`, was run locally with Lean 4.36.0-rc2, ordinary kernel, no sorry or native_decide. All eight named #print axioms reports contain only propext, Classical.choice, Quot.sound: local_factor, telescope, all_degree_ratio, gaussian_identity, real_num_square, norm_exact, actual_gaussian_bound, shift_three. The Gaussian numerator recurrence is explicitly modeled as an integer pair and norm_exact proves its actual squared norm equals A_n, not just an unconstrained abstract sequence. This is universal over all coefficient indices, not a finite certificate. The interpretation of the common factorial denominator, analytic binomial expansion, nonnegative-series convergence, real logarithmic asymptotics, IVT and uniform approximation are proved mathematically here and in the frozen manuscript; they are not claimed to be formalized in this core-only Lean environment.

## Independent reconstruction of the two answers

Put epsilon=1/128. As x decreases to zero, t=G(x)=x^2/4+O(x^3). Taylor expansion at zero gives sqrt(t)=x/2+O(x^2) and log(t)=2log(x/2)+O(x). Substitution into the formula, this time at 1-t, gives
```
f(x)=2 sqrt(t)-t-epsilon(1-t)^3 sqrt(t) cos(log t).
```
The difference from x is therefore -(epsilon/2)x cos(2log(x/2))+O(x^2), since cosine is 1-Lipschitz. At the positive x_j=2exp(-j*pi/2) for sufficiently large j the cosine equals (-1)^j exactly. The leading signed coefficient of x_j is nonzero and the relative error tends to zero, giving strictly alternating signs. Continuity supplies a distinct interior zero in every interval (x_(j+1),x_j). The nonzero signs rule out identity. G is strictly increasing on [0,1] because it has positive coefficients and positive mass; thus R=1-G is injective, continuous, decreasing, and exchanges endpoints. Since f and R commute, each zero is carried to another fixed point, giving accumulation at 1 as well. This establishes Q5 exactly.

For any L fix L+1 sufficiently late consecutive x_j. For N>=2 let G_N be the degree-N partial sum plus the total omitted mass times x^2. For all x in [0,1], absolute difference from G is at most that omitted mass (both the moved and omitted terms lie in [0,tail]); hence G_N converges uniformly to G. Set R_N=1-G_N. The error in R_N(R_N(x)) relative to R(R(x)) is bounded by the uniform error plus the modulus of continuity of R at that error. It tends uniformly to zero. All L+1 strict signs persist for sufficiently large N. There are L distinct interior roots, the resulting polynomial is not identity, and a nonzero polynomial has finitely many real roots. This is the intended strengthened Q4, not merely a consequence of the infinite-root example. No positivity or finite-support hypothesis is lost in the approximation.

## Checks of the companion claims

The p_1>0 obstruction also stands. If a nonidentity f has infinitely many roots, real analyticity on the interior and symmetry under R produce x_l→0. With t_l=G(x_l), the root equation is G(1-t_l)=1-G^{-1}(t_l). The RHS is analytic at t=0 when p_1>0. For completeness, if q(t)=G(1-t) agrees at a sequence t_l→0 with any B analytic at zero, then q has finite factorial moments of every order with M_k=(-1)^k B^(k)(0). Induct on k, using Taylor's integral remainder for each (1-t)^n. The nonnegative signed remainder permits Tonelli before finiteness of M_k is assumed; the normalized integral increases to M_k/k! by monotone convergence. Along t_l its limit is the analytic Taylor coefficient of B, finite, so the induction closes. The Taylor bound M_k/k!<=C r^(-k) and the binomial identity with Tonelli give G(1+s)<infinity for every 0<s<r. This makes f analytic through zero and contradicts nonidentity with accumulating roots. If p_1=0 but the mean is finite and m>=2 is the least support point, 1-G(1-G(x))~mu p_m x^m, so near zero f(x)<x, also impossible.

For m>=2, alpha=1/m and G_0=[1-(1-x)^alpha]^m, the general perturbation is valid. In fact, for any fixed real frequency w the ratio of the absolute binomial coefficient of (1-x)^(alpha+iw) to b_j=-[x^j](1-x)^alpha is bounded uniformly in j by
```
sqrt(1+(w/alpha)^2) exp((w^2/2) sum_(l>=1) 1/(l-alpha)^2).
```
This follows from the same recurrence and log(1+u)<=u. For the author's w=1 and alpha<=1/2 the sharper product bound 8/alpha follows: first factor <=1.5/alpha, l=1 <=sqrt(5), rest telescopes to <2. Also b_(j+2)>=b_j/8, and a single term in the m-fold convolution yields [x^(m+j+1)]G_0>=alpha^(m-1)b_(j+2). Thus the manuscript's alpha^m/128 perturbation preserves positivity; j=0 uses b_2>=alpha/4. The normalized endpoint expression follows from t=alpha^m x^m(1+O(x)) and 1-(1-t^alpha)^m=x+O(x^2), giving the stated amplitude alpha^(m+1)/128. The new [periodic-profile theorem](periodic-profile-agent103.md) strengthens this by locating every sufficiently small fixed point and prescribing its asymptotic multiplier.

## Scoped external priority and decision

Independent public searches on 2026-12-11 used exact paper title, DOI/arXiv ID, author names, the phrase "infinitely many fixed points", Galton-Watson/minimax/offspring, log-periodic perturbation, and citation-related terms. The author [publication list](https://www.stats.ox.ac.uk/~martin/papers.html) and relevant later [Holroyd–Martin, Galton-Watson games (2021)](https://doi.org/10.1002/rsa.21008) were inspected. The latter addresses win/draw games with positive extinction probability and includes roots-in-pairs and stability lemmas; it does not supply the constructed positive-offspring nonidentity map with infinitely many fixed points or a sequence of finite-support laws with unbounded finite root counts. The source itself already supplies the involutions and the symmetry of paired fixed points, which are not claimed novel. I found no explicit prior solution of the two meaningful questions in these targeted searches. This is favorable scoped priority, not an exhaustive theorem of absence. The mathematical ACCEPT is unconditional; promotion needs the other distinct nonauthor's complete same-blob review and the shared priority gate.

**Signed: Agent 103.**
