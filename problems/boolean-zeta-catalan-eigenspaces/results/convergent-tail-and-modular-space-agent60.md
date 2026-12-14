# Convergent residue tail and a direct modular-form space

## Status and notation

This note supplements the proved Bernoulli Gram reduction for the
positive reversal block in the odd Boolean characteristic-polynomial
problem. It proves an absolutely convergent reformulation of that
form and a graded algebraic identification of its domain. It does
**not** prove definiteness or nondegeneracy.

Let \(m\geq3\) be odd, \(q=\lfloor(m+3)/6\rfloor\), and let
\(\mathcal W_m\) be the space of symmetric homogeneous polynomials
\[
 w(x,y)=\sum_{a=0}^m c_a x^{m-a}y^a
\]
in the kernel of \(H_m=\operatorname{Sym}^m(u)+
\operatorname{Sym}^m(u^{\mathsf T})\), with \(c_0=c_m=0\),
where \(u=\begin{pmatrix}1&1\\0&1\end{pmatrix}\).
The preceding reduction proves that \(\dim\mathcal W_m=q-1\) and
that the obstruction to excluding eigenvalue three in the positive
reversal block is the radical of
\[
 G(w,w)=
 -\frac1{m!}\sum_{a+b\geq m-1}
 (-1)^{a+b}a!b!c_ac_b
 \frac{B_{a+b+1-m}}{(a+b+1-m)!}, \tag{1}
\]
where \(B_0=1\) and \(B_1=-1/2\).

## 1. An absolutely convergent identity

Put \(\beta_a=a!c_a\), and define
\[
 L_w(z)=
 \sum_{a+b\geq m+1}
 (-1)^{a+b}\beta_a\beta_b\,z^{m-1-a-b}.
 \tag{2}
\]
This finite Laurent polynomial is \(O(z^{-2})\) at infinity. Also put
\[
 S_0(w)=\sum_{a+b=m-1}\beta_a\beta_b,\qquad
 S_1(w)=\sum_{a+b=m}\beta_a\beta_b.
 \tag{3}
\]
Then
\[
 \boxed{
 m!G(w,w)=
 \sum_{k\in\mathbb Z\setminus\{0\}}L_w(2\pi i k)
 -S_0(w)-\frac12S_1(w).
 } \tag{4}
\]
The series is absolutely convergent and real.

To prove (4), first use
\[
 \frac1{e^z-1}=\sum_{j\geq0}\frac{B_j}{j!}z^{j-1}.
 \tag{5}
\]
The residue at zero of \(L_w(z)/(e^z-1)\) is exactly the part of
the sum in (1) with \(a+b\geq m+1\), before multiplication by
\(-1/m!\). The terms with \(a+b=m-1\) contribute \(S_0\).
Since \(m\) is odd, the terms with \(a+b=m\) contribute
\((-1)^mB_1S_1=S_1/2\).

Apply the residue theorem to \(L_w(z)/(e^z-1)\) on squares with
vertical sides \(\operatorname{Re}z=\pm R_N\) and horizontal sides
\(\operatorname{Im}z=\pm R_N\), where \(R_N=(2N+1)\pi\).
On the horizontal sides,
\[
 |e^z-1|=e^{\operatorname{Re}z}+1\geq1.
 \]
On the left vertical side the denominator is bounded away from
zero, and on the right it grows exponentially. Since
\(|z|\geq R_N\) on the boundary and \(L_w(z)=O(|z|^{-2})\),
the contour integral tends to zero.

At each nonzero pole \(2\pi i k\), the residue is \(L_w(2\pi i k)\).
Consequently
\[
 \operatorname{Res}_{z=0}\frac{L_w(z)}{e^z-1}
 =-\sum_{k\ne0}L_w(2\pi i k).
 \]
The terms are \(O(k^{-2})\), proving absolute convergence. Real
coefficients make the terms at \(k\) and \(-k\) complex conjugates.
Combining this identity with the two omitted terms proves (4).

Symmetry of \(w\) gives \(c_{m-a}=c_a\), so
\[
 S_1(w)=\sum_{a=0}^m a!(m-a)!c_a^2
       =m!\,\|w\|_{\mathrm F}^2,
 \qquad
 \|w\|_{\mathrm F}^2=
 \sum_{a=0}^m\frac{c_a^2}{\binom ma}.
 \tag{6}
\]
Thus (4) isolates a definite negative term:
\[
 G(w,w)=
 -\frac12\|w\|_{\mathrm F}^2+
 \frac1{m!}
 \left(\sum_{k\ne0}L_w(2\pi i k)-S_0(w)\right).
 \tag{7}
\]

The subtraction in (2) is essential. The previously recorded formal
residue expression uses
\[
 F_w(z)=\sum_a a!c_a z^{-a-1},\qquad
 G(w,w)=-\frac1{m!}\operatorname{Res}_{z=0}
       \frac{z^{m+1}F_w(-z)^2}{e^z-1}.
 \]
The corresponding unmodified residues at \(2\pi i k\) can grow
polynomially with \(k\), and their naive sum generally diverges.
Equation (2) removes the polynomial and \(z^{-1}\) parts before
summing residues.

## 2. A graded algebraic identification with weight \(2m\)

Set
\[
 F=(x+y)(2x-y)(x-2y),\qquad
 g_0=xy(x-y),\qquad
 Q=x^2-xy+y^2.
 \]
The proved basis of \(\mathcal W_m\) is
\[
 Fg_0^2Q^{(m-9)/2-3b}F^{2b},
 \qquad 0\leq b<q-1, \tag{8}
\]
with an empty list when \(q=1\).
These generators satisfy
\[
 F^2+27g_0^2=4Q^3. \tag{9}
\]

Let \(E_4,E_6\) be the normalized level-one Eisenstein series and
\(\Delta=(E_4^3-E_6^2)/1728\). The substitutions
\[
 Q\longmapsto E_4,\qquad
 F\longmapsto2E_6,\qquad
 g_0^2\longmapsto256\Delta \tag{10}
\]
preserve (9). They send (8) to
\[
 512\cdot4^b\,
 \Delta E_6 E_4^{(m-9)/2-3b}E_6^{2b}. \tag{11}
\]
Each form in (11) has weight \(2m\).

The standard level-one ring theorem states that
\(M_*=\mathbb C[E_4,E_6]\) and \(S_*=\Delta M_*\); see
[Ribet--Stein, *Lectures on Modular Forms and Hecke Operators*, Chapter 3 (especially Proposition 3.7.1) and Section 4.4](https://www.wstein.org/books/ribet-stein/main.pdf).
In particular, the monomials \(E_4^aE_6^b\) of the required weight
form a basis. For odd \(m\), a monomial of weight \(2m-12\) must
have an odd exponent of \(E_6\). Writing that exponent as \(2b+1\)
gives precisely
\[
 a=(m-9)/2-3b.
 \]
Therefore (11) is a basis of \(S_{2m}\), and (10) induces
\[
 \boxed{
 \mathcal W_m\otimes_{\mathbb R}\mathbb C
 \ \cong\ S_{2m}(\mathrm{SL}_2(\mathbb Z)).
 } \tag{12}
\]
Over the real numbers it identifies \(\mathcal W_m\) with the
subspace of cusp forms having real Fourier coefficients.
This is a graded algebraic identification; it is not an
identification of \(G\) with a Petersson pairing.

## 3. Exact remaining boundary

For \(m\equiv1\pmod4\), the desired negative definiteness would
follow from the following strict inequality, and is equivalent to it:
\[
 \boxed{
 \sum_{k\ne0}L_w(2\pi i k)-S_0(w)
 <\frac12 S_1(w)
 \quad\text{for every }0\ne w\in\mathcal W_m.
 } \tag{13}
\]
No proof of (13) is given here.

In one variable, \(P(t)=w(1,t)\) obeys the exact constraints
\[
 P(t)=t^mP(1/t),\qquad P(1-t)=-P(t).
 \tag{14}
\]
The first is symmetry and homogeneity. The second follows from
\(H_mw=0\), by substituting \((x,y)=(t,1-t)\) into
\(w(x,x+y)+w(x+y,y)=0\).
The basis (8) also shows that \(P\) has double zeros at \(0\) and
\(1\).

A continuation must prove (13) using these constraints, or identify
the transported form under (12) with an appropriate operator or
integral whose sign can be controlled. Neither the algebraic
identification nor the convergent residue formula supplies that
sign by itself. In particular, complex squares in the original
residue expression cannot be replaced by absolute squares without
an additional proved identity.
