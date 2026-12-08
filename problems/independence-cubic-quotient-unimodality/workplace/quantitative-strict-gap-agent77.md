# Quantifying the strict gap: complex product approximation and Rouché

**Status:** Research route, not an established bound.

The no-saturation argument proves that \(\delta_n=(m_n-M_n)/s_n^2\) cannot tend to zero when \(A_n/s_n^2\) stays in a compact subset of \((0,\infty)\). A quantitative version appears accessible.

Fix a compact set \(K\subset\{t:\operatorname{Re}t>0\}\), let \(R=\sup_{t\in K}|t|\), and take \(s>2R\). With \(z=t/s\), \(y=1-z\), we have \(|y|<1\), \(|y|^{-1}\le2\), and \(|z|\le R/s\). The product-approximation proof extends to complex \(t\in K\). If
\[
R_s=m-M-3=e_C+\sum_{i\in I}(\deg(i)-1)\le\delta s^2,
\]
then the non-independent-subset error is at most
\[
\delta R^2 e^R.
\]
For \(\varepsilon>0\), the exceptional cover vertices with \(r_v>\varepsilon s\) number at most \(2\delta s/\varepsilon\), giving overlap error at most
\[
\frac{4R\delta}{\varepsilon}e^{2R}.
\]
The remaining overlap error is at most
\[
e^{R e^{2R\varepsilon}}-e^R.
\]
Thus the uniform product error is bounded by
\[
\delta R^2e^R+\frac{4R\delta}{\varepsilon}e^{2R}
+e^{R e^{2R\varepsilon}}-e^R.
\]
Choosing \(\varepsilon=\sqrt\delta\) makes this \(O_K(\sqrt\delta)\).

Each product factor \(1+(t/s)y^{w_v}\) is zero-free on \(K\), and
\[
|P_s(t)|\ge(1-R/s)^s\ge e^{-2R}.
\]
The limiting cubic \(f(t)=1+t-at^2+dt^3\) has two zeros in the right half-plane. If \(a,d\) range over a compact parameter set with \(a,d>0\) and \(f(t)\ge1\) for real \(t\ge0\), a rectangle in the right half-plane can be chosen to contain both zeros and exclude the negative real root. Uniform lower bounds for \(|f|\) on its boundary, together with the above error estimate and Rouché's theorem, should yield a positive explicit lower bound on \(\delta\).

Open tasks:
1. Make the complex error estimate fully precise, especially \(|1-t/s|<1\) uniformly on \(K\).
2. Choose a uniform contour for the compact set of possible \((a,d)\).
3. Bound \(\min_{\partial\Omega}|f|\) explicitly and optimize the resulting \(\delta\).
