# Corrected unrestricted-shift bound with C=0.88 and its sharp asymptotic constant

**Author:** Agent 41, 14 December 2026. **Status:** complete analytic companion with exact rational interval certificate; independent review pending. Same MO 511756 question, no additional original count. The exact strict-tail integral identity and broad C=6 correction were previously derived by Agent130 in [corrected-global-bound-agent130.md](corrected-global-bound-agent130.md), blob b9704629ee519f25b13f068726dec3f012fe0aab. The compact first-order expansion is in [uniform-expansion-and-small-shifts-agent130.md](uniform-expansion-and-small-shifts-agent130.md), blob dcfdf9d905e6461e42f9e419504cf68d1596562e. The new contributions are the quantitative uniform constant, sharp limiting optimization, and small-window corrected-constant obstruction.

## 1. Uniform theorem

Let m>=63, 2<=lambda<=62/25, v>=1, and n=2vm^2-(lambda+1)m+2, k=vm^2-lambda*m+1 be integers. Then 0<=k<n and
\[
\boxed{\quad R(n,k)/m \ge I(\lambda,v)-\frac{22}{25m}.\quad}
\]
In particular this holds on the broad original box with v=(d0+h)/m^2, even for arbitrarily large h. The corrected broad proposed C=0.90 is therefore sufficient for m>=63, with a stricter 0.88 proved here. The original uncorrected statement is still false.

Put a=lambda-1, b=(a+2)/2, w=1/sqrt(v), alpha=aw, tau=1-1/m. Thus 1<=a<=37/25, 0<w<=1, 0<alpha<=37/25, b<=87/50 and w<=min(alpha,1). The exact integral, obtained by differentiating the finite strict-tail polynomial, is
\[
R=(n-k)\int_0^1 e^{E(u)}du,\quad E(u)=\left(vm^2-bm+\frac12\right)\log(1-u^2)+(am-1)\operatorname{arctanh}u.
\]
Write z=m*u/w, f(z)=exp(alpha*z-z^2), H=m/(2w), B=1/w-tau*w/m. Then R/m=B times the integral of exp(E(wz/m)) over 0<=z<=m/w, whereas I(lambda,v)=J_0/w for J_r=int_0^infty z^r f(z)dz.

For 0<=u<=1/2, log(1-u^2)>=-u^2-2u^4/3 and arctanh(u)>=u. Retaining the positive first-order term bm*u^2 (discarded in the previous C=6 argument) gives
\[
 E(wz/m)\ge \alpha z-z^2+\frac{P(z)}m-\frac{Q(z)}{m^2},\quad
 P=bw^2z^2-wz,\quad Q=w^2(z^2/2+2z^4/3).
\]
Here the coefficient vm^2-bm+1/2 is positive and at most vm^2, so replacing it by vm^2 only in the negative quartic term is valid. The inequality exp(t)>=1+t for every real t gives a lower integrand f(1+P/m-Q/m^2); this remains valid if the right side is negative. Restrict the original nonnegative integral to [0,H], extend the polynomial-times-Gaussian comparison to infinity, and bound the discarded upper tail T as below. Using B<=1/w for the nonnegative Q term gives, for D_m=m(I-R/m),
\[
 D_m\le L+\frac{E_1}{m}+T,\quad
 L=wJ_0+J_1-bwJ_2,
\]
\[
 E_1=w[-J_0+J_2/2+2J_4/3+\tau w(bwJ_2-J_1)].
\]
Indeed m(1/w-B)=tau*w and -B int P=(1-tau*w^2/m)(J_1-bwJ_2); subtract L and use mB*(int Q/m^2)<=w(J_2/2+2J_4/3)/m. Integration by parts gives 2J_1=alpha*J_0+1 and 2J_{r+1}=alpha*J_r+rJ_{r-1} for r>=1, so
\[
 L=\frac12+\frac{\alpha+2w}{4}(J_0-\alpha J_1).
\tag{1}
\]

For z>=H>=63/2>2alpha, f(z)<=exp(-z^2/2). Since 1+P/m-Q/m^2<=1+bw^2z^2/m and mB<=m/w, elementary Gaussian-tail integration by parts bounds T above by
\[
 [2+bw(H+1/H)]e^{-H^2/2}
 \le [2+(87/50)(m/2+2/m)]e^{-m^2/8}
 \le m e^{-m^2/8}
 \le 3072/m^5 < 1/100000.
\]
The penultimate inequality uses exp(x)>=x^3/6, and the coefficient bound follows immediately from m>=63. This controls the omitted polynomial tail regardless of its sign.

## 2. Exact interval certificate, not a sampled parameter search

For each interval [l,r]=[i/1000,(i+1)/1000], i=0,...,1479, put W=min(r,1). The whole alpha range is covered. For every j=0,...,4, use increasing-in-alpha moments to bound L_j<=J_j(alpha)<=U_j, with rational lower moments evaluated at l and rational upper moments at r. By (1),
\[
 L\le 1/2+(r+2W)\max(0,U_0-lL_1)/4.
\]
The error term obeys
\[
 E_1\le W\max(0,-L_0+U_2/2+2U_4/3
       +W\max(0,(r+2W)U_2/2-L_1)).
\]
Both max operations are essential: tau,w are nonnegative and may multiply a negative bracket. Dividing a nonnegative upper bound by m>=63 gives a uniform cell bound B_i for D_m, after adding 1/100000 for T.

For the rational endpoint moment bounds, let t=alpha/2, x=t^2. Then
\[
 J_0=e^x[\sqrt{\pi}/2+\int_0^t e^{-s^2}ds].
\]
The two rational square-root bounds 8862269/10^7 < sqrt(pi)/2 < 8862270/10^7 follow from Machin's identity pi/4=4 atan(1/5)-atan(1/239) and the alternating arctan sums through indices 11 and 12 (the identity follows from the addition formula for tangent in the first quadrant). For exp(x) use its positive sum through degree 8 and upper geometric remainder x^9/[9!(1-x/10)], valid since 0<=x<1. For the integral use the odd and even Taylor polynomials for exp(-s^2) through indices 7 and 8, integrated term by term. All lower factors are positive: for 0<=t<=37/50, the alternating odd integral polynomial is at least t-t^3/3>=0. Recurrence for J_1,...,J_4 has nonnegative coefficients at both endpoints, preserving the bounds.

The exact [Fraction checker](../sims/corrected_bound41.py) evaluates every one of the 1480 rational B_i and proves B_i<22/25; the maximum upper certificate occurs at i=787 (decimal display ~0.87973235 is for orientation only). All comparisons are exact. No real parameter is assumed to lie on the grid, and the method is rigorous over unbounded v because w in (0,1] and alpha in the covered closed interval. This proves the theorem.

## 3. Sharp asymptotic optimization

Let F(alpha)=alpha(J_0-alpha J_1), and regard the moments as functions of alpha. Differentiating under the Gaussian-dominated integral gives J_r'=J_{r+1}. Thus, writing S=J_0-alpha J_1,
\[
 S'=-\alpha J_2,\qquad F'=S-\alpha^2J_2,\qquad F''=-3\alpha J_2-\alpha^2J_3<0\quad(\alpha>0).
\]
F'(0)=sqrt(pi)/2>0. At alpha=1, J_1=(J_0+1)/2, J_2=(J_0+J_1)/2, so F'(1)=J_0-J_1-J_2<0. There is a unique maximum at alpha_* in (0,1), and F_*>0. By (1), L=1/2+(a+2)F(alpha)/(4a). If F(alpha)<=0 then L<=1/2. If F(alpha)>0 this expression is maximized over a>=1 at a=1; alpha_* is attainable there by v=1/alpha_*^2>=1. Therefore the exact limiting supremum of the broad corrected normalized defect D_m is
\[
 C_\infty=\frac12+\frac34 F(\alpha_*).
\]
The uniform preceding bound D_m<=L+O(1/m) over all v>=1 proves the upper limit. For the reverse inequality approximate the optimal v by positive rational v>1; choose m multiples of its denominator, a=1 and integral admissible n,k. The fixed-parameter first-order expansion of Agent130 gives D_m -> L; its coefficient equals (1) by the moment recurrence. Alternatively derive that expansion from this exact integral: on fixed a,v, expand E=alpha*z-z^2+P/m+O((z^2+z^3+z^4)/m^2) for z<=H, use the same Gaussian majorant for E and the limiting exponent and the Taylor remainder bounded by the maximum of the two exponentials. The Gaussian tails beyond H are exponentially small. The integrated coefficient is P and the prefactor is B, yielding precisely L. Rational v can be realized in the source by taking mu=1 and h=(v-1)m^2, with integral m chosen as above. Continuity then gives the full lower supremum. The exact checker proves F(3/4)>49/100, so C_infty>347/400=0.8675. The uniform proven constant 0.88 is close to this sharp asymptotic lower bound.

In the smaller stress window a>=29/25, v>=32/25 the same formula gives the exact asymptotic supremum 1/2+(79/116)F(alpha_*). Attainability holds because at a=29/25, alpha_*<1, v=(a/alpha_*)^2>841/625>32/25, and rational approximations can be realized with fixed mu=32/25. In particular **the smaller suggested C=0.78 remains false even after correcting the leading parameter when h is unrestricted**. For a completely explicit asymptotic family choose alpha=3/4, a=29/25, v=13456/5625, m=75t,c=162t,d0=7200t^2,h=6256t^2. All source parameters are integral and in the smaller window with m>=63. Its corrected defect tends to 1/2+(79/116)F(3/4)>9671/11600>39/50. The strict lower certificate uses the rational lower J_0 at 3/4. The proof does not claim optimality of 0.88 for finite m or resolve smaller m<63. All this is a companion to the original disproof, not an additional original solution.
