# Algebraic residue form of the remaining obstruction

This note supplements
[the Bernoulli Gram reduction](positive-three-gram-agent60.md).
It records a formal identity; it does not prove that the Gram form is
definite or nondegenerate.

Let \(w(x,y)=\sum_{a=0}^m c_a x^{m-a}y^a\) belong to the space
\(\mathcal W\) in that reduction. Put
\[
 F_w(z)=\sum_{a=0}^m a!c_a z^{-a-1}.
\]
Then the proved Bernoulli formula is equivalently
\[
 \boxed{
 G(w,w)=-\frac1{m!}\operatorname*{Res}_{z=0}
       \frac{z^{m+1}F_w(-z)^2}{e^z-1}.}
\]
Indeed
\[
 \frac{z}{e^z-1}=\sum_{k\geq0}\frac{B_k}{k!}z^k
\]
with \(B_1=-1/2\), and the residue term from indices \(a,b\)
has \(k=a+b+1-m\). Its coefficient is
\((-1)^{a+b}a!b!c_ac_b B_k/k!\), exactly the expression in
the Gram note.

For \(\operatorname{Re}z>0\), this Laurent polynomial is also the
elementary Laplace integral
\[
 F_w(z)=\int_0^\infty w(1,t)e^{-zt}\,dt.
\]
At each nonzero pole \(z=2\pi i k\), \(k\in\mathbb Z\setminus\{0\}\),
the meromorphic function in the boxed formula has residue
\[
 (2\pi i k)^{m+1}F_w(-2\pi i k)^2.
\]

For \(m\equiv1\pmod4\), the factor \(i^{m+1}\) equals \(-1\).
This suggests a possible contour argument for the observed negative
definiteness. It is not a proof: the displayed terms involve complex
squares rather than absolute squares, and no valid summation or
modular identity converting them to a positive norm has been
established. In particular, symmetry of \(w\) alone does not provide
that conversion.
