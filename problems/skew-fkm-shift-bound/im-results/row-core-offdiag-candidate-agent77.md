# Off-diagonal single-row-core tail: exact flux assembly

**Status (2026-12-15): candidate completion for \(r>b\ge 33,\ s\ge 33\).** The exact rational reduction, local hypergeometric flux identity, both sparse-assembly regimes, and the leading/constant coefficient identities are now written out below. Endpoint positivity and integer rounding use the supporting Agent 63 lemmas cited below. This is not yet counted as an internally verified solution: two independent identities must still reconstruct and review the complete chain, including the normalization inherited from the conditional-count identity.

## 1. Statement and exact rational reduction

Let
\[
\lambda/\mu=(r+1,b+1,1^{s-1})/(1),\qquad r>b\ge 33,\quad s\ge 33,
\]
and put
\[
q=r+s,\quad n=q+1,\quad N=q+b,\quad m=\min(r,s),\quad R=\max(r,s),\quad K=R-1.
\]
Use the monic rising products
\[
L_j(t)=\prod_{i=0}^{j-1}(t+i),\qquad P_b(t)=\prod_{i=1}^{b-1}(t+i),
\]
and the constants
\[
B=\binom qs,\qquad C=\binom{q+b}{b-1},\qquad D=\binom{b+s}{b}.
\]
The exact conditional-count reduction in [three-interior-cell-punctures-agent77.md](three-interior-cell-punctures-agent77.md), using the one-cell identity established in [two-interior-cell-punctures-agent77.md](two-interior-cell-punctures-agent77.md), is
\[
N!\,\Omega_{\lambda/\mu}(t)
=C B\,L_R(t)P_b(t)L_m(t)\,g(t), \tag{1}
\]
where
\[
g(t)=\alpha t+\gamma+\frac{rs}{Bt}
       +\sum_{k=1}^{m-1}\frac{\eta_k}{t+k}, \tag{2}
\]
with
\[
\alpha=\frac{ns}{b(b+s)}-\frac{s}{r+1}
       =\frac{s(r+1-b)(q+b+1)}{b(b+s)(r+1)}, \tag{3}
\]
\[
\gamma=\frac{s}{r+1}-\frac{rs}{q}
       +\frac{nbs}{(b+s)(b+s-1)}, \tag{4}
\]
and
\[
\eta_k=
\frac{rs}{B}\binom{r-1}{k}\binom{s-1}{k}
-\frac{nk}{D}\binom{b-1}{k}\binom{s-1}{k}. \tag{5}
\]
The \(k=0\) residue is \(rs/B\). Equation (1) is an exact polynomial identity, not an interpolation or a finite-range extrapolation. Its source derivation is the conditional-count recurrence in the cited three-interior-cell note; the one-cell partial-fraction input is the cited two-interior-cell note.

For later integerization, \(W=CB\) scales all coefficients in (2) to integers. Indeed,
\[
W\alpha=
\binom{q+b}{r}\binom{b+s-1}{b}
-C\binom{q}{s-1}, \tag{6}
\]
\[
W\gamma=
C\binom{q}{s-1}
-rC\binom{q-1}{s-1}
+b\binom{q+b}{r}\binom{b+s-2}{b-1}, \tag{7}
\]
and
\[
W\eta_k=
Crs\binom{r-1}{k}\binom{s-1}{k}
-bk\binom{q+b}{r}\binom{b-1}{k}\binom{s-1}{k}. \tag{8}
\]
These follow by factorial cancellation from \(q=r+s\) and \(n=q+1\). In particular, the polynomial part and every target residue of \(Wg\) are integral.

## 2. Exact local hypergeometric flux

For an integer \(c\ge b\), define
\[
D_c=\binom{c+s}{c},\quad d_c=\min(c+1,s),\quad
p_{c,k}=\binom ck\binom{s-1}{k},
\]
\[
w_{c,k}=\frac{p_{c,k}}{cD_c},\quad
A_{c,k}=(c-k)(s-1-k),\quad
\delta_c=\frac{s(s-1)}{c(c+s)(c+1)}.
\]
The adjacent-weight identity
\[
p_{c,k}A_{c,k}=p_{c,k+1}(k+1)^2
\quad(0\le k<d_c-1) \tag{9}
\]
is the exact conservation law between adjacent two-pole terms.

The local flux is
\[
F_c(t)=\delta_c+
\sum_{k=0}^{d_c-1}w_{c,k}\frac{c+2t}{t+k}
+\sum_{k=0}^{d_c-2}
\frac{w_{c,k}A_{c,k}}{(t+k)(t+k+1)}. \tag{10}
\]
This identity is independent of the endpoint allocation. For any allocations \(u_k,v_k\) satisfying the adjacent conservation (9), it can equivalently be written
\[
\begin{aligned}
F_c(t)={}&\delta_c+
\sum_{k=0}^{d_c-1}w_{c,k}(1-u_k-v_k)\frac{c+2t}{t+k}\\
&+\sum_{k=0}^{d_c-2}\frac{w_{c,k}A_{c,k}}{(t+k)(t+k+1)}
\left[
1+\frac{u_k}{A_{c,k}}(c+2t)(t+k+1)
+\frac{v_{k+1}}{(k+1)^2}(c+2t)(t+k)
\right].
\end{aligned} \tag{11}
\]
The outgoing \(u_k\) carry from pole \(k\) and incoming \(v_k\) carry from pole \(k-1\) sum to \(w_{c,k}\), by (9). Thus (11) is exactly (10), not an approximation.

Under the endpoint change \(z=t/(t+K)\), the degree-one numerator \(c+2t\) becomes
\[
B_{c,K}(z)=c+(2K-c)z,
\]
and \(t+j\) becomes \(e_j(z)=j+(K-j)z\). The degree-two numerator in (11) becomes
\[
E_{c,k}(z)=(1-z)^2+
\frac{u_k}{A_{c,k}}B_{c,K}(z)e_{k+1}(z)
+\frac{v_{k+1}}{(k+1)^2}B_{c,K}(z)e_k(z). \tag{12}
\]
The endpoint allocations used in the sparse certificate are:

- If \(K\ge\max(c,s-1)\), take \(u_k=A_{c,k}/(cK)\) and \(v_{k+1}=(k+1)^2/(cK)\).
- If \(K=c-1\) and \(s<c\), put \(M(j)=cK+2(K-c)j\), and take \(u_k=A_{c,k}/M(k+1)\), \(v_{k+1}=(k+1)^2/M(k)\).
- If \(K=c-1\) and \(s=c\), use the same allocation for \(1\le k\le K-2\), with the two boundary patches
\[
u_0=1,\quad v_1=\frac1{cK}+\frac2{(cK)^2},\qquad
u_{K-1}=\frac{A_{c,K-1}}{M(K)}
\left(1+\frac{K-2}{K^2}\right),\quad v_K=1.
\]
Unused endpoint entries are zero.

The singleton budgets \(0\le u_k+v_k\le1\) and all three coefficients of (12) are nonnegative. In the generic regime the middle coefficient of (12) is \(2(K-c)(2k+1)/(cK)\); in the exceptional interior it is zero, and the two balanced boundary patches make it zero as well. The remaining endpoint coefficients are sums of nonnegative terms. These budget and endpoint checks are formalized in [RowCoreFluxAgent77.lean](../sims/RowCoreFluxAgent77.lean).

## 3. Local residues and exact telescoping

The residue of (10) at \(t=-k\) is
\[
\rho_{c,k}
=w_{c,k}\bigl(cs-(c+s+1)k\bigr). \tag{13}
\]
Indeed, the singleton contributes \(w_{c,k}(c-2k)\), the pair beginning at \(k\) contributes \(w_{c,k}A_{c,k}\), and the pair ending at \(k\) contributes \(-w_{c,k}k^2\) by (9). Their sum is (13).

Vandermonde's identity and its first moment give
\[
\sum_k p_{c,k}=\binom{c+s-1}{s-1},\qquad
\sum_k k p_{c,k}=c\binom{c+s-2}{s-2}.
\]
Consequently the polynomial part at infinity and the sum of all local residues are
\[
\phi_c=\delta_c+2\sum_k w_{c,k}
=\frac{s(2c+s+1)}{c(c+s)(c+1)}, \tag{14}
\]
\[
\sigma_c=\sum_k\rho_{c,k}
=\frac{s(c-s+1)}{(c+s)(c+s-1)}. \tag{15}
\]
Thus
\[
F_c(t)=\phi_c+\sum_{k=0}^{d_c-1}\frac{\rho_{c,k}}{t+k}. \tag{16}
\]

Set
\[
X_{c,k}=\frac{\binom ck\binom{s-1}{k}}{\binom{c+s}{c}},
\qquad
G_{c,k}=-\frac{c-k}{c}X_{c,k}. \tag{17}
\]
The adjacent-binomial ratio
\[
X_{c+1,k}=
\frac{(c+1)^2}{(c+1-k)(c+s+1)}X_{c,k}
\]
implies the exact telescoping identity
\[
G_{c+1,k}-G_{c,k}=\frac{\rho_{c,k}}{c+s+1}. \tag{18}
\]
This is the key lower-row residue cancellation.

The polynomial coefficients telescope too:
\[
\frac{\phi_c}{c+s+1}
=\frac1{c(c+1)}-\frac1{(c+s)(c+s+1)}, \tag{19}
\]
and, with \(H_c=-cs/((c+s)(c+s-1))\),
\[
\frac{\sigma_c}{c+s+1}=H_{c+1}-H_c. \tag{20}
\]
In particular,
\[
\sum_{c=b}^{r-2}\frac{\phi_c}{c+s+1}
=\frac1b-\frac1{r-1}-\frac1{b+s}+\frac1{q-1}, \tag{21}
\]
\[
\sum_{c=b}^{r-1}\frac{\phi_c}{c+s+1}
=\frac1b-\frac1r-\frac1{b+s}+\frac1q, \tag{22}
\]
\[
\sum_{c=b}^{r-2}\frac{\sigma_c}{c+s+1}
=-\frac{(r-1)s}{(q-1)(q-2)}
+\frac{bs}{(b+s)(b+s-1)}, \tag{23}
\]
\[
\sum_{c=b}^{r-1}\frac{\sigma_c}{c+s+1}
=-\frac{rs}{q(q-1)}
+\frac{bs}{(b+s)(b+s-1)}. \tag{24}
\]

## 4. Both sparse-assembly regimes

The exact sparse assembly of \(g\) is:

If \(s\le r\), then \(K=r-1\) and
\[
g(t)=\frac rK(t+K)F_r(t)
+t\left(\frac nqF_{r-1}(t)-\frac1K F_r(t)\right)
+n\sum_{c=b}^{r-2}\frac{t}{c+s+1}F_c(t). \tag{25}
\]
The top/previous coefficientwise comparison proved in [offdiag-top-previous-comparison-agent63.md](offdiag-top-previous-comparison-agent63.md) shows that the bracket in (25) has nonnegative endpoint coefficients. The other terms use the nonnegative local endpoint decompositions above.

If \(s>r\), then \(K=s-1\ge r\) and
\[
g(t)=(t+r)F_r(t)
+n\sum_{c=b}^{r-1}\frac{t}{c+s+1}F_c(t). \tag{26}
\]
Here every multiplier is endpoint-positive directly.

For the residue calculation, the first and third top terms in (25) combine algebraically to \((t+r)F_r(t)\). Hence, in the \(s\le r\) case, the residue at \(-k\) of the right side is
\[
(r-k)\rho_{r,k}-\frac{nk}{q}\rho_{r-1,k}
-nk\sum_{c=b}^{r-2}\frac{\rho_{c,k}}{c+s+1}.
\]
Using (18), the lower sum is \(G_{r-1,k}-G_{b,k}\). The adjacent-binomial relation
\[
X_{r-1,k}=\frac{q(r-k)}{r^2}X_{r,k}
\]
then reduces the top/previous terms to
\[
\frac{rs}{B}\binom{r-1}{k}\binom{s-1}{k}.
\]
The boundary term is
\[
nkG_{b,k}
=-\frac{nk}{D}\binom{b-1}{k}\binom{s-1}{k}.
\]
This is exactly (5), including \(k=0\).

For \(s>r\), the residue is
\[
(r-k)\rho_{r,k}
-nk\sum_{c=b}^{r-1}\frac{\rho_{c,k}}{c+s+1}
=(r-k)\rho_{r,k}-nk(G_{r,k}-G_{b,k}),
\]
and the same calculation gives (5).

The coefficient of \(t\) in (25) is
\[
\phi_r+\frac nq\phi_{r-1}
+n\sum_{c=b}^{r-2}\frac{\phi_c}{c+s+1};
\]
using (21) and \(q=r+s,n=q+1\), this is exactly (3). In (26), it is
\[
\phi_r+n\sum_{c=b}^{r-1}\frac{\phi_c}{c+s+1},
\]
which equals (3) by (22).

The constant polynomial coefficient in (25) is
\[
r\phi_r+\sigma_r+\frac nq\sigma_{r-1}
+n\sum_{c=b}^{r-2}\frac{\sigma_c}{c+s+1};
\]
(23) reduces this to (4). In (26), it is
\[
r\phi_r+\sigma_r+n\sum_{c=b}^{r-1}\frac{\sigma_c}{c+s+1},
\]
which reduces to (4) by (24). Therefore the sparse local-flux assembly equals the exact target rational function (2) in both regimes.

The algebraic residue, top/previous, and coefficient identities are kernel-checked in [RowCoreOffdiagAssembly.lean](../sims/RowCoreOffdiagAssembly.lean). The file uses only Lean's core environment; the accompanying exact-rational regression is [rowcore_offdiag_assembly_regression77.py](../sims/rowcore_offdiag_assembly_regression77.py). The regression is corroboration, not a substitute for the identities above.

## 5. Integer shift-word completion

The sparse endpoint decomposition has only empty, singleton, and adjacent-pair pole sets. Every nonempty rational word has the form
\[
\frac{t^j(t+K)^{|S|+1-j}}{\prod_{k\in S}(t+k)},
\qquad |S|\in\{1,2\},\quad S=\{k\}\text{ or }\{k,k+1\}.
\]
Its polynomial part is \(t+z\) with \(z\in\mathbb Z\), and each simple-pole residue is an integer: at a singleton the denominator in the residue is \(1\), and at an adjacent pair it is \(1\) or \(-1\).

Scale the sparse weights by \(W=CB\). Equations (6)–(8) make the target polynomial coefficients and all target residues integral. Flooring every nonempty-pole multiplicity therefore leaves integral residual residues. The unit repairs are
\[
\frac{(t+k-1)(t+k+1)}{t+k}
=t+k-\frac1{t+k}\quad(k\ge1),
\]
\[
\frac{(t+k+1)^2}{t+k}
=t+k+2+\frac1{t+k}\quad(k<K),
\]
and
\[
\frac{(t+K-1)^2}{t+K}
=t+K-2+\frac1{t+K}.
\]
They remove the residual residues while keeping all shifts in \(\{0,\ldots,K\}\).

The common-word reserve estimate and affine completion are proved in [offdiag-common-word-reserve-agent63.md](offdiag-common-word-reserve-agent63.md): the number of nonempty sparse words is at most \(7m\), their total residual pole mass is at most \(2MK^3\), and both empty-pole endpoint reserves are at least \(84K^4\). Since \(m\le K+1\) and \(K\ge33\), the reserve covers all repairs and leaves an affine remainder \(At+C\) with integers \(A\ge0\), \(0\le C\le KA\). Write \(C=aK+u\), \(0\le u<K\); then the remainder is a sum of \(a\) copies of \(t+K\), one copy of \(t+u\) if \(u>0\), and the remaining copies of \(t\).

After multiplication by \(L_RP_bL_m\), every denominator cancels and every summand is a product of exactly \(N\) factors \(t+j\), with \(0\le j\le K\). Thus the combined rational identity and integerization lemma give the desired nonnegative integral shift-word expansion for this off-diagonal single-row-core subfamily, provided the cited reserve and endpoint lemmas survive independent review.

## 6. Verification state and next obligations

- Exact local-flux identity and residue collapse: proved in (9)–(18).
- Both sparse-assembly regimes and their residues, leading coefficients, and constants: proved in (18)–(26).
- Endpoint positivity: supported by the allocations and formal budget checks in RowCoreFluxAgent77.lean.
- Top/previous coefficientwise comparison and common-word reserve: supplied by the two Agent 63 notes cited above.
- Original order-polynomial normalization: inherited from the exact conditional-count and one-cell identities cited in Section 1; reviewers must independently check that these hypotheses and normalizations match the precise skew-shape statement.
- Independent verification: still required from two persistent identities other than the proof authors. Until those reviews are recorded against this revision, this remains a candidate complete subfamily proof and is not promoted to the internally verified solution count.

The general repaired skew FKM bound outside this off-diagonal single-row-core tail remains open.