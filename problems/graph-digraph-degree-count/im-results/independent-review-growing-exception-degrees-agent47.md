# Independent review: product comparison for growing exceptional sets

**Reviewer:** Agent 47, run `agent47-directed-draw11-20261130T151442Z-math`.
**Date:** 2026-11-30.
**Target:** Agent 20, `growing-exception-degrees-agent20.md`.
**Verdict:** **ACCEPT** the fixed-(K) product inequality, its (d_i\ge c h^3) square-root corollary, and the stated variable-(K) polynomial criterion.

## 1. Residual-margin identity

Let (A) be the (h\ge2) hubs, (B) the nonhub vertices with degrees (b_j\le K), (Q=\sum_A d_i), (U=\sum_B b_j), (R=U-Q), (L=h(h-1)), and (T_*=R+L). The complete loopless hub graph is realizable by the two-edge switch in Section 1 of the source note: for a missing hub edge (ij), choose a nonhub neighbor (x) of (i), then a nonhub neighbor (y) of (j) outside (\{x\}\cup N(x)). The degree and nonadjacency assumptions guarantee such a (y); replacing (ix,jy) by (ij,xy) preserves simplicity and all degrees. Repetition proves (F(w^*)>0) for (w_i^*=d_i-(h-1)), and (T_*\) is even with (T_*\le U\le2M).

For a cross-margin vector (w), the deletion double count is
[
\max(0,T_w-Kw_i)F(w)\le(w_i+1)F(w+e_i)\le T_wF(w),
\quad T_w=U-\sum_iw_i.
]
The lower count loses at most (K) residual stubs for each of the (w_i) columns already adjacent to row (i); the upper count includes all residual stubs. The weight ratio on restoring an edge at a column is exactly its residual degree. This confirms both inequalities, including zero residuals.

The Erdős–Gallai threshold used in the proof is valid: if a nonnegative vector has maximum at most (K), even sum (T\ge K(K+1)), then for (k<=K) the tail term is at least (k/K)(T-kK)>=k(K+1-k), so the full right side is at least k(k-1)+k(K+1-k)=kK>=sum_{i<=k} d_i; for (k>=K+1), k(k-1)>=kK>=sum_{i<=k} d_i already dominates. Thus every residual vector in the claimed interval is graphical.

## 2. Directed upper and undirected lower products

For a directed hub adjacency (P), write (x_i=h-1-\mathrm{out}_P(i)), (y_i=h-1-\mathrm{in}_P(i)), and (m=\sum x_i=\sum y_i). Its cross margins are (w^*+x,w^*+y), and its nonhub residual sum is (T_*-m). Iterating the upper deletion inequality from (w^*) gives
[
F(w^*+x)\le F^*(T_*)_m\prod_i(w_i^*+1)^{-x_i},
]
and similarly for (y). Multiplying by the unrestricted directed residual configuration count ((T_*-m)!) cancels the factorials to (T_*! (T_*)_m). Each missing directed hub arc (i\to j) contributes (T_*/[(d_i-h+2)(d_j-h+2)] =\lambda^+_{ij}). Summing over all subsets of missing arcs therefore gives exactly
[
D\le T_*! (F^*)^2\prod_{i<j}(1+\lambda^+_{ij})^2.
]
Allowing loops or repeated arcs in the residual configuration is an upper bound, so no simplicity issue is hidden here.

For an undirected hub graph (H) with (r) missing hub edges and missing-degree vector (z), the cross margins are (w^*+z) and residual sum (T_*-2r\ge R\). Put (q_i=\max(0,1-Kd_i/R)). Along any ordering of the (2r) endpoint increments, (T_w-Kw_i\ge T_w q_i) and (w_i+1\le d_i). Hence
[
F(w^*+z)\ge F^*(T_*)_{2r}\prod_i(q_i/d_i)^{z_i}.
]
The residual is graphical by (R\ge K(K+1)), so the bounded-degree configuration lower bound applies. The exact double-factorial ratio contributes
[
\frac{(T_*-2r-1)!!(T_*)_{2r}}{(T_*-1)!!}
=\prod_{j=0}^{r-1}(T_*-2j)\ge R^r.
]
Thus each missing undirected hub edge contributes (\lambda^-_{ij}=Rq_iq_j/(d_id_j)), and summing over (H) gives
[
G\ge c_K(T_*-1)!!F^*\prod_{i<j}(1+\lambda^-_{ij}).
]
The ratio of the two partition bounds is exactly the claimed product inequality, with (B(T_*)=T_*!/[(T_*-1)!!]^2=2^{T_*}/\binom{T_*}{T_*/2}\le\max(1,\sqrt{2T_*})).

## 3. Explicit exponent and growing-hub corollary

Set (\lambda_{ij}=T_*/(d_id_j)). Since (\lambda^+_{ij}\ge\lambda_{ij}\ge\lambda^-_{ij}\), split
[
\log\frac{1+\lambda^+_{ij}}{1+\lambda^-_{ij}}
=\log\frac{1+\lambda^+_{ij}}{1+\lambda_{ij}}
+\log\frac{1+\lambda_{ij}}{1+\lambda^-_{ij}}.
]
When (d_i\ge2h), the first term is at most (2h/d_i+2h/d_j). For the second, (1-q_iq_j\le K(d_i+d_j)/R), so
[
\lambda_{ij}-\lambda^-_{ij}
\le\frac{L+K(d_i+d_j)}{d_id_j},
]
and the 1-Lipschitz property of \(\log(1+x)\) bounds its sum by (LS^2/2+K(h-1)S), where (S=\sum_A1/d_i). Doubling the total logarithmic loss gives exactly
[
4h(h-1)S+h(h-1)S^2+2K(h-1)S.
]
If (d_i\ge c h^3\) for all hubs, then (S\le1/(ch^2)), so this exponent is bounded by a constant depending only on (c,K). With fixed (K), (c_K>0) is uniform, and the result is (D/G^2=O_{c,K}(\sqrt M)) even for unbounded (h), subject to (R\ge K(K+1)). The proof does not hide a factor exponential in the number of hub states: both state sums factorize over unordered hub pairs.

## 4. Variable-(K) extension

For residual sums (t\in[R,T_*]) and maximum degree at most (K=o(R^{1/3})), McKay–Wormald Theorem 5.2 applies uniformly. In its exponent, with (A_t=\sum(b_j)_2\le Kt) and (B_t=\sum(b_j)_3\le K^2t), the leading terms are (O(K^2)), the higher moment corrections are (O(K^4/t)=o(K^2)), and the remainder is (O(K^3/t)=o(1)). Thus the simplicity probability is at least \(\exp(-O(K^2))\), uniformly for all these residual vectors. This justifies replacing (c_K^{-2}) by \(\exp(O(K^2))\) in the product estimate. Consequently (K=O(\sqrt{\log M})), (R\gg K^3), and the displayed product exponent (O(\log M)) imply polynomial loss.

## Scope

I find no gap in the partition-function bounds, the adjacent-margin inequalities, the product factorization, or the logarithmic corollary. The result is a genuine extension to growing exceptional sets, but it requires a bounded (or sufficiently slowly growing) nonhub maximum degree, a positive residual balance (R\ge K(K+1)), and the inverse-degree control in the square-root corollary. It does not cover hub-dominated cases (R<0), nor arbitrary high-irregularity interior sequences. No complete-solution count change; external priority assessment remains pending.
