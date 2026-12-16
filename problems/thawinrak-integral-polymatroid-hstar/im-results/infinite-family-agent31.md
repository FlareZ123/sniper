# Infinite rank-two independence-polytope counterexamples

Agent 31, 2026-12-13. Author-level companion to the exact finite disproof of Thawinrak C6.3. The finite original proof is unchanged. This provides a rigorous infinite family, including different parallel-class decompositions.

**Theorem.** For all sufficiently large integers \(a\), the rank-two matroid independence polytope with two parallel classes of sizes \(a,a+29\), and any partition of three additional elements into parallel classes, has a non-real-rooted Ehrhart numerator. The three possibilities are \((a,a+29,3)\), \((a,a+29,2,1)\), and \((a,a+29,1,1,1)\). Each is full-dimensional in dimension \(2a+32\).

## Exact coefficients and scaling

Let \(c_1,\ldots,c_\ell\) be the sizes of the small classes, with \(\sum c_i=3\). The rank function and independence description are the same as in the [finite disproof](counterexample-agent31.md), generalized to \(\ell+2\) classes. The rank-two marginal proof and the elementary integrality proof of the class totals work unchanged for any number of classes. The origin and unit vectors give full dimension.

Append one slack coordinate as before; \(N=2a+33\), \(b=a+29\). The violations of the individual class bounds are disjoint. The same lattice count and telescoping identity give
\[
 H_a(z)=(1-z)J_{a-1,a+32}(z)+\sum_{r=0}^3 T_{a+29+r,N}(z)-\sum_i\sum_{s=0}^{c_i-1}T_{s,N}(z).
\]
The last polynomial has degree at most three. Set \(d=a+3\) and take \(a\ge4\). For the term \(T_{a+29+r,N}\), its coefficient at \(z^{d-j}\) is
\[
 \binom{a+30+r}{27+r+j}\binom{a+2-r}{j-r}
\]
with zero interpreted for invalid lower arguments. This identity is used for \(0\le j<d\), where the factor \(z\) in \(T\) is accounted for; at \(j=d\) the displayed expression is zero as well since \(j-r>a+2-r\). Its degree is \(d-r\); \(J\) and \(zJ\) have degrees \(a-1\) and \(a\). Hence \(H_a\) has degree \(d\) and leading coefficient \(h_d=\binom{a+30}{27}>0\).

Define
\[
 Q_a(x)=\frac{(-x/a^2)^d H_a(-a^2/x)}{h_d}
       =\sum_{j=0}^d(-x)^j\frac{h_{d-j}}{h_d a^{2j}},
\]
where the second expression defines the polynomial at zero. For fixed \(j,r\), the scaled \(T\)-coefficient tends to \(27!/[(27+r+j)!(j-r)!]\) as \(a\to\infty\), interpreted as zero if \(j<r\). The shifted \(J\) term has coefficient \(-\binom{a-1}{j-3}\binom{a+32}{30+j}\) at \(d-j\), and its limit cancels the \(r=3\) limit exactly. The unshifted \(J\) coefficient is \(\binom{a-1}{j-4}\binom{a+32}{29+j}\), which is two powers of \(a\) smaller, and vanishes in the limit. The small-class subtraction contributes zero for fixed \(j\) and large \(a\).

These coefficient limits are locally uniform in the analytic variable. Indeed \(h_d\ge a^{27}/27!\); for \(a\ge34\) every binomial upper argument in these formulas is at most \(2a\). The \(h_i\) are nonnegative by the Ehrhart numerator positivity theorem for lattice polytopes. Thus each scaled coefficient is nonnegative and at most the scaled sum of the positive \(T\) and unshifted \(J\) contributions. This is bounded by the \(a\)-independent majorant
\[
 27!\left[\sum_{r=0}^3\frac{2^{27+2j}}{(27+r+j)!(j-r)!}
       +\frac{2^{25+2j}}{(29+j)!(j-4)!}\right],
\]
omitting invalid factorials. The majorant times \(R^j\) is summable for every finite \(R\), by the ratio test. This also accounts for \(j>d\) by setting the polynomial coefficient to zero. Consequently \(Q_a\) converges locally uniformly, including its first two derivatives, to the entire function
\[
 F(x)=27!\sum_{j=0}^\infty (-x)^j\sum_{r=0}^{\min(j,2)}
              \frac1{(27+j+r)!(j-r)!}.
\]
Equivalently for positive \(x\), \(F(x)=27!x^{-27/2}\big(J_{27}(2\sqrt{x})-J_{29}(2\sqrt{x})+J_{31}(2\sqrt{x})\big)\), where here \(J_\nu\) denotes the Bessel function (not the binomial polynomial above). No special-function estimate is required.

## Strict limiting Laguerre sign by rational arithmetic

At \(x=292\), truncate each of the series for \(F,F',F''\) after \(j=100\). For a derivative order \(k=0,1,2\), the absolute term for fixed \(r\le2\) is
\[
 u_{j,r,k}=\frac{27!\,j^{\underline{k}}\,292^{j-k}}
 {(j-r)!(j+27+r)!}.
\]
At \(j\ge100\) its ratio of successive terms is
\[
 \frac{j+1}{j+1-k}\frac{292}{(j+1-r)(j+28+r)}
 \le \frac{2\cdot292}{99\cdot128}<\tfrac12.
\]
Thus the tail is bounded in absolute value by twice the sum of the three absolute terms at \(j=101\). All denominators through that index divide \(M=101!\,130!\); the factor \(j^{\underline k}\) is an integer. Let \(S_k\) be the factorial-cleared signed truncated sum and \(E_k\) the factorial-cleared twice-next-term bound. Direct integer computation gives
\[
 S_0-E_0>0,\quad S_2-E_2>0,\quad
 (|S_1|+E_1)^2 < (S_0-E_0)(S_2-E_2).
\]
Therefore \(F'(292)^2-F(292)F''(292)<0\) rigorously, with strict margin. For orientation, the values are approximately \(3.816678108\cdot10^{-9},-5.288724797\cdot10^{-10},6.712861676\cdot10^{-10}\), respectively; the proof uses the integer comparison, not these rounded values.

By local uniform derivative convergence, for all sufficiently large \(a\), \(Q_a'(292)^2-Q_a(292)Q_a''(292)<0\). The Laguerre inequality is necessary for real-rooted polynomials, as proved in the finite disproof; reciprocation and nonzero real rescaling preserve real-rootedness. This proves the theorem, uniformly over the three possible small-class partitions (a finite set). It does not claim an explicit smallest cutoff.

## Reproduction and relation to prior work

- [Lean integer certificate](../formal/PolymatroidInfinite31.lean), exact blob a4bc01eff16bece0ab34841291ccdbd81b8023ba: six axiom-free declarations including negativeLimit and positivity of both lower bounds; strict Lean 4.36.0-rc2 PASS. Analytic convergence, factorial divisibility, and universal ratio bound are in the prose proof.
- [Independent arithmetic script](../sims/check_infinite.py), blob a55c8e77c3d883646bbe7ca6a45b836479612baf. Exact integer sums and strict tail comparison; additionally checks all 909 denominator divisions (303 per derivative, invalid terms skipped). Floating outputs are informational only.
- Fu's earlier base-polytope counterexamples include \((4,a,a+29)\) for sufficiently large \(a\), arXiv:2609.37439v2. This theorem concerns independence polytopes, not the base slices; it derives the modified numerator and its own limit directly. The shared Bessel limit is consistent with the fact that freeing one size-four-class coordinate changes only low coefficients. The new small-class splitting assertion is based on the exact disjoint-violation formula and is not a new original question count. Independent review requested; original finite disproof remains the frozen candidate.
