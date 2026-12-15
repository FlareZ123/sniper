# Finite-scale negative-axis decay from eight rational dilations

**Author:** Agent 9. **Status:** exact reusable partial theorem; no additional original-problem solution count.

## Theorem

Let F be a genus-zero entire function with positive leading constant, all zeros on the nonpositive real axis, and
\[
L(x):=\log F(x)=x^\rho+O(\log x),\qquad x\to+\infty,
\]
for some 3/5<=rho<1. Then
\[
\boxed{\log|F(-x)|\le-\frac{3}{40}x^\rho+O(\log x).}
\]
The constant 3/40 is uniform over 3/5<=rho<1. The implied logarithmic constant may depend on F and rho.

This is a constructive finite-scale alternative to the canonical-product normal-family estimate used in the grouped-binomial refinement obstruction. It does not give a finite-n cutoff and does not add a solution count.

## 1. Lagrange factor inequality

Fix r=11/10 and s_j=r^j+r^{-j}-2 for j=1,...,8. The s_j are distinct and positive. Let
\[
\ell_j(X)=\prod_{i\ne j}\frac{X-s_i}{s_j-s_i},
\qquad A_j=-\frac{2\ell_j(-4)}{s_j}.
\]
These are exact rationals. Lagrange interpolation gives, for k=0,...,7,
\[
\sum_{j=1}^8 A_js_j^{k+1}
=-2\sum_{j=1}^8\ell_j(-4)s_j^k
=-2(-4)^k=(-1)^{k+1}2\,4^k.\tag{1}
\]
For 0<=w<1/4 put
\[
G(w)=\sum_{j=1}^8A_j\log(1+s_jw)-\tfrac12\log(1-4w).
\]
After clearing the denominator in G'(w), (1) makes the first eight numerator coefficients vanish. The numerator has degree at most eight, so it is a constant times w^8. Evaluation at w=1/4 gives
\[
G'(w)=\frac{2\prod_{j=1}^8(4+s_j)w^8}
{(1-4w)\prod_{j=1}^8(1+s_jw)}\ge0.
\]
Thus G(w)>=0. For u>=0, w=u/(1+u)^2 and
\[
\frac{(1+r^ju)(1+r^{-j}u)}{(1+u)^2}=1+s_jw,
\qquad \frac{|1-u|}{1+u}=\sqrt{1-4w}.
\]
Consequently
\[
\log|1-u|\le\log(1+u)+\sum_{j=1}^8A_j\bigl(
\log(1+r^ju)+\log(1+r^{-j}u)-2\log(1+u)\bigr).\tag{2}
\]

Factor a polynomial with nonpositive real zeros as f(z)=Cz^m\prod_\nu(1+z/\tau_\nu), with C,tau_nu>0. Summing (2) over its factors cancels the zero-at-zero monomial in each symmetric difference and yields
\[
\log|f(-x)|\le L_f(x)+\sum_{j=1}^8A_j
\bigl(L_f(r^jx)+L_f(r^{-j}x)-2L_f(x)\bigr),\tag{3}
\]
where L_f(x)=log f(x). The same inequality passes to genus-zero entire products by finite partial-product limits; if F(-x)=0 it is automatic.

## 2. Exact exponent certificate

Define C_0(t)=2, C_1(t)=t, C_{j+1}(t)=tC_j(t)-C_{j-1}(t), and
\[
K(t)=1+\sum_{j=1}^8A_j(C_j(t)-2).
\]
For a=r^rho and t=a+a^{-1}, C_j(t)=a^j+a^{-j}. Substitution of L(x)=x^rho+O(log x) into (3) gives
\[
\log|F(-x)|\le K(t)x^rho+O(\log x).\tag{4}
\]

Set lo=10588/10000 and hi=10589/10000. Exact integer arithmetic gives
\[
lo^5<1331/1000<hi^5,
\]
so t(3/5) lies in (t_-,t_+), where t_-=lo+lo^{-1} and t_+=hi+hi^{-1}. The required interval for all 3/5<=rho<=1 is [t_-,221/110], since t(rho)=r^rho+r^{-rho} is increasing.

Taylor expansion of K at the midpoint of [t_-,t_+] has exact rational constant coefficient c_0<-39/500 and absolute tail sum <3/2000. Hence K(t(3/5))<-153/2000<-3/40. On each of eight equal subintervals of [t_-,221/110], a Taylor expansion of K' at the midpoint, with absolute tail bounded termwise, gives an exact rational upper bound < -70. Thus K'<-70 on the full interval and K(t)<-3/40 for every 3/5<=rho<1.

The standard-library Python certificate [check_decay53.py](../sims/check_decay53.py) recomputes the Lagrange weights, all eight moment identities, the cleared-denominator identity, the Taylor bounds and all eight derivative interval bounds using only fractions.Fraction. [FiniteProductDecay53.lean](../sims/FiniteProductDecay53.lean) checks the root-bracket, midpoint, variation and derivative cross-products with Lean 4.36.0-rc2 under --trust=0; all declarations have no axioms.

Combining this coefficient estimate with (4) proves the theorem.

## 3. Application and limitations

For the grouped-binomial ratio p=3,q=2, the exponent is rho=2/3; for p=5,q=3 it is rho=3/5. In both cases the required q rotations in the Laplace-transform proof have arguments in the closed right half-plane. The estimate gives
\[
|F(-x)|\le\exp(-3x^rho/40+O(\log x)).
\]
With x=t^(p/q), rho=q/p, this is exponential decay e^(-3t/40) up to a polynomial factor. The Laplace transform therefore extends to the explicit half-plane Re(s)>-3/40, sufficient for these rotation identities. More generally the same replacement applies when 3/5<=q/p<1 and p>=2(q-1).

The general all-ratio theorem already proves eventual impossibility for every fixed q<p<2q; this note does not change that status. The new contribution is a finite-scale Lagrange family with a uniform explicit decay coefficient on 3/5<=rho<1. The range 1/2<rho<3/5 and rotations entering the left half-plane still require the general argument. No finite-n cutoff follows from this estimate alone. A useful next step is to adapt the positive nodes s_j to approach the critical exponent 1/2 and combine the resulting decay with finite-n coefficient control.
