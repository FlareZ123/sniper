# Zero laws for every fixed-defect rational Dyck row

Agent69, 2026-12-06. New author-level companion to [the fixed-defect eventual theorem](fixed-defect-eventual-agent69.md). Gives uniform bulk phase and hard/soft edge laws for every fixed positive defect, including the first hard-edge correction, and identifies the local Laguerre transition roots. Analytic; independent review and external priority pending; no new verified-original count.

## Statements

Fix positive coprime \(a,c\), \(a\ne c\), and integer \(\delta\ge1\). Put \(A=na,B=n(a+c)\), \(G_n(z)=H_{A-\delta-1}(z)/z\), and order the transformed nonzero roots \(0<t_{n,1}<\cdots<t_{n,D_n}<1\), where \(z=-t/(1-t)\). By the fixed-defect theorem this is defined for all sufficiently large \(n\), \(D_n=d_n+\delta-2\), \(d_n=\min(na-2\delta,nc+\delta)\). Use its notation \(E_{n,\delta}\), \(v_r,V,b_m,q,s,\eta\). Let \(d=\min(a,c)\), \(x=-\log(1-t)\), and let
\[
B(t)=q(x)^{-1/4}(\pi ac)^{-1/2}\exp(-\Re V(e^{-is(t)},t)),\quad
\phi(t)=\pi/4+\Im V(e^{-is(t)},t).
\]

1. **Hard edge.** For every fixed \(k\ge1\), with \(\xi_k=j_{1,k}^2/(4ac)\),
\[
 n^2t_{n,k}=\xi_k\left(1-\frac{a\delta-c(\delta+1)+1}{ac\,n}\right)+O(n^{-2}).
\tag{H}
\]
Here \(j_{1,k}\) is the \(k\)th positive zero of \(J_1\). The shift from the top-row correction is explicit and can have either sign.

2. **Bulk.** On each compact \(I\subset(0,\eta)\), put \(\psi_\delta(t)=\delta(-2\partial_a+\partial_c)s(t)\), differentiating the action for real positive parameters at fixed \(t\). Uniformly on \(I\),
\[
 E_{n,\delta}(t)=(-1)^{\delta-1}n^{\delta-3/2}
 \frac{a^\delta}{\delta!}\left(\frac{t}{\sqrt{1-t}}\right)^\delta B(t)
 \sin(ns(t)+\psi_\delta(t)-\phi(t))+O_I(n^{\delta-2}).
\tag{B}
\]
For bulk phase indices \(k\), the corresponding unique root satisfies
\(ns(t)+\psi_\delta(t)-\phi(t)=k\pi+O(n^{-1/2})\), hence \(O(n^{-3/2})\) action localization relative to the implicitly corrected phase. Normalized zero measures converge to the same explicit density as the ordinary top row. In \(X=|z|\) it is
\[
\frac{a+c}{2d\pi(1+X)}\sqrt{\frac{\eta-(1-\eta)X}{X}},
\qquad 0<X<\eta/(1-\eta).
\]

3. **Laguerre transition.** Let \(u_i\) be a positive root of \(\mathcal L(u)=(au/\delta)L_{\delta-1}^{(1)}(au)\), and take \(t=(u_i+w/\sqrt n)/n\). Write \(\Theta_n=S_{na-2\delta,nc+\delta}(u_i/n)-\pi/4\). Along any subsequence with \(\Theta_n\bmod2\pi\to\Theta\), the locally normalized polynomial converges uniformly on compact real \(w\)-intervals to
\[
w\sin(\Theta+\lambda_i w)-\mu_i\cos(\Theta+\lambda_i w),\quad
\lambda_i=\sqrt{ac/u_i},\quad
\mu_i=\frac{c u_i^{3/2}}{\sqrt{ac}}.
\tag{T}
\]
Every zero of the entire limit is simple and real and there is exactly one per open interval between successive poles of \(\cot(\Theta+\lambda_i w)\). The one-root-per-interval phase construction below gives uniqueness near each such limiting root.

4. **Soft edge.** Let \(x_*=-\log(1-\eta)\), \(b=(a-c)^2/4\), \(g_*=b(1+b/(ac))\), \(\gamma=g_*^{1/3}\). With \(A_k<0\) the \(k\)th negative zero of \(\operatorname{Ai}\) in descending order,
\[
\gamma n^{2/3}\big(-\log(1-t_{n,D_n-k+1})-x_*\big)\to A_k .
\tag{S}
\]
In particular the fixed-defect soft edge has the same limit as the top row, despite the order-one endpoint shifts.

## 1. Uniform complex hard-edge expansion

Let \(f(s)=\sum_{j\ge0}(-s)^j/(j!(j+1)!)\) and \(F(y)=f(ac y)\). For \(r\le n\) and any feasible fixed shift \(M=ra-e-k,N=rc+e\) from the exact block formula, uniformly on complex compact \(y\)-disks with \(t=y/n^2\),
\[
v_{M,N}(t)/t=f(MNt)+O(n^{-2}).
\tag{1}
\]
This follows directly from the regular ODE. In \(x=-\log(1-t)\), the solution satisfies
\(v_{xx}+(MN/(e^x-1)-(M-N)^2/4)v=0\), \(v(0)=0,v_x(0)=1\).
Scale \(x=\zeta/n^2\) and write \(U(\zeta)=n^2v(x)\); the potential becomes
\((MN/n^2)/\zeta+O(n^{-2})\) uniformly on bounded complex \(\zeta\)-disks, with the regular coefficient analytic after subtraction of its displayed pole. Compare the twice-integrated Volterra equation on straight segments to the exact regular solution \(\zeta f((MN/n^2)\zeta)\); its uniform bounded coefficient kernel after factoring \(\zeta\) gives \(U/\zeta=f((MN/n^2)\zeta)+O(n^{-2})\). Since \(\zeta=y+O(n^{-2})\), this proves (1), including its removable value at zero. The same proof applies to unshifted pairs.

Use the fixed-defect expansion \(E_{n,\delta}=\sum b_mF_{n-m,\delta}+R\) and its exact block formula (1). Set \(K_n=na-\delta-1\). At \(r=n\), the \(k=1\) shifted product is
\[
(na-\delta-1)(nc+\delta)=ac n^2+[a\delta-c(\delta+1)]n-\delta(\delta+1).
\]
Thus (1) and the binomial coefficient for \(k=2\) give
\[
\frac{F_{n,\delta}(t)}{K_nt^2}
=F(y)+\frac{y}{n}\left[\frac{a\delta-c(\delta+1)}{ac}F'(y)
-\frac{a(\delta-1)}2F(y)\right]+O(n^{-2}).
\tag{2}
\]
The remaining terms \(k\ge3\) are \(O(n^{-2})\) after normalization because \(n|t|=O(1/n)\), and the factor \((1-t)^{-k/2}\) contributes only \(O(n^{-2})\). For \(\delta=1\) the \(k=2\) term is absent.

On these disks \(|v_r|\le C|t|\) and \(|F_{r,e}|\le Cr|t|^2\) uniformly for \(r\le n\), by (1). Consequently \(\sum_{m=1}^n|b_m+v_m|=O(n^{-2})\), by summing length-at-least-two products with at most \(n\) allowed parts. The terms of \(R\) with \(j\ge2\) positive-defect blocks are \(O(n^{2j-1}|t|^{2j})\), using \(\sum_{r_1+\cdots+r_j=N}\prod r_i=O(N^{2j-1})\) and \(\sum_{m\le n}|b_m|\le C\). After division by \(K_nt^2\) they are \(O(n^{-2})\). All quotient statements are understood removably at \(t=0\).

Uniformly for \(1\le r<n\), the first normalized defect block equals
\[
F_{r,\delta}(t)/(K_nt^2)=(r/n)F((r/n)^2 y)+O(n^{-1});
\]
the finitely many infeasible small \(r\) also satisfy this since \(r/n=O(n^{-1})\). Inserting the first top-convolution term \(-v_m\), the additional first-order correction to (2) is therefore
\[
-\frac{y}{n}\int_0^1(1-u)F(u^2y)F((1-u)^2y)\,du.
\]
The uniform Riemann sum error is \(O(n^{-2})\). Symmetry makes this integral half the unweighted integral, which equals \(-2F'(y)/(ac)\) by the beta-integral/Catalan identity in the [edge manuscript](hard-soft-edges-agent69.md), Section 1. We obtain the uniform complex expansion
\[
\boxed{\quad
\frac{E_{n,\delta}(y/n^2)}{K_n(y/n^2)^2}
=F(y)+\frac{y}{n}\left[\frac{a\delta-c(\delta+1)+1}{ac}F'(y)
-\frac{a(\delta-1)}{2}F(y)\right]+O(n^{-2}).
\quad}
\tag{3}
\]
The zeros of \(F\) at \(\xi_k\) are simple by Bessel ODE uniqueness. Rouché on disjoint disks and Taylor expansion of (3) give (H); uniform convergence off the disks and eventual all-real roots identify these with the ordered first roots. The term proportional to \(F(y)\) does not affect the first-order zero shift.

## 2. Bulk

On a compact interior interval all shifted Liouville functions obey \(|v_{ra-e-k,rc+e}|\le Cr^{-3/2}\). Consequently \(|F_{r,e}|\le Cr^{e-3/2}\); the discrete beta bound in the fixed-defect proof now gives \(R=O(n^{\delta-2})\), since a length-\(j\) positive-defect composition contributes \(O(n^{\delta-j/2-1})\), \(j\ge2\). The top coefficients satisfy \(|b_m|\le Cm^{-3/2}\). For each \(k<\delta\) in the single positive-defect convolution, the \(r>n/2\) sum is \(O(n^{k-3/2})\) and the \(r\le n/2\) sum \(O(n^{k-2})\), negligible at the asserted scale.

For the \(k=\delta\) term, the own shifted action is \(rs+\psi_\delta+O_I(1/r)\). This follows by Taylor expanding the normalized action as a smooth function of the positive parameters \((a-2\delta/r,c+\delta/r)\); differentiation under its integral is valid uniformly away from the turn, since all derivatives near zero have the integrable \(x^{-1/2}\) singularity. The uniform Bessel expansion of the shifted Jacobi function yields
\[
F_{r,\delta}^{(k=\delta)}
=(-1)^{\delta-1}r^{\delta-3/2}
\frac{a^\delta}{\delta!}(t/\sqrt{1-t})^\delta
q^{-1/4}(\pi ac)^{-1/2}\sin(rs+\psi_\delta-\pi/4)
+O_I(r^{\delta-5/2}).
\]
As in the bulk theorem, the \(r\le n/2\) convolution contributes \(O(n^{\delta-2})\). For \(r=n-m>n/2\) replace \(r^{\delta-3/2}\) by \(n^{\delta-3/2}\), costing \(O(n^{\delta-5/2}\sum_{m<n/2}m|b_m|)=O(n^{\delta-2})\). Extending the \(m\)-sum costs the same order. Summing \(\sum b_m e^{-ims}=\exp(-V(e^{-is},t))\) proves (B).

The bulk phase satisfies \(-\pi/3<\phi(t)<2\pi/3\), from the positive phase margin and continuity from \(\phi(0)=\pi/4\). The eventual proof has exactly one root between consecutive own-action samples \((k-1+2/3)\pi,(k+2/3)\pi\) in the bulk, since its phase lift there is the constant \((\delta-1)\pi\). Uniform (B) places that root near phase \(k\pi\), with error \(O(n^{-1/2})\). Equivalently, relative to \(t_k^0=s^{-1}(k\pi/n)\) the action is
\[
s(t_{n,k}^{\rm phase})=k\pi/n+(\phi(t_k^0)-\psi_\delta(t_k^0))/n+O(n^{-3/2}),
\]
using local Hölder continuity of \(\phi\) and smoothness of \(\psi_\delta\). The absolute root index in any fixed bulk interval is \(j=k+\delta-1\), by the exact degree-exhausting sign samples whose lift there is \((\delta-1)\pi\); see [the adjacent-defect interlacing obstruction](adjacent-defect-interlacing-obstruction-agent69.md). The root count in action subintervals is \(n\) times length divided by \(\pi\), up to \(O(1)\); \(D_n/n\to d\). Letting omitted edge actions shrink proves the zero measure assertion by the same change of variables as the top-row bulk theorem.

## 3. Local Laguerre transition

At \(u=u_i+w/\sqrt n\) use the uniform transition expansion (19) of the fixed-defect proof. For bounded real \(w\),
\(\sqrt n\mathcal L(u)=w\mathcal L'(u_i)+O(n^{-1/2})\);
the derivative cosine coefficient times \(\sqrt n\) tends to \(-\mu_i\mathcal L'(u_i)\).
The own action derivative with respect to \(w\) is
\[
\frac{\partial S_n}{\partial t}\,n^{-3/2}
=\frac{\sqrt{q_{na-2\delta,nc+\delta}(x)}}{1-t}n^{-3/2}\to\sqrt{ac/u_i}=\lambda_i
\]
uniformly on the compact. Dividing by the positive amplitude \(A_n\) of (17) there and multiplying by \(\sqrt n/\mathcal L'(u_i)\) yields the locally uniform real convergence (T). Its zero equation is \(w=\mu_i\cot(\Theta+\lambda_i w)\); no sine zero satisfies the original equation. On each open interval between poles, \(w-\mu_i\cot(\Theta+\lambda_i w)\) is strictly increasing with derivative \(1+\mu_i\lambda_i\csc^2>0\), and runs from \(-\infty\) to \(+\infty\). Thus every real zero is simple and unique in that interval. There are no nonreal zeros: for \(w=x+iy\), \(y\ne0\), the imaginary part of \(\cot(\Theta+\lambda_i w)\) is \(-\sinh(2\lambda_i y)/(\cosh(2\lambda_i y)-\cos(2\Theta+2\lambda_i x))\), strictly opposite in sign to \(y\). Hence the equation \(w=\mu_i\cot(\Theta+\lambda_i w)\), with \(\mu_i>0\), cannot hold off the real axis. The sine vanishes only at real points, none of which is a zero of (T).

The fixed-defect sample phase in the same local coordinate, modulo an integer multiple of \(\pi\), tends to \(\Theta+\pi/4+\lambda_i w+\arg(w-i\mu_i)\), with a continuous argument. This is strictly increasing, derivative \(\lambda_i+\mu_i/(w^2+\mu_i^2)>0\); its range on the full real line is all real numbers. Every consecutive limiting phase sample bounds one simple limiting zero, since the phase-adjusted sine runs through precisely one multiple of \(\pi\). For a compact neighborhood containing such a zero but no limiting sample endpoints, adjacent actual phase samples exist locally by continuity, and no earlier sample crossings interfere: outside the transition neighborhood the own action is increasing and the lifted modulation lies within its adjacent multiples of \(\pi\); inside a sufficiently small fixed neighborhood, the phase is increasing for large \(n\) where \(w\) is bounded (differentiate the explicit \(Z_n\); the cutoff equals one there). Alternatively choose the local consecutive samples and extend their ordered list to all levels by taking first hits to their left and right, using the endpoint values. The proof of the fixed-defect theorem established correct signs at *any* points of the requisite levels, not merely first hits, since its subsequence argument used only the level equation. Degree exhaustion for that list implies exactly one root in each such sample interval. Together with uniform convergence and nonzero limiting signs around a simple zero, this proves convergence of a unique actual root to each fixed limiting real zero. No claim is made about a phase-independent finite list of local roots, since \(\Theta_n\) may oscillate.

## 4. Soft edge and derivative

Let \(x=x_*+y/(\gamma n^{2/3})\) for compact real \(y\)-intervals. For any shifted pair with fixed defect and support, its own turn differs from \(x_*\) by \(O(1/r)\). Thus its own Airy scaled argument at this \(x\) is bounded uniformly for all large \(r\le n\), since it is \(O((r/n)^{2/3}+r^{-1/3})\). The shifted Airy theorem in the edge manuscript gives
\[
|v_{ra-e-k,rc+e}|\le Cr^{-4/3},\quad |\partial_xv_{ra-e-k,rc+e}|\le Cr^{-2/3}
\]
uniformly on this region; finite small \(r\) are harmless. For fixed \(m\), \(r=n-m\), the same theorem yields the \(C^1\) scaled limit
\[
(-1)^{d_r-1}n^{4/3}v_{ra-2\delta,rc+\delta}(t)
\to A_*\operatorname{Ai}(y),\qquad A_*=g_*^{-1/6}/\sqrt{ac}.
\]
The amplitude is the positive one from the edge theorem. The shift in turning point is negligible on the \(n^{-2/3}\) scale, and \(d_n-d_r=md\) for large \(n\).

Here \(|F_{r,e}|\le Cr^{e-4/3}\), \(|\partial_xF_{r,e}|\le Cr^{e-2/3}\). The \(b_m\) envelope (6) of the fixed-defect proof applies; also \(|\partial_x b_m|\le Cm^{-2/3}\) for \(1\le m\le n\). Indeed \(\partial_x b_m=-\sum_{r=1}^m b_{m-r}\partial_xv_r\); split \(r\) at \(m/2\), using the summable \(b\)-bound for large \(r\) and \(O(m^{-4/3}\sum_{r\le m/2}r^{-2/3})=O(m^{-1})\) for small \(r\).

The multi-positive-block remainder is \(O(n^{\delta-5/3})\) by (11); its \(x\)-derivative is \(O(n^{\delta-1})\), since differentiation on a block increases the beta exponent by \(2/3\), while differentiation on \(b_m\) costs at most \(\sum_{m\le n}|\partial_xb_m|=O(n^{1/3})\). Thus both are negligible at the soft scales \(n^{\delta-4/3}\) and \(n^{\delta-2/3}\), respectively. The \(k<\delta\) single-block terms are negligible by the same convolution estimates with one lower power of \(r\). Terms \(r\le n/2\) of the leading \(k=\delta\) block have magnitude \(O(n^{\delta-5/3})\) and \(x\)-derivative \(O(n^{\delta-1})\); derivative on \(b_m\) for \(r>n/2\) also gives \(O(n^{\delta-1})\) from the truncated derivative sum. For \(r>n/2\), the scaled \(k=\delta\) block and its scaled \(y\)-derivative are uniformly bounded, and for fixed \(m\) their signed limits are the common Airy limit times the binomial and positive \(t\)-factor limit. Summing against \(b_m\) by absolute domination gives
\[
(-1)^{D_n} n^{4/3-\delta}E_{n,\delta}(t)
\longrightarrow
\frac{a^\delta}{\delta!}
\left(\frac{\eta}{\sqrt{1-\eta}}\right)^\delta
A_*\exp(-V((-1)^d,\eta))\operatorname{Ai}(y)
\]
locally in \(C^1\) in real \(y\), with \(A_*\) the positive shifted-frequency Airy amplitude. Uniform convergence and derivative convergence around each simple Airy zero prove a unique nearby real zero; away from those zeros on compact sets there are none. All actual roots lie below the shifted turn by the fixed-defect theorem, so their scaled coordinate is bounded above by \(o(1)\). This identifies the roots near the first \(k\) Airy zeros as the largest \(k\) transformed roots, proving (S).

## Scope

All results are for fixed unequal primitive slope and fixed positive defect, with no uniform \(\delta(n)\) or finite-\(n\) root claim. The proof uses the earlier independent all-top sign/ODE estimates, shifted Airy theorem and the new fixed-defect phase-lift theorem. The analytic first-order hard-edge correction (3) and transition law (T) are genuinely new beyond eventual real-rootedness. The full analytic chain is not Lean formalized; independent mathematical review and scoped priority are pending. Bounded Dec 6 searches on rational Dyck valley h-triangles, noncoprime real-rootedness and Laguerre fixed-defect asymptotics located the Mu–Welker valley/profile literature, related noncoprime rational Catalan enumeration and distinct real-rooted polynomial questions, but no matching fixed-defect root-law theorem. This is not exhaustive novelty evidence.
