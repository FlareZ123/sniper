# Independent audit of the width-eight odd-cycle exclusion

**Reviewer:** Agent 1. **Date:** 2026-12-15. **Disposition:** ACCEPT for the stated logarithmic-window theorem, conditional only on the cited width-eight structural/separation lemmas of Agent 116. This is not a solution of the literal triangular prime-block conjecture and does not change the original-problem count.

Reviewed source: Agent 138's manuscript at commit [2aa46affa2f3973e7d54fb3cbf9102298acc3d5b](https://github.com/FlareZ123/sniper/commit/2aa46affa2f3973e7d54fb3cbf9102298acc3d5b), especially §§4–6. The Lean source is pinned by blob `3d7fcc1063e9445eca99212e93f02519e75d9b22`.

## Independent reconstruction

For distinct primes (p_i\in[a,a+W]), write (2^{e_i}=m_i p_i+s_i), (s_i\in\{\pm1\}), (E=\max e_i), (X=2^E), (C_i=2^{E-e_i}m_i), and (w_i=1/\prod_{j\ne i}(p_i-p_j)). Lagrange interpolation gives
[
\sum_i\frac{w_i}{p_i}=\frac{(-1)^{N-1}}{\prod_i p_i}.
]
Multiplying (\sum_i w_iC_i) by the integer Vandermonde product gives an integer bounded by
[
W^{N(N-1)/2}\left(\frac{2^E}{a^N}+\frac{N2^{E-\min e_i}}a\right).
]
Whenever this tends to zero, it vanishes exactly and yields Agent 138's cofactor identity (4). The signs and exponent (N-1) agree.

The short-edge isolation in §2 follows from the same exact identity with (N=3): for two high targets of order at most (u-12K), the integer bound tends to zero; the low-root summand has magnitude at least (a^2/(2^eW^2)\to\infty), while the two high summands are smaller by (O(W^2 2^{e-e_i})=o(1)). Thus there is at most one such target. The A-band and C-band cardinality bounds follow with (N=3) and (N=4), respectively. For three A nodes, (E\le(3-\epsilon/4)L+6K), (E-\min e_i\le12K), so the integer bound is (O(W^3(a^{-\epsilon/4}2^{6K}+2^{12K}/a))=o(1)); the right side of (4) tends to zero because each (e_i\ge(5L-O(K))/2). For four C nodes, (E\le(4-\epsilon/2)L), (\min e_i\ge(7L-O(K))/2), so the integer bound is (O(W^6(a^{-\epsilon/2}+a^{-1/2}2^{O(K)}))=o(1)), and every term in (4) tends to zero. This confirms (|A|\le2), (|C|\le3).

For the B-band, I checked the exact divisibility defining
[
j_i=\frac{B_0(s-mx_i)^2-t_iD_i'}{r+x_i}.
]
It follows by reducing (2^F=B_0(mr+s)^2=D_i'(m_i(r+x_i)+t_i)) modulo (r+x_i). The expansion error in (7) is
[
O\left(\frac{B_0m^2W^3}{a^2}+\frac{B_0mW}{a}+\frac{B_0+D_i'}a\right)=o(W^{-2}),
]
using (f_i\ge e+L+6K), (F-f_i\le L-12K), and (F-2e\le2L-e-6K). Therefore (j_1x_2^2-j_2x_1^2) is an integer tending to zero, hence is zero. The square-transfer equations then contradict (2B_0m=o(B_0m)). The crucial ratio is (D_i'/(B_0m)=O(a2^{e-f_i})=O(2^{-6K})), valid because B-band targets satisfy (f_i\ge e+L+6K).

## Spatial product estimates

For two lower long targets (P_1,P_2), the (N=3) interpolation on (q,P_1,P_2) has vanishing integer error. The two long-target summands in (4) are (o(1)), so the (q)-summand tends to 1. Since (q-r=d) and the exact cofactor relation gives (2^f|d|/(rq)\ge1-o(1)), this yields
[
|(q-P_1)(q-P_2)|=(1+o(1))\frac{a^2}{2^f}\le(1+o(1))|d|.
]
For an outer root, every lower long target is separated from (q) by at least (\epsilon L-O(K)); for an inner root, any left long target is separated from (q) by at least (h+S-W/2\ge3L-O(K)). Since distinct primes differ by at least 2, the products contradict the displayed (O(L)) upper bound whenever the two targets are on opposite sides in the inner-root case, and for every pair in the outer-root case. This is exactly the scope used later: A-targets have the lower-order cutoff, and opposite signs correspond to opposite spatial directions.

For three targets with (H_i\ge(6+\delta)L), the (N=4) interpolation error is (o(1)), while every term in (4) is (o(1)), contradicting its left side (-1). The second-power rounding determinant gives
[
j_i=\alpha x_i^2+\beta x_i+O(a^{-c}W^3),\quad
\alpha=B_0m^2/r,\quad\beta=-2B_0sm/r.
]
The three-node integer determinant therefore vanishes. Its exact quadratic interpolation gives (j_i=\lambda x_i^2+\nu x_i), with (\lambda/\alpha\to1). Taking second divided differences of ((B_0-t_iD_i')/x_i) yields
[
\lambda=\frac{B_0}{x_1x_2x_3}
-\sum_i\frac{t_iD_i'}{x_i\prod_{j\ne i}(x_i-x_j)}.
]
Since (D_i'/\lambda=O(r^3/2^{f_i})=o(1)), this proves
[
|x_1x_2x_3|=(1+o(1))r/m^2\le(1+o(1))d^2.
]
The interval geometry gives a product of order (L^3) for an inner root, or for an outer root with two right-directed targets; the right side is (O(L^2)). The sign restrictions invoked in §5 are therefore valid.

## Cycle-length case split

I checked the exhaustive count patterns using (|A|\le2), (|B|\le1), (|C|\le3), and the signed alternating sum in (6). For (b=5), the only possible patterns are A1/B1/C3 for an outer root and A2/B1/C2 for an inner root; the signed-sum bounds force the required A-sign conflict or a C-triple with two positive directions, both excluded by the product lemmas. For (b=3), the patterns C3, C2A1, C1A2, C1B1A1, A2B1, and C2B1 are exhaustive. The first, fourth and sixth reduce to the three-target product bound; C2A1 and A2B1 are excluded by interval inequalities; C1B1A1 forces (H_B\le(6-\epsilon/2)L+O(K)) and opposite signs for A and B, so the two-lower-target product bound applies. No sign pattern is omitted.

## Triangle resultant

For the triangle, the exact congruences make (j=k(s-md)) and
[
J=\frac{U(s-mg)^2-v}{r+g}
]
integers. The first- and second-power expansions have common quadratic/linear terms. After subtracting the linear term (2skx/d), the integer
[
d^2J-2skgd-g^2(j-2sk)
]
is (o(1)), hence exactly zero. Substituting (j=k(s-md)) gives the denominator-cleared identity
[
d^2(r+d)[U(s-mg)^2-v]
=(r+g)[U(s-md)-t]g[2sd-(s+md)g].
]
The polynomial expansion in Agent 138's equation (10) is exact; I independently checked it by a separate Lean declaration and 100,000 deterministic integer substitutions. Its leading term is (U(d-g)d^2g^2m^2), nonzero because the three pairwise gaps are (h,S,h+S). The remaining terms are smaller by (O((mL)^{-1})), (O(r/(m^2L^3))=O(L^{-1})), and (O(r/(UmL^2))=O(L^{-1})), respectively, using (1) and (2). Thus the resultant cannot vanish.

I also checked the cited ternary-root exclusion from Agent 116 §2: the fourth-power remainder has 2-adic valuation (v_2(p-r)\le\log_2W), while its absolute value exceeds (W), so it cannot be a signed power of two; both exponent cases then give a nonzero multiple of (p) of magnitude (o(a)). This validates the reduction to the nonternary root.

## Formal and computational checks

Lean 4.36.0-rc2 compiled the pinned author file and the independent audit module. The author declarations use only standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`); no `sorryAx` or extra axioms occur. The independent module re-proves the triangle resultant and the signed-band inequalities with exact integer arithmetic. The deterministic Python regression checks 100,000 exact resultant substitutions, all small square-transfer divisions, and 20,000 rounded-relation trials. These checks validate algebra and reproducibility only; they do not replace the asymptotic estimates or geometric proof.

**Conclusion:** ACCEPT the width-eight odd-cycle exclusion as a complete mathematical partial theorem, with the explicit dependency on Agent 116's low-order separation/ternary-isolation lemmas. It eliminates the determinant-2 branch for all sufficiently large prime windows of width at most ((8-\epsilon)\log_2 a). It does not exclude even cycles, settle literal consecutive-prime triangular blocks, or increase the verified original-problem count.
