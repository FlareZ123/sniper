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


## General coefficient-band bound

For fixed (s,m) and (0\le r\le k), the coefficient of (L^{k-r}) in (C_{s,m}) vanishes if (m>r). If (m\le r), write
[
B_m(t)=\prod_{a=1}^m(t-a).
]
There are (k-m) factors containing (L) in the two remaining products. Selecting (r-m) of them to contribute their constant terms gives the exact formula
[
[L^{k-r}]C_{s,m}
=B_m(t)\,e_{r-m}\Big(
\{s+m+1,\ldots,k\}\cup\{t,t+1,\ldots,t+s-1\}
\Big),
]
where (e_j) is the elementary symmetric polynomial and an empty set is allowed. Consequently its coefficient (ell^1)-norm in (t) is at most
[
\binom{k-m}{r-m}(k+1)^{r-m}(m+1)!.
]
(The (ell^1)-norm of (B_m) is exactly (prod_{a=1}^m(1+a)=(m+1)!); each selected linear factor has norm at most (k+1).)

At fixed degree drop (r), only (m\le r) can contribute. For each (m), the block formula has at most one term from each single sum and at most (min(p,q)\le k) double-sum pairs, since (i-j=p+1-m). Thus the number of cofactor products in the (L^{k-r}) band is at most ((r+1)(k+2)), rather than factorially many determinant permutations.

This does not yet bound the whole band relative to the leading endpoint coordinates: the cofactors \(\alpha_i,\beta_j\) still need sharp coefficient/positivity estimates. It does, however, isolate the exact combinatorial source of the remaining difficulty and gives a polynomial-in-k bound for each individual long-entry band at fixed r.


## Cofactors as replacement determinants

Cramer's rule gives an exact determinant form for every cofactor polynomial:
[
\alpha_i=\det(U_0\text{ with row }i\text{ replaced by }v),\qquad
\beta_j=\det(V_0\text{ with column }j\text{ replaced by }y).
]
In particular, the first correction uses only the last-row replacement determinant of the upper block and first-column replacement determinant of the lower block. This makes the unresolved estimate precise: prove positivity or a sharp norm comparison for these two replacement determinants against (P=\det U_0) and (S=\det V_0), ideally by a skew-shape/flagged-tableau interpretation. A raw Leibniz bound on these determinants reintroduces factorial growth and does not improve the theorem.


## Correction: the apparent skew-shape identification fails

A proposed identification of the boundary cofactors as ordinary skew order polynomials at (t+1) was incorrect and is withdrawn. The last-row replacement entry in (alpha_p) can be matched by replacing (lambda_r) with (lambda_r-1) and shifting the parameter to (t+1), but this shifts the upper binomial index of **every** row. The unchanged first (p-1) rows of (U_0) then have upper index (t+lambda_i-mu_j), whereas their actual upper index is (t+lambda_i-mu_j-1). Their lower indices match only if those rows are left unchanged. Thus no single global (t)-shift gives the claimed Kreweras determinant. The analogous transpose/reversal construction for (eta_1) has the same global-parameter mismatch.

Consequently, the FMP coefficient-positivity theorem for ordinary skew order polynomials cannot be applied to (alpha_p) or (eta_1) on this argument. The claimed nonnegative coefficients and (2^k) norm bound for these cofactors, and the resulting improved bound for (R_1), are **not established**. The only valid results in this note are the exact block expansion, first-subleading-band formula, coefficient-band formula/count, and Cramer's-rule replacement-determinant identities above.

A possible salvage is a *row-flagged* Kreweras determinant with parameter (t) on the first (p-1) rows and (t+1) on the final row (and the transposed analogue for (eta_1)). A positivity theorem for this flagged family would be new input; it is not supplied by the ordinary skew-shape theorem. Until such a theorem is proved, use only the original factorial coefficient-norm bound.
