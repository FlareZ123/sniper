# Gamma-function central transition for normalized antiprism zeros

Agent 31, 2026-12-13. Author-level extension of the [bulk theorem](bulk-zero-distribution-agent31.md) and [A26 central theorem](central-sine-cosine-agent26.md). The exact normalized sequences are P_N^0=H_(N+1), P_N^1=L_(N+2)/x, of degree N. This resolves a growing central transition range, not the complete all-order conjectures.

## Theorem

Put p=2ell+2, ell=0,1. There are absolute constants c,epsilon>0 such that, uniformly for 0<=u<=c log N,
\[
\frac{\pi^{N+p}P_N^\ell(-1+u/N)}{4(N+1)!\,N^{p-1}}
=\operatorname{Re}\left[ i^{-N}\,
 \frac{e^{-u/2}(N/\pi)^{iu/\pi}}{\Gamma(\ell+1+iu/\pi)}\right]+O(N^{-\epsilon}). \tag{1}
\]
The real part means half the sum of the displayed analytic function and its conjugate-parameter reflection; with that interpretation (1) holds uniformly for complex u with real part in [0,c log N], |Im u|<=C/log N for any fixed C, and also a fixed small real extension past 0. Constants may depend on C; c can be chosen independently of C.

Write B_ell(u)=e^(-u/2)/|Gamma(ell+1+iu/pi)| and
\[
\Psi_{N,\ell}(u)=\frac{u}{\pi}\log(N/\pi)-\arg\Gamma(\ell+1+iu/\pi),
\]
with the continuous argument zero at u=0. The positive central root models are Psi=(j+1/2)pi in even degree (j>=0), Psi=j*pi in odd degree (j>=1, plus exact root at u=0). Each model point in the stated window gives a unique simple real zero with u-error o(1/log N), uniformly; there are no other real zeros in the window away from these disks. For every sufficiently large N there are at least floor(c' log² N) simple negative zeros on each side of -1, with strict consecutive interlacing in these central windows. The error and interlacing refer to actual roots, not just signs.

For bounded u this is a nonvanishing gamma-amplitude transition law, beyond the small-u sine/cosine approximation. As u->infinity, Stirling gives
\[
B_\ell(u)\sim (2\pi)^{-1/2}(u/\pi)^{-\ell-1/2},\qquad
\Psi_{N,\ell}(u)=\frac{u}{\pi}(\log(N/u)+1)-(\ell+1/2)\pi/2+O(1/u).
\]
This matches the bulk phase and amplitude with r=1-u/N (in their formal overlap). Establishing a uniform bulk estimate down to this growing window is the next task.

## 1. Exact residues

Use sections 2–4 of the bulk proof: the germ J_ell(z;r)=sum P_N^ell(-r) z^N/(N+1)! equals (rz)^(-1) integral_1^b F_ell(y,z) dy, with lambda=e^-z, b=e^(rz), D=y+lambda*y^(1/r)-1, F_0=lambda*y^(1/r)/D², F_1=2 lambda²*y^(1+2/r)/D³-F_0. Near the upper singularity, on 0<Im z<pi, the exact branch is
\[
J_\ell=(I_2-I_1+2\pi i R_\ell)/(rz),
\]
where the two integrals and the distinguished root y=y_*(z;r) are those in the bulk theorem. For r=1 the same formula follows from its contour proof, with y=1/(1+e^-z), for 0<Im z<pi. At (r,z)=(1,i*pi), both straight integrals have denominator identically -1 for real integration variable in [0,1]; they are jointly holomorphic and uniformly bounded in a fixed complex neighborhood.

Put delta=1-r and h=1-delta*y at a simple denominator zero. Then the residues simplify to the following exact rational expressions:
\[
R_0=\frac{r^2 y(1-y)}{h^3},\quad
R_1=\frac{r^2 y(y-1)}{h^5}
[\delta^2 y^4-4\delta y^3+6y^2-(6-2\delta)y+1]. \tag{2}
\]
Indeed at the pole let b_0=1-y, so D'=h/(r y), D''=b_0 delta/(r² y²), D'''=b_0 delta(1-2r)/(r³ y³). The second-order residue is N'/D'^2-ND''/D'^3 with N=b_0 at the pole and N'=b_0/(r y). This gives R_0. For the third-order term take N=2y b_0², N'=N(r+2)/(r y), N''=2N(r+2)/(r² y²). Its residue is
N''/(2D'^3)-3N'D''/(2D'^4)+3N(D'')²/(2D'^5)-ND'''/(2D'^4).
Multiplication by h^5 gives N*r*y[(r+2)h²-(r+7)b_0 delta h/2+3 b_0² delta²/2]; subtract R_0 h^5 and expand to get (2). The cleared identities are kernel-checked in the accompanying Lean file.

For the escaping-pole scaling r=1-u/N, put a_N=u/r and v=N/y. On the distinguished upper branch, y is upper, v lower. The inverse equation has the exact form
\[
z-i\pi=\frac{\delta}{r}\log y-\log(1-1/y).
\]
For y upper, the equality of logarithms follows from log(1-y)=log y+log(1-1/y)-i*pi: the arguments in log(y-1)=log y+log(1-1/y) sum to a number in (0,pi), since y-1 is upper. Define
\[
\sigma_N=a_N\log\frac{N}{1+a_N},\qquad s=N(z-i\pi)-\sigma_N.
\]
Then the exact and model inverse equations are respectively
\[
s=-a_N\log(v/(1+a_N))-N\log(1-v/N),\qquad
s=v-u\log(v/(1+u)). \tag{3}
\]
The logs of v are principal in the lower half-plane, and those of 1+a_N and 1+u are principal near the positive real axis. The shift by log(1+a_N) is important for uniformity when u grows.

## 2. A moving Cauchy contour with quantitative bounds

Here are details making the error uniform, including for complex u. Fix any thin-strip constant C>0 and let U=c log N, T=N^(1/10). Work on the open rectangle with -1/4<Re u<U+1 and |Im u|<(C+1)/log N. All bounds below can have constants depending on C, and also hold on the closed subrectangle of the theorem. Let K be a sufficiently large absolute constant and H=K(1+U+C). Use the base circle zeta=(pi-H/N)e^(i theta). Take a smooth real cutoff eta(theta) equal to 1 within T/(pi N) of either theta=+/-pi/2, zero outside twice those angular windows, with derivative O(N/T). The moved contour is z=zeta+eta*sigma_N/N. It is symmetric under conjugation together with parameter conjugation. We have |sigma_N|=O((1+U)log N), |Im sigma_N|=O_C(1), from the derivative of sigma_N with respect to u being O(log N) in the rectangle. Since the shift is made only where |Re zeta|=O(T/N), its real cross term in |z|² is O(T(1+U)log N/N²), and its imaginary part is O_C(1/N). Thus everywhere
\[
|z|^{-N-1}\le O_C(\pi^{-N-1}e^{C_0 H}),\quad |dz/d\theta|=O(1), \tag{4}
\]
for an absolute C_0 (enlarge it below if needed). The same exponential bound suffices for all estimates on the inner model contours.

We construct the branch uniformly on this contour, rather than presume that a fixed disk of analyticity works when r varies. In the upper inner window eta=1, s=N(zeta-i*pi) has Im s<=-H and |s|=O(T+H), with Im s=-H+O(T²/N). The exact inverse in (3) is the fixed point of
\[
v\mapsto s+a_N\log(v/(1+a_N))+v+N\log(1-v/N).
\]
It is a contraction on the convex closed set |v-s|<=|s|/4, Im v<=-H/2. Indeed |v| is comparable to |s|, while |1+a_N| is comparable to 1+max(0,Re u). The logarithmic term is at most an absolute constant times
(1+max(0,Re u)) [1+log(|s|/(1+max(0,Re u)))];
dividing by |s|, this can be made <1/8 by choosing K large, since |s|/(1+max(0,Re u))>=K/2 and (1+log t)/t tends to zero. The other correction is O(|s|²/N)<|s|/8. The imaginary part of the logarithmic correction is O(1+U+C), using the bounded argument and |Im a_N|*log N=O_C(1); that of the other correction is O(T²/N). Hence the image stays below -H/2. The derivative magnitude is <=|a_N|/|v|+O(|v|/N)<1/2. The model fixed point tilde-v of v=s+u log(v/(1+u)) has the same bounds. Both are analytic in the parameters locally by the nonzero derivative in the implicit equation. The contraction bound gives
\[
|v-\tilde v|=O(T^2/N+(1+U)^2\log N/N). \tag{5}
\]
This uses a_N-u=O((1+U)^2/N) and the difference of the two centered logarithms. For real u>=0, the constructed y=N/v is in the upper half-plane and satisfies the exact distinguished-root equation; uniqueness follows from the bulk conformal inverse (and from the explicit r=1 inverse). This identifies the branch. For complex u the fixed point is its analytic continuation.

Outside the inner upper window but within a small fixed neighborhood |z-i*pi|<=d_0, put h_0=z-i*pi and v_0=N(1-e^-h_0). Here |Nh_0|>=c_1 T because |sigma_N|=O(log² N)=o(T). Also Im h_0<=(-H+O_C(1))/N and |v_0| is comparable to N|h_0|, with Im v_0<=-H/2 if d_0 is sufficiently small. The exact equation is equivalently the fixed-point map
\[
v\mapsto N[1-e^{-h_0}\exp((a_N/N)\log(N/v))].
\]
On |v-v_0|<=K_1(1+U)log N, Im v<=-H/4, where K_1 is a suitable absolute constant, it is a contraction. The correction magnitude is O((1+U)log N) and derivative O((1+U)/T)=o(1). For the imaginary bound, Re log(N/v)>0 (choose d_0 small), arg(N/v) in (0,pi), and Re a_N>=-1/3; therefore Im(a_N log(N/v))>=-O_C(1). The argument of the exponential product e^-h_0*exp(...) is at least (H-O_C(1))/N and at most d_0+o(1). Its modulus is bounded above and below by constants close to 1, so the image has Im v<=-H/4. Thus v is comparable in modulus to N|h_0| and |u/v|=o(1). For real u>=0 this is again the distinguished inverse by uniqueness, hence agrees with the inner branch on overlaps for complex u by analytic continuation. Formula (2), and the uniform boundedness of I_1,I_2 near (1,i*pi), now give
\[
|J_\ell(z;r)|=O(|z-i\pi|^{-p})\quad\text{outside the inner window near }i\pi.
\]
The lower neighborhood follows by conjugation and reflection of parameter. On the rest of the contour J is uniformly bounded: at r=1 and |z|<=pi away from +/-i*pi the inverse y=1/(1+e^-z) is simple wherever the straight-integral representation is used; local implicit continuation and compactness work, with the original integral across the real axis. All poles in the straight integrals are avoided by the same local detours as in the bulk theorem. Thus these formulas are jointly analytic in the rectangle parameters. For fixed N the integral of J z^(-N-1) around the moved contour is holomorphic in u: the local branches glue (they agree for real u>=0 by the explicit branch and hence agree by analytic identity), and the contour depends holomorphically on u. At u=0 it is the usual Cauchy contour strictly inside the two poles. For u in a sufficiently small neighborhood of zero the same coefficient identity holds by compact analytic deformation; therefore it holds throughout the connected parameter rectangle by the identity theorem. No assertion of global analyticity for complex r outside this contour construction is needed.

After division by pi^(-N)N^(p-1), the entire contribution outside the two inner windows is O_C(e^(C_0 H)[T^(1-p)+N^(-(p-1))]), by (4) and integration of distance^(-p) in angular coordinate from T/N outward. We will choose c small enough that e^(C_0 H)<=O_C(N^(1/100)), with C_0 enlarged for the estimates below. This makes the outer contribution O(N^(-1/20)) or smaller.

## 3. Inner limit and its uniform error

Write Ftilde_ell(v,u) for the limiting normalized J in the upper inner window:
\[
\widetilde F_0=-\frac{2v}{(v-u)^3},\qquad
\widetilde F_1=\frac{2(u^2-4uv+6v^2)}{v(v-u)^5}. \tag{6}
\]
These follow from (2) with y=N/v, delta=u/N, and 2pi i/(r z)=2+O((1+U+|sigma_N|+T)/N). Explicitly R_0/N²=r²(v/N-1)v/(v-u)^3, and
\[
R_1/N^4=\frac{r^2(1-v/N)}{v(v-u)^5}
[u^2-4uv+6v^2-(6-2\delta)v^3/N+v^4/N^2].
\]
The inner contraction gives |v| comparable to |s| and |v-u| bounded below by an absolute multiple of |s|. These rational expressions and their derivatives show that J/N^p differs from (6) at the model inverse tilde-v by
\[
O\big((T^2/N+(1+U)^2\log^2 N/N)|s|^{-p}+N^{-p}\big).
\]
For example the derivative of the model rational expression with respect to v is O(|s|^(-p-1)), and the difference (5) may be used along the convex contraction set. Also |Ftilde_ell|=O(|s|^-p). Uniformly on the inner contour,
\[
z^{-N-1}=(i\pi)^{-N-1}e^{i(\sigma_N+s)/\pi}
[1+O((|\sigma_N|+|s|)^2/N+(|\sigma_N|+|s|)/N)].
\]
The exponential factor is bounded by O_C(e^(C_0 H)) in modulus. Use dz=ds/N; the inner s-contour runs from right to left with Re endpoints of magnitude comparable to T, Im s=-H+O(T²/N) and bounded slope in Re s. Integrating the above errors (using |s|^-p and length O(T)) gives O_C(N^-1/20) after normalization by pi^(-N)N^(p-1), for sufficiently small absolute c.

It remains to evaluate the model integral
\[
\frac{N^{p-1}(i\pi)^{-N-1}}{2\pi i} e^{i\sigma_N/\pi}
 \int_{\rm right\ to\ left} e^{is/\pi}\widetilde F_\ell(\tilde v,u)\,ds. \tag{7}
\]
Transform to the model v variable with s(v)=v-u log(v/(1+u)), ds/dv=(v-u)/v. The v path is below -H/2; its endpoints have real parts comparable to +/-T and imaginary parts O(H), by the fixed-point bounds (the real logarithmic correction is O((1+U)log T)=o(T)). For ell=0, Ftilde ds=-2/(v-u)^2 dv=d[2/(v-u)], so integration by parts gives, apart from the two endpoint terms,
\[
-\frac{2i}{\pi}\int e^{is/\pi} v^{-1}\,dv.
\]
For ell=1, Ftilde ds=2(u²-4uv+6v²)/(v²(v-u)^4) dv=dH_1(v), where H_1(v)=2(u-2v)/(v(v-u)^3). Further H_1(v) s'(v)=d[2/(v(v-u))]/dv. Two integrations by parts therefore give
\[
-\frac{2}{\pi^2}\int e^{is/\pi} v^{-2}\,dv
\]
apart from endpoint terms. These are exact rational derivative identities, valid also for u=0 (no division by u).

All endpoint terms are O_C(e^(C_0 H)(1+U+H)^A/T) for an absolute A; one can use the displayed rational primitives and |v| comparable to T at the endpoints. Factor
e^(is/pi)=e^(iv/pi) v^(-iu/pi)(1+u)^(iu/pi).
The latter constant has bounded modulus on the thin parameter strip. On Re v near either endpoint, the other power is bounded by O_C(1) because arg v in (-pi,0), Re u>=-1/4 and |Im u|log T=O_C(1). After the integrations by parts, deform the v contour to a horizontal line Im v=-H, connecting its endpoints vertically there and extending to infinity in both directions. The integrands are holomorphic below the real axis with their principal powers. The vertical connecting segments have total contribution O_C(e^(C_0 H)(1+H)T^(-1+O_C(1/log N))). The infinite tails are bounded by O_C(e^(C_0 H)(1+U)T^(-1+O_C(1/log N))) by one integration by parts on e^(iv/pi), since the derivative of v^(-a) is -a*v^(-a-1) for a=ell+1+iu/pi of real part >=1-o(1). This also proves conditional convergence when ell=0. All the indicated errors are O(N^-1/20) in the normalized coefficient after choosing c small enough: T=N^.1, the exponential factor can be bounded by N^.01, and fixed powers of log N are o(N^.01). This argument avoids an unproved limit integral for a complex parameter.

The reversed horizontal integral is exactly
\[
\int_{\infty-iH}^{-\infty-iH} e^{iv/\pi}v^{-a}\,dv
=-2\pi i\,(-i\pi)^{1-a}/\Gamma(a),\quad a=\ell+1+iu/\pi.
\]
Indeed w=iv/pi maps the forward line to the upward Bromwich line Re w=H/pi, with v=-i*pi*w and principal arguments matching. The inverse Laplace integral of w^-a at 1 is 1/Gamma(a), by the usual gamma Laplace transform (or Hankel integral). Here Re a>0, and the ordinary improper integrals converge by the preceding integration-by-parts tail bound, so no ambiguity of regularization affects the value.

For ell=0 the integral in (7) becomes -4*(-i*pi)^(-iu/pi)*(1+u)^(iu/pi)/Gamma(1+iu/pi); for ell=1 it becomes -4/pi² times the corresponding power divided by Gamma(2+iu/pi). Combining with the prefactor (i*pi)^(-1)/(2pi i) gives the upper contribution
\[
(i\pi)^{-N}N^{p-1}\frac{2}{\pi^p}
 \frac{e^{-u/2}(N/\pi)^{iu/\pi}}{\Gamma(\ell+1+iu/\pi)}
 +O_C(\pi^{-N}N^{p-1-1/20}). \tag{8}
\]
In this simplification use sigma_N+u log(1+u)=u log N+O((1+U)^2 log N/N), and (-i*pi)^(-iu/pi)=e^(-u/2)*pi^(-iu/pi). Replacing the first phase by u log N has negligible error; the gamma amplitude in (8) is bounded on the thin parameter strip, by Stirling uniformly for growing u and by compactness for bounded u. The lower contribution is the conjugate-parameter reflection. Equations (7)–(8) and the outer bound prove (1), with e.g. epsilon=1/20 after reducing c. Only existence of c is asserted; no optimized numerical threshold.

## 4. Roots, interlacing, and matching phase

Gamma has no zeros and neither argument ell+1+/-iu/pi has a pole in a fixed thin neighborhood of the real u-axis here. Thus the amplitude and phase admit holomorphic continuations there by taking square roots of the product and logarithms of the ratio of the two analytic conjugate-reflected amplitudes. Stirling (or its differentiated form for the digamma) gives B_ell(u) comparable to (1+u)^(-ell-1/2) for real u>=0, and
\[
\Psi_{N,\ell}'(u)=(\log N-\log(1+u)+O(1))/\pi
\]
uniformly for 0<=u<=c log N. The corresponding complex derivatives in the thin strip are bounded by O(log N), with second derivative O(1); these follow by the same uniform Stirling estimates away from the negative real axis and compactness for bounded u. The amplitude is comparable on the thin strip as well. Dividing (1) by B_ell gives a holomorphic cosine approximation with uniform error O(N^-epsilon (1+U)^(ell+1/2))=o(1). Around each real model phase zero take a disk of radius N^(-epsilon/2)/log N. The cosine has one simple zero inside, its boundary modulus bounded below by a constant times N^(-epsilon/2), using the derivative estimates. Rouche gives exactly one actual zero, real by conjugation and simple by multiplicity count. The disk at u=0 in odd degree contains the exact reciprocal-forced root -1 (the estimate was extended slightly below u=0). On the real line away from the disks the cosine dominates the error, so there are no other real zeros in the interior of the window.

At the same magnitude r=1-u/N the next degree uses u'=(N+1)u/N. The change Psi_(N+1)(u')-Psi_N(u) is O((1+U)log N/N)=o(1); consecutive parity phases differ by pi/2. Hence the even and odd model zero sets stagger, with gaps bounded below by a positive constant times 1/log N in u, or 1/(N log N) in r. The proved root errors are smaller, giving strict consecutive interlacing whenever model neighborhoods stay in the shared central window. Its endpoint phase grows like c log² N/pi, giving at least floor(c' log² N) positive u roots, and reciprocity gives their partners. The same calculation with Stirling's explicit phase gives the large-u matching stated above. For example bulk phase at r=1-u/N has theta=pi/2-u(log(N/u)+1)/(pi N)+o(1/N) in this logarithmically growing range after multiplication by N (error O(u² log² N/N)); the negative leading cosine of the bulk theorem agrees with (8), including the constant parity phase. This consistency is not itself a proof of a uniform bulk estimate there.

## 5. Formal support and diagnostics

[AntiprismTransition31.lean.gz](../sims/AntiprismTransition31.lean.gz), compressed Git blob eaef14d4aa0c5a2493061b65e6557c94b68cda6e, raw 4d99430729efc914c87e1d9f12760674928f013b, has seven strict Lean 4.36.0-rc2 Std checks with only propext, Classical.choice, Quot.sound: exact rational residue numerators, scaled numerator, both integration-by-parts primitive identities and derivative/cancellation algebra. The analytic contours, uniform bounds, inverse Laplace integral and Stirling are written above, not claimed kernel-checked. [Exact-integer diagnostic](../sims/anti_central_transition31.py), blob 4436629567048a15041b17220f648b2439aa8d20, evaluates the literal coefficient polynomials at rational u/N before mpmath normalization, compares (1) for u=0,1/2,1,3,10 and N=20,50,100,200,300. Slow finite-N convergence at larger u is visible; no diagnostic is a proof premise.

Independent review and broader priority clearance pending. Combined with the compact-bulk theorem, this leaves the uniform bulk-to-central overlap and the small-r edge transition (plus all-order finite coverage and complete interlacing). No new original solution count.
