# Higher Chebyshev derivatives and a third noninteger factorial Jacobi preserver

**A118, 2026-12-12 — author-level theorem.** T(t^n)=P_n^{(5/2,5/2)}(x)/n! preserves real-rootedness in all degrees. Third genuinely noninteger sufficient point of Fisk Q40/Chassé Q3.3, after A120 (1/2,1/2) and A118 (3/2,3/2). No full classification or new original count; independent review and scoped priority evaluation pending.

## 1. General auxiliary and all interior slices

For integer r>=0 set E=z d/dz,
\[
 q_r(z)=z^r\,{}_1F_2(r+3/2;1,2r+2;z)/(2^{2r+1}r!),\quad
 L_x^{(r)}(z)=\sum_{m\ge r} [z^m]q_r\, U_m(x)z^m.
\]
At z=-s² the normalized Bessel product J0(s)J_(2r+1)(s)/s^(2r+1) is 1/(2^(2r+1)(2r+1)!) times _2F_3(r+1,r+3/2;1,2r+2,2r+2;z). Indeed for m=2r+1 the series convolution is sum_(j=0)^n 1/[j!²(n-j)!(n-j+m)!]=binom(2n+m,n)/[n!(n+m)!] by Vandermonde, and (m+1)_(2n) splits by duplication. Apply E+k for k=r+1,...,2r+1 to cancel the upper r+1 against a lower 2r+2; the constant product is (2r+1)!/r!. Multiplication by z^r yields exactly q_r. Thus
\[
 Q_r(s)=q_r(-s^2)=(-1)^r s^{2r}\prod_{k=r+1}^{2r+1}
 \left(\frac{s}{2}\frac d{ds}+k\right)
 \left(\frac{J_0(s)J_{2r+1}(s)}{s^{2r+1}}\right). \tag{1}
\]
The product's entire function in z is genus zero with only negative real zeros. Each positive integer E+k preserves this by z^(1-k)(z^k f)' and locally uniform limits of negative-rooted polynomial products. Coefficients stay positive; q_r/z^r is LP of order 1/2 with infinitely many negative zeros. All L_x have order <=1/2 by coefficients and exponential-in-m bounds on U_m. For x=(w+w^-1)/2, w!=±1,
\[
 L_x^{(r)}(z)=[w q_r(wz)-w^{-1}q_r(w^{-1}z)]/(w-w^{-1}). \tag{2}
\]
If -1<x<1, put w=exp(i theta), 0<theta<pi. For Im z>0 the squared-modulus difference |1+wz/lambda|²-|1+w^-1 z/lambda|²=-4 sin(theta) Im(z)/lambda<0. Strict genus-zero product comparison of the nonzero part of q_r excludes every nonreal zero in (2) (the origin factor and w-powers have equal moduli). Conjugation handles the lower half-plane. Endpoints follow by closure or L_1=(zq_r)' and reflection. This holds for every r.

## 2. General finite-symbol bridge

Suppose L_x^(r) has only real zeros for all real x. We prove T(t^n)=P_n^(r+1/2,r+1/2)(x)/n! is a preserver. For r=0 ordinary homogeneous Jensen hyperbolicity (A114/A120) suffices. For r>=1 put
\[
 B_m(U,V)=(V-U)^m U_m((U+V)/(V-U))
 =2^m\prod_{\xi:U_m(\xi)=0}[(1+\xi)U+(1-\xi)V].
\]
This polynomial extension has positive coefficients, distinct linear factors, and B_m(U,U)=(4U)^m. Write q_m=[z^m]q_r>0 for m>=r. For M>=r+1 define
\[
 K_M(U,V,Y)=\sum_{m=r}^M (M)_{\mathrm{fall},m}q_mB_m(U,V)Y^{M-m}. \tag{3}
\]
For any real nonzero (U,V), the radial entire function f=sum q_m B_m z^m is L_x((V-U)z) or q_r(4Uz) on the diagonal, so LP with infinitely many nonzero zeros (consecutive Chebyshev values cannot both vanish, hence the series is nonpolynomial of order <1). Its origin multiplicity ell is r if B_r!=0, r+1 otherwise. K_M=f(D_Y)Y^M has degree M-ell and simple finite roots: write f=C z^ell prod(1+c_j z), c_j real nonzero and summable in absolute value. Apply the infinite tail after removing at least M factors to Y^(M-ell), by the coefficientwise limit of its finite products; the constant term preserves degree and p+c p' preserves real-rootedness. Reinsert the removed factors, each decreasing any old multiple-root multiplicity by one and producing only simple new roots by strict logarithmic-derivative monotonicity. After M factors all finite roots are simple (constant case included).

Let e_eps=(eps,eps,1). On the unit circle of real (U,V) consider K_M(U+eps t,V+eps t,t), leading coefficient K_M(e_eps)>0. At eps=0 all M projective roots are real, M-ell simple finite roots and infinity of multiplicity ell. The finite roots persist in distinct real neighborhoods. Write reciprocal R(w)=K_M(wU+eps,wV+eps,1). To produce ell roots near w=0 uniformly in a neighborhood of each base pair, treat three cases.

**U!=V, B_r!=0.** R(eps t)/eps^r tends to (M)_fall,r q_r B_r(tU+1,tV+1), whose r roots -2/[(1+xi)U+(1-xi)V] are finite distinct real because denominators are distinct and nonzero. Disjoint bounded sign-changing intervals persist uniformly in a neighborhood of the base pair and small eps>0.

**B_r=0.** Exactly one factor vanishes, and U!=V. The same scaled limit has degree r-1 and r-1 simple real roots, with leading coefficient a=(M)_fall,r q_r D_e B_r, e=(1,1). Let b=(M)_fall,r+1 q_(r+1)B_(r+1) be the coefficient of w^(r+1) at eps=0. They have opposite signs: at x=(U+V)/(V-U)=cos(k pi/(r+1)), the sine representation gives
\[
 D_e B_r/B_{r+1}=\frac{2 U_r'(x)}{(V-U)^2U_{r+1}(x)}
 =-\frac{2(r+1)}{(V-U)^2(1-x^2)}<0.
\]
Choose large T containing the r-1 roots of the scaled limit in (-T,T) with endpoint signs sign(a(±T)^(r-1)). Choose eta small so the eps=0 signs at ±eta are sign(b(±eta)^(r+1)), outside the infinity cluster but before any other reciprocal roots. For nearby base pairs and small eps>0 the r-1 sign-changing intervals and signs at ±T eps and ±eta persist, and T eps<eta. The two endpoint signs on each side are opposite, yielding extra roots in (-eta,-T eps) and (T eps,eta), for r+1 in all.

**U=V.** The naive scaled polynomial has a multiple root, so a separate blow-up is necessary. For nearby normalized pairs set m=(U+V)/2, h=(V-U)/2, with m bounded away from zero and |h/m| small. If h=0, R(w)=sum (M)_fall,j q_j[4(wm+eps)]^j has exact multiplicity r at w=-eps/m. If h!=0 put w=(eps/m)(-1+(h/m)t), kappa=2eps h/m. The new binary sum is kappa t, difference kappa(-1+(h/m)t). Thus
\[
 R(w)/\kappa^r=\sum_{j=r}^M (M)_{\mathrm{fall},j}q_j\kappa^{j-r}
 (-1+(h/m)t)^j U_j\left(t/(-1+(h/m)t)\right).
\]
On bounded t-intervals this converges uniformly to (M)_fall,r q_r U_r(t) as h/m→0 and eps→0. Disjoint sign-changing intervals around the r simple Chebyshev roots give r real w-roots for all sufficiently small |h/m| and eps (the affine map is injective for h!=0). They lie uniformly near w=0. This covers the diagonal and its full neighborhood.

In each case the infinity-cluster count plus the M-ell other roots exhausts M with multiplicity. Compactness gives a common sufficiently small eps>0 on the unit circle. Every line parallel to e_eps can be shifted in its parameter to initial Y=0, then its initial pair normalized by homogeneity; the line through the origin is immediate. Therefore K_M is hyperbolic in e_eps. Its nonnegative coefficients make it positive in the connected positive orthant containing e_eps. Gårding's theorem gives hyperbolicity in every positive direction, equivalently real stability.

Substitute U=(x-1)/2,V=(x+1)/2 to obtain stable S_M(x,y). By d^r U_(n+r)/dx^r=2^r r! C_n^(r+1) and P_n^(r+1/2,r+1/2)=(r+3/2)_n C_n^(r+1)/(2r+2)_n, coefficient comparison gives
\[
 2^{r+1}\frac{N!}{(N+r)!}\partial_x^r S_{N+r}(x,y)
 =\sum_{n=0}^N\binom Nn\frac{P_n^{(r+1/2,r+1/2)}(x)}{n!}y^{N-n}.
\]
The right side is a nonzero stable finite Borcea–Brändén symbol for each N>=1 (constants trivial). This completes the bridge for all r. Only exterior slices remain.

## 3. Exact exterior certificate for r=2

Take r=2 and Q=Q_2. For x>1 choose w=c²>1,d=1/c,
\[
 H(t)=(w-w^{-1})L_x^{(2)}(-t^2)=c^2Q(ct)-d^2Q(dt),\quad W(s)=s^2Q(s).
\]
H has origin multiplicity four and is positive for small t>0 since Q=s^4/64+O(s^6). By (1), J0'=-J1, J1'=J0-J1/s, J_(j+1)=2j J_j/s-J_(j-1), the three Euler factors 3,4,5 applied to J0 J5/s^5 give the exact quadratic form Q=A(z)u²+2sB(z)uv+C(z)v², z=s²,u=J0,v=J1, where
\[
 A=-z/2+15-96/z,\quad B=15/4-54/z+192/z^2,\quad C=z/2-19+156/z-384/z^2.
\]
The exact script explicitly performs all Laurent algebra. Denote the matrix by M(s). The Bessel energy s²rho²=s²(u²+v²) increases strictly since its derivative is 2s u².

For z>=16, det M=-(4z²-47z+96)/16<0, trace T=-4+60/z-384/z², and
\[
 R^2=((A-C)/2)^2+zB^2=(4z^6-47z^5+160z^4-1920z^3+26688z^2-184320z+589824)/(16z^4).
\]
The eigenvalues are T/2±R. Direct differentiation gives (R²)'=p(z)/(16z^5), ((R²)')²-(T')²R²=q(z)/(256z^6). The descending coefficients of p(z+16),q(z+16) are respectively
    8,721,26960,536960,5977984,35250176,85622784
    64,7440,376737,10880096,195469824,2234310144,15868862464,63953829888,111641886720.
All are positive, so R'>|T'|/2. This proves strict monotonic increase of m_+>0 and -m_->0 for s>=4, hence of E_+=s²rho² m_+, E_-=s²rho²(-m_-), the signed envelopes of W.

For 0<=s<=4, W=z³ {}_1F_2(7/2;1,6;-z)/64. Alternating truncations at hypergeometric degrees 17 and 16 bound below and above, because z(n+7/2)/[(n+1)^2(n+6)]<1 for n>=16,z<=16. The exact rational script verifies all Bernstein coefficients of 7 minus the upper polynomial and 7 plus the lower polynomial on every unit interval [j,j+1], j=0,...,15. There are 320 and 336 coefficients, with minima
    14534922829640743/16307947661630625 > 0
    94218574664099075942141880845/22395311307145684506642481152 > 0.
The Bernstein identity is: if p(l+(r-l)t)=sum a_k t^k has degree D, then its Bernstein coefficients b_i=sum_(k<=i) a_k binom(i,k)/binom(D,k) give p=sum b_i binom(D,i)t^i(1-t)^(D-i). Thus |W|<7 on [0,4], a rigorous interval result rather than sampled test. The same alternating rational evaluations certify W(3)<0<W(4).

At s=4 the matrix entries are A=1,C=-11/4,sB=9/2. Exact alternating Bessel series through terms 15,16 give J0(4)<-3/8 and -1/8<J1(4)<0. Rayleigh quotients on (1,±1)/sqrt(2) give m_+>=29/8 and -m_->=43/8. Since 16rho²>16(3/8)², both envelopes at 4 exceed 7. Hence monotone envelopes dominate all small arguments.

## 4. Alternating records and full complex count

Choose s_* to be the earliest global minimizer of W on [0,4]. It lies in (0,4), W(s_*)<0 and W(s)>W(s_*) for every earlier s. For s>=4 choose increasing continuous phi=arg(J0+iJ1) with phi(2) in (0,pi/2). Its derivative is 1-uv/(s rho²), and ordinary Bessel interlacing fixes phi=s-pi/4+o(1). Since phi(4)<=phi(2)+2*(1+1/4)<3pi/2 and both Bessel values are negative, phi(4)=pi+atan(J1/J0), with 0<J1/J0<1/3. Off-diagonal sB is positive for s>=4, since B=3(z-8)(5z-32)/(4z²). Choose the positive-eigenvalue vector at angle theta(s) in (0,pi/2), tending to pi/2 as s→infty (C~s²/2,A~-s²/2,sB=O(s)). At 4 its tangent (m_+-A)/(sB)>1/3 by the Rayleigh bound. Hence pi/2<psi(4)<pi for psi=phi-theta, and psi(s)=s-3pi/4+o(1).

For k>=2 let s_k be the first point after 4 with psi(s_k)=k pi/2. These exist, strictly increase, s_k=(k/2+3/4)pi+o(1); at even k W(s_k)=E_+, at odd k W(s_k)=-E_-. Each is a strict signed record versus every earlier argument by the bounds above. Therefore H(s_*/c)<0, sign H(s_k/c)=(-1)^k, because t²H(t)=W(ct)-W(dt) with dt<ct. Near zero H is positive, giving a distinct positive sign-changing root before the initial record and between each consecutive sample.

The classical fixed-order complex Bessel expansions uniformly on the closed right half-plane give Q(s)=-(s/pi)sin(2s)+O(exp(2|Im s|)); leading terms are -s²u²/2+s²v²/2. Evenness extends the bound to the left half-plane. Thus H(t)=-(t/pi)[c³ sin(2ct)-d³ sin(2dt)]+O_(c,d)(exp(2c|Im t|)). Fix delta in (1/2,1) close enough to 1/2 that sin(pi delta)>d³/c³. On the square with half-side L_N=(N+delta)pi/(2c), the fast sine on vertical sides has modulus at least sin(pi delta)cosh(2c Im t), slow at most cosh(2d Im t). On horizontal sides the fast sine modulus is >=sinh(2c L_N), slow exponentially smaller. The error is uniformly o(1) relative to t sin(2ct) on the boundary. Rouché counts exactly 2N+2 H zeros (2N+1 sine zeros and one extra origin factor) for all large N. Since s_(N-1)=(N+1/2)pi/2+o(1)<c L_N, the initial record and k=2,...,N-1 give N-1 distinct positive zeros. Their negatives and the exact fourth-order zero at 0 exhaust the complex count. The squares exhaust the plane. Thus L_x^(2) has only real zeros for x>1, and reflection handles x<-1. Sections 1–2 establish (5/2,5/2).

## Evidence and scope

[Exact Python/SymPy](../sims/jacobi_half_third118.py) verifies the Bessel Laurent derivation, exact rational Bernstein and alternating-series comparisons, symbolic eigenvalue polynomial coefficients. [Lean](../sims/JacobiHalfThird118.lean), 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, ten strict exact named declarations with only propext, Classical.choice, Quot.sound: determinant, discriminant derivative polynomials and shifted coefficient expressions, rational Rayleigh and angle bounds. Analytic proof and Bernstein loop are not claimed kernel-formalized.

Classical sources: DLMF 10.17,10.21; Chebyshev/Gegenbauer normalization; Gårding and finite Borcea–Brändén. A120 and A118 earlier Chebyshev exterior proofs motivate the method; the higher-order projective perturbation and r=2 proof are additional. Original source Chassé arXiv:1406.6880 Q3.3 / Fisk Q40. Bounded prior search for factorial Jacobi/Gegenbauer transforms, including noninteger sufficient parameters, found the source but no matching higher-half-integer theorem. No exhaustive or independent priority clearance. Full parameter classification remains open.
