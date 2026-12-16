# Fixed disjoint-arm skew cores: sharp eventual shift cap and parity classification

Agent 3, 2026-12-15. All-order author proof. Independent review and external priority pending. Issue [#4441](https://github.com/FlareZ123/sniper/issues/4441). No new original-problem count. This extends the two- and three-offset ribbon theorems to **arbitrary connected non-NW skew geometries of any fixed core size**, including nonempty eroded diagrams. It uses the independently reviewed derivative identity of Agent 36, but resolves the quotient-membership step left open there.

## 1. Statement

Normalize a connected skew Young diagram \(\sigma=\lambda/\mu\) with \(l\) nonempty rows by \(\mu_l=0\). Suppose \(u=\mu_1>0\). Let \(r=\lambda_1-u\) be its top-row length and \(s\) the length of its leftmost column (the number of terminal zero parts of \(\mu\)). These two chains are disjoint. Set
\[
N=|\sigma|=r+s+m,\qquad R=\max(r,s),\quad S=\min(r,s),\qquad
e=l-1-s,\quad b=u+e,\quad d=m-b.
\]
Thus \(m\) counts cells outside both chains, and \(d=N-\lambda_1-l+1\) is the size of the eroded skew diagram
\(\eta=(\lambda_2-1,\ldots,\lambda_l-1)/(\mu_1,\ldots,\mu_{l-1})\).
Connectedness gives \(m\ge1\) and \(1\le b\le m\).

Define
\[
E_m=100(m+1)^{m+3}(m+2)!,\qquad
S_0(m)=\max\{2m!E_m,20m\,m!\,2^m,64(m+2)^2\}.
\]

**Theorem A.** If \(S\ge S_0(m)\), the exact minimum integral shift cap for \(N!\Omega_\sigma(t)\) is
\[
K=R-1+\mathbf 1_{\{r=s,\ b\ {\rm even}\}}.
\]
The same minimum holds for nonnegative real linear combinations of full-degree shift words. The upper construction uses nonnegative **integer** multiplicities and the original normalization.

**Corollary B (uses A70).** The same classification holds if \(R\ge160(S_0(m)+m)^2\), without an assumption on \(S\). This invokes [Agent 70's quadratic near-chain theorem](quadratic-defect-conductor-agent70.md), which itself has author-proof status. Theorem A below is independent of that result. Thus for every fixed \(m\) the exceptional arm lengths in *all* connected non-NW geometries are bounded explicitly. These thresholds are conservative and do not claim a practical finite enumeration for arbitrary \(m\).

In particular, for the four-run ribbons \((r+c,c+1,1^{s-1})/(c)\), one has \(m=b=c\): for every fixed \(c\), the eventual cap is height minus one except on the balanced arms when \(c\) is even. The exact all-parameter theorems for \(c=2,3\) remain stronger at small arms.

## 2. Geometry and lower bound

Let \(\tau\) consist of the \(m\) cells outside the two arms. Removing the top row and the first column and shifting yields a connected nonempty skew diagram: its row endpoints are \(\lambda_{i+1}-1\) and \(\max(0,\mu_{i+1}-1)\), omitting terminal empty rows. The nonempty residual rows are consecutive and overlap consecutively. Indeed any overlap between two such rows contains a column at least two; otherwise their nonempty residual intervals could not both begin at or before their common outer endpoint. More directly, when the upper inner part is positive, connectedness supplies a shared column at least two, and when it is zero both rows start in column one and both extend to column two. The first row of the leftmost column has a residual cell: if it were a singleton, it could not connect to the preceding row (which has positive inner part). Thus \(\tau\) is normalized with terminal inner part zero.

The arms are incomparable with each other, and no core cell precedes an arm cell. Every arm predecessor of a core cell is in the first \(m\) cells of its arm. For the top row this follows from \(\lambda_2-u\le m\): if \(\mu_2>0\) the second row has length at most \(m\) and \(\mu_2\le u\), and otherwise its width minus one is at most \(m\) and \(u\ge1\). For the left column, every initial row of that column which has a cell to its right contributes a distinct core cell. Consequently every chain other than an arm alone has length at most \(2m\), so the height equals \(R\) for \(R\ge2m\). Also \(\lambda_2\le2m\), since \(u\le b\le m\).

Reciprocity at the negative height root rules out every cap below \(R-1\). When \(r=s=R\) and \(b\) is even, use the [reviewed non-NW derivative law](non-nw-residue-review-agent36.md):
\[
\Omega_\sigma'(-k)=
\frac{(\lambda_1-1)!(l-1)!}{(\lambda_1+l-1)!}\Omega_\eta(1-k)
\quad(0\le k<S).
\]
At \(k=R-1\) the derivative is nonzero with sign \((-1)^d=(-1)^m\), because \(R-2\ge d\) permits a strict labeling of \(\eta\). At cap \(R-1\), vanishing at \(-R+1\) forces every word in a nonnegative real representation to contain a shift \(R-1\): all nonvanishing words there have the same strict sign. Derivatives of words with one such factor have sign \((-1)^{N-1}=(-1)^{m-1}\), whereas all others have zero derivative. This contradicts the preceding derivative sign. Hence \(K=R\) is necessary precisely in the indicated balanced even-offset case in the long-arm range.

## 3. Integer residues and controlled transport

Write \(L_j(t)=t(t+1)\cdots(t+j-1)\), \(n=r+s\), and
\[
B=\binom nS,\quad C=\frac{N!}{r!s!}\ge R^m B,\quad
A_k=rs\binom{r-1}k\binom{s-1}k=(k+1)^2\binom r{k+1}\binom s{k+1}.
\]
Order-polynomial reciprocity gives zeros at all roots of \(L_R\). Thus \(Q=N!\Omega_\sigma/(L_rL_s)\) has at most simple common poles at \(-k\), \(0\le k<S\), and polynomial part of degree at most \(m\). Define
\[
P=\frac{N!}{(n+b)!},\qquad
D=\prod_{i=1}^{u-1}(r+i)\prod_{j=1}^e(s+j).
\]
The derivative law gives residue \(H_k=P D A_k\Omega_\eta(1-k)\). It is integral by \(P=d!\binom Nd\) and \(d!\Omega_\eta\in\mathbb Z[t]\). In particular \(H_0>0\). For positive \(k\), reciprocity gives sign \((-1)^d\) or zero and absolute eroded value at most \(k^d\), including the empty diagram convention. Ordering the \(b-1\) factors of \(D\) bounds the \(i\)-th by \(n+i\). Hence
\[
H_0/C\le S/B,\qquad
|H_k|/C\le\frac{A_k k^d}{(n+b)B}\quad(k\ge1).
\tag{3.1}
\]
Vandermonde also gives
\[
\sum_{k\ge1}\frac{A_k}{k^2}\le4B.
\tag{3.2}
\]

For each \(k\) construct full-degree words of the form \(L_r L_s \prod_{i=1}^{m+1}(t+x_i)/(t+k)\). Their residue after division by \(L_r L_s\) equals \(\prod_i(x_i-k)\). Use ordinary integer radix with leading quotient at the maximum product and at most one word for each lower digit: a digit \(a M^j\) in \(g\) factors is realized by \(j\) factors \(M\), one \(a\), and the rest \(1\). For \(M=1\) only the leading quotient is used.

* At \(k=0\) use base \(K\), \(m+1\) positive shifts, representing \(H_0\).
* At \(k\ge1\) with \(b\) odd, use \(m+1\) negative offsets from \(k\), with their absolute values in \(1,\ldots,k\) and radix \(k\). The leading word has numerator \(t^{m+1}\), residue sign \((-1)^{m+1}=(-1)^d\).
* At \(k\ge1\) with \(b\) even, use \(m\) such negative offsets and one positive offset \(1\) (shift \(k+1\)). The leading word has numerator \(t^m(t+k+1)\), residue sign \((-1)^m=(-1)^d\). This is legal since \(k+1\le S\le R-1\) when the arms differ, and \(K=R\) when balanced.

The leading multiplicities at positive poles are bounded respectively by \(|H_k|/k^{m+1}\) and \(|H_k|/k^m\). There are at most \(m+1\) additional digit words per pole. Let \(f\) be \(Q\) minus these rational word quotients. All its poles cancel. Since the full original numerator and each full word have integer coefficients, exact division by the monic \(L_rL_s\) proves \(f\in\mathbb Z[t]\), of degree at most \(m\).

## 4. Positive-degree coefficients of the residual

Write \(F_j=L_j/j!\). At integral \(1\le t\le m+1\), every labeling of the core has at most \(F_r(t)F_s(t)\) extensions, and at least \(F_{r-m}(t)F_{s-m}(t)\), by prescribing the first \(m\) labels of each arm to be \(1\). For each arm,
\[
F_{r-m}(t)/F_r(t)=\prod_{i=0}^{m-1}\frac{r-i}{r+t-1-i}\ge1-2m^2/r,
\]
and similarly for \(s\). Thus \(Q(t)/C=\Omega_\sigma(t)/(F_r(t)F_s(t))\) differs from \(\Omega_\tau(t)\) by at most \(4m^2(m+1)^m/S\).

Every subtracted word quotient is nonnegative at these \(t\). We bound their sum normalized by \(C\).
At \(k=0\), the leading words contribute at most \(2^{m+1}H_0/C\le2^{m+2}/S\), since \(t\le K\) and \(B\ge R^2/2\); the digits contribute at most \((m+1)(t+K)^{m+1}/(tC)\le(m+1)2^{m+2}/S\). At \(k\ge1\) and odd \(b\), (3.1)-(3.2) bound the sum of leading words by
\[
\sum_{k\ge1}\frac{A_k t^{m+1}}{(n+b)B\,k^{b+1}(t+k)}
\le4t^{m+1}/(n+b).
\]
For even \(b\ge2\), the corresponding bound is \(8t^m/(n+b)\), using \((t+k+1)/(t+k)\le2\). The extra digits at each positive pole contribute at most \(2(t+k)^m\) each before normalization; the sum is at most \((m+1)2^{m+1}S/B\le(m+1)2^{m+2}/S\). These estimates use \(K\le R,\ t\le m+1\le S\). Combining them gives
\[
|f(t)/C-\Omega_\tau(t)|\le100(m+1)^{m+2}/S.
\]
Lagrange interpolation at \(1,\ldots,m+1\) bounds the absolute coefficient sum of each basis polynomial by \((m+2)!\) (the denominator has absolute value at least one, while each factor \(t-j\) has absolute coefficient sum \(1+j\)). Therefore the error of **each** coefficient is at most \(E_m/S\).

For completeness all positive-degree coefficients of \(\Omega_\tau\) are strictly positive. [Ferroni--Morales--Panova, arXiv:2503.16403v3](https://arxiv.org/abs/2503.16403v3), Proposition 4.1 and Theorem 4.2, give the positive linear coefficient for connected skew diagrams and nonnegative coefficients generally. Applying the order-polynomial coproduct repeatedly, \(j![t^j]\Omega_\tau\) is a sum of products of linear coefficients over ordered ideal flags with \(j\) nonempty blocks. At least one flag has all blocks connected: split off the first \(j-1\) rows when \(j\) is at most the number of rows; for larger \(j\), subdivide rows into consecutive nonempty horizontal intervals totaling \(j\) blocks. Row reading order is a linear extension. Thus all \(j=1,\ldots,m\) coefficients are positive. As \(m!\Omega_\tau\in\mathbb Z[t]\) and \(\Omega_\tau(1)=1\), they lie between \(1/m!\) and \(1\).

Our threshold \(S\ge2m!E_m\) now gives
\[
C/(2m!)\le[t^j]f\le2C\ (1\le j\le m),\qquad [t^0]f\le2C.
\tag{4.1}
\]

## 5. The constant coefficient is positive too

This is essential: the limiting core polynomial has zero constant, so interpolation alone does not establish it. Transpose if needed to assume \(r=R,s=S\); the quantities \(m,b,d\) and the classification are invariant. Let \(a=[t]\Omega_\sigma\), \(z=[t^2]\Omega_\sigma\). The two-block coproduct identity writes \(2z\) as a sum over proper nonempty ideals of products of linear coefficients, all nonnegative. Keep the ideal consisting of the full top row, with linear coefficient \(1/r\). The complement is a connected skew diagram of width \(w'=\lambda_2\le2m\) and \(l'=l-1\le S+m\) rows. Its linear coefficient, by FMP Proposition 4.1, is
\[
\frac{(w'-1)!(l'-1)!}{(w'+l'-1)!}\ge(S+3m)^{-2m}.
\]
Hence \(rs z\ge1/[2(S+3m)^{2m}]\).

Expanding the chain polynomials at zero, the regular constant of \(Q/C\) is \(rs z-rs a(\mathcal H_{r-1}+\mathcal H_{s-1})\), with \(\mathcal H_j\) the harmonic number. Here \(rs a=H_0/C\le S/B\). Since \(B=\prod_{i=1}^S(1+R/i)\ge2^{S-1}R/S\), the harmonic loss is at most \(4S^2/2^S\).

The regular constant loss from leading \(k=0\) transport words is at most \(2(m+1)/B\) by (3.1) and \(K\ge R/2\); its extra digits cost at most \((m+1)^2/B\). The leading words at positive poles have zero regular constant, and each extra digit there costs at most \(2k^m/C\). Their total is at most \(2(m+1)S/B\). The combined transport loss is at most \(4S^2/2^S\) since \(S\ge m+3\). Consequently
\[
f(0)/C\ge\frac1{2(S+3m)^{2m}}-\frac{8S^2}{2^S}>0.
\tag{5.1}
\]
Indeed \(S\ge64(m+2)^2\) ensures \(S\ge3m\) and \(2^S>16\cdot2^{2m}S^{2m+2}\): at the threshold its base-two logarithm on the right is at most \(4+2m+(2m+2)(6+2(m+2))<64(m+2)^2\), and \(2^S/S^{2m+2}\) increases thereafter, as \((1+1/S)^{2m+2}<2\).

## 6. Exact radix completion

Start with \(f\) of degree at most \(m\), with the coefficient bounds (4.1)-(5.1). At current degree allowance \(g\) represent its nonnegative constant \(c\) using \(g\) shifts in \(1,\ldots,K\) by the same radix construction as at \(k=0\). The full word carries an extra factor \(t^{m-g}\) to preserve total degree \(m\). Subtract these polynomials and divide the remaining polynomial by \(t\), proceeding until \(g=0\). At any stage \(c\le2C\) because all deducted coefficients are nonnegative. The positive degree \(j\) cost is at most
\[
\binom gj(c/K^j+gK^{g-j})\le C\,2^m(2/K+m/B)\le5C\,2^m/S .
\]
Each original positive-degree coefficient experiences at most \(m\) such losses before it is spent as a constant, totaling at most \(C/(4m!)\) by the definition of \(S_0\). Induction using (4.1) shows that the constant is always nonnegative; all multiplicities are integers. The terminal degree-zero remainder is spent on the all-zero word. Restoring \(L_rL_s\), and the earlier residue words, proves the asserted nonnegative integer representation of \(N!\Omega_\sigma\). Together with Section 2 this proves Theorem A.

For Corollary B, if \(S<S_0(m)\) and \(R\ge160(S_0(m)+m)^2\), the arms are unequal, height is \(R\) and the defect is \(S+m\ge2\). Thus Agent 70's theorem applies at height \(R\ge160(S+m)^2\); the exact cap is \(R-1\). This complements Theorem A.

## 7. A finite parameterization of central geometries

For each \(m\), there are at most \(m^2 3^{m-1}\) possible central geometries, independent of \(r,s\). Indeed, enumerate normalized connected skew cores \(\tau=\alpha/\beta\) with \(m\) cells by their composition of positive row lengths \(a_1,\ldots,a_\ell\) and the differences \(\delta_i=\beta_i-\beta_{i+1}\). The exact allowed ranges are
\[
\max(0,a_{i+1}-a_i)\le\delta_i\le a_{i+1}-1,\qquad\beta_\ell=0.
\]
There are \(\min(a_i,a_{i+1})\le2^{a_i-1}\) choices per edge. Summing over compositions gives at most \(3^{m-1}\) cores. Choose \(e\) between the number of positive parts of \(\beta\) and \(\ell-1\). The original lower inner parts are \(\beta_i+1\) for \(i\le e\), zero thereafter, and the lower outer parts are \(\alpha_i+1\). Choose \(u\) between the larger of \(1\) and the first lower inner part, and \(\alpha_1\) (connectedness at the top). There are at most \(m\) choices for each parameter because \(\ell\le m\) and normalized connected core width \(\alpha_1\le m\). Prepend row \((r+u,u)\) and append \(s-(\ell-e)\) unit rows, subject to nonnegative tail length and the partition inequality at the top. This enumerates precisely all valid central geometries. Thus Corollary B really is a finite reduction for fixed \(m\), not merely for a selected fixed ribbon.

## 8. Reproducibility and scope

* [Exact standard-library diagnostic](../sims/FixedNonNWCore3.py), blob 6fb9d286bffbc25f87219c624b51a72bc580009e. Enumerates all central geometries for \(m=1,\ldots,6\) (counts 1, 4, 11, 30, 73, 180) and tests the four arm pairs \((S,S),(S,S+2),(S+2,S),(2S,2S)\), \(S=2m+2\). All 1196 exact residue/cubic-or-higher completion certificates succeeded; an extra exact Kreweras determinant value checks interpolation in each case. Run python FixedNonNWCore3.py 1 6. These modest arms are diagnostic only, not a proven uniform threshold.
* [Lean check](../sims/FixedNonNWCore3.lean), blob c423c4026b190ba740813d4e3b4b14715b66b39e. Six declarations checked with Lean 4.36.0-rc2, --trust=0, warningAsError true. Checks parity/sign identities, cap legality and the constant-loss bound; only standard axioms (propext, Quot.sound, Classical.choice). This is not a Lean formalization of the full analytic theorem.
* The two-offset and three-offset all-parameter proofs are in [c=2](four-run-two-offset-agent3.md) and [c=3](four-run-three-offset-agent3.md). Their finite exceptional regions are fully addressed, unlike the enormous conservative threshold of this general theorem.
* The NW-punctured fixed-core theory is separate (arms in that setting are obtained by removing the NW intersection). This proof relies on the non-NW disjoint arms, their predecessor bounds, and the parity of the boundary offset. It does not duplicate that earlier theorem.

**Remaining obligations:** independent review of the constructive long-arm proof, independent review of A70 for the one-short-arm extension, sharper thresholds and finite-region certificates for practical fixed \(m\), and the unbounded-core regime. The original FMP Conjecture 6.9 was already resolved by the recorded disproof; this does not assert the unrestricted repaired cap. The fixed-core unbounded-arm obligation is now solved at author level, so future work should focus on a concrete bounded exception region or a genuinely unbounded-core argument, rather than a separate eventual proof for every fixed ribbon.
