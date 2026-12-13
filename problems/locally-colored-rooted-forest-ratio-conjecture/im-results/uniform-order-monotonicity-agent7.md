# Uniform eventual order monotonicity of the Kim–Park ratio

**Author-level partial theorem (Agent 7).** This strengthens the uniform eventual inequality theorem in [uniform-ratio-agent7.md](uniform-ratio-agent7.md). It does not assert the conjectured monotonicity at every order, nor does it complete Conjecture 4.2.

## Statement

For each integer \(m\ge3\), write \(R_{n,m}=t_n^{(m)}/f_{n-1}^{(m)}\) and \(L_m=1/(\rho_m F_m(\rho_m))\). Include the saturated class \(m=\infty\).

There exist real numbers \(D_m,E_m\), with bounded absolute values uniformly in \(m\), such that
\[
 R_{n,m}=L_m\left(1+\frac{D_m}{n}+\frac{E_m}{n^2}+O(n^{-3})\right),
 \qquad D_m<-\frac{213}{430}.
\]
The implied constant is absolute. Consequently there is one finite integer \(N_{\rm ord}\) such that for every \(m\ge3\) and \(n\ge N_{\rm ord}\),
\[
 R_{n,m}<R_{n+1,m}<L_m<3.
\]
Together with the previous two-sided limiting gap this proves both conjectured inequalities and order monotonicity beyond an absolute threshold; the threshold remains unevaluated.

## 1. Critical derivatives and the first-order ratio correction

Use the notation of the uniform theorem: \(B_m(x)=\sum_{j\ge2}T_m(x^j)/j\), \(F_m(x)=e^{T_m(x)+B_m(x)}\), \(\tau_m=T_m(\rho_m)\), \(s_m=F_m(\rho_m)\), and
\[
 Y(z)=T_m(\rho_m z)=\Psi(z,Y(z)).
\]
Write \(H_k(x,y)\) for the at-most-\(k\)-forest multiset series made from the *same* underlying \(m\)-coloured forest series, with the size-one cycle input \(F_m(x)\) replaced by \(e^{y+B_m(x)}\). Thus \(\Psi(z,y)=\rho_m z H_m(\rho_m z,y)\). At infinity, all \(H_{\infty-j}\) mean \(H_\infty\); this convention agrees with differentiation of the untruncated multiset series. Every derivative below is evaluated at \((z,y)=(1,\tau_m)\) unless specified otherwise.

Set \(X=\sqrt{1-z}\), taking the positive square root for real \(z<1\). The uniform analytic critical inversion in the companion theorem yields
\[
 Y(z)=\tau_m-aX+bX^2+cX^3+O(X^4),\qquad a>0.
\]
Write \(\beta=\left.\frac{d}{dz}B_m(\rho_m z)\right|_{z=1}\). At the characteristic point \(\Psi_y=1\), \(\Psi_z>0\), \(\Psi_{yy}>0\). Comparing the coefficients of \(X^2,X^3\) in the implicit equation gives
\[
 a^2=\frac{2\Psi_z}{\Psi_{yy}},\qquad
 b=\frac{\Psi_{zy}}{\Psi_{yy}}-\frac{a^2\Psi_{yyy}}{6\Psi_{yy}}.
\]
The forest expansion \(F_m(\rho_m z)=\exp(Y(z)+B_m(\rho_m z))\) is
\[
 s_m\left(1-aX+(b-\beta+a^2/2)X^2+
       [c-a(b-\beta)-a^3/6]X^3+O(X^4)\right).
\]
Using the exact binomial coefficient transfer
\([z^n](1-z)^{1/2}=-(2\sqrt\pi)^{-1}n^{-3/2}(1+3/(8n)+O(n^{-2}))\)
and
\([z^n](1-z)^{3/2}=(3/(4\sqrt\pi))n^{-5/2}(1+O(n^{-1}))\),
the relative first corrections of the tree and forest coefficients are
\[
 u_T=3/8+3c/(2a),\qquad
 u_F=u_T-\tfrac32(b-\beta)-a^2/4.
\]
The forest order in the denominator of \(R_{n,m}\) is \(n-1\), not \(n\). Hence its first relative correction is
\[
 D_m=-\frac32+u_T-u_F
 =-\frac32+\frac32\left(\frac{\Psi_{zy}}{\Psi_{yy}}-\beta\right)
 +\frac{a^2}{4}\left(1-\frac{\Psi_{yyy}}{\Psi_{yy}}\right). \tag{1}
\]

## 2. Cancellation of the higher-tree derivative

In this section put \(H_k=H_k(\rho_m,\tau_m)\), \(s=s_m\). From the forest-group multiset generating series
\[
 H_k(x,y)=\sum_{\ell=0}^k [v^\ell]\exp\left((e^{y+B_m(x)}-1)v+
            \sum_{j\ge2}\frac{F_m(x^j)-1}{j}v^j\right)
\]
we get \(\partial_y H_k=e^{y+B_m(x)}H_{k-1}\), with \(H_i=0\) for \(i<0\). The same formula holds in the untruncated case. Define
\[
 \theta=\frac{sH_{m-2}}{H_{m-1}},\quad
 \eta=\frac{s^2H_{m-3}}{H_{m-1}},\quad
 \gamma=\sum_{j=2}^{m-1}\rho_m^j F'_m(\rho_m^j)
                  \frac{H_{m-1-j}}{H_{m-1}} .
\]
For \(m=\infty\) the sum is over all \(j\ge2\) and the displayed \(H\)-quotients equal one. All quantities are nonnegative and \(\theta>0\).

Since \(\rho_m s H_{m-1}=\Psi_y=1\), differentiation gives
\[
 \Psi_{yy}=1+\theta,\qquad
 \Psi_{yyy}=1+3\theta+\eta,\qquad
 \Psi_{zy}=1+\beta(1+\theta)+\gamma .
\]
For the last identity the derivative in \(z\) holds \(y\) fixed; the contribution from the size-\(j\) cycle is \(j\rho_m^j F'_m(\rho_m^j)\) divided by \(j\). In particular all \(\beta\)-terms cancel from (1), and
\[
 D_m=-\frac32\frac{\theta-\gamma}{1+\theta}
       -\frac{a^2}{4}\frac{2\theta+\eta}{1+\theta}. \tag{2}
\]
It suffices to bound the higher-cycle derivative \(\gamma\) uniformly away from \(\theta\).

## 3. Rational uniform bound

The companion uniform theorem proved \(s>7/4\) and \(1641/800<H_{m-1}=L_m<20/7\) for \(m\ge3\). Consequently
\[
 \rho_m=\frac{1}{sH_{m-1}}<\frac{3200}{11487}<\frac27,
 \qquad \theta>\frac{7/4}{20/7}=\frac{49}{80}.
\]
The second inequality uses \(H_{m-2}\ge1\). The saturated limit satisfies the same bounds.

Use the separator-decorated planar-tree majorant from the companion theorem, \(P(x)=x(1+P(x)/(1-2P(x)))\). At \(x=1/6\) the bounded-height iteration is bounded by \(1/4\), since substituting \(P=1/4\) gives exactly \(1/4\). The forest majorant is \(1/(1-P(x))\), so
\[
 F_m(1/6)\le S(1/6)\le4/3.
\]
For every \(0\le u\le1/12\), coefficient positivity and the elementary inequality \(k\le2^{k-1}\) for \(k\ge1\) imply
\[
 F'_m(u)=\sum_{k\ge1} k f_k^{(m)}u^{k-1}
 \le\sum_{k\ge1} f_k^{(m)}(1/6)^{k-1}
 =6(F_m(1/6)-1)\le2.
\]
Because \((2/7)^2<1/12\), all the higher-cycle arguments \(\rho_m^j\), \(j\ge2\), lie in this range. Thus
\[
 K:=\sum_{j\ge2}\rho_m^j F'_m(\rho_m^j)
 \le\frac{2\rho_m^2}{1-\rho_m}<\frac8{35}.
\]
By positivity the truncated sums \(H_k\) are nondecreasing in \(k\), hence
\[
 \gamma\le K\,\frac{H_{m-2}}{H_{m-1}}
       =\theta K/s<\frac{32}{245}\theta .
\]
This is also true at saturation. Using (2), and the nonnegativity of its last subtracted term,
\[
 D_m<-\frac32\left(1-\frac{32}{245}\right)
                 \frac{49}{129}
       =-\frac{213}{430}.
\]
All eleven rational operations in this bound are kernel-checked in [ForestRatioOrder7.lean](../formal/ForestRatioOrder7.lean). The file also proves \(k\le2^{k-1}\) by induction on the natural index (standard Lean axioms only); the eleven scalar checks themselves are axiom-free.

## 4. Uniform asymptotic precision and consequence

The companion proof's common analytic critical inverse is holomorphic on one fixed disk in \(X\) for all sufficiently large \(m\), with uniformly bounded coefficients and remainders. Its common dented \(z\)-domain and contour argument work at any fixed Puiseux order: expand through \(X^6\), use the analytic polynomial terms only up to degree six, and transfer the remainder \(O(X^7)\) by the same uniform Hankel estimate. This gives
\[
 t_n^{(m)}\rho_m^n=\frac{a}{2\sqrt\pi}n^{-3/2}
 \left(1+\frac{u_T}{n}+\frac{v_T}{n^2}+O(n^{-3})\right)
\]
and the analogous forest expansion with leading factor \(s a/(2\sqrt\pi)\), \(u_F,v_F\). The relative remainders are uniform because \(a,s\) have positive limits. For the finite set of remaining colour values, the same fixed-colour analytic continuation and critical inversion prove the expansions, so taking the maximum constant makes them uniform over all \(m\ge3\). Explicitly, the closed-disk positivity and strict noncritical derivative argument in the companion applies with the individual \(m\) in place of the saturated limit. The bounded second correction \(E_m\) follows by quotient expansion and replacing \(n\) by \(n-1\) in the forest coefficient. This proves the claimed formula for \(R_{n,m}\).

Since \(D_m<-213/430\) uniformly and \(E_m\) is bounded,
\[
 R_{n+1,m}-R_{n,m}=
  L_m\left(-\frac{D_m}{n(n+1)}+O(n^{-3})\right)>0
\]
for all sufficiently large \(n\), independently of \(m\). Likewise \(R_{n,m}<L_m\) eventually uniformly. Neither the conjectured finite-order monotonicity nor colour monotonicity was assumed. The finite threshold and original Conjecture 4.2 remain open; the finite test through 160 is not a certified bound on either threshold. Independent review, including the analytic domain and coefficient estimates of the companion, is pending.
