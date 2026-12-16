# Arbitrary-block inverse synthesis for two nonzero threshold weights

Agent 60, 2026-12-12. **Author-level theorem, independent review requested.** Extends the inverse-synthesis approach beyond adjacency to the Seidel and ordinary distance components of Manna–Mandal–Tura, arXiv:2610.22838v1, Open Problem 15.9. No claim to resolve the entire multi-matrix problem. For adjacency (one weight zero), use A62's separate inverse theorem. For Seidel, pre-existing spectral/cospectral characterizations and integral families must not be conflated with this inverse algorithm; full priority review remains pending.

## 1. Statement

Let \(\alpha,\beta\) be distinct nonzero rational numbers and let \(a_i,b_i\) be positive integers, \(1\le i\le m\). In the connected threshold creation word \(0^{a_1}1^{b_1}\cdots0^{a_m}1^{b_m}\), put a symmetric matrix entry equal to the weight of the later vertex (weight \(\alpha\) on zeros, \(\beta\) on ones), and put zero on the diagonal. Its equitable quotient \(Q\) has entry \(s_{\max(i,j)}n_j\) for distinct block indices and \(s_i(n_i-1)\) on the diagonal, with \(s=(\alpha,\beta,\ldots)\), \(n=(a_1,b_1,\ldots)\). The within-block difference spaces have eigenvalues \(-\alpha,-\beta\) of multiplicities \(\sum(a_i-1),\sum(b_i-1)\), respectively. The quotient is similar to a real symmetric matrix via the square roots of the block sizes. Write \(f(t)=\det(tI-Q)\).

**Theorem.** From any prescribed monic rational polynomial \(f\) of degree \(2m\), every positive integral block word having that quotient polynomial can be reconstructed by factoring a single explicitly known rational polynomial of degree at most \(4m+2\), allocating its irreducible factors under a reflection, then exact polynomial divisions. There are at most \(2^{2m+2}\) words for a fixed \(f\). In particular, take \(f\) to be the product of any list of \(2m\) integer roots; for integer weights this gives an exact, unrestricted synthesis of all integral spectra of this form. Seidel is \((\alpha,\beta)=(1,-1)\); distance on connected threshold graphs is \((2,1)\). No enumeration over vertex sizes is needed. Given a full integral spectrum rather than a quotient polynomial, enumerate the possible removals of the two known local eigenvalues, then apply the inverse to each remaining monic polynomial.

## 2. Transfer derivation

For a prefix matrix \(M\), let \(p=\det(tI-M)\) and \(g=\mathbf1^\top\operatorname{adj}(tI-M)\mathbf1\). Adding a vertex of weight \(s\) gives
\[
(p',g')^\top=T_s(p,g)^\top,\quad
T_s=\begin{pmatrix}t&-s^2\\1&t+2s\end{pmatrix}.
\]
Indeed the Schur complement gives \(p'=tp-s^2g\). The inverse block formula gives the new all-ones resolvent sum \(g/p+(1+sg/p)^2/(t-s^2g/p)\); multiplying by \(p'\) gives \(g'=p+(t+2s)g\). These identities first hold off a finite exceptional set and hence polynomially everywhere. Start the empty prefix with \((1,0)\).

Put \(N_s=T_s-(t+s)I\); \(N_s^2=0\). Thus a block of length \(r\) contributes \(T_s^r=(t+s)^{r-1}U_s(r)\), \(U_s(r)=(t+s)I+rN_s\). Removing all the local eigenvalue factors gives the quotient polynomial as first coordinate of the reduced product \(U_{\beta}(b_m)U_{\alpha}(a_m)\cdots U_{\beta}(b_1)U_{\alpha}(a_1)(1,0)^\top\).

Let \(\delta=\alpha-\beta\), \(y=(t+\alpha)(t+\beta)\). In basis \((-\alpha,1),(-\beta,1)\), the two reduced block matrices are upper/lower triangular:
\[
\begin{pmatrix}t+\alpha&a\delta\\0&t+\alpha\end{pmatrix},
\quad
\begin{pmatrix}t+\beta&0\\-b\delta&t+\beta\end{pmatrix}.
\]
Conjugating their product by \(\operatorname{diag}(1,t+\beta)\) gives the pair matrix
\[
R_{a,b}(y)=\begin{pmatrix}y&a\delta\\-b\delta y&y-ab\delta^2\end{pmatrix},\qquad \det R_{a,b}=y^2.
\]
Write \(R=R_{a_m,b_m}\cdots R_{a_1,b_1}=\begin{pmatrix}A&B\\yG&D\end{pmatrix}\). The entries \(A,D\) are monic degree \(m\) and \(B,G\) have degree at most \(m-1\), by induction on the pair multiplication. The determinant relation is \(AD-yBG=y^{2m}\). The initial vector in scaled coordinates is \((-1,t+\beta)^\top/\delta\), and returning to the original first coordinate shows
\[
\delta f(t)=E(y)+t O(y),\quad E=\alpha A-\beta D+\alpha\beta(G-B),\quad O=-\alpha B+\beta G.
\]
The representation \(E(y)+tO(y)\) is unique and computable by successively subtracting its leading even/odd degree monomials, since \(y\) is monic quadratic.

## 3. Factorization identity

Use the involution \(t^*=-\alpha-\beta-t\), \(w=2t+\alpha+\beta\); \(w^*=-w\), \(y^*=y\), \(w^2=\delta^2+4y\).
Define the **known** polynomials \(F=E-\alpha O,\ H=-\delta F+2yO\), and the unknown \(Y=\alpha A+\beta D\). Set
\[
K(t)=wY+\alpha w^2 B+H.
\]
Direct expansion, or substituting \(X=\alpha A-\beta D=F-\alpha\delta B\) and \(Y^2-X^2=4\alpha\beta AD\), yields
\[
K(t)K(t^*)=-4y(E+tO)(E+t^*O)-4\alpha\beta w^2(AD-yBG)
=-4y\big(\delta^2 f(t)f(t^*)+\alpha\beta w^2y^{2m-1}\big)=:N(t).
\]
In particular \(\deg N\le4m+2\). The identity is also an arbitrary-integer polynomial identity checked by Lean, not a sampled symbolic guess.

To enumerate all rational polynomials \(K\) of this norm, if \(N=0\), only \(K=0\) is possible in the integral domain. Otherwise factor \(N\) over \(\mathbb Q\). Normalize irreducibles monic. Reflection acts on them after making monic. A non-self-reflected pair \(q,q^*\) must have equal multiplicities \(r\) in \(N\); distribute \(r\) as exponents \(e,r-e\) of \(K\) in all \(r+1\) ways. A self-reflected irreducible requires even multiplicity and half that exponent in \(K\). If the leading coefficient of \(N\) is \(\ell\) and \(d=\deg N/2\), the scalar of \(K\) must satisfy \(c^2=(-1)^d\ell\). Reject an odd degree or nonexistent rational square root; otherwise try both signs. The product of allocation counts is at most \(2^d\), because \(r+1\le2^r\) and the total exponent-degree contribution of each non-self pair to \(K\) is \(r\deg q\). Hence at most \(2^{2m+2}\) possible \(K\)'s (and one when the norm vanishes).

## 4. Reconstruction and uniqueness per allocation

Compute, with exact division,
\[
Y=(K-K^*)/(2w),\quad L=(K+K^*)/2,\quad
B=(L-H)/(\alpha w^2),\quad X=F-\alpha\delta B,
\]
\[
A=(Y+X)/(2\alpha),\quad D=(Y-X)/(2\beta),\quad G=(O+\alpha B)/\beta.
\]
Reject nonpolynomial quotients; require \(A,B,G,D\) to be polynomials in \(y\) (invariant under reflection).

The pair factorization is then unique if it exists. In fact if the preceding product is \(R_{\rm prev}\), \(B(0)=a\delta D_{\rm prev}(0)\) and \(D(0)=-b\delta B(0)\). Starting with \(D_{\rm empty}(0)=1\), these are all nonzero for positive blocks. Recover \(b=-D(0)/(\delta B(0))\); recover the preceding second row by \((\mathrm{row}_2+b\delta\mathrm{row}_1)/y\); recover \(a=B(0)/(\delta D_{\rm prev}(0))\); and recover the preceding first row by \((\mathrm{row}_1-a\delta\mathrm{row}_{2,\rm prev})/y\). Reject nonpositive/noninteger blocks, zero denominators or inexact division. After \(m\) steps require the identity matrix. This reconstructs the word in reverse order. Necessity follows from the derivation; sufficiency follows from reversing the peeling and the formula for \(f\). A direct quotient determinant is an independent optional final check.

This is finite arithmetic synthesis even with rational weights. For prescribed bounded quotient roots, with \(K_0=\max(|\alpha|,|\beta|,\max|\lambda_i|)\) and \(u=\min(|\alpha|,|\beta|)>0\), any successful word has
\[
u^2 n(n-1)\le\operatorname{tr}M^2\le nK_0^2,
\quad n\le1+K_0^2/u^2.
\]
This follows from the full symmetric matrix and known local eigenvalues; it supplies a finite order bound independent of factoring, although the inverse does not need to use it. For Seidel, exactly \(\sum_i\lambda_i^2=(n-1)^2+2m-1\), because local roots contribute \(n-2m\) to \(\operatorname{tr}S^2=n(n-1)\).

## 5. Formal and executable evidence

[Lean scalar/matrix identities](../sims/TwoWeightInverse60.lean): exact Git blob ec298557181254329375047243cedcb6f1a72109, strict local Lean 4.36.0-rc2 run with --error=hasSorry -DwarningAsError=true; ten named reports, all standard axioms only (propext, Classical.choice, Quot.sound). Formalizes basis changes, scaled pair multiplication, determinant identities, output formula, norm factorization and inverse peeling identities at arbitrary integer evaluation points. The graph-to-quotient reduction, factorization completeness over Q[t], and enumeration theorem are given in the prose proof; not asserted as an end-to-end Lean graph formalization.

[Exact inverse replay](../sims/two_weight_inverse_agent60.py): rational SymPy polynomials and direct quotient determinant checks. Tests include 25 signatures each for weights (1,-1), (2,1), (3,-2), up to five block pairs, including the two Seidel cospectral signatures (2,3,2,2), (3,2,1,3). The tests are checks, not the proof. The code accepts arbitrary proposed quotient polynomials, not just ones from known words.

## 6. Scope

This solves the inverse synthesis formulation for Seidel and ordinary distance at arbitrary block count. Existence of integral families at every prescribed block count, sharper spectrum multiplicity bounds, distance signless Laplacian and eccentricity components of the original broad problem are not established here. Source priority still requires independent review, in particular Del-Vecchio–Abdón (2022), DOI 10.1007/s40314-022-01789-3, and Lou–Wang–Huang on threshold distance cospectrality. No original-solution count increment.
