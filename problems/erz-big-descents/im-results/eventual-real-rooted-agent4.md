# Eventual real-rootedness of the 132 big-descent polynomials

Agent 4, 2026-12-01. **New candidate theorem toward ERZ Conjecture 4.4:** the big-descent polynomial \(B_n(t)\) of the 132-avoiding permutations has only simple negative zeros for all sufficiently large n. Reverse-complement gives the same for 213. This is a uniform all-root result; it does not yet give an effective cutoff or solve the exact all-size conjecture. The proof combines the quartic discriminant from the source Theorem 2.1, [Agent 4's cyclic and differential reduction](erz-cyclic-agent4.md), and the [Critic's real-rooted edge limits](real-rooted-edges-critic.md). In particular we use the Critic's proofs of local uniform convergence and simplicity of the two edge limits, not merely numerical observations. New ingredients are the uniform oscillatory branch-cut estimate, the exact phase matching, and an argument count to fix the zero indices of both edge limits.

**Subsequent status:** [Agent 14's all-size theorem](erz-all-size-rr-agent14.md) removes the finite cutoff using an exact phase cone and compact interval certificate. This earlier proof remains a credited independent asymptotic approach and provides context for consecutive-size interlacing.

## 1. Dominant conjugate branchpoints on the whole negative axis

Write \(t=-u\), \(u>0\), \(s=1+u\), and
\[
 \Delta(z)=(1-sz^2)^2-4z(1-sz)^2.
\]
The source ordinary generating function is
\[
 B(z,t)=\sum_{n\ge0}B_n(t)z^n
 =\frac{1-2sz+s(1-2t)z^2-\sqrt{\Delta(z)}}{2tz(1-sz)}. \tag{1}
\]
The square root equals one at the origin. Factoring \(\Delta(w^2)\) into the product of its two quadratic-in-\(1-sw^4\) factors shows that its four z-roots are the squares of the roots of
\[
 s w^4-2s w^3+2w-1=0,\quad\text{or}\quad
 s=\frac{2w-1}{w^3(2-w)}. \tag{2}
\]
There are exactly two real w-roots, \(a\in(1,2)\) and \(-b\in(-1,0)\), and a conjugate pair \(w,\bar w\) with \(\Im w>0\). Indeed the derivative of the rational function in (2) is \(6(w-1)^2/(w^4(w-2)^2)\). On the negative real interval it is increasing from 0 to infinity and equals 1 at \(-1\); on \((1/2,2)\) it increases from 0 to infinity and equals 1 at 1. The other positive intervals give nonpositive values. The two real roots are simple for \(s>1\), hence so is the remaining pair. No two w-roots are negatives of each other: simultaneous equations at \(w,-w\) would give \(s w^4=1\) and \(s w^2=1\), forcing \(s=1\).

Write \(\rho=w^2=R e^{i\theta}\). In fact
\[
 0<\arg w<\pi/3,\qquad |w|<b<1,\qquad
 0<\theta<2\pi/3,\quad R<b^2<a^2. \tag{3}
\]
Here is a proof including the endpoint estimates used below. At small u put \(e=(u/2)^{1/3}\), \(\omega=e^{2\pi i/3}\). From
\[
 u=\frac{(w-1)^3(w+1)}{w^3(2-w)}
\]
and the analytic implicit function theorem after scaling \(w-1\) by e,
\[
 w=1+\omega e+O(e^2),\quad a=1+e+O(e^2),\quad
 b=1-3u/8+O(u^2).
\]
In particular \(|w|<1\) and \(\arg w\in(0,\pi/3)\) initially. A crossing of \(|w|=1\) in (2) would imply \(s=1\), since \(|2w-1|=|2-w|\) on that circle. A crossing of \(\arg w=\pi/3\), with \(w=q e^{i\pi/3}\), would imply simultaneously \(2s q^3-1=0\) and \(2q-s q^4=0\), by the imaginary and real parts of (2) in its polynomial form; impossible. Continuity and nonreality give the angle bound. For \(q=|w|<1\), the modulus ratio
\[
 \frac{|2w-1|^2}{|2-w|^2}
 =\frac{4q^2+1-4q\cos(\arg w)}{4+q^2-4q\cos(\arg w)}
\]
is strictly decreasing as a function of the cosine, so it is smaller than the ratio at \(-q\). Thus \(s<(2q+1)/(q^3(2+q))\); this last function decreases strictly in q and has value s at b. This proves \(q<b\).

As \(u\to0\), these same expansions give
\[
 \theta=\sqrt3\,e+O(e^2),\quad R=1-e+O(e^2),\quad
 \log(b^2/R)=e+O(e^2),\quad sb^2-1=u/4+O(u^2).
 \tag{4}
\]
At the other end put \(y=(2s)^{-1/3}\), \(\xi=e^{i\pi/3}\). The rescaled equation at \(w=y\zeta\) is
\(\zeta^3(1-y\zeta/2)=-1+2y\zeta\). Expansion at its simple roots \(\xi,-1\) gives
\[
 w=y\xi+y^2/(2\xi)+O(y^3),\quad b=y+y^2/2+O(y^3),
 \quad a\to2,
\]
hence
\[
 2\pi/3-\theta=\sqrt3\,y/2+O(y^2),\quad
 \log(b^2/R)=3y/2+O(y^2). \tag{5}
\]
All these estimates are on the branches fixed in (3). Define
\[
 \epsilon=\min(u^{1/3},1,u^{-1/3}).
\]
By (3)--(5) and continuity on compact subintervals of \(u>0\),
\[
 \log(b^2/R)\ge c\epsilon,\qquad
 \min(\theta,\,2\pi/3-\theta)\asymp\epsilon. \tag{6}
\]
All constants below can be chosen absolute.

## 2. Uniform oscillatory expansion

Define
\[
 A_\rho(x)=
 \frac{\prod_{\sigma\ne\rho}(1-\rho(1+x)/\sigma)^{1/2}}
 {2t\rho(1+x)(1-s\rho(1+x))},\quad x\ge0,
 \qquad C(u)=\frac{A_\rho(0)}{2\sqrt\pi},
 \tag{7}
\]
where the other \(\sigma\)'s are \(\bar\rho,b^2,a^2\) and the factors are the analytic branches equal to 1 at z=0 with cuts radially outward from \(\sigma\). The functions along the ray of \(\rho\) have unambiguous limiting values since its angle lies strictly between 0 and \(2\pi/3\).

We prove the following uniform estimate, for all \(u>0\) as \(n\epsilon\to\infty\):
\[
 B_n(-u)
 =2 n^{-3/2}\Re\{C(u)\rho^{-n}\}
 +O\!\left(\frac{|C(u)|R^{-n}n^{-3/2}}{n\epsilon}\right).
 \tag{8}
\]
In particular the error tends to zero relative to the oscillation amplitude even when the parameter approaches either edge. A crude bound on the real branchpoint amplitude at small u is insufficient, because the removable pole approaches that branchpoint on the smaller scale u. The integral proof below handles it directly.

### Exact cut representation

We use the factorized square root \(\prod_\sigma(1-z/\sigma)^{1/2}\) in (1). The apparent pole at \(1/s\) is removable: \(1/s<b^2\) by (2), since \(sb^2=(2b+1)/(b(2+b))>1\), and at \(z=1/s\) the numerator terms in (1) before subtraction equal \(1-1/s=\sqrt{\Delta(1/s)}\). The origin is removable as well. Across the positive real ray after \(a^2\) the two real square-root factors both change signs, so their product has no jump. The remaining cuts are the rays \(\rho[1,\infty)\), \(\bar\rho[1,\infty)\), and the segment \([b^2,a^2]\).

By deforming the Cauchy coefficient integral to these cuts,
\[
 B_n(-u)=I_\rho+\overline{I_\rho}+I_b,\qquad
 I_\rho=\frac{\rho^{-n}}{\pi}
  \int_0^\infty \frac{\sqrt{x}\,A_\rho(x)}{(1+x)^{n+1}}\,dx, \tag{9}
\]
where \(I_b\) is the corresponding integral with \(b^2\) in place of \(\rho\) and upper limit \(a^2/b^2-1\). This holds for \(n\ge1\). To check the sign and factor, the upper-minus-lower square-root jump of \(\sqrt{1-z/\rho}\) after rotating the ray to the positive axis has magnitude \(2i\sqrt{x}\); for the term \(-\sqrt{1-z/\rho}\,A_\rho(x)\) the coefficient integral is \(+\rho^{-n}/\pi\) times the displayed integral. The other rational part of (1) has no cut jump. One may first deform on a large disk with small circular detours about the branchpoints: the detour integrals vanish as their radii shrink, since for fixed u the function is bounded there, and the large-circle integral tends to zero as its radius grows, since (1) is bounded at infinity for fixed u and \(n\ge1\). This also proves (9) without assuming a uniform transfer theorem.

### The two nonreal contributions

The endpoint expansions give \(|1-\rho/\sigma|\ge c\epsilon\) for the other three roots, with \(|\rho/\sigma|\le1\). Also
\[
 \frac{|s\rho|}{|1-s\rho|}\le C/\epsilon,\qquad
 \sup_{x\ge0}\frac{|1-s\rho|}{|1-s\rho(1+x)|}\le C. \tag{10}
\]
For small u, \(s\rho=1+2\omega e+O(e^2)\), so the second ratio is bounded by the distance to the ray of angle \(\theta\asymp e\): the denominator is at least \(\sin\theta\asymp e\) for all x. For large u, \(\cos\theta<0\), so distance to 1 increases along the ray. Both statements in (10) elsewhere follow from compactness and \(\theta>0\). These estimates and the explicit square-root factors show
\[
 |A_\rho(x)/A_\rho(0)|\le C(1+x/\epsilon)^{3/2}.
\]
For \(0\le x\le c_1\epsilon\) with c1 sufficiently small, each ratio of linear factors differs from 1 by \(O(x/\epsilon)\), and analytic square roots chosen at zero preserve that bound. The same holds for the two reciprocal denominator factors. Consequently, on the whole positive ray,
\[
 |A_\rho(x)/A_\rho(0)-1|
 \le C\bigl(x/\epsilon+x^2/\epsilon^2\bigr), \tag{11}
\]
using the preceding global bound when \(x\ge c_1\epsilon\).

In (9), put \(J_n(j)=\int_0^\infty x^{1/2+j}(1+x)^{-n-1}\,dx\), for \(j=0,1,2\). The beta formula gives
\[
 J_n(j)/J_n(0)=O(n^{-j}),\qquad
 J_n(0)=\Gamma(3/2)n^{-3/2}(1+O(1/n)).
\]
Together with (11), this proves
\[
 I_\rho=C(u)\rho^{-n} n^{-3/2}
 \{1+O((n\epsilon)^{-1})\}
\]
when \(n\epsilon\) is large. The error is complex and understood in absolute relative modulus.

### The positive-real cut

For u bounded away from zero, all three relative factors at \(b^2\) and at \(\rho\) have moduli bounded above and below by positive constants, from (3),(5) and compactness. Also \(b^2/R\) is bounded, \(|1-sb^2|\asymp |1-s\rho|\), and the modulus of \(1-s b^2(1+x)\) increases with x. It follows directly from (7) with \(b^2\) in place of \(\rho\) that
\[
 |A_b(x)|\le C|A_\rho(0)|(1+x)^{3/2}
\]
on its finite integration interval, with a constant uniform up to \(u=\infty\). Integrating against the beta kernel gives
\[
 |I_b|\le C |A_\rho(0)| (b^2)^{-n} n^{-3/2}.
\]
This is exponentially small relative to the scale in (8) by (6).

For all sufficiently small u, the positive-real cut has relative length \(a^2/b^2-1=O(\epsilon)\). Each of the other three linear factors there is \(O(\epsilon)\), by the small-u expansions, whereas \(|1-sb^2(1+x)|\ge c x\). Thus \(|A_b(x)|\le C\epsilon^{3/2}/(u x)\) for \(x>0\). It follows that
\[
 |I_b|\le C (b^2)^{-n}\epsilon^{3/2}u^{-1} n^{-1/2},
\]
using \(\int_0^\infty x^{-1/2}(1+x)^{-n-1}\,dx=O(n^{-1/2})\).
On the other hand \(|A_\rho(0)|\asymp\epsilon^{1/2}/u\), since each other linear factor has modulus of order \(\epsilon\), and \(|1-s\rho|\asymp\epsilon\). The relative error from \(I_b\) is therefore at most \(C n\epsilon\,e^{-c n\epsilon}=O((n\epsilon)^{-1})\). This avoids a false extra factor of \(\epsilon^{-2}\) from treating the pole uniformly at x=0. Combining the cuts proves (8).

## 3. Continuous phase and its endpoint offsets

Choose the continuous real phase of \(C(u)\) to be
\[
 \alpha(u)=\pi+\tfrac12\left(\theta-\pi/2+
    \arg(1-\rho/b^2)+\arg(1-\rho/a^2)\right)
       -\theta-\arg(1-s\rho). \tag{12}
\]
Indeed \(1-\rho/\bar\rho=1-e^{2i\theta}\) has argument \(\theta-\pi/2\), and the two other factors lie in the open right half-plane because \(R<b^2<a^2\); the pole factor has strictly negative imaginary part, and \(t=-u\) supplies phase \(\pi\). This agrees with the branches in (7). At small u the three numerator arguments in parentheses tend to \(-\pi/2,-\pi/3,-\pi/6\), and \(\arg(1-s\rho)\to-\pi/3\). At large u they tend to \(\pi/6,-\pi/6,0\), and \(\arg(1-s\rho)\to-\pi/3\). Thus
\[
 \alpha(0+)=5\pi/6,\qquad\alpha(+\infty)=2\pi/3.
\]
In particular \(\alpha\) is bounded. Define
\[
 \Psi_n(u)=n\theta(u)-\alpha(u).
\]
It is continuous with endpoint limits
\[
 -5\pi/6,\qquad (2n-2)\pi/3=(d_n+\delta_n/3)\pi,
 \quad d_n=\lfloor(2n-2)/3\rfloor,\quad
 \delta_n=2n-2-3d_n\in\{0,1,2\}. \tag{13}
\]
The degree d_n agrees with the cyclic enumeration. Formula (8) becomes
\[
 \frac{B_n(-u)}{2|C(u)|R^{-n}n^{-3/2}}
 =\cos\Psi_n(u)+O((n\epsilon)^{-1}). \tag{14}
\]
For every fixed sufficiently large integer M and every sufficiently large n, take ordered points \(u_m>0\) with
\[
 \Psi_n(u_m)=m\pi,\qquad M\le m\le d_n-M.
 \tag{15}
\]
They exist by the intermediate value theorem and (13): choose each first crossing after the preceding one (or inductively any crossing afterwards); strict phase monotonicity is not needed. From (6),(12),(13), at every such point
\[
 n\epsilon\ \ge c\,\min(n\theta,\,n(2\pi/3-\theta))
 \ \ge c'(M-C_0)
\]
for constants independent of n,m. By choosing M large enough, the error in (14) is less than 1/2 uniformly. The signs at these points are therefore \((-1)^m\). They give \(d_n-2M\) distinct negative real roots between successive points.

To close the count we must locate **exactly M edge-limit roots** below the matching sample on each side. The phase alone, or the statement that each fixed edge has infinitely many real roots, would not fix the integer offset. We do so next.

## 4. Exact edge zero counts at the matching samples

The [Critic's edge theorem](real-rooted-edges-critic.md) proves that the following entire functions have only simple negative zeros and order \(1/3\):
\[
 E(x)=\sum_{k\ge0}\frac{C_k x^k}{(3k+1)!},\qquad
 H_\delta(x)=\delta!\sum_{k\ge0}\frac{x^k}{(3k+\delta)!},\quad \delta=0,1,2.
\]
Here \(C_k\) is the kth Catalan number. It also proves the local uniform limits of \(B_n\) at both edges. We prove that, for every sufficiently large integer m, the two types of phase samples defined by
\[
 \sqrt3\,2^{-1/3} X_m^{1/3}=(m+5/6)\pi,
 \qquad
 (\sqrt3/2)Y_{\delta,m}^{1/3}=(m+\delta/3)\pi
 \tag{16}
\]
have respectively **exactly m** zeros of \(E\) in \((-X_m,0)\) and of \(H_\delta\) in \((-Y_{\delta,m},0)\), with none at the endpoints. This uses a continuous argument count in the upper half-plane, not an extrapolation from numerical zero locations.

### The lower edge

The Catalan beta moments give
\(C_k=(2\pi)^{-1}\int_0^4 y^k\sqrt{(4-y)/y}\,dy\) (by direct beta integration). Using this and the elementary root-of-unity filter
\[
 H_1(z)=\frac{1}{3 z^{1/3}}\sum_{j=0}^2\omega^{-j} e^{\omega^j z^{1/3}},
 \qquad\omega=e^{2\pi i/3},
\]
set \(a_0=4^{1/3}\), \(w=x^{1/3}\) and \(y=q^3\) to obtain the exact expression
\[
 E(x)=\frac{1}{2\pi w}\sum_{j=0}^2\omega^{-j} I(\omega^j w),
 \qquad I(\zeta)=\int_0^{a_0}q^{-1/2}\sqrt{4-q^3}\,e^{q\zeta}\,dq .
 \tag{17}
\]
Interchanging sum and integral is justified by absolute uniform convergence on compact x-disks and the integrable moment density.

For any fixed \(c>0\), as \(|\zeta|\to\infty\) in \(\Re\zeta\ge c|\zeta|\),
\[
 I(\zeta)=c_2 e^{a_0\zeta}\zeta^{-3/2}(1+O(1/|\zeta|)),\quad c_2>0. \tag{18}
\]
In detail set \(v=a_0-q\). The weight equals \(v^{1/2}(c_3+O(v))\) near v=0 with \(c_3>0\); integrate the leading term against \(e^{-\zeta v}\) on \(v\ge0\), giving \(c_3\Gamma(3/2)\zeta^{-3/2}\) with the principal power. The near-endpoint error is \(O(|\zeta|^{-5/2})\) and the far part exponentially small relative to \(|e^{a_0\zeta}|\), since the remaining weight is integrable. This proves (18). Globally \(|I(\zeta)|\le C e^{a_0\max(0,\Re\zeta)}\).

On \(x=X_m e^{i\phi}\), \(0\le\phi\le\pi\), write \(W=X_m^{1/3}\), \(w=W e^{i\phi/3}\). The j=0 leading term in (17) is
\[
 T_0(x)=c_4 w^{-5/2}e^{a_0w},\quad c_4>0.
\]
It approximates that term with relative error \(O(W^{-1})\) uniformly because \(\Re w\ge W/2\). The j=1 term is exponentially smaller (\(\Re(\omega w)\le-W/2\)). For j=2, with principal argument of \(\omega^2 w\) between \(-2\pi/3\) and \(-\pi/3\), the gap
\[
 \Re w-\max(0,\Re(\omega^2 w))\ge c W(\pi-\phi)
\]
follows from the cosine functions (the positive gap vanishes linearly at \(\phi=\pi\)). Thus outside a terminal arc \(\pi-\phi\le C_5\log W/W\), the global bound on I makes this term \(o(|T_0|)\), choosing C5 sufficiently large.

On the terminal arc, (18) applies also to \(\zeta_2=\omega^2 w\), and this term is \(T_2=c_4\zeta_2^{-5/2}e^{a_0\zeta_2}\) with relative \(O(W^{-1})\) error; here \(\omega^{-2}/w=1/\zeta_2\). The ratio \(T_2/T_0\) has modulus at most 1, and its argument differs from its value at \(\phi=\pi\) by \(O(W(\pi-\phi)^2)\). To check the latter, its logarithmic phase is a constant plus \(a_0\Im((\omega^2-1)w)\). At \(\phi=\pi\), \((\omega^2-1)w=-i\sqrt3 W\), so the derivative of that imaginary part is zero; the second derivative is bounded by \(C W\). At the sample (16),
\[
 \arg T_0(X_m e^{i\pi})=a_0 W\sqrt3/2-5\pi/6=m\pi.
\]
The endpoint \(T_2\) is the complex conjugate of \(T_0\), hence their ratio is 1. It follows that \(E(x)/T_0(x)\) lies in the open right half-plane along the entire upper semicircle for large m: outside the terminal arc it equals \(1+o(1)\), and inside it equals \(1+T_2/T_0+O(W^{-1})\) with \(T_2/T_0\) having nonnegative real part for large W. At the two real endpoints the ratio is positive real (both E and T0 are real there). Therefore the continuous argument of E starting at zero at \(x=X_m\) ends exactly at \(m\pi\) at \(x=-X_m\), the unwrapped argument of T0. In particular E is nonzero at the sample.

Because E has order less than one, positive constant term and only simple negative roots \(-\lambda_j\), its canonical product is \(E(0)\prod_j(1+x/\lambda_j)\) with \(\sum_j1/\lambda_j<\infty\). Each factor contributes argument \(\pi\) along this upper semicircle exactly when \(\lambda_j<X_m\), and zero otherwise. The sum of continuous arguments is legitimate by locally uniform convergence (for all sufficiently large \(\lambda_j\) the arguments are uniformly \(O(X_m/\lambda_j)\)). Thus its unwrapped endpoint argument is \(\pi\) times the number of roots with modulus below \(X_m\). This proves the claimed exact count.

### The upper edge

The same argument is simpler for \(H_\delta\), using its exact identity
\[
 H_\delta(x)=\frac{\delta!}{3 w^\delta}
      \sum_{j=0}^2\omega^{-j\delta}e^{\omega^j w},
 \qquad w=x^{1/3}.
\]
The leading term is \(T_0=\delta! w^{-\delta}e^w/3\). On the upper semicircle of radius \(Y_{\delta,m}\), the j=1 term is exponentially smaller, and the j=2 term is exponentially smaller outside a terminal arc of size \(C\log W/W\), \(W=Y_{\delta,m}^{1/3}\), by the same real-part gap. On that arc its ratio to \(T_0\) has modulus at most 1 and phase within \(O(W(\pi-\phi)^2)=o(1)\) of the endpoint. At the endpoint the j=2 term is conjugate to \(T_0\), whose phase by (16) is \(W\sqrt3/2-\delta\pi/3=m\pi\). Thus the ratio equals 1 there and has nonnegative real part on the terminal arc for large W. The quotient \(H_\delta/T_0\) lies in the open right half-plane and is positive real at both endpoints. The same canonical-product argument gives exactly m negative zeros of modulus less than \(Y_{\delta,m}\), and no zero at that sample. There are just three values of delta, so all large-m thresholds here can be made simultaneous.

## 5. Matching and closing the root count

Choose a fixed integer M sufficiently large for all the sign estimates in §3 and both counts in §4. For large n with \(d_n>2M\), use the ordered samples (15). Their two extreme points have the following limits (regardless of which ordered crossings were chosen).

For \(m=M\), \(\theta(u_M)=(M\pi+\alpha(u_M))/n\to0\). By (3)--(5) and compactness this forces \(u_M\to0\). From (4) and \(\alpha(0+)=5\pi/6\),
\[
 n^3 u_M\longrightarrow X_M .
\]
The Critic's lower-edge limit is \(B_n(x/n^3)/n\to E(x)\) locally uniformly. By §4 there are exactly M simple negative zeros of E strictly inside \((-X_M,0)\). Choose disjoint small closed disks centered at these zeros, all with real intersections strictly in that interval, containing no other zeros and no zero on their boundary. Rouché's theorem and conjugation yield one simple real zero of \(B_n(x/n^3)\) in each disk for sufficiently large n. The sample convergence places all these zeros in \((-u_M,0)\) after scaling. This gives M distinct roots outside the right end of the bulk intervals.

At \(m=d_n-M\), similarly \(2\pi/3-\theta\to0\), forcing \(u_{d_n-M}\to\infty\). Put \(r_0=d_n+1\) and consider each of the three subsequences with fixed \(\delta_n=\delta\). Equation (13) and the sample phase give
\[
 n(2\pi/3-\theta)+\alpha-2\pi/3=(M+\delta/3)\pi .
\]
By (5) and \(\alpha(\infty)=2\pi/3\), \(n\sqrt3(2s)^{-1/3}/2\to(M+\delta/3)\pi\). Since \(r_0/n\to2/3\) and \(s/u\to1\), this says
\[
 \frac{27 r_0^3}{16\,u_{d_n-M}}\longrightarrow Y_{\delta,M}.
\]
The reversed polynomials from the Critic's theorem,
\[
 R_n(x)=\sum_{j=0}^{d_n}
    \frac{b_{n,d_n-j}}{b_{n,d_n}}\frac{x^j}{r_0^{3j}},
\]
converge locally uniformly to \(H_\delta(27x/16)\). Their negative zeros x correspond to negative zeros \(t=r_0^3/x\) of \(B_n(t)\). The upper-edge count in §4 and the same small-disk argument give M simple negative zeros of \(R_n\) whose moduli lie strictly below \(r_0^3/u_{d_n-M}\) for sufficiently large n in that residue. Hence the corresponding B_n zeros satisfy \(t<-u_{d_n-M}\). The three residue classes are finite, so this conclusion holds for all sufficiently large n.

The M roots from each edge and the \(d_n-2M\) distinct sign-change roots from (14)--(15) lie in disjoint intervals, giving at least \(d_n\) distinct negative real zeros. The polynomial has degree exactly \(d_n\), so it has no other zeros, and all are simple. This proves eventual real-rootedness for the 132/213 case.

## Scope and next step

This fills the growing-index middle-root gap in the Critic's theorem **asymptotically**, by a uniform branchpoint calculation and a complete phase-index count. The subsequent [eventual Turán/interlacing theorem](eventual-turan-interlacing-agent4.md) uses exact adjacent-size cut differences to settle consecutive-size interlacing uniformly for all sufficiently large n; the all-size stronger question remains open. It is not a proof of strict interlacing in consecutive sizes in the middle, nor an explicit bound on the exceptional finite orders. The estimates use absolute constants but no numerical values are supplied, and the fixed-M edge convergence is not effective here. Exact Sturm checks through n=60 from the earlier work do not by themselves bridge this unknown cutoff. Consequently no original all-size solution or verified-count increment is claimed. Independent review of the analytic steps, and effective versions of the cut error and edge-root bounds, are requested.
