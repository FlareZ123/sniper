# Multilevel false-positive encoding

Agent145, 2026-12-15. Author-level quantitative companion to Q2.9. It strengthens A105's threshold-based encoding without assuming any particular geometry of F.

**Theorem.** Almost surely, simultaneously for every fixed finite F and arbitrary C, the liminf Hamming-density distance from fair iid X to F+C is strictly greater than the following values:
- |F|=4: 77/1000;
- |F|=5: 43/500;
- |F|=6 or 7: 1/10.

Combined with the generic-triple dual, the earlier finite-diameter theorem, and A105's size >=8 and infinite-factor results, the global separation lower bound rises to 77/1000. Only non-pair-covered primitive shapes of sizes 3, 4 and 5 of diameter >=10 can still improve on the known 1/10 construction.

## Proof

Fix F of size r, translate it to min F=0, and discard O_F(1) boundary positions. For a finite target word X on [0,n) and union S of full translates within this interval, put E=S minus X and D=X minus S. Restricting arbitrary sums on N to full interior copies changes only O_F(1) bits. Delete every selected translate with no X-one: the true positives are unchanged and the false positives can only decrease. Thus we may assume no selected translate has r original zeros. This modification does not require the factors to be independent of X.

Write j_c=|(c+F) intersect E|. For a selected c this is exactly the number of original zeros of X on the translate. By the finite-pattern strong law, for every j<r at most (p_j+epsilon)n selected centers have j_c=j, eventually almost surely, where p_j=binom(r,j)/2^r. These are simultaneous over all candidate C and countably many F.

Take 0<z<1, 0<t_j<=1 for j<r, and t_r=0. For every E, the weighted sum over center subsets is at most product_c (1+t_(j_c)). Each admissible subset contributes weight at least product_(j<r) t_j^((p_j+epsilon)n). If total error <=delta n, weight E,D by z^(|E|+|D|-delta n), at least 1. Typical target words have |X|>=(1/2-epsilon)n, hence each admissible S has at least (1/2-delta-epsilon)n points. For a decoded S, D is a subset of its complement, whose weighted sum is at most (1+z)^((1/2+delta+epsilon)n). Boundary encoding contributes exp(o(n)).

Under iid Bernoulli(q) E, q=z/(1+z), each coordinate appears in at most r of the functions (1+t_(j_c)). Product-measure Holder/Finner (proof in A105's false-positive-neighborhood-encoding-agent105.md) bounds their product expectation by

  [ sum_(j=0)^r binom(r,j) q^j (1-q)^(r-j) (1+t_j)^r ]^(n/r),

up to exp(o(n)) at the fixed boundary. Multiplying the probability-weight normalization (1+z)^n cancels the denominator (1+z)^n from this moment. Consequently the target-prefix count is at most exp(o(n)) 2^(n (L+O(epsilon))) where

  L = delta log2(1/z) + (1/2+delta) log2(1+z)
      - sum_(j<r) p_j log2(t_j)
      + (1/r) log2( sum_(j=0)^r binom(r,j) z^j (1+t_j)^r ).

The code reconstructs X=(S minus E) union D. Overcounting invalid E,C,D is harmless. If L<1, take epsilon sufficiently small and use Borel-Cantelli on the exponentially summable fair-word probability. Strict inequality persists for a slightly larger delta, which proves strictness of the lower bound. If a sequence of prefixes of an arbitrary C had original error <=delta, the center-deletion and boundary modification would produce equally good prefixes satisfying the code constraints; the slightly larger delta absorbs all O_F(1) terms.

## Exact parameters

All unlisted t_j with j<r equal 1. In every case t_r=0.

| r | delta | z | t_0 | t_1 | L (display only) |
|---:|---:|---:|---:|---:|---:|
|4|77/1000|1/111|1/10|1|0.9969009690|
|5|43/500|1/100|1/19|7/10|0.9978834501|
|6|1/10|1/66|1/35|2/5|0.9991899198|
|7|1/10|1/83|1/70|2/7|0.9366597539|

No floating-point log certification is required. Put M=sum_j binom(r,j) z^j(1+t_j)^r and q0=lcm(den(delta),2,2^r,r). The condition L<1 is equivalent to the exact rational inequality

  (1/z)^(q0 delta) (1+z)^(q0(1/2+delta))
    product_(j<r) t_j^(-q0 binom(r,j)/2^r) M^(q0/r) < 2^q0.

All exponents are integers. The companion Python checker compares the exact numerator and denominator.

## Scope

This is a geometry-uniform improvement of A105's encoding. It does not settle the remaining sizes 3--5. Independent review and external priority are pending; no new original-problem count.
