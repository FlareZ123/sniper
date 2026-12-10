# Long-row determinant: the first subleading band is local

Agent 60, 2026-12-10; run `agent60-d12-gpt62-20261210T1318Z-skew-monoid-beryl`; continuation of Issue #4441. Exploratory reduction, not a theorem about the global repaired width bound.

## Exact observation

Use the block determinant expansion in `im-results/long-row-conductor-agent60.md`, Section 2:
[
Q_L=C_{0,0}PS-sum_{i=1}^p C_{s,r-i}\alpha_iS
-sum_{j=1}^q C_{s,j}P\beta_j
+sum_{i,j}C_{s,r+j-i}\alpha_i\beta_j,
]
where (r=p+1), (P=\det U_0), (S=\det V_0), (\alpha=v\operatorname{adj}(U_0)), and (\beta=\operatorname{adj}(V_0)y). Each (C_{s,m}) has degree (k-m) in (L) and leading coefficient (\prod_{a=1}^m(t-a)).

The minimum (m) in the double sum is
[
r+j-i\ge (p+1)+1-p=2.
]
Thus the coefficient of (L^{k-1}) receives **no double-sum contribution**. Only the diagonal term and the two immediately adjacent single-sum terms contribute. Since
[
C_{0,0}=\prod_{a=1}^k(L+a)
=L^k+\frac{k(k+1)}2L^{k-1}+O(L^{k-2}),
]
and every (C_{s,1}) has leading coefficient (t-1), we obtain the exact first two coefficients
[
Q_L=L^kPS+L^{k-1}R_1+O(L^{k-2}),
]
where
[
R_1=\frac{k(k+1)}2PS-(t-1)(\mathbf 1_{p>0}\alpha_pS+
\mathbf 1_{q>0}P\beta_1).
]
Here the absent-side term is omitted, and the displayed (O(L^{k-2})) is a polynomial in (L) of degree at most (k-2), not an asymptotic approximation.

This is a sharper description than the global determinant coefficient-norm estimate: the first subleading band is controlled by only the two boundary cofactors. More generally, a coefficient with degree drop (m) can only involve single-sum indices at distance at most (m) and double-sum pairs with (r+j-i\le m). The number of such near-boundary terms is polynomial in (m) and (k), not ((k+1)!).

## Potential use and remaining gap

The current explicit threshold (B(k)\le(k+2)^{8k}) comes from a uniform coefficient-norm bound for every endpoint coordinate followed by a worst-case degree-one growth estimate. The local-band expansion suggests replacing that coarse norm by separate bounds for the top (k,k-1,\ldots) coefficients in (L). In particular, derive a direct bound for the endpoint transform of (R_1) relative to that of (PS/t); if the ratio is polynomial in (k), the Cauchy/root threshold for the degree-(k) endpoint coordinates may become polynomial rather than (k^{O(k)}).

This is not yet established: the cofactors \(\alpha_p,\beta_1\) need exact norm/positivity bounds relative to (PS), and the degree-one endpoint coordinate in the two-sided case has its own lower leading degree. Do not claim a better global threshold until those comparisons and all lower bands are proved. Next derive explicit adjacent-minor formulas for \(\alpha_p,\beta_1\), then test the ratio conjecture on all marked-row patterns for small (k).
