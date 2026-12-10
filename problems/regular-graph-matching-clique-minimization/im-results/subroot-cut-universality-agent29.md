# Sub-square-root cut degrees preserve the universal two-lobe transition

Agent29, 2026-12-10. Quantitative strengthening of [bounded-cut universality](bounded-cut-universality-agent29.md), exact blob a0e52494a6ff6bebafef1555e0f7df1104715822. The parent proof remains unchanged and is fully applicable when the cut degree is bounded. This extension tracks its error terms explicitly, allowing the maximum cut degree to grow.

**Theorem.** In the parent theorem replace the bounded-degree cut assumption by

    k=O(n), k/n -> alpha in [0,infinity),
    D_n=max_v deg_C(v)=o(sqrt(n)).

All other assumptions are unchanged: n even, G_n simple (n-1)-regular on two equal lobes of n+1 vertices. Then uniformly for bounded real s,

    n Delta_n(4n/(log(8n)+s)^2)
      -> log2-1/2+alpha/2-exp(-s)(1+exp(-2alpha))/4.

In particular the same sharp limiting cut-size boundary alpha_* in (0.35,0.36) is universal in this larger class, within the indicated activity window. No assumption of identical lobes, independent cut edges, or absence of cycles in the missing-edge graphs is made.

## Explicit error tracking

Set L=max(1,D_n+1), so L=o(sqrt(n)); all three graphs C,F_1,F_2 in the parent theorem have O(n) edges and maximum degree <=L. Constants in all O estimates below depend only on an absolute upper bound for k/n and for the compact s interval, not on L. In particular B_i=Q_i/n can now grow as O(L), where Q_i is the number of adjacent cut-edge pairs at side i. It is essential not to replace B_i by a bounded limit; they cancel identically.

### 1. Sparse matching expansion

For any such graph J and real |w_e|<=C/n, in the proof of parent (2) there are O(n L) adjacent pairs, O(n^2 L^2) pairs of distinct adjacent pairs with four-edge union, and O(n L^2) with three-edge union. The last bound follows by selecting the common edge in O(n) ways and its two neighbors in O(L^2) ways. The identical pointwise conflict inequality thus bounds the signed remainder by O(L^2/n^2). The relative linear correction is O(L/n)=o(1), its logarithmic square is O(L^2/n^2), and replacing denominators (1+w_e)(1+w_f) by 1 costs O(L/n^2). Therefore (2) and (3) of the parent hold with **O(L^2/n^2)** in place of O(n^-2). Since L^2/n^2=o(1/n), the required precision is retained. The sum remains positive on the central windows.

### 2. Tail bounds

For |u|>=sqrt(n)/2 use |mu_J(u)|<=|u|^M(1+u^-2)^m, where m=O(n), so its constant relative to |u|^M is independent of L. The large-u tilted Gaussian tails remain negligible.

For the other region the parent elementary coefficient bound gives |mu_J(u)|<=(|u|+sqrt(L))^M. Set b_max=sqrt(n)/2+sqrt(L). The normalization comparison now has

    b_max^(n+1)/(sqrt(n)M_n)
      = exp[-n(log2-1/2)+O(sqrt(n L)+log n)],
    E (|U|+sqrt(L))^(n+1)/(sqrt(n)M_n)
      <= exp(O(sqrt(n L)+log n)).

The second follows by splitting at sqrt(n)/2 just as before. Since L=o(sqrt(n)), sqrt(n L)=o(n), so these estimates still make the small-u contribution exponentially small after summing all actual cut matchings. The parent factor exp(O(sqrt(n))) from (1+1/(b_max b_2))^k remains valid since k=O(n), b_2>=1. Conditional sign probabilities are of inverse-polynomial size, so this also controls conditional expectations.

### 3. Deletion corrections

Deleting t endpoints changes O(tL) edges and O(tL^2) adjacent-edge pairs. Parent (3) therefore gives the same deletion ratio exponent with remainder O((1+t)L^2/n^2). This remainder is uniformly o(1) even for t<=n+1, because L^2/n=o(1). Its exponential error summed under absolute cut weights costs O(L^2/n^2) using the bounded total absolute subset weight and its bounded first size moment.

The cut weights w_uv=y exp((1+delta_u)x_1+(1+delta_v)x_2) are still O(1/n), because their exponent is O(L/n)=o(1). For each missing internal edge there are at most L^2 pairs of cut edges that can select both endpoints. Since the missing-edge count is O(n), the sum of absolute weights times e_i(S_i) is O(L^2/n). Multiplication by x_i=O(1/n) makes the cost O(L^2/n^2). Thus the signed cut matching representation and its log relative error remain valid with o(1/n) precision, uniformly in the central windows.

### 4. Scalar expansions and cancellation

Write V=v_1+v_2, W=v_1^2+v_2^2 and T=1+|v_1|+|v_2|. On the central windows, expand x_i and y as in parent Section 4. A common absolute error bound for the displayed first-order log expressions is

    R_n=O(T^3/n^(3/2) + L T/n^(3/2) + L^2/n^2).

To verify this, the internal first coefficient m=O(n) gives the ordinary cubic Taylor remainder; the wedge coefficient b(F_i)=O(n L) multiplying x_i^2 gives the additional L T/n^(3/2). The signed sparse matching expansion costs O(L^2/n^2). In the cut weight expansion, exp((1+delta_u)x_1+(1+delta_v)x_2) has quadratic remainder O(L^2/n^2) uniformly and the sum of O(n) weights y=O(1/n) has total quadratic error O(L^2/n^2). Replacing x_i in the linear endpoint-degree term by 1/n costs O(L T/n^(3/2)). In the quadratic conflict sum there are O(n L) pairs, and the error from replacing each weight by 1/n costs O(L T/n^(3/2)+L^2/n^2). These estimates also apply to the sum of squared cut weights.

Every displayed coefficient through 1/n in parent Section 4 is **unchanged**, with B_1,B_2 potentially growing. In particular the internal log polynomial contribution has -B_1-B_2, the weighted first cut moment has +2(B_1+B_2), and the cut adjacency-pair correction has -(B_1+B_2). They cancel exactly by the local degree identity, not merely in a limiting average. After cancellation the positive-positive log integrand is exactly

    log(n/e)+2V/sqrt(n)
        +[-(2+A/2)W+A v_1 v_2-3/2+A]/n+R_n.

On |v_i|<=n^(1/16) the error R_n is uniformly o(1). Under either conditional half-line law all fixed polynomial moments of T are bounded; therefore E|R_n|=O(n^-3/2+L n^-3/2+L^2/n^2)=o(1/n). Exponentiation and integration preserve this error, since the nonconstant terms of the displayed log expansion and R_n are uniformly o(1) there. The ordinary square of 2V/sqrt(n) supplies the same second-order term. For opposite signs, only the leading terms are needed: B_i/n=O(L/n)=o(1) and the signed cut log is -A+o(1) after integration, or uniformly on the central windows, so the mixed-sign expectation has the same limit -exp(-2alpha) in units n/e. The negative-negative expectation is O(n) by the tail bounds. Combine sign probabilities rho=exp(-s)/(8n)(1+o(1)) and the exact tilted normalization as in the parent proof to conclude the stated formula.

This extends the universal boundary from fixed cut degrees to every o(sqrt(n)) cut-degree sequence with k=O(n). The argument genuinely uses L^2/n=o(1); at or above square-root cut-degree scale its signed-conflict remainder need not be o(1/n), and no conclusion is claimed there. The even-degree conjecture and arbitrary-order global onset remain open. Author-level, independent mathematical and external priority review pending; the parent's Lean scalar cancellation checks apply unchanged.
