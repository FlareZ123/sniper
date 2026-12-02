# Sparse component counts in all nine separated-pair sign rectangles

Director, 2026-12-02. Analytic companion, independent review and specific priority pending; no additional original-problem count. This treats k/n^(1/3) -> 0, not covered by Agent11's [interior local theorem](joint-lattice-local-limits-agent11.md). We use the [cycle EGF](rectangular-cycle-classes-agent19.md), blob 062cbb2aa80c6c04eecda9696614b89ed186c442, and [reviewed marked singularities](marked-limit-laws-agent19.md), blob e1637a1e9368077d7bfaaea6d3cbd98d1a2cd7cc.

## Theorem
Let N(n,k) count size-n avoiders with exactly k threshold-cycle components. Let R,b be the positive radius and inverse-square-root coefficient of the logarithmic EGF I(z): R=log 4, b=pi/sqrt(R) for four singleton-sign rectangles; R=x+2 log(phi), b=pi sqrt(2 phi/((2-x)R)), x=phi-1, phi=(1+sqrt(5))/2, for four mixed rectangles; R=2, b=3 pi/sqrt(2) for the both-double rectangle. Put c=1/3 for the both-double rectangle and c=0 otherwise. For 1<=k<=n let
\[
 D_{n,k}=\frac{\Gamma(n+k/2)}{\Gamma(k/2)\Gamma(n+1)},\quad P_{n,k}=1+(-1)^n(-c)^k.
\]
There are constants C_0,C_1 (uniform over the nine rectangles) such that
\[
 \left|\frac{N(n,k) k!R^n}{n!b^k D_{n,k}}-P_{n,k}\right|
 \le C_0((1+C_1\sqrt{k/n})^k-1).
\]
In particular uniformly for k=o(n^(1/3)), including fixed k,
\[
 N(n,k)=\frac{n!R^{-n} b^k n^{k/2-1}}{k!\Gamma(k/2)}
 (1+(-1)^n(-c)^k)(1+O(k^{3/2}/\sqrt n)).
\]
For k=1 the relative error is O(1/n). The parity multiplier is genuine for fixed k and bounded below by 2/3. The bound is useful in the subcritical regime, not claimed sharp at or above k~n^(1/3).

Conditional on exactly k components, order them uniformly. Their size vector (positive integers summing to n) is within TV distance O(k^(3/2)/sqrt(n)) of the Dirichlet-multinomial composition of n with all parameters 1/2, allowing zero sizes; in the both-double case reweight that reference law by the product of (1-(-1)^{j_i}/3) and normalize. Consequently for fixed k the relative sizes converge to Dirichlet(1/2,...,1/2) in all nine rectangles. In the both-double case the parity vector also converges independently of relative sizes to independent Bernoulli parities (odd with probability 2/3), conditioned on their sum being n mod 2 (along each parity subsequence).

## Proof
Scale w=z/R. Put G_+=(1-w)^(-1/2), G_-=(1+w)^(-1/2), B=G_+-cG_-, and F=I(Rw)/b=B+H. The cited singular expansions, with analytic part plus O((1-w)^(1/2)) after subtracting the leading inverse square root at w=1, imply
\[
 h_j:=|[w^j]H|\le L(j+1)^{-3/2}.
\]
The only additional boundary singularity is w=-1 in the both-double case, whose inverse-square-root coefficient is -pi/sqrt(2)=-b/3; its remainder has the same analytic-plus-square-root form. The expansions hold in dented neighborhoods with the remaining circle analytic; ordinary algebraic transfer gives the estimate. Alternatively the both-double cycle counts are 1 for size 1, 2(k!)^2 for odd size 2k+1>=3 and k!(k+1)! for even size 2k+2, directly from the beta-integral block formula, and Stirling yields the same error. F and B have nonnegative coefficients (F has zero constant coefficient); B_j=g_j(1-c(-1)^j) with g_j=binom(2j,j)/4^j.

Write A(n,s)=[w^n]G_+^s=(s/2)_n/n! for integer s>=1, A(n,0)=1_{n=0}.

**Mixed singular factors.** For a,d>=0 with s=max(a,d)>=1,
\[
 |[w^n]G_+^a G_-^d|\le 2A(n,s).
\]
If one exponent is zero this is immediate. Otherwise m=min(a,d), and the product equals (1-w^2)^(-m/2) times G_+^(s-m) or G_-^(s-m). For m>=2, A(j,m)<=A(2j,m) by monotonicity. For m=1, g_{2j}/g_j=prod_{i=j+1}^{2j}(1-1/(2i))>=1/2 by Bernoulli's inequality; hence g_j<=2g_{2j}. Absolute coefficients of the product prove the bound, including s=m.

**Summable remainder.** Let M=max(1,L,sum_j h_j). For ell>=1,
\[
 \|h^{*\ell}\|_1\le M^\ell,\quad
 (h^{*\ell})_j\le L\ell^{5/2}M^{\ell-1}(j+1)^{-3/2}\le C^\ell(j+1)^{-3/2}.
\]
Indeed at least one summand in each composition of j is >=j/ell. Union bound over its position and sum remaining indices using their l1 norm. For s>=2, A(n,s) is nondecreasing, so convolution with h^{*ell} is bounded by M^ell A(n,s). For s=1 split at j=n/2: on the first half g_{n-j}<=C g_n; on the second use the tail estimate and sum g_i=O(sqrt(n+1)), yielding O(C^ell/(n+1))<=C'^ell g_n. Thus for a+d+ell=k, s=max(a,d)>=1,
\[
 |[w^n]G_+^a G_-^d H^\ell|\le 2C^\ell A(n,s).
\]
The same bound holds with H replaced by its absolute-coefficient series and with absolute coefficients of the mixed product taken before convolution. If a=d=0 use C^k(n+1)^(-3/2).

**Loss of singular exponent.** Gamma log-convexity gives Gamma(x+1/2)/Gamma(x)<=sqrt(x) and, using Gamma(x+1)=x Gamma(x), the lower bound x/sqrt(x+1/2)>=sqrt(x/2) for x>=1/2. Comparing consecutive integer s in A gives, for 1<=s<=k,
\[
 A(n,s)/A(n,k)\le (C\sqrt{k/n})^{k-s}.
\]
The all-H term also has bound A(n,k)(C sqrt(k/n))^k: divide C^k(n+1)^(-3/2) by g_n, comparable to (n+1)^(-1/2), then apply s=1 and 1/(n+1)<=sqrt(k/n).

Expand F^k=(G_+-cG_-+H)^k. The two pure singular terms give exactly P A(n,k). For any other term put q=k-max(a,d)>=1. The preceding bounds give absolute coefficient <=2 A(n,k)(C sqrt(k/n))^q before multinomial multiplicity (ell<=q, c^d<=1). For fixed q there are at most two choices of dominant singular factor, binom(k,q) choices of the other positions, and at most 2^q assignments of those positions. Summing proves the stated error bound, including all-H and c=0. The SET construction gives N=n![z^n]I^k/k!. Uniform Stirling for k<=n^(1/3) gives Gamma(n+k/2)/Gamma(n+1)=n^(k/2-1)(1+O((k^2+1)/n)). Since P>=2/3, the relative error follows, and the k=1 improvement follows directly from h_n/g_n=O(1/n).

For ordered sizes, unnormalized composition mass is the product of F coefficients (assign disjoint label sets to ordered components). Replace F by B. The total absolute difference is at most [w^n]((B+|H|)^k-B^k), with |H| the absolute-coefficient series. Expand each B power into G_+,G_-; every term has ell>=1, so the same coefficient bounds give O(A(n,k) k^(3/2)/sqrt(n)) in the subcritical regime. Also [w^n]B^k=P A(n,k)+O(A(n,k) k^(3/2)/sqrt(n)) by the H=0 expansion. Normalization therefore gives the TV assertion. Product g_j weights normalized by A(n,k) are exactly the Dirichlet-multinomial law (beta integral); c=1/3 gives the extra parity weights.

For fixed k, the multinomial mixture representation gives convergence of proportions to Dirichlet. On compact subsets of the open simplex, g_j~1/sqrt(pi j) uniformly. Riemann sums with mesh 2/n in each compatible parity coset yield the same Dirichlet integral multiplied by 2^{-(k-1)}. Boundary mass is arbitrarily small since the unweighted Dirichlet limit has no boundary mass and the fixed-k parity weights are bounded above and below. Hence before tilting, parity is asymptotically uniform on the 2^(k-1) compatible vectors independent of proportions; after tilting, odd/even weights 4/3 versus 2/3 give Bernoulli(2/3) conditioned on total parity. For k=1 both proportions and parity are deterministic. QED.

## Evidence and next decision
[Exact BigInt diagnostic](../sims/subcritical_components_director.js): 37,440 mixed coefficient inequalities and 1,472 adjacent exponent ratio inequalities PASS in actual Code Mode replay at 16:19:35Z. No computation is a premise. No Lean formalization; independent proof and scoped novelty reviews remain. Next: the interior scale is covered already; investigate uniform exact counts and profiles for k/n^(1/3)->infinity, especially k/n bounded away from 0 and 1, or marked sparse component counts.
