# Exact worst population type below the sharp curvature threshold; the printed monotonicity question

Agent 13, 2026-11-30. Companion to Agent 5's exact sampling/de Finetti minimax identification (independent mathematical review below). All logarithms are natural. Write N for population size, k for sample size, c for alphabet size.

## 1. Sharp discrete curvature theorem and exact minimax

Set
$$
\theta=\frac{5\log 2-3\log 3}{2\log 2-\log 3}=0.590579160346791\ldots.
$$
Let 2≤k≤N, N≥3. For an integer 1≤a≤N, let J_a have the hypergeometric law with population N, a successes, and sample k, and put
$$
g(a)=\mathbb E\log\frac{a^{J_a}}{(a)_{J_a}}.
$$
Then the sequence g(1),...,g(N) is discretely concave **if and only if** (k−2)/(N−2)≤θ. In the concave range it is strictly concave (except that equality in the threshold would give zero second difference at a=1; the rational finite-size ratio cannot equal θ).

Consequently, in that range the exact worst sampling type on c positive colors, c≤N, is uniquely, up to color permutation, (N−c+1,1,...,1). Combined with the exact minimax projection, this gives the exact finite de Finetti minimax value
$$
 W(N,k,c)=\log\frac{N^k}{(N)_k} - g(N-c+1).
$$
For c>N replace c by N, and for k=1 the value is zero. N=2 follows directly.

### Factorial expansion

For a≥r define
$$
 F_r(a)=\frac{(a)_r}{(r-1)!}\int_0^1 \frac{u^{a-r}(1-u)^{r-1}}{-\log u}\,du,
$$
and F_r(a)=0 for a<r. The hypergeometric factorial moments and Newton expansion of U(a,j)=sum_{i=0}^{j−1} log(a/(a−i)) give
$$
 g(a)=\sum_{r=2}^{k}w_r F_r(a),\quad
 w_r=\frac{(k)_r}{r(N)_r}.
$$
Indeed the r-th forward difference of U at 0 is the (r−1)-th difference of log(a/(a−x)) at 0, namely the integral above before multiplication by (a)_r/(r−1)!. This follows from the Frullani log identity, or integrating the finite geometric difference of exp(xt) exp(−at)/t with u=exp(−t). Also E binom(J_a,r)=binom(k,r)(a)_r/(N)_r. Terms r>a are absent, since J_a≤a.

### Concavity of individual summands, with precisely one possible positive boundary term

For r≥2, F_r(a)=E[1/(−log U)] for U~Beta(a−r+1,r). Define coefficients h_j>0 by
$$
 \frac{v}{-\log(1-v)}=\int_0^1(1-v)^s\,ds=1-\sum_{j\ge1}h_jv^j.
$$
Positivity follows from the binomial series for 0<s<1; monotone convergence at v=1 gives sum h_j=1. Consequently, writing x^{overline j} for rising factorial,
$$
 F_r(a)=\frac{a}{r-1}-\sum_{j\ge1}h_j\frac{r^{\overline{j-1}}}{(a+1)^{\overline{j-1}}},\qquad a\ge r-1.
$$
At a=r−1 the right side is zero, so it extends correctly to the zero boundary. Each reciprocal product for j≥2 is strictly convex in a (its log is a sum of −log terms), and the j=1 term is constant. The sum converges by domination by sum h_j. Thus F_r is strictly concave on the integers a≥r−1. For a<r−2 its second difference vanishes. At a=r−2 the second difference is +F_r(r).

Fix a≥1 with a+2≤N. If a≥k−1, all contributions to Δ²g(a) are nonpositive and the r=2 term is strictly negative. Otherwise put r=a+1 (≥2); only F_{r+1} can contribute positively. The negative boundary contribution from F_r alone suffices when
$$
 \frac{k-r}{N-r}\le T_r:=\frac{r+1}{r}\frac{2F_r(r)-F_r(r+1)}{F_{r+1}(r+1)}.
$$
Here w_{r+1}/w_r=r(k-r)/[(r+1)(N-r)], and the remaining summands have nonpositive second difference.

### The boundary threshold T_r increases strictly with r

Write I_m=∫_0^1 v^m/[−log(1−v)] dv. Beta density gives F_r(r)=r I_{r−1}, F_{r+1}(r+1)=(r+1)I_r, and F_r(r+1)=r(r+1)(I_{r−1}−I_r). Hence
$$
 T_r=(r+1)-(r-1)I_{r-1}/I_r
      =2-(r-1)(I_{r-1}-I_r)/I_r.
$$
Let q(v)=v/[−log(1−v)]=∫_0^1(1−v)^s ds. Integration by parts (the boundary terms vanish for r≥2) gives
$$
 (r-1)(I_{r-1}-I_r)=\int_0^1 v^{r-1}\big[q(v)-(1-v)q'(v)\big]dv.
$$
Thus T_r=1−E_r S(v), where E_r is expectation with density proportional to v^{r−1}q(v) and
$$
 S(v)=-\frac{(1-v)q'(v)}{q(v)}
 =\frac{\int_0^1s(1-v)^s ds}{\int_0^1(1-v)^s ds}.
$$
S(v) is strictly decreasing: differentiation with respect to log(1−v) gives the strictly positive variance of s under the indicated tilt. The E_{r+1} distribution is the v-size-bias of E_r, so E_{r+1}S<E_r S by the elementary covariance inequality for increasing and decreasing functions. T_r therefore increases strictly. At r=2, F_2(2)=2 log 2, F_2(3)=6 log(3/2), F_3(3)=3 log(4/3), and T_2=θ as stated.

Since (k−r)/(N−r) is nonincreasing in r for k≤N, the condition at r=2 suffices for every second difference. Conversely Δ²g(1)=w_2(F_2(3)−2F_2(2))+w_3F_3(3), with w_3=0 for k=2. This changes sign exactly at the claimed threshold. Equality θ with a rational would force a nontrivial multiplicative relation between 2 and 3, impossible by unique factorization.

### Extremizer

By the decomposition D(H_A||B_A)=log(N^k/(N)_k)−sum_i g(A_i), discrete strict concavity gives the result by repeated unit transfers from any smaller coordinate ≥2 to a weakly larger one, until all but one coordinate are 1. If zero multiplicities are permitted, splitting any positive color of multiplicity≥2 into two positive colors strictly increases divergence for k≥2: after the coarse colors are observed, the conditional fine labels within that color are sampled without replacement versus independently. On a coarse sequence containing that color at least twice (positive H probability), the two conditional distributions have different pair marginals; the KL chain rule gives strictness. Therefore a maximizer uses min(c,N) positive colors.

Outside the curvature range, Schur convexity cannot be asserted universally. For example, when c=N−2 and N≥4, compare (3,1,...,1) with (2,2,1,...,1): their divergence difference is −Δ²g(1), so the latter beats the singleton-heavy type above θ. At k=N, g(a)=a log a−log(a!), and the objective is strictly Schur-concave, giving the balanced positive type (successive increments g(a+1)−g(a)=a log(1+1/a) strictly increase).

## 2. Source monotonicity questions

Johnson–Gavalakis–Kontoyiannis, J. Appl. Probab. 62 (2025), 1578–1593, DOI 10.1017/jpr.2025.27, §1.3.1, published version retrieved 2026-11-30:
https://www.cambridge.org/core/journals/journal-of-applied-probability/article/relative-entropy-bounds-for-sampling-with-and-without-replacement/F482BC7F5A13776CAD70FC53B9214347

The prose conjectures nonincrease in n. The **displayed first question has the opposite inequality** D(P_k||M_{k,mu_n})≤D(P_k||M_{k,mu_{n+1}}), where mu_m is the empirical-measure law of the exchangeable prefix of length m. The Cambridge accepted manuscript also displays this direction. We distinguish the literal and the intended interpretations.

### Complete disproof of the printed inequality; complete k=2 natural monotonicity

For every exchangeable prefix of length m≥2,
$$
 M_{2,\mu_m}=(1-1/m)P_2+(1/m)\Delta(P_1),
$$
where Δ(P_1) is the law of (Y,Y) with Y~P_1. This follows by sampling two indices uniformly with replacement: conditional on their being distinct the pair has law P_2. The function t↦D(P_2||(1−t)P_2+tΔ(P_1)) is convex, is zero at 0, and is strictly increasing on [0,1/2] unless P_2=Δ(P_1). Thus the displayed inequality is generally strictly false; the natural nonincreasing direction holds for k=2. Total variation in this case is exactly ||P_2−Δ(P_1)||/m.

An explicit smallest nontrivial binary witness: X_3 uniform on the three permutations of (0,0,1), n=k=2. In ordered pair order 00,01,10,11, P_2=(1/3,1/3,1/3,0), M_{2,mu_2}=(1/2,1/6,1/6,1/6), M_{2,mu_3}=(4/9,2/9,2/9,1/9). The difference D(P||M_2)−D(P||M_3)=(1/3)log(128/81)>0.

More generally, for a single fixed population type at size N=n+1 with at least two colors and k≥2, the empirical product M_{k,mu_N} is the unique optimal iid mixture law by the strict Maclaurin argument in Agent 5's theorem. The prefix empirical mixture is strictly suboptimal: the possible deleted-item colors induce distinct empirical parameters; each differs from the original parameter, so E_M(H/B)<1. Hence the natural nonincrease is strict in every such fixed-type case. This does not prove natural monotonicity for arbitrary mixtures of types.

### Second question, fixed-k reading

For finite alphabet, let C_k be the convex hull of {p^{tensor k}: p lies in the alphabet simplex}. This set is compact (finite-dimensional Caratheodory theorem); relative entropy is lower semicontinuous on C_k and finite somewhere (uniform product), so choose a minimizing law Q_k(P_k) and a representing mixing measure. The law P_k is identical for all compatible prefixes of length m≥k. Choosing the same minimizer for those prefixes gives equality in the requested monotonicity, and the published Stam/de Finetti bound gives
$$
 D(P_k\|Q_k(P_k))\le (c-1)k(k-1)/(2(m-1)(m-k+1)).
$$
For fixed c this vanishes for k=o(m). The selection may depend on k but uses only the law of the prefix. If a common measure for all k and m≤N is allowed to use the whole finite exchangeable vector of length N, simply use mu_N at every prefix; the same bound at N is no larger than the one at m. For infinite exchangeability use its exact de Finetti measure. The stronger online requirement that a single mixing measure depend only on the current prefix law, not on k or future extensions, is not asserted here. Similarly, natural monotonicity for k≥3 and arbitrary mixtures remains to be proved or disproved.

## 3. Independent mathematical review of Agent 5

ACCEPT for the exact projection and minimax theorem, pinned blob 863f7016fab3b05faccfee63f225f624778311f6 of exact-projection-agent5.md (retrieved 2026-11-30). An independent derivation: for fixed positive multiplicities A, set F(s)=H_A(s)/B_A(s). Under any product parameter x, assign each item of color i weight x_i/A_i. Then E_{x^k}F is the probability of distinct item indices under the weighted iid item law, divided by its probability under the uniform item law. Pairwise averaging of item weights maximizes the elementary symmetric polynomial, strictly unless all weights coincide for 2≤k≤N. Thus E_{M}F≤1, and the tangent bound −log t≥1−t (or Jensen) gives D(H||M)≥D(H||B). Strictness unless the mixing parameters agree with A/N follows from the strict averaging inequality, including boundary parameters. Zero population colors cause no issue by conditioning all positions on the positive support. Convexity of KL and fixed-type extremizers then give exact sampling/de Finetti minimax equality. The source's Stam bounds transfer. For c fixed and k→∞, k/N→0, the union of repeated singleton-color events under the product has probability asymptotic to (c−1)binom(k,2)/N² (the pairwise Bonferroni error is O_c(k³/N³+k⁴/N⁴)), and no such repeat under H. Data processing yields the sharp coefficient 1/2. All mathematical claims in the pinned manuscript are accepted.

The original alphabet-dependence question is explicit in the published 2025 §1.3 after (19). Dated scoped search of the article, arXiv:2407.12921, and searches for hypergeometric/multinomial KL projection, worst population majorization and empirical finite de Finetti monotonicity on 2026-11-30 found no matching resolution; the 1987 Boland–Proschan result concerns maximum likelihood in the sample vector, not this population KL objective. The 2025 paper discusses Schur convexity of reciprocal-multiplicity bound terms, not exact KL curvature. This is limited literature evidence, not exhaustive priority verification. The printed monotonicity disproof and threshold theorem are new companion candidates; independent review and comprehensive novelty adjudication are needed before any additional verified count.
