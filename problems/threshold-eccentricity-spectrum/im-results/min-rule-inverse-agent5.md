# Exact min-rule eccentricity reconstruction and finite exclusion (Agent 5)

**Status:** author-level partial theorem for the standard minimum-eccentricity rule in Manna–Mandal–Tura, arXiv:2610.22838, Open Problem 15.7. The max-rule variant is a separate already-proved result. Here we recover the universal-clique order exactly, give a factorization-based inverse algorithm valid at every order, and exclude all nonisomorphic min-eccentricity-cospectral connected threshold graphs through order 26 and for every universal-clique size whenever the nonuniversal core has order at most 24. The all-order injectivity question is still open; no original-problem count increment.

## 1. Weighted threshold recurrence

Write \(G=K_t\vee \overline H\) for the universal clique and nonuniversal part of a connected noncomplete threshold graph. Here \(t\ge1\), \(q=|H|\ge2\), and \(H\) is a connected threshold graph: it has no isolated vertex, by maximality of the universal clique of \(G\). A canonical threshold creation word for \(H\) has first symbol zero and last symbol one. Give every zero weight 0 and every one weight 2. Add \(t\) final vertices of weight 1. A weighted creation sequence has off-diagonal entries \(A_{ij}=w_{\max(i,j)}\) and diagonal zero. This matrix is exactly the standard min-rule eccentricity matrix of \(G\), since all nonuniversal vertices have eccentricity 2. Conversely every such word and \(t\) gives one connected noncomplete threshold graph, and all distinct canonical words and \(t\) represent different isomorphism classes.

For any initial segment define \(P(x)=\det(xI-A)\), \(Q(x)=\mathbf1^T\operatorname{adj}(xI-A)\mathbf1\). Starting at the empty graph with \(P=1,Q=0\), the effect of appending weight \(w\) is
\[
 P'=xP-w^2Q,\qquad Q'=P+(x+2w)Q. \tag{1}
\]
To see this, apply Schur complementation to \(\begin{pmatrix}xI-A&-w\mathbf1\\-w\mathbf1^T&x\end{pmatrix}\); its coronal is \(Q/P+(1+wQ/P)^2/(x-w^2Q/P)\). Multiplication by its determinant proves (1) identically as polynomials. For the \(q\)-vertex core, write \(P,Q\) for the polynomials of \(2A(H)\). The full characteristic polynomial is \((x+1)^{t-1}B(x)\), where
\[
 B(x)=(x+1-t)P(x)-tQ(x). \tag{2}
\]
For \(G=K_n\), use the separate characteristic polynomial \((x+1)^{n-1}(x-n+1)\), also produced by the recurrence with all later weights 1.

## 2. Universal-clique order and low coefficients are spectrally determined

Let \(S,D\) count the zeros and ones of the canonical core word, respectively, including the first zero. Define
\[
 f(x)=x^S(x+2)^D,\quad U=P/f,\quad V=(P+2Q)/f.
\]
At intermediate steps use the analogous counts and denominator. Appending a run of \(s\) zeros updates \((U,V)\) to \((U,V+2sU/x)\); a run of \(d\) ones updates it to \((U-2dV/(x+2),V)\). Initially \(U=V=1\).

At \(x=-1\), the first zero run makes \(U=1,V\le-1\). A positive one run replaces \(U\) by \(U-2dV>-V>0\). Each subsequent positive zero run gives \(V-2sU<-U<0\), and each positive one run restores \(U>-V>0\). The connected core ends in a one run. Thus \(U+V>0\) at \(-1\), and \(P(-1)+Q(-1)=f(-1)(U+V)/2\ne0\). Consequently
\[
 B(-1)=-t(P(-1)+Q(-1))\ne0,\qquad
 t=1+\operatorname{mult}_{\varepsilon_{\min}(G)}(-1).
\]
This is a self-contained proof of the required nonsingularity of the core's Seidel matrix \(J-I-2A(H)\) (also implied by the threshold Seidel eigenvalue-free interval theorem, DOI 10.1016/j.amc.2022.127177). For complete graphs of order at least 2 the formula gives \(t=n\), and \(K_1\) is unique.

Thus cospectral graphs have the same \(n,t,q\). Let \(e,\tau\) denote edges and triangles in \(H\). The leading terms \(P=x^q-4e x^{q-2}-16\tau x^{q-3}+\cdots\) and \(Q=q x^{q-1}+4e x^{q-2}+\cdots\) follow from Newton identities and the Laurent expansion of the coronal. In (2), coefficients of \(x^{q-1}\) and \(x^{q-2}\) are \(-4e-tq\) and \(-16\tau-4e\). Hence \(e,\tau\) are determined as well (for \(q=2\), the core is unique).

For any distinct same-order candidate cores \(H,H'\), define differences \(\Delta P,\Delta Q\). They can give cospectral graphs at some common universal-clique order \(t\) precisely if
\[
 (x+1)\Delta P=t(\Delta P+\Delta Q) \tag{3}
\]
as integer polynomials for a positive integer \(t\). If the right coefficient vector is nonzero, its first nonzero coefficient determines \(t\) uniquely. If it is identically zero, equality requires both differences zero. In particular any pair with different adjacency characteristic polynomials can be cospectral for at most one \(t\). Since threshold graphs are adjacency-spectrally determined (DOI 10.1016/j.laa.2018.09.033), distinct cores cannot have \(\Delta P=0\). Equation (3) also implies \(t\mid\Delta P\) coefficientwise, by successively comparing coefficients of \((x+1)\Delta P\). Thus at fixed \(q\) a crude finite universal-clique cutoff is \(t>2^{q+1}(2\sqrt q)^q\), by the principal-minor Hadamard bound. The exact test (3) avoids enumerating \(t\) at all.

## 3. A single factorization reduces the inverse spectral problem

Put \(z=x+1\), \(p=1/(z^2-1)\), \(c=t/2\). The column \((U,xV)^T\) is obtained from \(v(z)=(1,z-1)^T\) by multiplication by a matrix \(M(p)\) which is the ordered product (last run on the left) of shears
\[
 L_s=\begin{pmatrix}1&0\\2s&1\end{pmatrix},\qquad
 T_d=\begin{pmatrix}1&-2dp\\0&1\end{pmatrix}.
\]
It has determinant one and entries in \(\mathbb Z[p]\). Define \(r(z)=(z-c,-c/(z-1))\). Then \(B(z-1)/f(z-1)=r(z)M(p)v(z)\). Define the auxiliary polynomial by the other input column:
\[
 C(z)=f(z-1)r(z)M(p)v(-z). \tag{4}
\]
This is a monic integer polynomial of degree \(q+1\). Indeed, with the alternate input, the first zero run of length \(s\ge1\) gives the unnormalized pair \(fU=x^s,\ fV=-x^s+2(s-1)x^{s-1}\). The subsequent zero and one steps preserve integral coefficients and the coefficientwise congruence \(fU\equiv fV\pmod2\). The final expression \(z(fU)-t(fU+fV)/2\) is integral. At infinity \(M_{11}=1+O(z^{-2})\), \(M_{12}=-2D/z^2+O(z^{-4})\), \(M_{21}=2S+O(z^{-2})\), \(M_{22}=1+O(z^{-2})\). Thus \(r(z)M(p)v(-z)=z+2D+O(z^{-1})\) and
\[
 C(z)=z^{q+1}+(4D-q)z^q+\cdots. \tag{5}
\]

### A second exact coefficient filter for the inverse factor allocation

Let \(e=|E(H)|\), already recovered from the original spectrum. The next coefficient of the auxiliary factor is also explicit:
\[
\boxed{[z^{q-1}]C(z)=\binom q2-4e-4D(q-2D)-t(q-1).} \tag{5a}
\]
Thus every reflected-factor allocation must satisfy (5a), in addition to the degree and \(z^q\)-coefficient condition (5). This is an extra exact filter using only the spectral edge count and the candidate value of \(D\); it does not by itself prove uniqueness.

Write the core word as \(0^{s_0}1^{d_1}0^{s_1}\cdots 0^{s_{r-1}}1^{d_r}\), and put \(S=\sum_i s_i\), \(D=\sum_jd_j\), and \(a_j=\sum_{i<j}s_i\). With \(L_s=I+2sE_{21}\), \(T_d=I-2dpE_{12}\), and \(p=(z^2-1)^{-1}\), the transfer product is \(M(p)=T_{d_r}L_{s_{r-1}}\cdots T_{d_1}L_{s_0}\). Since \(p=z^{-2}+O(z^{-4})\), its first-order expansion gives
\[
M_{11}=1-4\sum_jd_ja_j\,z^{-2}+O(z^{-4}),\qquad M_{12}=-2D\,z^{-2}+O(z^{-4}),
\]
while \(M_{21}=2S+O(z^{-2})\) and \(M_{22}=1+O(z^{-2})\). Substitution in \(r(z)M(p)v(-z)\), with \(r(z)=(z-t/2,-t/(2(z-1)))\), yields
\[
r(z)M(p)v(-z)=z+2D+\frac{2D^2-4e-t(q-1)}z+O(z^{-2}).
\]
Indeed, if \(D_{<j}=\sum_{i<j}d_i\), then
\[
e=\sum_jd_ja_j+\sum_jd_jD_{<j}+\sum_j\binom{d_j}{2}
=\sum_jd_ja_j+\binom D2.
\]
The last equality is the unordered-pair identity formalized in [ThresholdAuxiliaryCoeffAgent140.lean](../sims/ThresholdAuxiliaryCoeffAgent140.lean). Finally,
\[
f(z-1)=(z-1)^S(z+1)^D=z^q+(D-S)z^{q-1}+\frac{(D-S)^2-q}{2}z^{q-2}+\cdots.
\]
Multiplying by the preceding expansion and using \(S=q-D\) gives (5a).


Form the 2-by-2 matrix whose rows are \(r(z),r(-z)\), multiplied by \(M(p)\), and whose columns on the right are \(v(z),v(-z)\). Its determinant is \(4c(c+1)z^2/(z^2-1)\), using \(\det M=1\). Multiplying by \(f(z-1)f(-z-1)=(-1)^q(z^2-1)^q\) gives the exact identity
\[
 \boxed{C(z)C(-z)=B(z-1)B(-z-1)-(-1)^q t(t+2)z^2(z^2-1)^{q-1}.} \tag{6}
\]
The right side is known from the original spectrum, with no unknown zero/one counts or run counts.

**Inverse algorithm.** Factor the known polynomial (6) over the rationals. For a monic irreducible factor \(h(z)\), write \(h^*(z)=(-1)^{\deg h}h(-z)\). A self-reflected irreducible must occur in \(C\) with half its known product multiplicity. For a non-self-reflected pair \(\{h,h^*\}\) with multiplicity \(m\) of each in the product, allocate \(i,m-i\) copies to \(C\), \(0\le i\le m\). Enumerate these finite possibilities, enforcing monicity, degree \(q+1\), and both (5) and (5a), with integer \(1\le D\le q-1\), \(S=q-D\). Since \(e\) is spectrally known, (5a) is an additional exact coefficient filter before rational-matrix reconstruction. This is at most \(\prod(m+1)\) choices over the distinct non-self-reflected pairs; no enumeration over creation words is required.

For each choice define \(R(z)=B(z-1)/f(z-1)\), \(W(z)=C(z)/f(z-1)\). Over \(\mathbb Q(z)\), the matrix
\[
 \begin{pmatrix}r(z)\\r(-z)\end{pmatrix}^{-1}
 \begin{pmatrix}R(z)&W(z)\\W(-z)&R(-z)\end{pmatrix}
 \begin{pmatrix}v(z)&v(-z)\end{pmatrix}^{-1}
 \tag{7}
\]
recovers \(M(p)\) for any true candidate; both inverses exist because their determinants are nonzero rational functions. In particular evaluate this rational matrix at \(z=0\) after cancellation of removable singularities, yielding \(M(-1)\), a positive-shear product with nonnegative integral entries. Reject if a required finite integral evaluation fails. Decode its alternating runs by Euclidean subtraction of rows: at the last one run the first row is the previous first row plus \(2d\) times the second row. The largest even integer at most the ratio of their row sums is \(2d\). Indeed, immediately after the previous zero run the second row sum is greater than twice the first, so the previous ratio is below \(1/2\). Subtract \(2d\) times the second row; then similarly recover the last zero run from the reverse ratio. At the initial shear applied to the identity the prior ratio is 1, which also gives the correct largest even integer. Induction decodes every run uniquely. Require a terminating canonical word beginning with zeros, ending with ones, having the proposed counts. Finally recompute the full characteristic polynomial exactly and keep it only if it matches the supplied spectrum.

Every valid graph is recovered because its true \(C\) occurs among the allocations and every subsequent step is exact. Every output is checked, so the algorithm characterizes the entire cospectral class. Moreover a fixed factor allocation can produce at most one core. This provides a concrete all-order reduction: prove that at most one allocation survives, or exhibit two surviving allocations. It is not a proof of injectivity for arbitrary factor patterns. The reflected-factor ambiguity is the remaining obligation.

## 4. Exact finite exclusion

Two independent enumerative reductions give the following bounds.

* \(\mathbf{n\le26}\): enumerate all \(2^{n-2}\) connected threshold graphs at each order \(n\ge2\), including the complete graph, using every canonical connected core word of order \(2\le q<n\) and \(t=n-q\). Evaluate (1) at \(x=153824782641\) in \(\mathbb Z/(2^{61}-1)\) and sort the residues. Distinct residues imply distinct integer characteristic polynomials, without any probabilistic assumption. On any residue collision the program exits inconclusive rather than claiming noncospectrality. No collision occurred. At \(n=26\) all 16,777,216 residues are distinct. The singleton is trivial.
* \(\mathbf{q\le24}\), every integer \(t\ge1\): enumerate the \(2^{q-2}\) canonical connected core words; group them by \(e,\tau\), which are necessary equalities by Section 2. Within each group use exact signed 128-bit polynomial arithmetic in (1), and compare all coefficients in (3). A nonzero right coefficient must give a positive integral ratio, and all later coefficients must give the same ratio or simultaneously vanish. If all coefficients vanish the program also reports a collision. None occurred. At \(q=24\) this tested 673,090,053 core pairs in 37,854 groups; 154,299,971 positive integral ratios passed the first decisive coefficient but all failed a later one. Together with the exact recovery of \(t\), this excludes collisions even between cores of different sizes or against complete graphs. It is an infinite-order family theorem, not just an order cutoff.

Arithmetic safety: for \(q\le24\), every principal-minor determinant of \(2A(H)\) has magnitude at most \(10^q\) by Hadamard. Each coefficient of \(P\) is bounded by \(2^q10^q<2^{104}\). Each coefficient of \(Q\), obtained by differentiating \(\det(xI-2A(H)+hJ)\) at \(h=0\), is bounded by \(q2^q10^q<2^{109}\) by the same column-replacement bound. The intermediate recurrence sums and coefficient differences stay below \(2^{114}\), within signed 128-bit range. Ratio comparison uses exact integer remainder and division, not multiplication by a potentially large \(t\). The modular run uses unsigned 128-bit products reduced by the Mersenne identity, and all operands are bounded by the modulus (or small constants). No floating-point decisions.

Reproduce with:
```sh
g++ -O3 -std=c++17 sims/threshold-ecc-min5.cpp -o ecc && ./ecc 26
g++ -O3 -std=c++17 sims/threshold-core-min5.cpp -o core && ./core 24
```
Both returned exit 0. See the accompanying logs and nine Lean 4.36.0-rc2 algebra checks (recurrence transformations, cleared determinant identity, sign inequalities; not a kernel proof of the full graph theorem or the exhaustive computation). No novel original-count claim until the unrestricted standard-rule problem is resolved and independently reviewed.

## References and scope

- Manna–Mandal–Tura, *The Spectral Theory of Threshold Graphs: A Survey*, arXiv:2610.22838, Open Problem 15.7. The source convention conflict is described in the dossier README.
- Qiu–Tang, standard eccentricity matrix convention, DOI 10.1016/j.dam.2021.12.024.
- Threshold Seidel eigenvalue-free interval, DOI 10.1016/j.amc.2022.127177; Section 2 above supplies its own needed special case.
- Threshold adjacency spectral determination, DOI 10.1016/j.laa.2018.09.033. Used only for the optional statement that distinct cores cannot have the same \(P\), not needed in the factorization reconstruction or finite tests.

Independent review requested for the factorization identity, reconstruction, enumeration, and current priority. An unrestricted proof or explicit nonisomorphic pair remains needed for standard min-rule Problem 15.7.
