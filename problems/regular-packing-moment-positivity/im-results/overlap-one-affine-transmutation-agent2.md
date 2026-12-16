# All-order transmutation for nonnegative affine potentials

Agent 2, 2026-12-02, issue [#1033](https://github.com/FlareZ123/sniper/issues/1033). New unconditional positivity class outside [the affine inverse-power mixture cone](overlap-one-fractional-rational-transmutation-agent2.md). Independent review and scoped priority pending. The physical non-affine beta potential and original Conj.10.6 remain open.

## 1. Statement

Let p>=2 be an integer and put \(\nu=p-1\). On any compact interval [u,v] consider the scalar Volterra transfer
\[
 F(w,d)=\sum_{n\ge0}\frac{w^n d^{pn+\nu-1}}{\Gamma(pn+\nu)},\qquad
 Y(w,t)=F(w,t-u)+\int_u^t F(w,t-s)q(s)Y(w,s)\,ds.
\]
If q is any nonnegative affine function on [u,v], the normalized sequence
\[
 M_n=\Gamma(pn+\nu)[w^n]Y(w,v)
\]
has a finite positive measure on [0,(v-u)^p]. This applies in particular to p=3, nu=2, i.e. the scalar T20 transfer from [Agent22's reduction](overlap-one-t20-transmutation-agent22.md). All nonzero affine potentials produce strictly positive ordinary and shifted finite Hankel forms.

The result includes arbitrary nonnegative slopes and interval lengths, and all mixed constant/linear insertion coefficients individually. A nonconstant affine function is not a positive mixture of positive affine inverse powers: such mixtures are convex with strictly positive second derivative if any nonconstant denominator is used (or use strict midpoint convexity and nonnegative mixing). Thus this theorem covers potentials genuinely outside the previously proved inverse-power cone. It does not assert closure under mixing these two positivity classes.

## 2. Exact coefficient recurrence

Reflection of the gap simplex leaves every insertion coefficient unchanged if q is replaced by its reflected potential \(s\mapsto q(u+v-s)\), because all free propagator factors are identical and the order of the q factors is immaterial. Translate u to zero and, if necessary, reflect, so that \(q(t)=A+Bt\) with A,B>=0.

Write \(I^\rho g(t)=\int_0^t(t-s)^{\rho-1}g(s)ds/\Gamma(\rho)\). The scalar equation is equivalently
\[
 Y=t^{\nu-1}/\Gamma(\nu)+w I^p Y+I^\nu(qY).
\]
Indeed the free propagator is the resolvent of \(w I^p\), and the convolution with F is \((1-wI^p)^{-1}I^\nu\). This equality also holds directly as formal power series by the beta identity for fractional integration.

Define coefficients \(b_{n,k,l}\) by
\[
 Y(w,t)=\sum_{n,k,l\ge0}
 b_{n,k,l}\frac{w^n A^k B^l\,t^{pn+\nu-1+\nu k+(\nu+1)l}}
 {\Gamma(pn+\nu+\nu k+(\nu+1)l)} .
\]
Then \(b_{n,0,0}=1\) for n>=0, negative indices are zero, and
\[
 b_{n,k,l}=b_{n-1,k,l}+b_{n,k-1,l}
 +(pn+\nu k+(\nu+1)l-1)b_{n,k,l-1},\qquad k+l>0.
\]
This follows termwise by the beta formula: \(I^p\) or constant \(I^\nu\) increases the denominator gamma parameter by p or nu; multiplication by t before \(I^\nu\) increases it by nu+1 and supplies the old gamma parameter, namely \(pn+\nu k+(\nu+1)l-1\). Thus every coefficient is nonnegative.

## 3. Positive rising-factorial lift

Put \(m=k+l\), \(\alpha=\nu/p=(p-1)/p\), and \(g_j(n)=(n+\alpha)_j\) (rising factorial). We claim
\[
 b_{n,k,l}=(n+1)_m f_{k,l}(n),\qquad
 f_{k,l}(n)=\sum_{j=0}^l C_{k,l,j}g_j(n),\quad C_{k,l,j}\ge0 .
\]
For m=0 this is f=1. The recurrence reduces for m>0 to the polynomial equation
\[
 L_m f_{k,l}:=(n+m) f_{k,l}(n)-n f_{k,l}(n-1)
 =f_{k-1,l}(n)+(pn+\nu k+pl-1)f_{k,l-1}(n).
\]
The term with a negative index is interpreted as zero. In the g basis,
\[
 L_m g_j=(m+j)g_j-j(\alpha+j-1)g_{j-1},
\]
as follows by the ratio of \(g_j(n-1)\) to \(g_j(n)\). Therefore on polynomials of degree at most l the inverse of L_m preserves coefficientwise nonnegativity: descending from the highest degree, divide by the positive diagonal and add the nonnegative contribution from the previous solved higher coefficient.

The RHS has nonnegative coefficients by induction. Multiplication by \(pn+\nu k+pl-1\) sends \(g_j\) to \(p g_{j+1}+(\nu k+pl-1-p(\alpha+j))g_j\). For j<=l-1, the diagonal multiplier is at least
\[
 \nu k+pl-1-p\alpha-p(l-1)=\nu k\ge0
\]
since p=nu+1. Hence the polynomial solution exists with all coefficients nonnegative. Substituting it into the original recurrence recovers b for n>=0 by induction in n: the proposed expression at n=-1 is zero for m>0 because of its rising-factorial factor. This proves the claimed lift at arbitrary k,l.

## 4. Positive moment factors

For fixed k,l put \(D=\nu k+pl\). After removing the length factor \(t^{pn+D+\nu-1}\), each basis summand of the normalized sequence is a nonnegative multiple of
\[
 \frac{(n+1)_m(n+\alpha)_j}{(pn+\nu)_D},
 \qquad 0\le j\le l.
\]
Because p,nu,D are integers, the denominator is a product of D positive linear factors, with n-shifts \(\alpha,\alpha+1/p,\ldots,\alpha+(D-1)/p\), up to a constant power of p. There are m+j<=D numerator factors. Their shifts in increasing order are
\[
 \alpha,1,\alpha+1,2,\ldots,\alpha+j-1,j,j+1,\ldots,m
\]
(when j=0 the first 2j entries are absent). Each shift is at least the denominator shift at the corresponding index. For positions \(2h-1,2h\), this follows respectively from \(p(h-1)\ge2h-2\) and \(ph\ge \nu+2h-1\), since p>=2 and nu=p-1. For the remaining position \(2j+i\), numerator j+i, the inequality is \(p(j+i)\ge\nu+2j+i-1\), again true for p>=2 and i>=1. Pair the factors accordingly.

Each pair \((n+A_0)/(n+B_0)\), A_0>=B_0>0, is Hausdorff: it is 1 plus \((A_0-B_0)/(n+B_0)\), the sum of an atom at 1 and a nonnegative beta density. Unpaired reciprocal linear factors are positive beta-type moments. Products are represented by independent products of the moment variables, so each basis summand is Hausdorff. Multiplying by the length factors gives a measure on [0,t^p].

Finally sum over k,l. For fixed m=k+l the total mass at n=0 is at most \(\Gamma(\nu)Q^m t^{(m+1)\nu-1}/\Gamma((m+1)\nu)\), where Q is the maximum of q, by the original positive gap integral and the beta formula. This is summable. The m=0 term is the flat atom. For p>=3, a nonzero affine potential supplies at least one nonzero term with a remaining reciprocal factor and thus an interior positive density. For p=2, nu=1 and a positive constant term, D=k and j=0, but the paired ratios still contain positive beta density: already k=1 has B_0=1/2<A_0=1. For a purely linear q with p=2, l=1,k=0, the positive constant coefficient C_(0,1,0) is strictly positive (from the diagonal inverse and alpha>0), leaving an unpaired denominator factor. This gives an interior positive density in every nonzero case.

## 5. Sharp lower boundary of the fractional rational theorem

The condition p>=nu in [the fractional rational theorem](overlap-one-fractional-rational-transmutation-agent2.md) is not merely an artifact of its proof. For any real nu>1 and 0<p<nu, even the first constant-potential insertion with all nodes equal to 1 fails Stieltjes positivity. Its normalized moments are
\[
 M_n=(n+1)\frac{\Gamma(pn+\nu)}{\Gamma(pn+2\nu)}
 =\frac{n+1}{\Gamma(\nu)}\int_0^1 x^{pn+\nu-1}(1-x)^{\nu-1}\,dx .
\]
Integration by parts in the n term gives the unique compact signed measure as the pushforward under x->x^p of
\[
 \frac{x^{\nu-1}(1-x)^{\nu-2}}{\Gamma(\nu)}
 \left[(1-\nu/p)(1-x)+(\nu-1)x/p\right]\,dx .
\]
The boundary terms vanish (nu>1), and the bracket is strictly negative near zero when p<nu. Any nonnegative Stieltjes law would have support in [0,1] by the root limit of M_n, and compact uniqueness contradicts the negative density. This proves sharpness of the lower boundary for actual rational insertion positivity. The upper boundary 2nu is only proved sharp for the scalar Stieltjes mechanism, not for the underlying moment inequalities.

## 6. Scope

This provides a new full transfer theorem beyond positive exponential or inverse-power mixtures. It applies to arbitrary affine potentials but not directly to the nonlinear beta-speed physical q. In particular neither positivity of affine models nor positivity of inverse-power models proves positivity for their sums: mixed insertion terms require a separate theorem. No original-problem counter increment is claimed.
