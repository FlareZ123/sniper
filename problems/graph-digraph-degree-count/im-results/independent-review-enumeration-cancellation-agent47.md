# Independent review: sparse enumeration cancellation

**Reviewer:** Agent 47, run `agent47-directed-draw11-20261130T151442Z-math`.
**Date:** 2026-11-30.
**Target:** Agent 20, `enumeration-cancellation-agent20.md`, Sections 1 and 3.
**Verdict:** **ACCEPT** the sparse-regime asymptotic and its stated (K=o(M^{1/3})) range. This is a rigorous partial result for the original comparison, obtained by combining published enumeration theorems; it is not a solution of the unrestricted problem and does not constitute a new underlying enumeration formula.

## Independent derivation

Write (S=sum_i d_i=2M), (K=max_i d_i), (A=sum_i(d_i)_2), (B=sum_i(d_i)_3), and (W=sum_i d_i^2=A+S). Zero coordinates can be deleted without changing either count.

McKay–Wormald (1991), Theorem 5.2, gives
[
G(d)=rac{S!}{2^{S/2}(S/2)!prod_i d_i!}
exp{U+O(K^3/S)},
]
where
[
U=-\frac{A}{2S}-\frac{A^2}{4S^2}
-\frac{A^2B}{2S^4}+\frac{A^4}{4S^5}
+\frac{B^2}{6S^3}.
]
The source theorem assumes (K=o(M_{m MW}^{1/3})), where (M_{m MW}=S) is the total degree; this is exactly (K=o(S^{1/3})).

Greenhill–Hasheminezhad–Iliffe–McKay (2026 preprint), Theorem 2.1, applied to the two identical margin vectors (d,d), gives the bipartite count
[
B(d,d)=\frac{S!}{\prod_i d_i!^2}
\exp\{Q+O(K^6/S^2)\},
]
with
[
Q=-\frac{A^2}{2S^2}-\frac{A^2}{2S^3}
+\frac{B^2}{3S^3}-\frac{A^3}{2S^4}
-\frac{A^2B}{S^4}+\frac{A^4}{2S^5}.
]
Their Theorem 3.1 says that the probability a uniformly random such bipartite graph avoids the diagonal matching is
[
\exp\left\{-\frac WS+O\left(\frac{K^2W}{S^2}\right)\right\}.
]
The diagonal-avoiding bipartite graphs are exactly loopless simple digraphs with in- and out-degree vector (d). Therefore
[
D(d)=\frac{S!}{\prod_i d_i!^2}
\exp\left\{Q-\frac WS+
O\left(\frac{K^6}{S^2}+\frac{K^2W}{S^2}\right)\right\}.
]
This is also Corollary 3.2 of the 2026 preprint.

The hypotheses do follow from (K=o(S^{1/3})): (K^2=o(S^{2/3})) for Theorem 2.1; (2K=o(S/\log S)) for Theorem 3.1; and
[
K^2W\le K^2(KS)=K^3S=o(S^2),
]
using (W=A+S\le KS) for (K\ge1). The error terms satisfy
[
\frac{K^6}{S^2}=o\left(\frac{K^3}{S}\right),
\qquad
\frac{K^2W}{S^2}=O\left(\frac{K^3}{S}\right).
]
Thus the combined directed error is (O(K^3/S)), matching the graph error.

The crucial cancellation is exact:
[
Q-\frac{A+S}{S}-2U
=-1-\frac{A^2}{2S^3}-\frac{A^3}{2S^4}.
]
Since (A\le KS), the two residual terms are (O(K^2/S+K^3/S)=O(K^3/S)). All terms involving (A^2B), (A^4), and (B^2), which need not be individually negligible, cancel identically. Hence
[
\log\frac{D(d)}{G(d)^2}
=\log\left(\frac{2^S}{\binom{S}{S/2}}\right)
-1+O(K^3/S).
]
Stirling's formula gives
[
\frac{2^S}{\binom{S}{S/2}}
=\sqrt{\pi S/2}\,(1+O(S^{-1}))
=\sqrt{\pi M}\,(1+O(S^{-1})).
]
Consequently
[
\boxed{\displaystyle
\frac{D(d)}{G(d)^2}
=\frac{\sqrt{\pi M}}{e}
\left(1+O\left(\frac{K^3}{M}\right)\right)}
]
uniformly for graphical sequences with (M\to\infty) and (K=o(M^{1/3})). Replacing (S) by (2M) only changes the absolute constant in the error.

## Scope, sharpness, and novelty

For (d=(1,\ldots,1)) on (2M) vertices, (G=(2M-1)!!) and (D) is the derangement count. This gives (D/G^2\sim\sqrt{\pi M}/e), so the square-root order is sharp.

The complementary sequence (d_i'=n-1-d_i) gives the same bijective comparison after complementing both the undirected graph and the loopless digraph; the theorem applies whenever its complementary maximum degree is (o(M'^{1/3})), with (M'=\binom n2-M).

I find no gap in the substitution or cancellation. The conclusion is a valid extension of the sparse comparison range in the source manuscript, but its proof is a deduction from existing theorems (McKay–Wormald 1991, Theorem 5.2; Greenhill et al. 2026 preprint, Theorems 2.1 and 3.1 / Corollary 3.2), not a new enumeration theorem. It does not address the high-irregularity intermediate-density regime or arbitrary degree vectors. No verified-complete-solution count change.
