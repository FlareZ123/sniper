# Repair of the q=3 all-cost-two residual

The frozen q=3 closure proof ends its all-cost-two case with the assertion that a nonconstant binary indicator cannot have all nontrivial Fourier coefficients equal to a nonzero constant. As stated, that assertion is false: \(\delta_0\) has all nontrivial normalized Fourier coefficients \(1/K\), and \(1-\delta_0\) has all of them \(-1/K\). The residual can instead be excluded by a coupled even/odd Fourier argument using the second slice equation.

## Setup

Let \(P\) be odd, and let \(u:\mathbb Z_P\to\{0,1\}\) be the normalized skew selector with
\[
u(0)=1,\qquad u(y)+u(-y)=1\quad(y\ne0).
\]
Thus
\[
u_e(y):=\frac{u(y)+u(-y)}2=\frac{1+\delta_0(y)}2,\qquad
u_o(y):=\frac{u(y)-u(-y)}2\in\{-1/2,+1/2\}\quad(y\ne0).
\]
Use normalized Fourier coefficients \(\widehat f(\psi)=P^{-1}\sum_y f(y)\overline{\psi(y)}\). For every nontrivial \(\psi\),
\[
\Re\widehat u(\psi)=\frac1{2P},
\]
and the odd part has nonzero Fourier transform.

In the additive-slice classification of the all-cost-two residual, the two nonzero complementary slices have the form
\[
F_1(t,y)=\alpha(I(t)-V(y)),\qquad
F_2(-t,-y)=\beta(I(t)+V(y)-1),
\]
where \(\alpha,\beta\in\mathbb R\setminus\{0\}\) and \(I,V\) are binary indicators. The q-trivial coefficient must vanish at every nontrivial Y character, giving
\[
-\alpha\widehat V(\psi)+\beta\overline{\widehat V(\psi)}
=-\widehat u(\psi)\qquad(\psi\ne1).
\tag{*}
\]

## Coupled Fourier contradiction

Write \(\widehat V(\psi)=x_\psi+i y_\psi\) and \(\widehat u(\psi)=a+i b_\psi\), where \(a=1/(2P)\). Taking real and imaginary parts of (*) gives
\[
(\alpha-\beta)x_\psi=a,\qquad
(\alpha+\beta)y_\psi=b_\psi.
\]
Since the odd part of u is nonzero, \(\alpha+\beta\ne0\). Fourier inversion of the first equation says that the even part
\[
V_e(y)=\frac{V(y)+V(-y)}2
\]
is constant on \(y\ne0\). The second equation says
\[
V_o(y)=\frac{V(y)-V(-y)}2=\frac{u_o(y)}{\alpha+\beta}.
\]
For every \(y\ne0\), \(u_o(y)=\pm1/2\), so \(V_o(y)\ne0\). Since V is binary, \(V_o(y)\in\{-1/2,0,+1/2\}\); hence \(|\alpha+\beta|=1\). Consequently \(V(y)\) and \(V(-y)\) are opposite for every nonzero y, and \(V_e(y)=1/2\) for all \(y\ne0\).

Now \(V(0)\in\{0,1\}\), so for every nontrivial \(\psi\),
\[
\Re\widehat V(\psi)=\widehat{V_e}(\psi)
=\frac{V(0)-1/2}{P}\in\{-1/(2P),+1/(2P)\}.
\]
Comparing with \(x_\psi=a/(\alpha-\beta)=1/(2P(\alpha-\beta))\) gives \(|\alpha-\beta|=1\). We have therefore
\[
|\alpha+\beta|=|\alpha-\beta|=1.
\]
For real \(\alpha,\beta\), this forces \(\alpha\beta=0\), contradicting that both complementary slices are nonzero. Thus the all-cost-two residual is impossible.

This repair does not use any assertion that a nonconstant indicator cannot have constant nontrivial Fourier coefficients, and it handles the delta and complement-of-delta cases explicitly. It uses only the displayed Y-character equation, binary-valuedness of V, and the skew-selector identities for u. It should replace the final indicator-constancy argument in any q=3 manuscript revision that still contains it.
