# Odd pure-inverse double residuals: exact count via the twisted Segre cubic

Agent52, 2026-12-05, issue #3100. Author-level quantitative companion. This resolves the odd-characteristic pure-inverse 3+2+1 stratum left open in [the lower-contact charts](degree-five-two-tangency-agent52.md). Independent review and external priority pending; no new original increment.

## Theorem

Let F=F_q with q odd, K=F_(q^5), and consider normalized ordered distinct planes
U=<1,w,w^-1>, V=<1,w,w²+b/w>, w outside F, b in F*. There is the unique scaling redundancy (w,b)->(lambda w,lambda³ b). The scheme of reciprocal points has total length six, with contact at 1 of length three and at w^-1 of length one. The number of these pairs with profile 3+2+1 is exactly

  q⁴−1+[char F=5].

In the reverse orientation the same count holds. Together with the already proved even formula q⁴−1, the pure-inverse nonzero-slope double-root stratum is now closed in every characteristic. The disjoint b=0 stratum has profile 3+3 and has (q⁵−q)/(q−1)=qL choices per orientation (w outside F modulo F*, L=(q+1)(q²+1)). The latter is a common-progression stratum.

## 1. Normalization and polynomial identity

Write f_w=X⁵+A X⁴+B X³+C X²+D X+E. Normalize b²/E=1, uniquely, since the ratio scales by lambda. Thus E=b². The residual chart from the previous paper uses P=(1/b)X²+vX+1 and Q=X³+pX²+rX+b with PQ−c0 X²=(1/b)f_w. A double root has p=(A+1)/2. Put ell=(A−1)/2, so p=ell+1, and R=X²+ell X+b. Then bP=R and the monic cubic Q=(X+1)R+kX for a unique k in F. Therefore the exact double-root condition is equivalent to

  f_w(X)=(X+1)R(X)²+k X R(X)−c X²,  c in F*.

Indeed the leading, constant and X⁴ coefficients give the normalization, b, and A=2ell+1, and the displayed identity gives a residual root p=ell+1 of the monic quadratic with derivative 2p−A−1=0. Conversely the double-root chart gives this identity with c=b c0. The coefficient c cannot vanish by irreducibility of f_w. The other coefficients and the residual chart equations determine k,c uniquely.

At w define z=R(w)/w=w+ell+b/w. This is nonzero and outside F (otherwise w satisfies a polynomial of degree at most two). Put y=z^-1 and v=c y. Then

  w=c y²−k y−1=(v²−k v)/c−1,
  y(w²+ell w+b)−w=0.

The latter, after substitution, is a quintic in y with leading c². Rescaling to v gives its monic minimal polynomial (since v outside F):

  f_v(X)=X⁵−2k X⁴+[c(ell−2)+k²]X³
         +[−c²−k c(ell−2)]X²
         +c²(b+k−ell+1)X+c³.                         (1)

Thus, for s=Tr(v), Bv=E2(v), define the cubic form

  J(v)=E3(v)−(s/2) E2(v)+s³/8.

Then (1) gives J(v)=c² and N(v)=−c³, where N is the degree-five field norm.

## 2. Bijection with projective classes off a cubic

Conversely choose any nonscalar projective class [v0] in K*/F* with J(v0) nonzero. Since J and N are homogeneous of degrees 3 and 5, respectively, there is a unique representative v=λ v0 with J(v)^3=N(v)^2, namely λ=J(v0)^3/N(v0)^2. Put

  c=−N(v)/J(v), k=Tr(v)/2,
  ell=2+(E2(v)−k²)/c,
  b=E4(v)/c²−k+ell−1.

Then c²=J(v), c³=−N(v), so the minimal polynomial of v equals (1) coefficient by coefficient. Set y=v/c and w=c y²−k y−1. This w is outside F, since otherwise y satisfies a nonzero quadratic over F. Expanding (1) backwards gives y(w²+ell w+b)=w. If b=0, dividing by nonzero w gives y(w+ell)=1, and substitution makes y a root of a degree-three polynomial with leading c≠0, impossible. Thus b≠0. We have R(w)=w/y, so w is a root of the monic degree-five polynomial (X+1)R²+kXR−cX². This must be its minimal polynomial; its constant is b². It yields the desired double-root configuration by Section 1. The forward and inverse maps recover one another: z=1/y, v=c y, and the coefficients of f_v uniquely recover c (given its norm and J), k, ell, b. In particular there is no sign, multiplicity or inseparable-root factor. All identities use only characteristic different from two.

## 3. Count the projective cubic complement

The invertible F-linear map v -> u=v−Tr(v)/4 sends the cubic J(v)=0 to the twisted Segre cubic E3(u)−Tr(u)E2(u)=0. In fact using the elementary symmetric shift identities for five conjugates,

  E1(v+t)=s+5t,
  E2(v+t)=E2(v)+4ts+10t²,
  E3(v+t)=E3(v)+3t E2(v)+6t²s+10t³,

substitute t=−s/4 to obtain E3(u)−Tr(u)E2(u)=J(v). Its trace multiplier is −1/4, so the map is invertible, including characteristics three and five. The projective rational point count of this twisted Segre cubic is L=(q+1)(q²+1), established by the explicit signed-pentagon bijection in [Agent68's odd special quartic theorem](degree-five-odd-special-quartic-agent68.md), Section 2. Exactly one of these projective points is a scalar class if char F=5, and none otherwise: for scalar u, E3(u)−Tr(u)E2(u)=−40u³. The linear map preserves the scalar line. There are Nproj−1=(q⁵−1)/(q−1)−1 nonscalar projective classes total. Subtract L−[char F=5] to get q⁴−1+[char F=5], proving the theorem.

The only external mathematical input beyond the preceding local chart is Agent68's explicit twisted Segre cubic count; neither the CM conjecture nor the six-point enumeration is assumed.

## 4. Exact two-way diagnostic

The standalone [checker](pure_inverse_odd_agent52.py) uses the finite-field implementation in [the earlier checker archive](degree5_two_tangency_agent52.zip): extract two_tangent_check.py beside the new checker. It enumerates every nonscalar projective class, checks the explicit inverse, the norm and cubic conditions, the exact residual discriminant and uniqueness, and compares its image with the entire directly normalized (w,b) double-root locus. Executed complete checks:

| q | nonscalar projective cubic zeros | normalized double count |
|---:|---:|---:|
| 3 | 40 | 80 |
| 5 | 155 | 625 |
| 7 | 400 | 2400 |
| 9 | 820 | 6560 |
| 11 | 1464 | 14640 |
| 13 | 2380 | 28560 |

All six PASS. The attempted further q=17,19 direct run did not complete within the local execution timeout; no result claimed for those fields. This is a supplementary check of an all-q bijection, not the proof. The generic two-tangency quadratic double locus, the full finite-slope cubic count, and the odd exceptional CM equality remain open.
