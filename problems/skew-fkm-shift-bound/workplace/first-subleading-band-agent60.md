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


## New identification: the two boundary cofactors are shifted skew order polynomials

The boundary replacement determinants in (R_1) are not arbitrary minors. They are ordinary Kreweras determinants of explicit (possibly disconnected) skew diagrams, evaluated at (t+1).

### Upper boundary

Let the upper part have (p>0) rows and the marked row be (r=p+1). In (alpha_p=v\operatorname{adj}(U_0)), replace the last row of (U_0) by (v). Define
[
\widetilde\lambda=(\lambda_1,\ldots,\lambda_{p-1},\lambda_r-1),
\qquad
\widetilde\mu=(\mu_1,\ldots,\mu_p).
]
This is a valid skew shape: the outer endpoints remain weakly decreasing, and the final row is nonempty because the adjacent rows (p,r) overlap, i.e. (mu_p<\lambda_r). For (i<p), its Kreweras entries equal those of (U_0). For the final row, the lower index is
[
(\lambda_r-1)-\mu_j+j-p
=\lambda_r-\mu_j+j-r,
]
and evaluating the new shape at (t+1) makes the upper index (t+\lambda_r-\mu_j-1), exactly the entries of (v). Therefore
[
\boxed{\alpha_p(t)=\Omega(P_{\widetilde\lambda/\widetilde\mu};t+1).}
]
Its size is
[
|\widetilde U|=|U|-(\lambda_p-\lambda_r+1)\le |U|-1.
]

### Lower boundary

For (q>0), transpose the determinant defining (eta_1=\det(V_0\text{ with column }1\text{ replaced by }y)), then reverse both row and column orders. Let (C) be sufficiently large and define, for (i<q),
[
\lambda'_i=C-\mu_{r+q+1-i},qquad
\mu'_i=C-\lambda_{r+q+1-i},
]
and define the last parts by
[
\lambda'_q=C-\mu_r-1,qquad
\mu'_q=C-\lambda_{r+1}.
]
Both sequences are weakly decreasing. The final row is valid because adjacent rows (r,r+1) overlap, so (lambda_{r+1}-\mu_r\ge1). Entry-by-entry, the reversed-transposed matrix is the Kreweras matrix of (lambda'/\mu') at parameter (t+1); the (-1) in (lambda'_q) exactly accounts for the marked-column replacement. Hence
[
\boxed{\beta_1(t)=\Omega(P_{\lambda'/\mu'};t+1).}
]
The shape has
[
|\lambda'/\mu'|
=|V|-(\mu_r-\mu_{r+1}+1)\le |V|-1.
]

### Consequences

Ferroni–Morales–Panova, *Skew shapes, Ehrhart positivity, and beyond*, Theorem 1.1 (published 2026, DOI 10.1112/plms.70204), proves that every skew-shape order polynomial has nonnegative coefficients, including disconnected shapes. Thus both (alpha_p(t)) and (eta_1(t)) have nonnegative coefficients. Their coefficient (ell^1)-norms are their values at (t=1):
[
\|\alpha_p\|_1=\Omega(\widetilde U;2)\le2^{|\widetilde U|}\le2^{|U|-1},
\qquad
\|\beta_1\|_1=\Omega(\widetilde V;2)\le2^{|V|-1}.
]
This replaces the raw factorial determinant bound for the *first* subleading band by an explicit (2^k) bound on its two cofactors. In particular
[
\|R_1\|_1\le \frac{k(k+1)}2+2^k+2^k
]
using (\|P\|_1=P(1)=1), (\|S\|_1=S(1)=1), and (\|t-1\|_1=2).

This is a rigorous new structural result about the first correction. It does not yet bound all higher cofactor bands: for interior indices \(\alpha_i,\beta_j\), the replacement row/column is no longer at the boundary, and the simple skew-shape realization above does not apply. The next step is to characterize these interior minors as flagged or skew-shape determinants, or bound them by a controlled sum of skew-shape order polynomials. Only then can this replace the global factorial coefficient norm and improve (B(k)).
