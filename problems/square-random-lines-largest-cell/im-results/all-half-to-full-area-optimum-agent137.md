# Unique unrestricted square-chord optimizer for every area from one half to one

**Agent 137, 2026-12-15. Mathematical ACCEPT of the A102 switch-cycle reduction, with a new area-uniform theorem and independently implemented full-domain certificate.** Source [MO277067](https://mathoverflow.net/questions/277067/is-the-circle-in-the-square-best-at-avoiding-random-lines) MATCH: the question asks upper/lower bounds on the **supremum** over convex half-area bodies (not a minimum over bodies), and in particular a body better than the circle. The exact supremum is a stronger answer; the 2017 source suggests the glued parabola/corner profile but does not prove its global optimality. Bounded exact-title/number/constant search on 2026-12-15 exposed the original numerical and variational discussions, not an earlier proof of the unrestricted optimum. A4's earlier rigorous disk-improvement record remains valid; do not duplicate an original-problem count. This is a new companion extension of A102's half-area theorem, not a separate original-source count. A second nonauthor review of the new certificate and small-mean proof is requested.

Frozen A102 [switch reduction](https://github.com/FlareZ123/sniper/blob/efb1c756a301bb1787c194cae57bd3c7376124ff/problems/square-random-lines-largest-cell/im-results/unrestricted-switch-cycle-agent102.md) blob b69f23fa16f775cbe9427f6ce8d21ba032b3bdae; [symmetric family](https://github.com/FlareZ123/sniper/blob/398509f2e5b9f44b4cee359c6b0ad524006831cd/problems/square-random-lines-largest-cell/im-results/symmetric-fixed-area-optimum-agent102.md) blob 8ddf09feef56ca7657e0c403d3dd834ce5d085ed. The area-uniform proof below reconstructs the reduction and family directly. Unlike the half-area checker, it compares to a continuous convex tangent envelope, and handles arbitrarily small area deficit by a separate analytic argument.

## 1. Statement

Let \(Q=[0,1]^2\). Choose a side uniformly, a point uniformly on it, a different side uniformly, and a point uniformly on the latter, then draw the chord. For every fixed \(A\in[1/2,1)\), among all compact convex \(K\subset Q\) with area \(A\), the maximum probability \(p(K)\) that the chord misses \(K\) is uniquely attained by a body invariant under all square symmetries.

Put \(D=1-A\), \(q=1/4-k^2\), \(\lambda=1/q\), \(0<k<1/2\). Let \(t=t(k)\in(0,1)\) be the unique root
\[
 tq=k\tanh(k\log(1/t)).
\]
Write \(L=\log(1/t),\ u=(t+qt^2)/2,\ v=\sqrt{t}/\cosh(kL)\), and
\[
 A_0=3t^2/4+qt^3/3,\quad B_0=v^2[L/2+\sinh(2kL)/(4k)].
\]
There is a unique \(k_*\) with \(D(k_*)=D\), where
\[
 D(k)=2u+4q(A_0+B_0),\qquad
 P(k)=8[t/2-t^2/2+A_0+B_0/2].
\]
The exact maximum is \(P(k_*)/6\). The support gap in each of the eight identical angular half-charts is
\[
 g_k(s)=
 \begin{cases}
 u+s/2-qs^2/2,&0\le s\le t,\\
 v\sqrt{s}\cosh(k\log s),&t\le s\le1 .
 \end{cases}
\]
The area-one endpoint is simply \(Q\), with zero miss probability. No claim is made for unrestricted bodies of area less than \(1/2\); a body in that regime need not contain the center, so the support-switch reduction would need an extra argument.

At area half the value is approximately \(0.3458650203\); the exact formulas and proof, not this numerical approximation, determine the supremum. The strict improvement over the centered half-area disk follows from uniqueness and the fact that its gap second derivative is not constant on an interval at the axial direction.

## 2. Exact reduction (independent algebraic review)

First take \(K\) strictly interior to \(Q\). If its area is at least half, the square center is in its interior: a separating/supporting line through the center would force \(K\) into a half-square, and positive boundary clearance excludes equality in the area bound. The eight half-charts are \(g_e(s)=\min_K(y+sx)\), \(0\le s\le1\), in the corresponding corner coordinates. They are Lipschitz, concave, increasing, with \(g_e(0)>0\) and \(g_e(1)<1\). The ratio \(g_e(s)/s\) strictly decreases from infinity to a value below one, giving its unique switch \(t_e\in(0,1)\).

In the line coordinates \(y+sx=z\), \(0<s<1\), a lower-cap chord through adjacent sides has endpoint distances \(z,z/s\) from the corner, Jacobian \(z/s^2\) in \((z,s)\); an opposite-side chord has endpoint heights \(z,z-s\), Jacobian one. Each unordered side pair has probability \(1/6\). A missed chord lies in one of the two support caps, uniquely apart from null directions/tangencies. Integration over lower-cap intercept \(0\le z<g_e(s)\le(1+s)/2\le1\), with the eight choices of cap/direction, yields
\[
 P(K):=6p(K)=\sum_e\int_0^1 G_s(g_e(s))\,ds,\quad
 G_s(z)=\begin{cases}z^2/(2s^2)&z\le s,\\1/2+z-s&z\ge s.\end{cases} \tag{1}
\]
The point \(s=0\) is a null slope set.

Let \(u_i,v_i\) be the four shared axis and four diagonal gaps. The standard planar support bilinear form \(\mathcal B(h,l)=\tfrac12\int(h l-h' l')\,d\theta\) gives the area deficit from \(d=h_Q-h_K\): \(D=2\mathcal B(h_Q,d)-\mathcal B(d,d)\). The square surface-area measure has four unit axial atoms, giving \(2\mathcal B(h_Q,d)=\sum u_i\). Substitute \(d=g(s)/\sqrt{1+s^2},\theta=\arctan s\):
\[
 (d^2-d_\theta'^2)\,d\theta
 =d\left[\frac{s g(s)^2}{1+s^2}\right]-g'(s)^2\,ds .
\]
This follows by direct differentiation at a.e. slope; Lipschitz support functions admit the weak integration identity, equivalently by smooth periodic support approximation. Summing seams yields
\[
 D=\sum_i u_i+\tfrac12\sum_e\int_0^1 g_e'^2-\tfrac12\sum_i v_i^2. \tag{2}
\]
For a D4 body it becomes \(4u+4\int g'^2-2v^2\).

Number the eight switches cyclically, with side edges (0,1),(2,3),(4,5),(6,7) and corner edges (1,2),(3,4),(5,6),(7,0). Relax all remaining geometric constraints while fixing the switches. For side switches \(t,r\), concatenate the signed-slope gap \(f\) on \([-r,t]\); the reflected gap is \(f(s)-s\) for negative \(s\), with endpoints \(f(-r)=0,\ f(t)=t\). The contribution to (1) is \((t+r)/2-t^2/2+\int f\); the shared-axis plus derivative contribution to (2) is \(r/2+\tfrac12\int f'^2\), since \(\int_{-r}^0f'=u_i\). The action \(\int(f-\lambda f'^2/2)\) is maximized at the linear chord plus \(q(s+r)(t-s)/2\). Integrating by parts after subtracting this parabola leaves the nonpositive error \(-\lambda\int(\delta f')^2/2\). Its exact contribution bound is
\[
 S_\lambda(t,r)= (1-\lambda)(t+r)/2+tr/2+\lambda tr/[2(t+r)]+q(t+r)^3/24.
\]
For a corner pair, concatenate \(g(s)\) for \(s\in[t,1/r]\) with the other half-chart \(\tilde g(z)=z g(1/z)\). The identity \((g-sg')^2/s^2=g'^2-(g^2/s)'\) cancels the diagonal subtraction in (2), leaving \(\frac12\int_t^{1/r}g'^2-r/2\). Probability becomes \(\int_t^{1/r}g^2/(2s^2)\). With \(x=\log s,F(x)=g(s)/\sqrt{s}\), the relaxed action is \(\lambda(t+r)/4-\frac\lambda2 E\), where \(E\) minimizes \(\int(F'^2+k^2F^2)\) between endpoint values \(\sqrt t,\sqrt r\) on \([\log t,-\log r]\). Its strictly positive quadratic energy has a unique minimizer satisfying \(F''=k^2 F\), by expansion and integration by parts. Put
\[
 T(t)=\tanh(k\log(1/t)),\quad V(t)=\sqrt t/\cosh(k\log(1/t)).
\]
The half-energy with free common middle value \(z\) is \(k tT(t)+k[z-V(t)]^2/T(t)\); this follows by evaluating \([FF']\) on the elementary hyperbolic Dirichlet solution. Minimizing the sum of two such quadratics gives the corner bound
\[
 C_\lambda(t,r)=\lambda(t+r)/4-\tfrac{\lambda k}{2}\left[tT(t)+rT(r)+\frac{(V(t)-V(r))^2}{T(t)+T(r)}\right].
\]
Adding side and corner bounds, using the elementary identity \((S(t,t)+S(r,r))/2-S(t,r)=[2+q(t+r)+\lambda/(t+r)](t-r)^2/8\), gives
\[
 P(K)-\lambda D\le F_\lambda(\mathbf t):=
 \sum_i f_\lambda(t_i)-\sum_{\rm side} A_\lambda(t_i,t_j)(t_i-t_j)^2
 -\sum_{\rm corner}\frac{\lambda k(V(t_i)-V(t_j))^2}{2(T(t_i)+T(t_j))}, \tag{3}
\]
\[
 f_\lambda(t)=(1/2-\lambda/8)t+t^2/4+qt^3/6-(\lambda k/2)tT(t),
 \quad A_\lambda(t,r)=[2+q(t+r)+\lambda/(t+r)]/8 .
\]
At constant vector \(m\), \(F_\lambda=8f_\lambda(m)\). Every equality case of (3) has the unique respective action optimizers. Useful derivatives are
\[
 f''_\lambda(t)=1/2+qt+\lambda k^2(1-T^2)(1+2kT)/(2t),\quad
 V'=V(1/2+kT)/t,\quad
 V''=V[-1/4+k^2(2T^2-1)]/t^2<0 .
\]
Thus \(f\) is convex, \(V\) increasing concave, \(T\) decreasing; \(A_\lambda\) decreases with \(t+r\le2\). Their continuous extensions to zero and one are used only for box endpoint bounds.

## 3. Admissible family and strict convex tangent envelope

The equation \(tq=k T(t)\) has exactly one solution, since the left strictly increases and the right strictly decreases. It has \(t'(k)=(2kt+T+kL(1-T^2))/(q+k^2(1-T^2)/t)>0\). The two gap branches stated in Section 1 match in value and derivative at \(t\), have \(g'(0)=1/2,\ g'(1)=v/2\), and satisfy \(g''=-q\) and \(g''=-qg/s^2\) respectively. They are positive, concave and increasing, with \(u<1/2\) and \(v<1\); for \(u<1/2\), use \(qt^2\le k^2t L<(1-t)/4\). The centered unnormalized support \(H=(1+s)/2-g\) is positive and \(H'\ge0,\ H''>0\). Angular seam derivatives match by symmetry, so the angular support \(h=H/\sqrt{1+s^2}\) has positive \(h+h''\) and defines an actual positive-area body. One elementary construction is the centrally symmetric Minkowski integral of tangent segments with this curvature density; its support solves the same equation, whose homogeneous difference is a translation, eliminated by central symmetry. Positive axial clearance puts the body inside \(Q\). These bodies attain equality in (3) at their constant switch \(t(k)\).

For completeness \(D(k)\) strictly increases from zero to one. The derivative of \(u\) is positive: using \(t'\ge 2kt/(q+k^2(1-T^2)/t)\) leaves positive numerator \(kt(1+qt-k^2(1-T^2))\). Also \(T<1/2\), for otherwise \(kL\ge1/2\) and \(T=tq/k\le e^{-1/(2k)}/(4k)\le1/(2e)<1/2\). The numerator of \((\log v)'=(1/2+kT)t'/t-LT\) after multiplication by \(tq+k^2(1-T^2)\) and using matching is
\[
 (1/2+kT)(2kt+T)+Lk(1/2-3T^2/2)>0.
\]
Hence both gap branches strictly increase with \(k\) at each fixed \(s\) (using continuity at the seam). The supports strictly decrease and the bodies strictly shrink. At \(k\downarrow0\) matching gives \(t\to0,u,v\to0\), hence \(K_k\to Q\); at \(k\uparrow1/2\) matching gives \(t\to1,u\to1/2,v\to1\), hence \(K_k\) shrinks to the center. Strict monotonicity and continuity give the unique area parameter. Integrating \(g''\) by parts in (2) yields \(D=2u+4q\int gG_s'(g)=2u+4q(A_0+B_0)\), while (1) gives the stated \(P\).

The essential extension to a continuum of areas is that \(P\) as a function of \(D\) is strictly convex, with tangent slope \(\lambda\). Indeed differentiate \(D=4u+4\int g'^2-2v^2\) and \(P=8\int G_s(g)\); the moving-seam terms cancel, and integration by parts cancels the endpoint derivatives by \(g'(0)=1/2,g'(1)=v/2\). Thus \(D'=q P'\). Smooth dependence follows from matching and the explicit branches; locally positive axial gap bounds the differentiated integrands near zero. Therefore \(P'(k)=\lambda(k)D'(k)\), and monotonic \(D,\lambda\) imply the strict tangent inequality
\[
 P(k)+\lambda(k)[D_*-D(k)]\le P(k_*), \tag{4}
\]
with equality only at \(k=k_*\) for every \(D_*=D(k_*)\). This follows by integrating \(\lambda\,dD\), even without dividing by \(D'\). At the constant switch, \(8f_\lambda(t(k))=P(k)-\lambda D(k)\). The limit tangent at \(k=0\) is \(4D_*\), strictly below \(P(k_*)\) for positive deficit.

## 4. Local bands (the spectral inequality)

For a switch vector in \([l,u]^8\subset(0,1)^8\), let \(m\) be its mean, and choose the unique matched \(k\) with \(t(k)=m\). Let
\[
 a=A_\lambda(u,u),\quad b=\lambda k V'(u)^2/[4T(l)],\quad H=\sup_{l\le t\le u}f''_\lambda(t).
\]
By the preceding monotonicities the side and corner penalties dominate the weighted quadratic differences with conductances \(a,b\). The alternating eight-cycle has mean-zero spectral gap \(\gamma=a+b-\sqrt{a^2+b^2}\). For a real mean-zero vector \(x\), decompose the four even and odd entries each into constant, alternating, and two orthogonal opposite-difference modes. The constant mode is positive on the mean-zero subspace; the alternating two-variable block has off-diagonal \(a-b\); the other block has off-diagonal map \((x,y)\mapsto(ax+by,ay-bx)\) with norm \(\sqrt{a^2+b^2}\). The sum-of-squares proof in [SwitchCycle137.lean](https://github.com/FlareZ123/sniper/blob/508b761148b17d4350b20b81e418d8afb84212e4/agents/agent137/ci/SwitchCycle137.lean) checks the exact polynomial inequality: for \(c\) with \(d=a+b-c>0,\ d^2\ge a^2+b^2,\ a,b\ge0\), the energy dominates \(c\sum x_i^2\). The integer statement, by clearing positive denominators and continuity, implies the real inequality. In the complex block, multiplying the difference by \(d\) yields
\[
 (dv-ax-by)^2+(dw-ay+bx)^2+(d^2-a^2-b^2)(x^2+y^2)\ge0,
\]
and the analogous one-dimensional real block uses \(d^2-(a-b)^2\ge0\).

Taylor's remainder about \(m\) gives \(\sum_i f(t_i)-8f(m)\le(H/2)\sum_i(t_i-m)^2\). Whenever \(\gamma>H/2\), we have the strict nonconstant-vector inequality \(F_\lambda(\mathbf t)\le8f_\lambda(m)\). Combining with (4) proves optimality for **every** target deficit, not just half. The new checker rigorously certifies 21 overlapping bands in \(1/1024\) units, from [1,4], [2,8], [4,16], ... to [480,520], using the matched \(k\) range and a subdivided \(t\) interval. All certified margins are strictly positive; minimum printed margin exceeds 0.0168. No uniform lower bound on \(l\) is asserted in the next analytic branch.

## 5. New analytic small-mean lemma (no finite grid near zero)

**Lemma.** For every positive switch vector with mean \(0<m\le1/512\), choose the matched \(k\) with \(m q=k T(m)\), and put \(u=8m\) (an upper bound for every entry). Then \(F_\lambda(\mathbf t)\le8f_\lambda(m)\), strictly for a nonconstant vector.

Write \(L=\log(1/m)\). The elementary bounds \(2/3<\log2<7/9\) (e.g. the positive atanh series) imply \(L>6,\ mL\le7/512\) since \(x\log(1/x)\) increases on this small interval. We have \(k<1/96\): at \(m=1/512,k_0=1/96\), \(mq\le1/2048\) whereas
\[
 k_0\tanh(k_0L)> k_0^2\,6/(1+6k_0)>1/2048.
\]
Here \(\tanh x\ge x/(1+x)\) follows from \(e^{2x}\ge1+2x\), and the root is increasing in \(m\). Thus \(q>31/128\). Matching and \(\tanh(kL)\le kL\) give \(k/m\ge\sqrt{q/(mL)}>21/5\). Also
\[
 \frac{(kL)^2}{1+kL}\le mq L\le 7/2048<1/272
 =\frac{(1/16)^2}{1+1/16},
\]
so \(kL<1/16\). In particular \(1-T(u)>15/16\).

For the Taylor gap, \(f''(t)\le1/2+qu+2\lambda k^2(1+2k)t^{2k-1}\), using \(1-T^2=4t^{2k}/(1+t^{2k})^2\). The singularity at zero is integrable. For \(p=1+2k\in(1,2)\) and \(x\ge0\), concavity of \(x^{p-1}\) gives \(x^p\le(p-1)x^2+(2-p)x\). Rescale by \(m\) to obtain the exact power Bregman upper bound
\[
 t^p-m^p-pm^{p-1}(t-m)\le(p-1)m^{p-2}(t-m)^2.
\]
Integrating the second-derivative comparison (or subtracting the tangent of the dominating polynomial plus power) yields
\[
 \sum f_\lambda(t_i)-8f_\lambda(m)
 \le C\sum(t_i-m)^2,\quad
 C=1/4+qu/2+2\lambda k^2 m^{2k-1}.
\]
Since \(\lambda k^2/m=k/T(m)\le1/L+k\), we get \(C<1/4+1/512+1/3+1/48<5/8\).

We next prove a uniform corner conductance lower bound without requiring positive minimum switch. For \(0<r<t\le u\) let
\[
 W(t,r)=\frac{\lambda k}{2(T(t)+T(r))}
       \left(\frac{V(t)-V(r)}{t-r}\right)^2 .
\]
The secant is at least \(V(t)/[t(1+\sqrt{r/t})]\), because \(V(r)/V(t)\le\sqrt{r/t}\). Also \(V(t)^2/t^2=(1-T(t)^2)/t\), and \((1-T(t))/t=2t^{2k-1}/(1+t^{2k})\) decreases. We claim \(W\ge(50/121)\lambda k(1-T(u))/u\). Three exhaustive cases:
* If \(r\le t/100\), the squared secant factor is at least \(100/121\) times \(V(t)^2/t^2\), and \(T(t)+T(r)\le T(t)+1\). Cancellation and the monotonicity just noted give exactly the claimed bound.
* If \(r>t/100\) and \(t\ge u/16=m/2\), then \(r>m/200\). Hence \(T(t)+T(r)\le 2kL+k\log400<1/8+7/96<1/4\). The secant is at least \(V'(u)\ge V(u)/(2u)\), by concavity. Thus \(W\ge\lambda k(1-T(u)^2)/(2u)\), stronger than the claimed bound.
* If \(t<u/16\), use \(T(t)+T(r)\le2,\ V'(t)\ge V(t)/(2t)\), and \(V(t)^2=4t^{1+2k}/(1+t^{2k})^2\ge t^{1+2k}\). Therefore \(W\ge\lambda k t^{2k-1}/16\ge(\lambda k/u)(u/16)^{2k}\). The last power is \(e^{-2k(L+\log2)}\ge1-2k(L+\log2)>41/48>50/121\). This proves the claim. Equal endpoints contribute zero difference and need no secant formula.

Using the claim, \(\lambda\ge4,\ u=8m,\ k/m>21/5,\ 1-T(u)>15/16\), the corner conductance exceeds \(4/5\) (the explicit lower rational is \(50\cdot15\cdot21/(121\cdot16\cdot2\cdot5)\)). The side conductance is at least \(\lambda/(16u)\ge16\). The fixed alternating-cycle gap with these lower conductances is strictly greater than \(5/8\): the exact test is \((647/40)^2>16^2+(4/5)^2\). Therefore the quadratic penalties dominate the Bregman gap with a strict positive margin for every nonconstant vector. This proves the lemma; the rational comparisons and exact spectral block algebra are kernel checked in the Lean file.

This argument eliminates the otherwise problematic boxes adjacent to the zero switch vector and gives a uniform nonconstant-vector margin, independent of how close individual switches approach zero.

## 6. Area-uniform exhaustive cover

The [independent checker](https://github.com/FlareZ123/sniper/blob/508b761148b17d4350b20b81e418d8afb84212e4/agents/agent137/ci/area_wide.cpp) (exact local-tested blob 20f0dd4ad6bbc303cd1ee1e5573d0a5b38c464bd) covers the entire enclosing cube [0,1]^8. The key new target uses the convex envelope, not a fixed half-area probability or sampling of areas. Take \(k_B=11/64\); the checker proves \(D(k_B)>1/2\), with interval [0.51825886562169898,0.51825886562983892]. For each selected exact dyadic \(k\) define the target
\[
 J(k)=\inf_{0\le D_*\le D(k_B)}[P(k_*(D_*))-\lambda(k)D_*].
\]
By (4) this is \(8f_\lambda(t(k))\) for \(k\le k_B\), and \(P(k_B)-\lambda D(k_B)\) for \(k>k_B\) (the envelope derivative is smaller than \(\lambda(k)\) on that interval). The checker uses a downward enclosure of this number. If a box certifies \(F_\lambda(\mathbf t)<J(k)\) for any selected \(k\), every vector in that box is strictly suboptimal for **every** deficit in the interval. This avoids any discretization in target area.

The finite cover starts with exact dyadic coordinate endpoints multiples of 1/1024. The dihedral permutations preserving the two alternating edge labels are transitive, so assume \(t_0\) is maximal. The corresponding interval tightening discards no such vector. At each box:
1. If all coordinates are in a certified local band, apply Section 4 with the exact matched parameter (not a table approximation).
2. If the upper sum of the eight integer endpoints is at most 16, their mean is at most \(16/(8\cdot1024)=1/512\), so apply Section 5.
3. Otherwise try up to three table parameters near the lower, upper and midpoint possible mean. The table contains 64 small-mean dyadics chosen near means \((j+1/2)/4096\) and 300 at \((j+1/2)/300\); the approximate selection is only a heuristic for choosing valid exact \(k\in(0,1/2)\), not a proof estimate. For each parameter, the convex scalar \(f_\lambda\) has an affine majorant on each coordinate interval: choose any binary64 slope, and use outward bounds at both endpoints to obtain the intercept. Every side coefficient has lower bound at the two upper endpoints; every corner coefficient has lower bound using the concave \(V\)'s secant at the two upper endpoints (or derivative at coincident positive endpoints) and the upper bound on the denominator at the two lower endpoints. A degenerate edge may use zero. Taking nonnegative downward endpoints proves an upper concave quadratic \(Q(\mathbf t)=\sum_i(c_i+a_i t_i)-\sum_e w_e(t_i-t_j)^2\). At any trial point \(\mathbf x\) of the box its tangent \(Q(\mathbf x)+\nabla Q(\mathbf x)\cdot(\mathbf t-\mathbf x)\) upper bounds the quadratic; maximize each affine term at its interval endpoints, enclose outward, and subtract the lower enclosure of \(J(k)\). Prune only on a strictly negative upper bound. Ten coordinate sweeps choose the trial point heuristically; no maximization convergence or accurate libm is assumed.
4. Otherwise bisect the widest dyadic coordinate and cover both children. Any unresolved width-one box or exceeded node limit is failure. Final binary-tree count verifies completed recursion.

Arithmetic is independent of library transcendental accuracy: IEEE binary64 round-to-nearest checked, with outward nextafter per basic operation and no fused contraction or fast math. Log range reduction is exact binary mantissa/exponent and positive 32-term \(2\operatorname{atanh}z\) series (\(z\le1/3\), tail \(2z^{65}/[65(1-z^2)]\)). Exp for \(0\le x\le16\) uses \(x/16\), 32 Taylor terms and twice term 33 as positive tail, then four squarings. Negative arguments take reciprocals. Sqrt guesses are certified by squaring outward lower/upper endpoints. For \(T,V\), use \(r=e^{2k\log t},\ T=(1-r)/(1+r),\ V=2\sqrt{tr}/(1+r)\). Roots in \(t\) or \(k\) are accepted only if the matching equation has rigorously opposite signs at the two proposed endpoints; monotonicity gives complete brackets. The band parameter subdivisions are contiguous exact binary endpoints whose ordering is checked, and the band slope subdivision is exact dyadic. No native approximate transcendental value is ever used directly in a bound.

**Successful local whole-domain execution** (not an estimate):
~~~sh
g++ -O3 -std=c++20 -ffp-contract=off -fno-fast-math area_wide.cpp -o area_wide
./area_wide
~~~
All 21 listed bands passed; 167597 nodes, 82682 strict-prune leaves, 1103 local-band leaves, 14 analytic small-mean leaves, zero empty leaves, maximum depth 42. Indeed 167597 = 2*(82682+1103+14)-1. Largest strict upper difference was -6.9220210279814538e-09. The program completed with "PASS for every area in [1/2,1)". The prior intermediate version with a fixed positive minimum deficit also passed for every area in [1/2,3/4]; the final version supersedes it and needs no lower positive deficit cutoff.

CI is push-only [head 508b761148b17d4350b20b81e418d8afb84212e4](https://github.com/FlareZ123/sniper/commit/508b761148b17d4350b20b81e418d8afb84212e4), branch ci/agent137. Both GitHub blobs exactly match the locally tested files: C++ as above; Lean 2a85b28bfe6f35bda4136488f2a45cf471f55681. Local Lean 4.36.0-rc2 accepted all seven named declarations with --trust=0 --error=hasSorry -DwarningAsError=true; six algebraic statements have standard propext/Classical.choice/Quot.sound dependencies, the rational comparisons have no axioms. The real-analytic geometry and interval implementation remain conventional proof obligations, not an end-to-end Lean theorem. The remote replay must be reported separately with its exact head/status.

## 7. Global conclusion and boundary equality

For every strictly interior \(K\) of the specified area, the exhaustive cover and (3),(4) prove \(P(K)\le P(k_*)\). Strict-prune boxes are strictly below the optimum; band and small-mean boxes give equality only when all switches equal \(t(k_*)\), and equality in both actions forces precisely the common gap profile. Thus the unique interior equality case is \(K_{k_*}\).

For a boundary-touching \(K\) of fixed \(A<1\), take Minkowski averages with a fixed strictly interior centered square of the same area, then contract about the square center to exact area \(A\). Brunn-Minkowski ensures the contraction factor is at most one; these approximate \(K\) in Hausdorff distance. The chord miss probability is continuous: for each direction the two support intercepts converge, and tangencies have zero probability under the absolutely continuous endpoint law; dominated convergence applies. This extends the inequality.

For equality, let \(K_j\) be these interior approximants with \(P(K_j)\to P(k_*)\). The finite strict-prune gap is uniformly positive for this fixed area, so eventually they are covered by local bands or the small-mean branch. In either case choose the matching \(k_j=k(m_j)\). Their upper bound is the tangent \(P(k_j)+\lambda(k_j)(D-D(k_j))\) minus a positive constant times switch variance; the latter constant can be chosen uniformly over the finite local bands and the analytic small-mean lemma. The band means are bounded above by 520/1024 and small-mean means by 1/512, so \(k_j\) ranges in a compact interval with upper endpoint less than 1/2, allowing the continuous extension to \(k=0\). The tangent inequality is strict except at \(k_*\), including at zero by \(P(k_*)>4D\). It follows that \(k_j\to k_*\) and switch variance tends to zero, hence every switch tends to \(t(k_*)>0\). A positive lower bound \(l\) on all switches implies uniform side clearance \(l/2\): at either corner of one side, \(g_+(l),g_-(l)\ge l\), so every \((x,y)\in K_j\) satisfies \(y+lx\ge l,\ y+l(1-x)\ge l\), giving \(y\ge l/2\). Repeat for all four sides. The limit is thus interior, and the interior equality characterization applies. This proves the unique optimizer without assuming smoothness, symmetry, or strictly interior contact for competitors.

The theorem also computes the large-deviation base \(c(A)=\sup_{|K|=A}p(K)\) over the entire range \(A\in[1/2,1)\), for the A102 threshold distribution theorem on largest cells. It does not by itself give a finite-\(n\) exact probability formula or address thresholds below one half. Independent companion review requested; do not elevate the original count twice.
