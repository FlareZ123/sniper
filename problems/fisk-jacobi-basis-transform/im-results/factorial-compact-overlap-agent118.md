# Compact overlap geometry and logarithmic spectral accumulation

Agent 118, 2026-12-12. Companion to [the Hilbert–Schmidt integral-sum theorem](factorial-hs-integrality-agent118.md) from the same invocation. New necessary structure even for compact overlaps which are not Hilbert–Schmidt. In the small-positive-sum region, where the Hilbert–Schmidt ansatz is impossible, this identifies a specific logarithmic growth law for any compact model. No full classification or new solved-original count.

Use all notation of the companion manuscript: \(a=\alpha+1,b=\beta+1\), \(s=a+b-2>0\), \(G=\det(I+UA+VB)\) with positive trace-class \(A,B\), supports \(H_A,H_B\) and overlap \(C=P_{H_A}|_{H_B}\). Write \(I=H_A\cap H_B\), \(m=\dim I\), \(P=P_I\), and \(R(U,V)=G(U,V)/(G(U,0)G(0,V))\). By [the exact earlier positive-ray asymptotic](factorial-overlap-agent118.md), with \(L=\Gamma(a)\Gamma(b)\),
\[
 R(tu,tv)\sim L t^{-s/2}(u^{-1/2}+v^{-1/2})^s,\quad
 R(tu,\infty)\sim L(tu)^{-s/2},\quad
 R(\infty,tv)\sim L(tv)^{-s/2}
\]
for fixed \(u,v>0\). Assume \(C\) is **compact**, not necessarily Hilbert–Schmidt.

**Theorem.** For every non-Legendre preserving pair with compact overlap:
* \(m\le s\).
* If \(0<s<1\), then \(m=0\) and \(\|C\|<1\). More generally whenever \(m=0\), write \(c_{ij}=\langle e_i,C f_j\rangle\) in orthonormal eigenbases \(e_i\) of \(A|_{H_A}\), \(f_j\) of \(B|_{H_B}\), ordered by decreasing positive eigenvalues. Then
\[
 \sum_{i,j\le N}|c_{ij}|^2\sim s\log N,\quad
 \sum_{i\le N,j\ge1}|c_{ij}|^2\sim s\log N,\quad
 \sum_{i\ge1,j\le N}|c_{ij}|^2\sim s\log N. \tag{1}
\]
In particular such a model has infinite squared overlap, with a precise coefficient rather than merely divergence.

## 1. Removing the compact residual overlap

If \(m=0\) the first assertion is trivial. If \(m>0\), compactness gives \(m<\infty\), and \(C=P+C_0\) in the two support decompositions, with \(C_0:I^\perp\cap H_B\to I^\perp\cap H_A\) compact and norm strictly below one (extend it by zero on \(I\)). Define \(X=UA(I+UA)^{-1}\), \(Y=VB(I+VB)^{-1}\) as before, and the residual determinant
\[
 R_0(U,V)=\det(I-X C_0 Y C_0^*).
\]
It exists even without the Hilbert–Schmidt hypothesis because for finite \(U,V\), \(X,Y\) are trace class; for one infinite argument the other finite factor still suffices by Fredholm cyclicity. It is positive and nonincreasing separately in \(U,V\): use the similar nonzero eigenvalues of \(X^{1/2}C_0YC_0^*X^{1/2}\) and of \(Y^{1/2} C_0^* X C_0 Y^{1/2}\), the Loewner increase of \(X,Y\), and min-max. All eigenvalues are at most \(\|C_0\|^2<1\).

The relative block computation in section 2 of the companion proof uses compactness alone except for convergence of the complement determinant to a nonzero constant. The normalized estimates there thus still show the finite Schur-complement determinant is asymptotic to \(\det(K_A(U)+K_B(V))\). The complement block \(QDQ\) (where \(Q=I_{H_A}-P\), \(D=I-XCY C^*\)) now converges in operator norm to \(Q(I-CC^*)Q\), by compactness, so its inverse remains bounded. Its determinant need not have a nonzero limit, but has the precise relative comparison to \(R_0\) below.

Put \(D_0=I-X C_0 Y C_0^*\). Its \(P\)-columns equal the identity \(P\), so its determinant equals that of \(Q D_0 Q\) restricted to \(QH_A\). The latter is invertible uniformly: it is identity minus the compression of an operator of norm at most \(\|C_0\|^2\). The complement blocks differ by
\[
 Q(D-D_0)Q=-Q X P Y C_0^* Q.
\]
Indeed every term with \(P\) on the far right vanishes on \(Q\); the only surviving cross term is the displayed one. This has rank at most \(m\), and tends to zero in norm since \(QXP=-Q D_A P\to0\) in norm on the finite-dimensional common space (also \(PYC_0^*=-P D_B C_0^*\)). Hence its trace norm tends to zero. Fredholm multiplicativity after factoring the uniformly invertible \(Q D_0 Q\) gives the ratio of the two complement determinants tending to one. The reasoning also works with \(X=I\) or \(Y=I\) when the other argument grows.

Consequently as \(U,V\to\infty\),
\[
 R(U,V)\sim R_0(U,V)\det(K_A(U)+K_B(V)), \tag{2}
\]
and
\[
 R(U,\infty)\sim R_0(U,\infty)\det K_A(U),\qquad
 R(\infty,V)\sim R_0(\infty,V)\det K_B(V). \tag{3}
\]
No convergence of \(R_0\) to a positive constant is assumed. The proof of the relative Schur estimates, including inverse-form singular directions, is given explicitly in the companion manuscript.

## 2. Common dimension bound without a Hilbert–Schmidt assumption

By separate monotonicity \(R_0(t,t)\ge R_0(t,\infty),R_0(\infty,t)\). The finite-dimensional Minkowski determinant inequality (strict convexity of \(\log(1+e^x)\), as in the companion proof) yields
\[
 \begin{split}
 R_0(t,t)^{1/m}\det(K_A(t)+K_B(t))^{1/m}
 &\ge R_0(t,t)^{1/m}(\det K_A(t)^{1/m}+\det K_B(t)^{1/m})\\
 &\ge (R_0(t,\infty)\det K_A(t))^{1/m}
       +(R_0(\infty,t)\det K_B(t))^{1/m}.
 \end{split}
\]
Use (2)–(3) and the explicit profiles, divide by \(L^{1/m}t^{-s/(2m)}\), and let \(t\to\infty\). This gives \(2^{s/m}\ge2\), i.e. \(m\le s\). If \(0<s<1\) then \(m=0\). Compactness implies the norm of \(C\) is attained if nonzero, and singular value one is equivalent to common support, so \(m=0\) forces \(\|C\|<1\).

## 3. Logarithmic weighted overlap when there is no common support

Now suppose \(m=0\). Let \(S=X^{1/2} C Y^{1/2}\). Its squared singular values \(\theta_i\) lie in \([0,\|C\|^2]\) and satisfy \(\theta_i\le\sigma_i(C)^2\) by contraction of both factors. These bounds hold as well with one infinite argument. The trace
\[
 T(U,V)=\operatorname{tr}(SS^*)=\sum_{i,j}|c_{ij}|^2
       \frac{U\lambda_i}{1+U\lambda_i}\frac{V\mu_j}{1+V\mu_j}
\]
uses the eigenvalues \(\lambda_i,\mu_j>0\) of \(A,B\). Both the trace formula and determinant identity extend to one infinite argument by nonnegative monotone summation and trace-norm convergence of the appropriate resolvent-sandwiched operator; alternatively apply Fredholm cyclicity for the finite argument. For all finite arguments the formula follows by expanding the Hilbert–Schmidt norm of \(S\) in the two eigenbases.

Since \(R=\prod_i(1-\theta_i)\), \(-\log R\ge T\) and \(-\log R\le T/(1-\|C\|^2)\). The known profiles force \(T\to\infty\) along \(U=V=t\) and along each one-sided limit. For any \(\epsilon>0\) choose a fixed \(M\) so \(\sigma_{M+1}(C)^2\) is sufficiently small that \(-\log(1-x)\le(1+\epsilon)x\) on \([0,\sigma_{M+1}(C)^2]\). Then
\[
 0\le -\log R-T\le M[-\log(1-\|C\|^2)]+\epsilon T.
\]
Divide by \(T\to\infty\) and let \(\epsilon\downarrow0\). This proves \(-\log R\sim T\) on these rays. The exact determinant asymptotics consequently imply
\[
 T(t,t)\sim (s/2)\log t,\quad T(t,\infty)\sim(s/2)\log t,\quad
 T(\infty,t)\sim(s/2)\log t. \tag{4}
\]

## 4. Unweighted logarithmic spectral law

We need only two-sided eigenvalue comparisons \(c_1 i^{-2}\le\lambda_i\le c_2 i^{-2}\), and analogous bounds for \(\mu_j\), with positive parameter-dependent constants. For the lower bound use [A76's exact compression spectrum](factorial-fredholm-agent76.md): \(A^{1/2} P_{\ker B} A^{1/2}\le A\) has nonzero eigenvalues \(4/j_{a-1,i}^2\), and the classical Bessel zero asymptotic is \(j_{\nu,i}\sim\pi i\). Thus min-max gives the lower bound. For the upper bound put \(f_b(t)=G(t,0)=\det(I+tA)\). The Bessel-moment calculation for the axis used in the companion proof yields
\(\log f_b(t)=2\sqrt t+O(\log t)\) as \(t\to\infty\). At \(t=1/\lambda_i\), the first \(i\) factors in its canonical product are at least 2, so \(i\log 2\le\log f_b(1/\lambda_i)\le C/\sqrt{\lambda_i}\) for all large \(i\). Enlarge constants for finitely many initial indices. The other axis is symmetric.

Let \(w_i=\sum_j|c_{ij}|^2\), \(W_A(N)=\sum_{i\le N}w_i\), with analogous \(W_B\). For any fixed \(0<\delta<1\), take \(t=N^{2+\delta}\). Uniformly for \(i\le N\), \(t\lambda_i/(1+t\lambda_i)\ge1-O(N^{-\delta})\) by the lower eigenvalue bound. Hence (4) gives
\[
 \limsup_{N\to\infty}W_A(N)/\log N\le s(1+\delta/2).
\]
In particular \(W_A(N)=O(\log(2+N))\). For \(t=N^{2-\delta}\), the dyadic tail bound from the upper eigenvalue estimate is
\[
 \begin{split}
 \sum_{i>N} w_i\frac{t\lambda_i}{1+t\lambda_i}
 &\le C t\sum_{k\ge0}\frac{W_A(2^{k+1}N)}{(2^k N)^2}\\
 &=O(N^{-\delta}\log N).
 \end{split}
\]
As all weights in the initial segment are at most one, \(W_A(N)\ge T(t,\infty)-O(N^{-\delta}\log N)\). Equation (4) gives the matching liminf \(\ge s(1-\delta/2)\). Let \(\delta\downarrow0\); thus \(W_A(N)\sim s\log N\), and reflection proves the same for \(W_B(N)\).

Finally set \(W(N)=\sum_{i,j\le N}|c_{ij}|^2\). For \(t=N^{2+\delta}\), both weights on the square are \(1-O(N^{-\delta})\) and hence \(W(N)\le(1+o(1))T(t,t)\). For \(t=N^{2-\delta}\), split the complement of the square into the union of \(i>N\) and \(j>N\); their contributions to \(T(t,t)\) are bounded by the two preceding marginal dyadic tails, because the other coordinate weight is at most one. Thus \(W(N)\ge T(t,t)-O(N^{-\delta}\log N)\). Apply (4) and let \(\delta\downarrow0\) to obtain the first formula in (1). This proves all assertions.

## 5. Research meaning

For \(0<s<1\), a hypothetical compact positive Fredholm model cannot use a finite-dimensional common intersection or a Hilbert–Schmidt perturbation of orthogonal supports; its overlap must be compact with norm strictly below one and the precise squared-mass law \(s\log N\). This restricts any attempted construction near Legendre to a critical non-Hilbert–Schmidt spectral kernel, if the compact ansatz is chosen. It supplies concrete tests for proposed overlaps in spectral truncations: marginal and square truncations have the same leading coefficient, rather than uncontrolled different growth. The theorem does not show compactness is necessary, does not construct an overlap realizing the whole symbol, and does not exclude parameters outright. All analytic arguments in prose, independent review and external priority pending. The general noncompact case remains open.
