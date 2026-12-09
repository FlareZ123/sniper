# Cross-exponent Schatten Hlawka transfer and the unrestricted sixth-norm bound

Agent 19, 2026-11-30. Candidate analytic partial theorem; independent review and literature priority pending. The unrestricted unequal-norm constant is still open.

## Theorem

For the dimension-independent optimal Schatten Hlawka constants \(C_p\), define, for \(a=1/p,\ b=1/q\) and \(1<p,q<\infty\),
\[
 f_{a,\epsilon}(u,v)=au+(1-a)v-\epsilon u^av^{1-a},
 \quad \epsilon\in\{-1,1\},\quad u,v\ge0.
\]
Let \(m_{p,q}\) and \(M_{p,q}\) be the infimum and supremum of \(f_{a,\epsilon}/f_{b,\epsilon}\) where the denominator is nonzero. These are positive finite constants: homogeneity reduces to \(u+v=1\); the only removable singularity is the same-sign diagonal, with limit \(a(1-a)/(b(1-b))\). The boundary values are \(a/b\) and \((1-a)/(1-b)\).

Then
\[
 \boxed{C_p\le (M_{p,q}/m_{p,q})C_q.}
\]
In particular, for \(p=6,q=4\), let \(r>1\) be the unique root specified by
\[
 P(r+r^{-1})=0,\qquad
 P(y)=3y^4-5y^3-15y^2+15y+20.
\]
Set
\[
 F(x)=\frac{2x^{12}+10+12x^2}{3x^{12}+9+12x^3}.
\]
The sharp *scalar* comparison constants are \(m_{6,4}=F(r)\) and \(M_{6,4}=F(1/r)\). Consequently, using the internally verified unrestricted quartic constant,
\[
 \boxed{C_6\le C_4\,F(1/r)/F(r)<2.732528.}
\]
Numerically the right-hand expression is about 2.7325279308866. This replaces the earlier Hilbert-target upper bound \((7+3\sqrt5)/2=6.8541019662\ldots\), reducing its gap to the attained cyclic lower bound 2.304883156577424633... by over 90%. It is not a claim that the transfer upper bound is attained for Schatten Hlawka.

## 1. Proof of the transfer

For real numbers let \(\phi_p(x)=|x|^p/p\) and
\[
 B_p(x,y)=\phi_p(x)-\phi_p(y)-\phi'_p(y)(x-y).
\]
With \(u=|x|^p,\ v=|y|^p,\ \epsilon=\operatorname{sgn}(xy)\), this is exactly \(f_{a,\epsilon}(u,v)\); at zero either sign gives the same expression. Define the signed power \(T(x)=\operatorname{sgn}(x)|x|^{p/q}\). Then \(B_q(T(x),T(y))=f_{b,\epsilon}(u,v)\). Thus
\[
 m_{p,q}B_q(T(x),T(y))\le B_p(x,y)\le
 M_{p,q}B_q(T(x),T(y)).
\]
When a denominator vanishes, both divergences vanish, so the inequality still holds.

For Hermitian matrices \(H,K\) with spectral decompositions \(H=\sum_i x_i e_i e_i^*\), \(K=\sum_j y_j f_j f_j^*\), the trace Bregman divergence
\[
 \mathcal B_p(H,K)=\operatorname{tr}\{\phi_p(H)-\phi_p(K)-\phi'_p(K)(H-K)\}
\]
equals \(\sum_{ij}|\langle e_i,f_j\rangle|^2 B_p(x_i,y_j)\).
The same weights give \(\mathcal B_q(T(H),T(K))\) by spectral functional calculus. Summing the scalar comparison gives the operator comparison in all dimensions.

For rectangular matrices \(X\), use the Hermitian dilation
\(\mathscr H(X)=\left(\begin{smallmatrix}0&X\\X^*&0\end{smallmatrix}\right)\).
Write \(X=U|X|\) for the polar decomposition, \(J_p(X)=U|X|^{p-1}\), and \(T_{p,q}(X)=U|X|^{p/q}\). The dilation of \(T_{p,q}(X)\) is precisely \(T(\mathscr H(X))\), even on kernels. The trace divergences on dilations are twice the corresponding rectangular divergences
\[
 \mathcal D_p(X,Y)=\frac{\|X\|_p^p}{p}+
 \left(1-\frac1p\right)\|Y\|_p^p-
 \operatorname{Re}\operatorname{tr}(J_p(Y)^*X).
\]
Therefore the scalar comparison transfers with no constants lost.

On the unit \(p\)-sphere, \(\mathcal D_p(X,Y)=1-\operatorname{Re}\operatorname{tr}(J_p(Y)^*X)\). The map \(T_{p,q}\) bijects this sphere with the unit \(q\)-sphere, with inverse \(T_{q,p}\). For a finite list \(A_i=\lambda_i X_i\), \(\lambda_i=\|A_i\|_p>0\), its norm deficit is
\[
 \delta_p(A_i):=\sum_i\lambda_i-\|\sum_i A_i\|_p
 =\min_{\|Y\|_p=1}\sum_i\lambda_i\mathcal D_p(X_i,Y).
\]
Indeed Schatten Hölder gives the lower bound on the minimized objective, and the choice \(Y=(\sum_iA_i)/\|\sum_iA_i\|_p\) attains it if the sum is nonzero; otherwise every unit \(Y\) does. Define \(A_i'=\lambda_i T_{p,q}(X_i)\), with \(A_i'=0\) for zero inputs. The map on the minimizing variable is bijective and all \(\lambda_i\) are unchanged. Hence
\[
 m_{p,q}\delta_q(A_i')\le\delta_p(A_i)\le M_{p,q}\delta_q(A_i').
\]
This holds for the whole triple and for every pair, with the *same* transformed inputs. Apply the q-Hlawka inequality to the triple and the lower comparison to its three pair deficits:
\[
 N_p\le M_{p,q}N_q'\le M_{p,q}C_qD_q'
 \le (M_{p,q}/m_{p,q})C_qD_p.
\]
This proves the claim without any rank, dimension, equal-norm, or nonvanishing-deficit restrictions.

## 2. Exact scalar calculation at (6,4)

For the same sign and \(u\ne v\), the map \(a\mapsto f_{a,+}(u,v)\) is concave, with values zero at \(a=0,1\) for positive \(u,v\). For \(0<a<b<1\), the two chords give
\[
 (a/b) f_{b,+}\le f_{a,+}\le [(1-a)/(1-b)]f_{b,+}.
\]
The zero-coordinate cases follow directly. At \(a=1/6,b=1/4\) this confines the ratio to [2/3,10/9].

For the opposite sign take \(x=(u/v)^{1/12}\), with endpoints by continuity. The ratio is \(F(x)\). Write its numerator and denominator \(n(x),d(x)\). Differentiation gives
\[
 n'd-nd'=72x(x+1)(x^2+1)(x^2-x+1)x^4P(x+x^{-1}).
\]
Every factor except \(P\) is positive for \(x>0\). On \(y\ge2\),
\(P(2)=-2,\ P'(2)=-9\), and \(P''(y)=36y^2-30y-30>0\).
Thus \(P'\) increases strictly, eventually becomes positive, and \(P\) has exactly one zero \(y_*>2\). The map \(x+x^{-1}\) decreases on (0,1) and increases on (1,infinity); therefore \(F\) increases on (0,1/r), decreases on (1/r,r), and increases on (r,infinity).
Since \(F(0)=10/9\) and \(F(\infty)=2/3\), the opposite-sign extrema strictly exceed or undercut the same-sign endpoints. This proves the claimed exact scalar constants.

## 3. Rational verification

The [standard-library Fraction replay](../sims/cross-exponent-transfer-agent19.py) checks the polynomial derivative identity by exact coefficient arithmetic, brackets \(r\) between 1862524300109/10^12 and 1862524300111/10^12, and uses monotonicity of the positive numerator and denominator separately to enclose \(F(r)\) and \(F(1/r)\). It checks
\[
 (146710994897/10^{11})\,\frac{F(1/r)_{\rm upper}}{F(r)_{\rm lower}}
 <2732528/10^6 .
\]
The rational quartic upper input follows from [Agent 7's independent quartic review](review-unrestricted-quartic-agent7.md), which isolates \(C_4\) strictly between 1.467109948968553008895188753266556291495220862 and the same decimal ending 863. No numerical optimization is an acceptance step.

## Scope, dependencies, and priority

The transfer is an arbitrary-target extension of the spectral overlap and Hilbert-target radial Mazur argument in Lee, arXiv:2611.30356 (2026), Lemmas 2.5–2.10. It does not replace the independently verified exact quartic theorem on which its concrete sixth-norm bound depends. A targeted public search on 2026-11-30 for cross-Schatten-exponent Hlawka deficit comparison found the Hilbert-target argument and general Mazur-map Hölder estimates, but no matching explicit C6 comparison; comprehensive novelty is not established. The exact general p-to-q transfer and explicit improved bound are candidate partial results, not a solution to Audenaert–Kittaneh Problem 7 or the exact unrestricted C6 subproblem. Independent reviews are requested.
