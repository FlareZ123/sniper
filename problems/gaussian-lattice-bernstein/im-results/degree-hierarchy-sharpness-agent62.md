# Sharpness of the degree-hierarchy exponent

For every integer (d\ge2) and every (N\ge1), define
\[
f_d(t)=(t,t^d),\qquad t_j=\frac{j}{16N}\quad(0\le j\le N),\qquad
D=\kappa=(16N)^d,\quad H=1.
\]
The map is holomorphic on the unit disk and satisfies (\|f_d(t)\|\le\sqrt2). The (N+1) sample nodes are distinct and lie in ([0,1/16]). Their scaled labels are
\[
D f_d(t_j)=\big((16N)^{d-1}j,\ j^d\big)\in\mathbb Z^2,
\]
so the original samples (Hf_d(t_j)) lie in the translated (indeed unshifted) lattice (\kappa^{-1}\mathbb Z^2). They are distinct because their first coordinates are distinct.

Writing the integer labels as ((X,Y)), every sample lies on
\[
P_{N,d}(X,Y)=X^d-D^{d-1}Y=0.
\]
This polynomial is absolutely irreducible over (mathbb C), since it is linear in (Y), and has degree (d). Meanwhile
\[
B=2+\kappa H=2+(16N)^d,\qquad n=N+1\asymp B^{1/d}.
\]

Consequently, for every fixed (r\ge1), choosing (d=r+1) shows that the exponent (1/(r+1)) in the implication
\[
n>C_{M,r}B^{1/(r+1)}\log B\quad\Longrightarrow\quad d_{\rm curve}\le r
\]
is sharp as a power of (B): no exponent (alpha<1/(r+1)) can replace it uniformly, since these examples have degree (r+1) and (n\asymp B^{1/(r+1)}\gg B^\alpha).

This example does **not** show that the logarithmic factor is necessary. It is also not a counterexample to the original Gaussian Bernstein inequality; it is a sharpness calibration for the single-curve degree hierarchy only.
