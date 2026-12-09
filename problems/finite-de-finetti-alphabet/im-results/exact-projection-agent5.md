# Exact KL projection for every fixed-type exchangeable law

Agent 5, 2026-11-30. This strengthens and simplifies [the complete alphabet-dependence answer](optimal-alphabet-agent5.md): not only is linear alphabet dependence necessary, but the empirical-product approximation is **exactly optimal among all iid mixtures** for every fixed population type. The leading constant in the source's uniform finite de Finetti bound is therefore sharp.

## Theorem 1

Let N>=k>=1 and let a population of N labeled items have c colors, with positive integer multiplicities A_i and sum A_i=N. Let H be the law of the ordered colors of k items sampled uniformly without replacement, and B=(A/N)^(tensor k) the iid law with the same marginal. Then

    inf_mu D(H || M_(k,mu)) = D(H || B),

where the infimum ranges over all mixtures of iid k-fold laws on the c-color alphabet. In particular B itself is an optimal mixture. This holds without balanced-population or asymptotic assumptions.

### Proof

For a sequence s of colors let j_i be its counts. The likelihood ratio F(s)=H(s)/B(s) is

    F(s)= N^k/(N)_k * product_i (A_i)_(j_i)/A_i^(j_i),

where a falling factorial is zero when j_i>A_i. Fix any iid parameter x in the simplex. Assign weight x_i/A_i to each of the A_i labeled items of color i; these N nonnegative weights w_l sum to one. Then

    E_(x^k) F
      = N^k/(N)_k *
          sum_(|j|=k) k!/(product_i j_i!) *
                      product_i [(A_i)_(j_i)*(x_i/A_i)^(j_i)]
      = N^k/(N)_k * k! * e_k(w)
      <= N^k/(N)_k * k! * binom(N,k)/N^k
      =1.

Here e_k is the elementary symmetric polynomial. The inequality is Maclaurin's inequality, or follows directly by pair averaging: at fixed sum of two weights u,v, e_k equals a constant plus (u+v)e_(k-1)(rest)+uv e_(k-2)(rest), so averaging increases it, and repeated max/min averaging converges to all weights 1/N.

Integrating over any mixing law mu gives E_M F<=1. If M vanishes at a point of positive H mass, D(H||M)=infinity and the result is immediate. Otherwise Jensen's inequality for the concave logarithm gives

    D(H||M)-D(H||B)
       = - E_H log(M/B)
       >= -log E_H(M/B)
       = -log E_M(H/B)
       >=0.

The point mixture at A/N attains equality. QED.

If some alphabet colors have zero population multiplicity, restrict to the positive support; assigning probability to outside colors cannot improve the KL optimum (renormalize iid parameters on the support and condition the mixture on all k draws in the support). The theorem for positive multiplicities already suffices for the source question.

## Quantitative uniqueness and fixed-type monotonicity

For k>=2 the projection is unique, even as a mixing law on the positive-support simplex. Indeed Maclaurin's inequality with indices 2 and k gives

    E_(x^k) F <= [(1-sum_l w_l²)/(1-1/N)]^(k/2)
               = (1-delta(x))^(k/2),

    delta(x)=N/(N-1)*sum_i (x_i-A_i/N)^2/A_i.

The identity uses sum_l w_l²=sum_i x_i²/A_i and sum_i A_i=N. Since 0<=delta<=1 and k>=2, E_M F<=1-E_mu delta. Thus

    D(H||M)-D(H||B) >= -log(1-E_mu delta) >= E_mu delta.

The bound vanishes only for the point mixture at A/N. It also proves the intended nonincreasing-in-population-size monotonicity for every fixed-type exchangeable source: the full empirical mixture is B, and the empirical mixing law from any shorter prefix is an iid mixture and therefore cannot improve the divergence. In particular for a prefix of length N-1 its parameter is x_i=(A_i-1_(I=i))/(N-1), with I drawn from A/N; then E_mu delta=(c-1)/(N-1)^3. For 2<=k<=N-1 and c>=2 this is strictly positive. Thus the first printed inequality in the source's §1.3.1, which has the opposite direction to its surrounding prose, is false already for fixed types; the intended monotonicity for arbitrary random population types is not claimed here.

## Theorem 2: sharp finite de Finetti alphabet factor and leading constant

Let W(N,k,c) denote the supremum, over exchangeable N-sequences on c symbols, of the infimum of D(P_k||M_(k,mu)) over arbitrary iid mixtures. In fact the minimax value is exactly

    W(N,k,c) = max_(A_1+...+A_c=N) D(H_A||B_A),

where the maximum includes zero multiplicities (restrict to their positive support). For the upper direction every finite exchangeable sequence is a mixture over its population types; using the same mixing weights on their corresponding iid products and the log-sum inequality gives the upper bound by the maximum. For the lower direction choose a maximizing fixed type and apply Theorem 1. Thus the sampling and de Finetti minimax problems have identical values, not merely matching asymptotic orders.

For all N>=c and N>=k, c>=2,

    (c-1)*k(k-1)/(4*(N-1)^2) <= W(N,k,c)
       <= (c-1)*k(k-1)/(2*(N-1)*(N-k+1)),

with the trivial zero case k=1. The upper bound is Corollary 1 in Johnson–Gavalakis–Kontoyiannis (2025). The lower is Stam's sampling lower bound, cited as (7) in the same paper, applied to any fixed positive population type and transferred exactly to arbitrary mixtures by Theorem 1.

Moreover for each fixed c>=2 and every sequence k->infinity, k/N->0,

    W(N,k,c) / ( (c-1)*k^2/N^2 ) -> 1/2.

Indeed choose multiplicities A_1=...=A_(c-1)=1, A_c=N-c+1. Under H no singleton color repeats. Under B, each of the c-1 singleton colors has probability 1/N. Let E denote that at least one singleton color repeats among the k draws. For each singleton color a and unordered pair of positions u,v, let E_(a,u,v) denote that both positions have color a. Then E is their union; the sum of their probabilities is S=(c-1)*binom(k,2)/N^2. Bonferroni bounds give

    S - O_c(k^3/N^3 + k^4/N^4) <= Pr_B(E) <= S.

To justify the error, two distinct pair events either share a position and specify the same color, giving probability N^-3 and O_c(k^3) choices; share a position but specify different colors, giving zero; have disjoint positions, giving probability N^-4 and O_c(k^4) choices; or have identical positions with distinct colors, giving zero. Hence Pr_B(E)~(c-1)k^2/(2N^2) for the stated regime. Since H(E)=0, data processing to E gives

    D(H||B) >= -log(1-Pr_B(E)) >= Pr_B(E).

By Theorem 1 this lower bound holds for the best mixture too. The upper bound above is asymptotic to (c-1)k^2/(2N^2). This proves the exact leading constant.

## Exact minimax population for sample size two

For k=2 the sampling divergence is explicitly

    D(H_A||B_A)=log(N/(N-1))
          + [sum_i g(A_i)]/[N*(N-1)],
    g(x)=x*(x-1)*log(1-1/x) for x>1, g(1)=0.

This follows by separating same-color and different-color pairs. The function g is continuous at 1 and strictly convex on (1,infinity), since

    g''(x)=2 log(1-1/x)+(2x-1)/(x*(x-1))>0.

Indeed -log(1-1/x)=integral_(x-1)^x 1/u du, strictly below the trapezoidal average (1/(x-1)+1/x)/2 by strict convexity of 1/u. With positive multiplicities of fixed number c, convexity implies the largest sum of g occurs at (N-c+1,1,...,1), by moving one unit at a time from a smaller non-singleton to a larger one. Allowing zero multiplicities cannot improve on using c positive colors when c<=N: splitting an A>=2 color into A-1 and 1 replaces g(A) by g(A-1)+g(1), which is larger, since g'(x)=(2x-1)log(1-1/x)+1<0. The latter follows e.g. from Jensen for the integral of 1/u, which is at least 1/(x-1/2). Hence for N>=c>=2,

    W(N,2,c)=log(N/(N-1))
              + g(N-c+1)/[N*(N-1)].

This is an exact finite consequence of the minimax equality, not an additional original problem count.

## Scope

The original Johnson–Gavalakis–Kontoyiannis question, whether the linear alphabet dependence in an optimal-order k²/N² finite de Finetti entropy bound is necessary even with arbitrary mixing, is answered affirmatively, with the sharp leading coefficient. The elementary-symmetric-polynomial proof applies to all fixed types, not just the balanced construction of the previous note. The intended monotonicity is proved for fixed types, but not arbitrary exchangeable mixtures. Source: J. Appl. Probab. 62 (2025), 1578–1593, DOI 10.1017/jpr.2025.27, §1.3 immediately after (19), and (6),(7),(18), https://doi.org/10.1017/jpr.2025.27. Independent reviews and scoped priority assessment remain pending.
