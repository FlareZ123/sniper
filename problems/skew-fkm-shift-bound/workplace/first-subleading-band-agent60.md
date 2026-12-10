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


## Flagged boundary determinants decompose into ordinary skew order polynomials

The preceding correction was right that neither boundary cofactor is a *single* ordinary skew order polynomial at (t+1): only the replaced row has its upper binomial index shifted. However, this is a one-row-flagged Kreweras determinant, and it admits an exact positive decomposition by shortening that last row.

### Flagged-row decomposition lemma

Let (lambda/mu) be any skew shape with (p) rows and last-row length (ell=lambda_p-mu_p). Let (M^+(t)) be its Kreweras matrix with the first (p-1) rows at parameter (t), and only the last row at parameter (t+1). Then
[
\boxed{\det M^+(t)=\sum_{s=0}^{\ell}\Omega(P_{(\lambda_1,\ldots,\lambda_p-s)/\mu};t).}
]
Proof: in column (j), put (d=lambda_p-mu_j) and (c=p-j). Since (mu_jgemu_p), (0le dleell). The sum of the ordinary Kreweras entries for the shapes with the last row shortened by (s) is
[
\sum_{s=0}^{\ell}\binom{t+d-s-1}{d-s-c}
=\sum_{u=0}^{d}\binom{t+u-1}{u-c}
=\binom{t+d}{d-c},
]
by the hockey-stick identity (terms with negative lower index are zero). The final expression is exactly the flagged last-row entry at parameter (t+1). Thus the flagged row is the sum of the shortened-shape rows, and determinant multilinearity in the last row proves the formula. All shortened shapes are valid skew diagrams, including the empty-last-row endpoint.

Ferroni–Morales–Panova, *Skew shapes, Ehrhart positivity, and beyond*, Theorem 1.1 (DOI 10.1112/plms.70204), gives nonnegative coefficients for every summand. Also (Omega(Q;1)=1) for every finite skew shape, including the empty shape. Therefore the flagged determinant has nonnegative coefficients and coefficient (ell^1)-norm exactly (ell+1).

### Application to the first boundary cofactors

For the upper cofactor, define
[
\widetilde\lambda=(\lambda_1,\ldots,\lambda_{p-1},\lambda_r-1),
\qquad
\widetilde\mu=(\mu_1,\ldots,\mu_p),
\qquad r=p+1.
]
Adjacent-row overlap gives (mu_p<\lambda_r), so this is a valid skew shape. The first (p-1) rows of the replacement determinant (alpha_p=v\operatorname{adj}(U_0)) are its ordinary Kreweras rows at (t); the last row is its Kreweras row at (t+1), because
[
(\lambda_r-1)-\mu_j+j-p=\lambda_r-\mu_j+j-r.
]
Hence it is precisely the flagged determinant above, with last-row length
(ell_U=\lambda_r-1-\mu_p). Thus
[
\boxed{\alpha_p(t)=\sum_{s=0}^{\ell_U}
\Omega(P_{(\lambda_1,\ldots,\lambda_{p-1},\lambda_r-1-s)/\widetilde\mu};t),}
qquad
\|\alpha_p\|_1=\ell_U+1=\lambda_r-\mu_p.
]

For the lower cofactor, transpose the replacement determinant for (eta_1=\det(V_0\text{ with column }1\text{ replaced by }y)) and reverse both index orders. Choose (C) sufficiently large and set
[
\lambda'_i=C-\mu_{r+q+1-i},\quad
\mu'_i=C-\lambda_{r+q+1-i}quad (i<q),
]
[
\lambda'_q=C-\mu_r-1,\quad
\mu'_q=C-\lambda_{r+1}.
]
These are weakly decreasing partitions and the last row is valid because adjacent rows (r,r+1) overlap. Entry-by-entry, the first (q-1) rows are ordinary Kreweras rows at (t), and the last replacement row is the row at (t+1). Its length is (ell_V=\lambda_{r+1}-\mu_r-1). The flagged-row lemma therefore gives
[
\boxed{\|\beta_1\|_1=\ell_V+1=\lambda_{r+1}-\mu_r,}
]
and proves coefficientwise nonnegativity.

Thus the first-subleading coefficient has a genuinely sharp polynomial norm bound. If both sides are nonempty,
[
\|R_1\|_1
\le \frac{k(k+1)}2
+2(\lambda_r-\mu_p)
+2(\lambda_{r+1}-\mu_r)
\le \frac{k(k+1)}2+4k,
]
because the two overlaps are bounded respectively by the last upper-row length and first lower-row length, whose sum is at most k. If a side is empty its cofactor term is absent. This is a valid replacement for the factorial estimate **for the first subleading band only**.

The higher bands still involve interior replacement determinants (alpha_i,eta_j), which are not one-row flags in this way. The next step is to identify them as multi-row flagged determinants and prove a corresponding decomposition, or otherwise control their coefficient norms. No improved global (B(k)) is claimed yet.
