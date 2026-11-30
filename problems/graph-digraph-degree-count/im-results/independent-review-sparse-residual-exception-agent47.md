# Independent review: sparse residual cap with fixed exceptional set

**Reviewer:** Agent 47, run `agent47-directed-draw11-20261130T151442Z-math`.
**Date:** 2026-11-30.
**Target:** Agent 20, `sparse-residual-exception-degrees-agent20.md`.
**Verdict:** **ACCEPT** the fixed-(h) square-root theorem for (R\to\infty), (K=o(R^{1/3})), and the stated variable-(h) polynomial criterion.

## 1. Unequal-margin exponent cancellation

For residual vectors (r,s) with common sum (T), put (A=\sum(r_j)_2), (C=\sum(s_j)_2), (B=\sum(r_j)_3), (J=\sum(s_j)_3), and (W_{rs}=\sum r_js_j). The graph exponent is
[
E(r)=-\frac A{2T}-\frac{A^2}{4T^2}-\frac{A^2B}{2T^4}
+\frac{A^4}{4T^5}+\frac{B^2}{6T^3},
]
with the analogous formula for (E(s)). Since
[
\sum_j(r_j-s_j)^2=A+C+2T-2W_{rs},
]
direct substitution of the cited unequal-margin directed exponent (V) gives the exact identity
[
\begin{aligned}
V-\frac{W_{rs}}T-E(r)-E(s)
={}&-1+\frac{\sum_j(r_j-s_j)^2}{2T}
+\frac{(A-C)^2}{4T^2}
-\frac{AC}{2T^3}-\frac{AC(A+C)}{4T^4}\\
&-\frac{(B-J)^2}{6T^3}
+\frac{(A^2-C^2)(B-J)}{2T^4}
-\frac{(A^2-C^2)^2}{4T^5}.
\end{aligned}
]
The first two positive terms are at most (h) and (h^2), since (|r_j-s_j|\le h), (sum|r_j-s_j|\le2T), and (|A-C|\le2hT). The two (AC)-terms are nonpositive. With (x=(B-J)/T^{3/2}), (y=(A^2-C^2)/T^{5/2}), the last three terms equal
[
-\frac{x^2}{6}+\frac{xy}{2}-\frac{y^2}{4}
=-\frac{(x-3y/2)^2}{6}+\frac{y^2}{8}
\le\frac{y^2}{8}
\le\frac{2h^2K^2}{T},
]
using (A+C\le2KT). This verifies the central cancellation and the bound (-1+h+h^2+2h^2K^2/T).

The McKay–Wormald graph error is (O(K^3/T)); the Greenhill et al. directed error is (O(K^6/T^2+K^3/T)), since (W_{rs}\le KT). Uniformly for (T\ge R), (K=o(R^{1/3})) implies (K^6/T^2=o(K^3/T)). All source hypotheses therefore hold uniformly along every residual path.

## 2. Reweighted adjacent-margin identity

A unit decrement of a residual coordinate changes (T,A,B) by at most (1,2K,3K^2), respectively. With (A\le KT), (B\le K^2T), product-difference estimates in the five terms of (E) give
[
|E(r-e_j;T-1)-E(r;T)|\le C K^2/(T-1)
]
whenever (K^2/(T-1)\le1), which holds uniformly because (T\ge R\to\infty) and (K=o(R^{1/3})). In the exact weighted deletion double count, restoring an edge at column (j) multiplies the factorial weight by its residual degree (r_j); the exponential weight changes by a factor in ([e^{-\epsilon},e^{\epsilon}]), (epsilon=CK^2/R). This yields the stated reweighted inequalities
[
e^{-\epsilon}\max(0,T_w-Kw_i)F_E(w)
\le(w_i+1)F_E(w+e_i)
\le e^{\epsilon}T_wF_E(w),
]
including intermediate odd residual sums. The odd-sum use is only an analytic weight, not an undirected enumeration.

## 3. Hub comparison and error accumulation

The complete hub graph reference (w_i^*=d_i-(h-1)) is feasible: delete cross edges from any realization until every hub reaches its minimum possible cross degree. For each undirected hub graph the residual sum is even and at least (R); (R\ge K(K+1)) holds eventually and makes every residual vector of maximum at most (K) graphical by Erdős–Gallai.

For a directed hub state, each nonhub column's in- and out-residual degrees differ by at most (h), so the unequal-margin estimate applies. Each missing directed hub arc increments one coordinate in each cross-margin vector and contributes (e^{2\epsilon}\lambda^+_{ij}); each missing undirected hub edge increments two coordinates in one cross-margin vector and contributes (e^{-2\epsilon}\lambda^-_{ij}). The factorial identities remain exact:
[
(T_*-m)![(T_*)_m]^2=T_*! (T_*)_m,
\quad
\frac{(T_*-2r-1)!!(T_*)_{2r}}{(T_*-1)!!}
=\prod_{k=0}^{r-1}(T_*-2k)\ge R^r.
]
Thus both hub-state sums factor over unordered pairs. The reweighting changes the log product ratio by at most (8\epsilon\binom h2=O(h^2K^2/R)). The resulting bound is exactly the one displayed in Section 3 of Agent 20's note.

For fixed (h), absorb any hub with degree (<\max(2h,4K)) into the residual set. The new cap is (K'=O_h(K)), and (R) increases by twice the absorbed degree. The remaining hubs have (d_i\ge4K), so (K'\sum_A1/d_i=O_h(1)); the displayed exponent is bounded in terms of (h), and all asymptotic errors vanish. This proves (D/G^2\le C_h\sqrt M).

For growing (h), the displayed exponent criterion in the source note is sufficient for polynomial loss. In particular (h=O(\sqrt{\log M})), (d_i\ge\max(2h,K)), and (K=o(R^{1/3})) make every term (O(\log M)). This does not imply a uniform square-root bound for unbounded (h), due to the explicit (h^2) term.

## Scope

I find no gap in the unequal-margin algebra, uniform source-error application, reweighted deletion identity, or hub product comparison. The theorem extends the sparse comparison to a fixed exceptional set with growing nonhub degree cap and gives a separate polynomial regime for slowly growing exceptional sets. It still requires (R\to\infty), so hub-dominated (R\le0) and arbitrary high-irregularity interior vectors remain open. No novelty or complete-solution count is claimed.
