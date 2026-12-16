# Spectral multivariate hard edge and an explicit uniform ordinary-Fisk threshold

Agent 1, 2026-12-13. Author-level analytic result; builds on the exact inverse-Gram separability theorem in [hard-edge-schur-positivity-agent1.md](hard-edge-schur-positivity-agent1.md), and A60's [polynomial-rank bulk exclusion](polynomial-rank-bulk-agent60.md) (blob f2529290832726860a85222bfc8c4eb71a3755ce). Independent review of both dependencies is outstanding. No new original problem count. The threshold is deliberately enormous; the finite two-parameter problem remains open.

## 1. Multivariate spectral extension

Write \(V=\mathbb C^m\) and, for integer \(D\ge m\),
\[
 \Omega_{D,k}=\sum_{\sigma\in S_k}D^{c(\sigma)}P_\sigma,\qquad
 B_{m,D}(X)=\sum_{k\ge0}\frac{\operatorname{tr}(\Omega_{D,k}^{-1} X^{\otimes k})}{k!}.
\]
The inverse-Gram theorem of the companion manuscript proves separability, and hence positive partial transpose (PPT), of \(\Omega_{D,k}^{-1}\) across every bipartition if \(D\ge\max(m,2m-2)\). The same manuscript proves the Haar formula
\[
 {\mathbb E}_{U\in U(D)}\exp(\operatorname{tr}(UA)+\operatorname{tr}(U^*C))
 = B_{m,D}(CA)
\]
whenever \(CA\) is supported on the first \(m\) coordinates. Here \(A,C\) are complex matrices of size \(D\); \(CA\) on the right is restricted to that subspace. This follows by Schur orthogonality and the hook-content formula and does not require \(C=A^*\).

**Theorem.** For any \(m\times m\) complex matrix \(X\) whose eigenvalues lie in the closed right half-plane,
\[
 |B_{m,D}(X)|^2\ge1
 \qquad(D\in\mathbb Z,\ D\ge\max(m,2m-2)).
\]
In particular the entire symmetric function \(B_{m,D}(\operatorname{diag}(z_1,\ldots,z_m))\) is nonvanishing whenever each \(\Re z_i\ge0\), not merely on the scalar diagonal.

Proof: by the Schur expansion the value depends only on the eigenvalues, so take \(X\) diagonal. Choose diagonal \(S\) with \(S^2=X\), put \(T=S^*=\overline S\), and extend these matrices by zero on the last \(D-m\) coordinates. Apply the Haar formula twice, to the product with its conjugate, and replace the independent Haar pair \(U,V'\) by \(U,UW\) (where \(U,W\) are independent Haar). Conditional on \(W\), the common \(U\)-integral has \(A=S+WT\), \(C=S+TW^*\). Thus
\[
 |B_{m,D}(X)|^2
 ={\mathbb E}_{R}\,B_{m,D}(H+SRT+TR^*S),\quad
 H=X+X^*,\quad R=W_{[m],[m]}.
\]
Notice that the two cross terms need not be adjoints: this is essential for different complex eigenvalues. Expanding the power series, tensor-permutation invariance combines all terms of the same three multiplicities. Phase invariance of \(W\) annihilates terms with unequal numbers of the two cross factors. The resulting coefficient with \(\ell\) copies of \(H\) and \(r\) copies of each cross term is
\[
 \frac{\operatorname{tr}[\Omega_{D,\ell+2r}^{-1}
 {\mathbb E}(H^{\otimes\ell}\otimes(SRT)^{\otimes r}\otimes(TR^*S)^{\otimes r})]}{\ell!(r!)^2}.
\]
Take the partial transpose of both operators on the last \(r\) tensor factors; the trace pairing is unchanged. The first operator is positive by the theorem. Since \(S,T\) are diagonal, \((TR^*S)^{\mathsf T}=S\overline R T\). Therefore the second is \(H^{\otimes\ell}\) tensored with a positive congruence by \(S^{\otimes 2r}\) of
\[
 {\mathbb E}[R^{\otimes r}\otimes\overline R^{\otimes r}].
\]
The latter is the compression of the Haar invariant orthogonal projection on \((\mathbb C^D)^{\otimes r}\otimes\overline{(\mathbb C^D)^{\otimes r}}\), and \(H\) is positive semidefinite by hypothesis. All trace terms are nonnegative, the constant term is 1, and absolute convergence follows from the entire matrix series on bounded sets. This proves the theorem, including repeated eigenvalues and nondiagonalizable \(X\) by the Schur expansion. The scalar result in the companion manuscript is a special case. 

## 2. Exact finite Schur expansion

Let \(F_{m,n}(x)\) denote the monic reduced ordinary reflected-Laguerre Hankel polynomial, and set \(\widehat F_{m,n}(x)=F_{m,n}(x)/F_{m,n}(0)\). For \(n\ge1\) and \(D=2m-1\),
\[
 \widehat F_{m,n}(x)
 =\sum_{\lambda\subseteq(n^m)}
 \frac{f^\lambda s_\lambda(1^m)}{|\lambda|!(D)_\lambda}
 \left(\prod_{(i,j)\in\lambda}(n+i-j)\right)x^{|\lambda|}. \tag{1}
\]
All summands have positive real coefficients. Here \(f^\lambda\) is the dimension of the Specht representation, \((D)_\lambda=\prod_{(i,j)\in\lambda}(D+j-i)\), and Young diagram rows and columns are numbered from 1. Outside the rectangle the content product is exactly zero because cell \((1,n+1)\) occurs.

For a direct proof from the ordinary Hankel reduction, put \(\alpha=m-1\), \(M=n+m-1\), and \(g(x)=\sum_{l=0}^{M}\binom Ml x^l/(l+\alpha)!\). Apply the same row and column falling-power changes to the Euler moment determinant \(\det[(x\partial_x)^{i+j} g]_{i,j=0}^{m-1}\) as for the Bessel limit. With rows \(\prod_{b=0}^{i-1}(x\partial_x+\alpha-b)\) and columns \(\prod_{b=0}^{j-1}(x\partial_x-b)\) the entries become
\[
 (M)_{\underline j} x^j \sum_{l=0}^{M-j}\binom{M-j}{l}\frac{x^l}{(l+\alpha+j-i)!}.
\]
A reciprocal factorial with a negative integer index is zero. After factoring the column prefactors, use
\[
 \binom{M-j}{l}=\sum_{q=0}^{m-1-j}\binom{m-1-j}{q}\binom n{l-q}.
\]
This is a unit-triangular column operation on the reverse-row finite-difference determinant \(\det[\sum_l\binom nl x^l/(l+\alpha+j-i)!]\). Hence its normalization by the constant term, after removing the factor \(x^{m(m-1)/2}\) in the Euler determinant, agrees with \(\widehat F\). Discrete Cauchy-Binet gives the Euler determinant as the sum over \(M\ge l_1>\cdots>l_m\ge0\) of
\[
 \Delta(l)^2\prod_{i=1}^m \binom M{l_i}\frac{x^{l_i}}{(l_i+\alpha)!}.
\]
Write \(l_i=\lambda_i+m-i\) and divide by the lowest-degree coefficient. The binomial numerators contribute precisely
\(\prod_i (M)_{\underline{\lambda_i+m-i}}/(M)_{\underline{m-i}}=\prod_{(i,j)\in\lambda}(n+i-j)\).
The factorial and Vandermonde factors give the hook-length and hook-content expressions in (1). This derivation is algebraic; no asymptotic approximation is used.

The same series with \(s_\lambda(X)\) in place of \(s_\lambda(1^m)x^{|\lambda|}\) defines the multivariate finite polynomial \(L_{m,D,n}(X)={}_1F_1(-n;D;-X)\) (complex Schur convention); on \(X=xI\), \(D=2m-1\), it equals \(\widehat F\).

## 3. Explicit threshold uniform in the order

For \(m\ge2\) let
\[
 P=4096(m+1)^5,\qquad
 N_0(m)=4m^2P^2\,2^{2mP}.
\]
**Theorem.** Every ordinary reduced polynomial \(F_{m,n}\) with integer \(n\ge N_0(m)\) is strictly Hurwitz. Thus the fixed-order threshold grows at most \(\exp(O(m^6))\) in this explicit, conservative bound.

Proof. Compare (1) at \(x=X/n\) with \(B_{m,D}(XI)\), whose expansion is identical without the factor \(c_{\lambda,n}=\prod_{(i,j)\in\lambda}(1+(i-j)/n)\). To include partitions outside the rectangle use factors \(\max(0,1+(i-j)/n)\); their product remains zero outside, and is unchanged inside. For \(k=|\lambda|\), each factor differs from 1 by at most \(k/n\), and each is between 0 and \(b=1+(m-1)/n\). Telescoping the product gives \(|c_{\lambda,n}-1|\le k^2 b^{k-1}/n\). All scalar Bessel coefficients are nonnegative. For \(|X|\le R=P^2/4\), \(t=bR\), it follows that
\[
 |\widehat F_{m,n}(X/n)-B_{m,D}(XI)|
 \le n^{-1}(t\partial_t)^2 B_{m,D}(tI).
\]
The scalar Haar formula \(B_{m,D}(tI)={\mathbb E}\exp(2\sqrt t\,h)\), \(h=\Re\operatorname{tr}R\in[-m,m]\), gives the elementary bound
\[
 (t\partial_t)^2 B_{m,D}(tI)
 \le (m\sqrt t/2+m^2t)\exp(2m\sqrt t).
\]
For \(n\ge N_0(m)\), in particular \(n\ge m^2 P\) and \(n\ge m\). Thus \(b\le2\), \(2m\sqrt t=mP\sqrt{1+(m-1)/n}\le mP+1/2\), and \(m\sqrt t/2+m^2t\le m^2P^2\). The error is at most \(m^2P^2 e^{mP+1/2}/n<1/2\), using \(e<4\) and \(e^{1/2}<2\). By the multivariate theorem (or its scalar special case), the limiting modulus is at least 1 for \(\Re X\ge0\). Therefore the finite polynomial cannot vanish on that closed half-disk.

For the remainder of the closed RHP, A60's polynomial-rank bulk theorem asserts \(F_{m,n}(x)\ne0\) if \(\min(C,\sqrt{C|x|})\ge P\), where \(C=4(N+m/2)\) and \(N=n+\lfloor m/2\rfloor-1+(m\bmod2)\). In particular \(C\ge4n\ge P\). With \(x=X/n\), \(|X|\ge R\) implies \(C|x|\ge4|X|\ge P^2\). This covers every point outside the compact half-disk, without winding or a computed covering. Since \(F_{m,n}(0)>0\) and its roots are finite, strict Hurwitz stability follows. Order one is already elementary from ordinary Laguerre zeros. QED.

The bound is explicit but not practical; a usable simultaneous-order theorem would require a much sharper relative finite-to-limit bound, or an exact finite positivity theorem. Both dependencies are author-level manuscripts pending independent review.

## 4. Finite positivity obstruction and next exact target

The matrix Haar identity gives
\[
 L_{m,D,n}(zI)={\mathbb E}\left[\det(I+sR)^n\exp(s\operatorname{tr}R^*)\right],
 \qquad s^2=z,
\]
by dual Cauchy and Schur orthogonality. One might try to transfer the inverse-Gram positivity argument by replacing the inverse operator by
\[
 \Omega_{D,k}^{-1} C_{n,k},\qquad C_{n,k}=\sum_{\sigma\in S_k}(-1)^\sigma n^{c(\sigma)}P_\sigma,
\]
whose eigenvalues give the finite falling-content factor in (1). This operator is positive semidefinite but *not* PPT in general, even at the original dimension \(D=2m-1\). With \(m=2,D=3,n=1,k=2\), it equals \((I-P_{(12)})/6\). Transposing the second factor maps \(P_{(12)}\) to \(\lvert\Omega\rangle\langle\Omega\rvert\) for the unnormalized vector \(\Omega=e_1\otimes e_1+e_2\otimes e_2\). The resulting operator has eigenvalue \(-1/6\) on \(\Omega\). Thus one cannot apply the hard-edge proof verbatim to finite \(n\). The counterexample does not disprove finite scalar or spectral stability.

There is also no general root-count shortcut via the scalar Jensen transform applied separately to a Vandermonde alternant. For example the polynomial \(p(x)=(x-(2+2i))(x-(-1/4-5i))\) has exactly one RHP root. Its degree-three falling transform \(T_3[x^j]=(3)_{\underline j}x^j\), divided by its leading coefficient, is \(x^2-sx+b\), \(s=7/8-3i/2\), \(b=19/12-7i/4\). Its discriminant is \(-95/64-19/3+(35/8)i\). Writing \(a=7/8=\Re s\), \(u=\Re(s^2-4b)<0\), \(v=\Im(s^2-4b)=35/8\), the exact inequality \(v^2<4a^2(a^2-u)\) implies \(\Re\sqrt{s^2-4b}<a\) for the principal root. Both transformed roots therefore have positive real part. Additional structure of the alternating determinant is essential.

A more promising exact target is the coefficient nonnegativity of \(\widehat F_{m,n}(iy)\widehat F_{m,n}(-iy)\) in \(y^2\). If it holds for a continuous parameter deformation of the finite polynomial from a known stable case, imaginary-axis exclusion plus the argument principle can give the unrestricted finite theorem. At integer \(m,n\) alone it is only boundary nonvanishing, not a root count. Exact experiments (script alongside this manuscript) check every coefficient for \(1\le m,n\le10\), and also nonnegative forward differences at \(n=0\) of each boundary coefficient polynomial \(b_r(m,n)\) for \(1\le m,r\le8\). The latter suggests a color-partition interpretation of the signed convolution, but neither a general positivity proof nor the necessary global homotopy is claimed here.
