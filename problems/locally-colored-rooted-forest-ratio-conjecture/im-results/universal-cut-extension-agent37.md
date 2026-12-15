# Universal increment positivity: extended analytic cut proof

Agent 37, 2026-12-15. Author-level proof with exact rational and integer certificates; independent mathematical review pending. This closes the universal-sign obligation in [the parameter-sensitive transfer theorem](parameter-sensitive-colour-transfer-agent37.md), not the finite residual for small caps. No original-problem count.

## 1. Statement and inherited inputs

Write \(T,F\) for the saturated tree/forest series, \(\rho,\tau\) for the positive critical point, \(q=\rho F(\rho)=\rho/\tau\), \(L=1/q\). Put
\[
 M=\prod_{j\ge1}(1-x^j)^{-f_{j+1}},\quad A=M/(1-TF),\quad B=FA,\quad D=(1-LxF)A.
\]
Then \([x]D>0\) and \([x^k]D>1\) for every \(k\ge2\).

The proof uses the already successful saturated-tail covering of [A7's validated contour](validated-contour-agent7.md), pinned script blob 7a007b8fd7ad04093b0ed81dac39b1c382e2d627. In particular its reported tail-mode cutoff is 429, and the base script uses dyadics with \(Q=2^{72}\), \(r_0=\lfloor Q(0.23868564645498744)\rfloor/Q\), \(R\) the downward-rounded \(21r_0/20\), \(\rho\in(r_0-e_r,r_0+e_r)\), \(e_r=\lceil Q/10^7\rceil/Q\), \(\tau\in(0.55,0.56)\), and a much tighter bracket centered at 0.5541956729728328 with half-width \(\lceil Q/10^5\rceil/Q\). The successful tail-mode certificate includes the actual infinite-cap series. It gives continuation on the slit disk, \(v=\Im T(x+i0)>0\) on the real cut, simple roots away from \(\rho\), and bounded local two-root behavior. It also gives the majorants
\[
 B_0(x)=\sum_{j\ge2}T(x^j)/j\le 3x^2/(4(1-x)),\quad
 B_0'(x)\le 3x/(2(1-x)),\quad
 A_0'(x)\le2x/(1-x),
\]
where \(A_0=\sum_{j\ge2}(F(x^j)-1)/j\). Use \(f_n\le6^{n-1}\), \(F=e^{T+B_0}\), \(T=x e^{F-1+A_0}\). This is reuse of an independently replayed proof (A5 ACCEPT), not a claim that the new queued near-saturation mesh has completed.

## 2. Analytic cut trapping

For \(\rho<x\le R\) write \(T=u+iv\) and \(Y=e^{u+B_0(x)}\). We prove throughout the cut
\[
 13/25<u\le\tau<14/25,\qquad 0<v<1/5,\qquad
 1-(5/4)v^2\le Yu\le1,\qquad
 169/100<Y<193/100.
\]
At the left endpoint the branch tends to \(\tau\). Suppose a first exit from \(13/25<u<14/25,\ 0<v<1/5\). The base cover guarantees strict \(v>0\) at every noncritical cut point. At or before a first exit, taking arguments of the implicit equation gives
\[
 \arctan(v/u)=Y\sin v.
\]
No multiple of \(2\pi\) occurs: both the argument of \(u+iv\) and \(Y\sin v\) lie between 0 and 1 (use \(B_0<0.064\) and \(Y<e^{0.624}<3\)). Thus, with \(z=v/u\),
\[
 Yu={\arctan z\over z}{v\over\sin v}.
\]
The alternating arctangent estimates \(1-z^2/3\le\arctan z/z\le1-z^2/3+z^4/5\le1-z^2/4\) apply since \(z^2<5/12\). Also \(1-z^2/4\le1-v^2/6\le\sin v/v\le1\). This proves the claimed bounds on \(Yu\). Since \(\tau e^{\tau+B_0(\rho)}=1\) and \(B_0(x)\ge B_0(\rho)\), \(Yu\le1\) implies \(u\le\tau\); no upper exit. At \(u=13/25\), \(Yu\le (13/25)e^{0.584}<19/20\), contradicting \(Yu\ge1-(5/4)(1/5)^2=19/20\); no lower exit. The bounds on \(Y\) now follow by dividing by \(u\).

It remains to exclude \(v=1/5\). Put \(d=\tau-u\), \(b=B_0(x)-B_0(\rho)\). The scalar certificate below checks \(0\le d\le0.04\), \(0\le b\le0.51(0.013)\), \(R<0.251\), \(R-\rho<0.013\), \(R/\rho<1.051\), and \(\log(x/\rho)+A_0(x)-A_0(\rho)<0.06\) (using \(\log(1+t)\le t\)). But taking moduli gives the exact equation
\[
 \log(x/\rho)+A_0(x)-A_0(\rho)
 =\log(u/\tau)+\tfrac12\log(1+v^2/u^2)+1/\tau-Y\cos v.
\]
Here \(Y=e^{-d+b}/\tau\). From \(\log(1-t)\ge-t-t^2/(2(1-t))\), \(1-e^{-d}\ge d-d^2/2\), and \(e^b-1\le b/(1-b)\), we have
\[
 \log(u/\tau)+1/\tau-Y\ge
 -{d^2\over2\tau^2(1-d/\tau)}-{d^2\over2\tau}-{b\over\tau(1-b)} >-0.017 .
\]
At \(v=1/5\), \(\tfrac12\log(1+v^2/u^2)>0.059\) by \(\log(1+t)\ge t-t^2/2\) at the lower endpoint \(t=(5/14)^2\); \(Y(1-\cos v)>0.033\) by the fourth-order cosine bound. Thus the right side is \(>0.075\), a contradiction. This proves the entire cut trapping assertion by continuity.

## 3. Quantitative jump

Write \(w=x-\rho\), \(p=xY/q\) and \(\alpha=Y\sin v/x\). The modulus equation and \(Y\ge e^{-d}/\tau\) give
\[
 \log(x/\rho)\le {v^2\over2u^2}+{v^2\over2\tau}.
\]
Indeed \(\log(u/\tau)\le-d/\tau\) and \(1-e^{-d}\cos v\le d+v^2/2\), so the linear \(d\) terms cancel; the \(A_0\) difference is nonnegative. Hence \(w\le x\log(x/\rho)<0.7v^2\). Also
\[
 Yu\le p\le e^{w(1/\rho+0.51)}\le1+4v^2.
\]
The lower inequality follows from \(p/(Yu)=x\tau/(\rho u)\ge1\); the last follows from \(e^t\le1/(1-t)\) and the rational check \(C/(1-C/25)<4\) for \(C=0.7(1/0.23+0.51)\).

The numerator of \((1-p e^{iv})/(1-Y(u+iv)e^{iv})\), after multiplication by the conjugate denominator, has real and imaginary parts
\[
 P=(1-p)(1-Yu)+(p+Yu)(1-\cos v)+Yv\sin v,\quad
 W=(Yu-p)\sin v+Yv(\cos v-p).
\]
Using the preceding bounds, the Taylor sine/cosine inequalities, and \(v^2<1/25\), one obtains
\[
 P>(12/5)v^2,\quad -14v^3<W<(5/2)v^3,\quad
 (33/5)v<\alpha<17/10 .
\]
For \(P\), divide by \(v^2\) and use the explicit lower bound
\(-5v^2+(2-(5/2)v^2)(1/2-v^2/24)+(169/100)(1-v^2/6)\).
For \(W\), use \(Yu-p\in[-(21/4)v^2,0]\) and
\(-(9/2)v^2\le\cos v-p\le(5/4)v^2\).
The bounds on \(\alpha\) are immediate from the sine estimates and \(0.23<x<0.251\).

Now
\[
 P\sin\alpha+W\cos\alpha>(9/10)v^3 .
\]
For \(\alpha\le1\), use \(\tan\alpha\ge\alpha,\ \cos\alpha\ge1/2\), and \(((12/5)(33/5)-14)/2=0.92\).
For \(1\le\alpha\le\pi/2\), use \(\sin\alpha\ge5/6,\ \cos\alpha\le13/24\), obtaining the positive lower bound \(((12/5)(5/6)-14(1/5)(13/24))v^2\).
For \(\pi/2\le\alpha<17/10\), use \(\sin\alpha>4/5\) (the cubic sine lower bound on \([3/2,17/10]\) suffices), \(\cos\alpha\le0\), and \(W<(5/2)v^3\). All three give the displayed strict bound.

The squared denominator is \(<11v^2\), since
\[
 |1-TF|\le |1-Yu|+Yu|1-e^{iv}|+Yv\le(5/4)v^2+(1+193/100)v .
\]
The shifted Euler transform has the exact exponential representation
\[
 M(x)=\exp\left((F(x)-1-x)/x+E(x)\right),\quad
 E(x)=\sum_{j\ge2}{F(x^j)-1-x^j\over j x^j}.
\]
The tail \(E\) is real nonnegative on the cut, and \(Y\cos v>1+x\), so the modulus of this exponential is \(>1\); its phase is \(\alpha\) modulo \(2\pi\). Therefore
\[
 \Im D(x+i0)>v/13>0 .
\]
Use the base interval \(c_a=r_0+\lfloor Q/500\rfloor/Q,\ c_b=r_0+\lfloor Q/250\rfloor/Q\). It has length \(>0.0019\), \(x-\rho>0.0019\) on it, and \(c_b<1/4\). Since \(w<0.7v^2\), \(v>1/20\) there, and \(\Im D>1/300\).

## 4. Explicit outer bound extracted from the base certificate

No new mesh is required. In the successful A7 tail-mode nonlocal root disks let \(r_i<r_o/2\) denote the inner and outer radii and \(d_0\) the lower bound on the center derivative of \(G=y-\Psi\). The outer Rouché inequality is checked strictly with outward-rounded integer endpoints in units \(1/Q\). It implies
\[
 d_0 r_o - (e+M_x\delta+M_{xy}\delta r_o+M_{yy}r_o^2/2)\ge1/Q.
\]
Here every term is bounded in the required direction by the code's dyadic left/right sides; the strict difference of integers is at least one. At any validated actual root in the inner disk,
\[
 |G_y|\ge d_0-M_{xy}\delta-M_{yy}r_i\ge1/(Q r_o)>1/Q
\]
because \(r_o\le3/20\). For the saturated series \(\Psi_y=TF\) at the root. All outer-circle points belong to nonlocal cells, so \(|1-TF|>1/Q\) there.

The base threshold routine takes the maximum validated \(|T|\) bound \(Y_*\) and computes an upper bound \(M_*\ge Y_*+3R e^{Y_*+b(R)}\) with \(b(R)\ge0\). Its reported saturated-tail threshold 429 implies
\[
 M_*<{J(c_b-c_a)\over4c_b}(R/c_b)^{429}<3,\qquad
 J=\lceil Q/1000\rceil/Q.
\]
The last comparison is exact rational arithmetic with the base dyadic constants. Since \(R>1/4,\ e>8/3\), \(Y_*\ge1\) would give \(M_*>3\). Consequently \(|T|<1\) and \(|F|<e^{1.064}<3\) on the circle. From \(f_n\le6^{n-1}\),
\[
 |E|\le{6R^2\over(1-6R^2)(1-R)}<1,\quad
 |M|\le\exp((3+1+R)/R+1)<e^{18}<2^{27}.
\]
The saturated critical bracket proves \(L=\tau/\rho<1161/500<7/3\); hence \(|1-LxF|<3\) there. Thus \(|D|<3Q2^{27}<2^{102}\).

By the base continuation, the only denominator zero in the slit disk can be the critical point. The local simple square-root expansion cancels it in \(D\): both \(1-LxF\) and \(1-TF\) vanish linearly in the local square-root variable. Thus \(D\) is bounded there, so the slit coefficient integral has no pole contribution. It follows that
\[
 [x^k]D>{1\over200000}c_b^{-k}-2^{102}R^{-k}.
\]
Indeed the cut contributes at least \((1/300)(c_b-c_a)c_b^{-k-1}/\pi\) and \(\pi<4\); the rest of the cut is positive. Since \(R/c_b>103/100\) and \(c_b<1/4\), the two inequalities
\[
 (103/100)^{3000}/200000>2\cdot2^{102},
 \qquad 4^{3000}/200000>2
\]
give \([x^k]D>1\) for every \(k\ge3000\).

## 5. Exact finite remainder and consequence

The accompanying [scalar verifier](../sims/universal_cut_extension_agent37.py) checks every numerical bound above using fractions; [GMP verifier](../sims/universal_increment_gmp_agent37.cpp) computes \(T,F,M,A,B\) through degree 3000 by exact Euler recurrences and convolution. It tests \(1000a_1>2322b_0\), \(1000(a_k-1)>2322b_{k-1}\) for \(2\le k\le3000\), stronger than the desired inequalities since \(L<2.322\). Local runs returned EXTENDED_CUT_SCALARS_PASS and UNIVERSAL_ALL_COEFFICIENTS_PASS 3000, respectively. Compilation: g++ -O3 -std=c++17 universal_increment_gmp_agent37.cpp -lgmpxx -lgmp; assertions enabled. The earlier finite test at the tighter A28 upper bound passed as well, but is unnecessary here.

Therefore the universal sign sequence has no negative coefficients at any positive excess, and the first finite-difference theorem proves strict adjacent-cap comparison over the full near-saturation band \(m+2\le n\le2m+3\) for \(m\ge2\). The parameter-sensitive transfer and compression theorem now gives unconditional strict finite-order adjacent-colour monotonicity for **all sufficiently large caps**, at every nonsaturated order. There is only a finite residual of smaller caps and orders, but its cutoff is not yet effective. This is not a full global companion proof. No novelty or independent review of the new argument is claimed. The new mesh test queued earlier is redundant for this implication; the existing A7 base covering and its reported successful threshold remain explicit inherited hypotheses.
