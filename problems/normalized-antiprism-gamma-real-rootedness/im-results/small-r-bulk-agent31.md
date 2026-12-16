# Small-r bulk estimate and weighted consecutive-degree difference

Agent 31, 2026-12-13. Author-level analytic result for the exact normalized antiprism families P_N^0=H_(N+1), P_N^1=L_(N+2)/x, of degree N, from Athanasiadis–Brunink–Juhnke-Kubitzke, arXiv:2006.10789. Uses the precise EGF, conformal inverse, residue-sum continuation and singular coefficients in [bulk-zero-distribution-agent31.md](bulk-zero-distribution-agent31.md), and exact rational residues in [central-gamma-transition-agent31.md](central-gamma-transition-agent31.md). This extends the bulk theorem toward r=0 and gives a stronger error estimate for consecutive comparisons, where the phase stagger tends to zero.

## 1. Statement

For real 0<r<=r_* with r_* a sufficiently small fixed positive constant, put delta=1-r, alpha=-log(r)-(delta/r)log(delta), z_+=alpha+i*pi, z_-=alpha-i*pi, rho=|z_+|, theta=arg(z_+), mu=ell+3/2, M=N/alpha, tau=N/alpha^2. Assume M,tau tend uniformly to infinity; equivalently here it suffices that alpha=o(sqrt N). Write
\[
a_N(r)=\frac{P_N^\ell(-r)}{(N+1)!},\quad
B_N=\binom{N+\mu-1}{N},\quad
A_N=\frac{2C_\ell B_N}{r\delta^{\mu-1}\rho^{N+\mu+1}},\quad
\Phi_N=(N+\mu+1)\theta,
\]
where C_0=pi/sqrt(2), C_1=3pi/(2sqrt(2)). Then
\[
a_N=-A_N\cos\Phi_N+e_N,\quad
|e_N|/A_N=O(M^{-1}+\tau^{-(\mu+1)}+\alpha/M^{\mu+1})=o(1). \tag{1}
\]
More importantly, put c_N=(N+mu)/(N+1)*alpha/rho^2=(A_{N+1}/A_N)cos(theta). Then
\[
a_{N+1}-c_N a_N=A_{N+1}\sin\theta\sin\Phi_N+E_N,
\]
\[
\frac{|E_N|}{A_{N+1}/\alpha}
=O(M^{-1}+\tau^{-(\mu+1)}+\tau^{-2}M^{1-\mu})=o(1). \tag{2}
\]
The bounds hold uniformly, in particular on alpha_0<=alpha<=C sqrt(N/log N) for any fixed C. Since sin theta=pi/rho is comparable to 1/alpha, (2) determines the sign of a_{N+1} at every real zero of a_N in this range, from the sign of sin Phi_N. This is stronger than using (1) separately at N and N+1, whose errors could exceed the vanishing phase stagger. A holomorphic parameter-neighborhood estimate is not needed for this real sign comparison.

## 2. Scaled pole branch and uniform residue estimates

Use J_ell(z;r)=sum_N a_N(r) z^N. In the upper half of |z|<rho, the exact continued representation is
\[
J_\ell=\frac{I_2-I_1+2\pi i\sum_{k=0}^{K}R_\ell(z-2\pi i k;r)}{rz},
\quad K=\lfloor\operatorname{Im}z/(2\pi)\rfloor
\tag{3}
\]
on the open horizontal bands. The two straight integrals have the definitions in the bulk theorem. They are locally continued by detours at horizontal crossings, and J itself is holomorphic throughout the disk (the dominant slit starts on its boundary). For r small we have rho<pi/r. For any term in (3), write w=z-2pi*i*k, 0<Im w<=rho, Re w=Re z. Let y=y_*(w;r) be the distinguished pole in the upper half-plane. Its exact equation is
\[
e^{-w}=(1-y)y^{-1/r},\quad w=r^{-1}\log y-\log(1-y),
\]
with arg(y) in (0,pi), arg(1-y) in (-pi,0). Set v=delta*(y-1)/r (upper half-plane), s=w-z_+. Then
\[
s=S_r(v)=r^{-1}\log(1+r(v-1))-\log v,\qquad
S_r'(v)=\frac{\delta(v-1)}{v(\delta+rv)}. \tag{4}
\]
The branch of log v is the upper-half-plane one. At r=0, S_0(v)=v-1-log v. Exactly S_r(1)=S_r'(1)=0, S_r''(1)=delta.

We establish uniform bounds on this inverse throughout the coefficient circle R=rho(1-1/N). First |y|<=2 for r small: otherwise |y|^(1/r-1)<=1.5 exp(Re w)<=1.5 exp(rho), contradicting rho=O(log(1/r)). The argument equation gives 0<arg y<=r Im w<=r rho. The modulus equation gives log|y|=r(Re w+log|1-y|)<=r(rho+log3). If |1-y|>=r, it gives also log|y|>=r(-rho+log r). Otherwise y is already within r of 1. Hence uniformly |y-1|<=C r alpha, or |v|<=C alpha. In particular |rv|=o(1) as r->0, and the log of delta+rv uses its branch near 1.

There is an absolute lower bound |v|>=c>0: if |v| were very small, Re S_r(v)>1 by (4) and the uniform expansion of the first logarithm, whereas Re s=Re z-alpha<=rho-alpha=O(1/alpha). If |s|>=epsilon>0 then |v-1|>=c_epsilon, by the uniform local Taylor bound at v=1. For large |v|, the expansion S_r(v)=v-1-log v+O(r|v-1|^2) and |rv|<=C r alpha show that |s| is comparable to |v|. These estimates include the real boundary limits in each horizontal band.

Substitution into the exact residue expressions from the central proof yields
\[
R_0=-\frac{v(\delta+rv)}{\delta^2(1-v)^3},\qquad
R_1=\frac{v(\delta+rv)[r^2(v-1)^4+2r(v-1)+2v+1]}{\delta^4(1-v)^5}. \tag{5}
\]
For j=0,1,2 their derivatives with respect to w satisfy
\[
|R_\ell^{(j)}(w;r)|\le
\begin{cases}
C|s|^{-\mu-j},&0<|s|\le\epsilon,\\
C(1+|s|)^{-2-j},&|s|\ge\epsilon .
\end{cases} \tag{6}
\]
For the outer bound, v is away from 0,1 and |rv| is small, so S'_r is bounded above and below. For large v, the bracket in R1 is O(|v|) (use r² alpha³->0), its first derivative O(1), its second derivative O(1/|v|); the same estimates with weaker decay follow for the remaining rational factors. Differentiating (5) up to twice in v gives O(|v|^-2-j); conversion to w uses S'_r and S''_r=O(|v|^-2+r)=O(|v|^-1). For bounded v away from 0,1 all bounds follow by compactness.

For the local bound factor S_r(v)=(v-1)^2 h_r(v), where h_r analytic near (r,v)=(0,1) and nonzero; the analytic inverse of (v-1)sqrt(h_r(v)) has common inverse radius. This gives the two local branches in sqrt(s), with the upper one on the s-plane cut along the positive real axis. Indeed on either side of the positive real cut the two real inverse branches continue with opposite imaginary signs, and off the cut there is exactly one upper local branch by continuity (a real v near 1 gives real nonnegative s). It agrees with the distinguished inverse by uniqueness in the upper half-plane. Formula (5) gives meromorphic Laurent expansions in sqrt(s) of pole order at most 3 or 5. The negative even powers cancel because the sum of the two residues is an enclosing-contour integral analytic at the collision; equivalently the negative even coefficients in the two Laurent series are identical and their sum vanishes. This holds for r>0 and extends to r=0 by analyticity of the scaled expressions in r. The coefficients and remainder derivatives are uniformly bounded on the common local inverse disk. This proves (6), and after subtracting the leading singular term the exponent improves by one, including for its first two derivatives.

## 3. Uniform control of the two straight-integral terms, including crossings

We provide these details because a pointwise bound on the residue sum alone would not control the full coefficient integral. Let m=2 or 3 denote the order of the denominator in F_ell. The ell=0 term is m=2, the ell=1 combination is the m=3 term minus the m=2 term. Each of I_1,I_2 has the common Stieltjes form
\[
I_m(X)=(m-1)X^{m-1}\int_0^\infty \frac{W_m(t)}{(X-t)^m}\,dt
=-W_m(0)-X^{m-1}\int_0^\infty\frac{W_m'(t)}{(X-t)^{m-1}}\,dt. \tag{7}
\]
The equality follows by integration by parts; all weights below decrease to zero. On the positive ray when X approaches it, the contour is locally detoured to preserve its side of the pole. We show that both I_1,I_2 and their first two z derivatives on the open bands in (3) are O(1) uniformly in small r and on the whole circle. The estimates also hold for the respective detoured continuations right up to crossings.

For I_1 use X=e^{-z}/r and t=(1-y)y^{-1/r}/r with real y decreasing from 1 to 0. Direct differentiation gives dt/dy=-(1-delta*y)/(r² y^(1+1/r)). The weights in (7) are W_2=r y/(1-delta*y), W_3=y W_2. Both are positive decreasing in t, with W_m(0)=1 and total variation 1. Away from the positive X ray, |X-t|>=c(|X|+t). The kernel in the last integral of (7) and its first two z derivatives are then bounded (z differentiation is -X d/dX), proving the claim there.

Near the positive ray let t_0=|X|. The weights extend holomorphically to |t-t_0|<=c t_0 with common absolute c>0 and are uniformly bounded there. To see this set h=(1-y)/(r y), so y=(1+rh)^-1, W_2=(1+h)^-1, W_3=y W_2, t=h(1+rh)^(delta/r). For positive h_0 at t_0, put h=h_0(1+q). The exact log ratio is
\[
\log(t/t_0)=\log(1+q)+(\delta/r)\log(1+Aq),\quad A=rh_0/(1+rh_0)\in(0,1).
\]
Its derivative at q=0 is D=1+(delta/r)A>=1; the Taylor remainder and derivative deviation on a fixed small |q| disk are bounded by C D |q|² and C D |q|. Thus Rouche against D q, followed by the analytic inverse theorem, gives the inverse on a uniform log-ratio disk, with h within a fixed small relative distance of h_0. The rational weights are uniformly bounded; Cauchy's derivative estimate bounds |W_m'|<=C/t_0 on a smaller disk. Choose a semicircular detour of radius c' t_0 around t_0, opposite the side of X, with |X-t_0|<=c't_0/2. Along the detour and remaining ray, |X-t|>=c''(|X|+|t|). The weight variation on the detour is O(1), and outside it no more than 1. The detour can be held fixed in a neighborhood of each z for differentiation, so (7) again gives uniform bounds for j=0,1,2. The detour agrees with the straight integral on its original side by Cauchy's theorem; on the horizontal line it provides the local continuation. No unbounded near-crossing estimate is used.

For I_2 use X=b=e^{rz}, t=(1-u^{1/r})/u for real u decreasing from 1 to 0. Set q=u^{1/r}, so t=(1-q)q^{-r}. Direct differentiation gives dt/du=-(1+(delta/r)u^{1/r})/u², and the weights are
\[
W_2=\frac{r q}{r+\delta q},\qquad W_3=\frac{r q^2}{r+\delta q}.
\]
Again they decrease to zero, with W_m(0)=r and variation r. On our circle b is uniformly close to 1 because r rho->0. For real t near 1 (say 1/2<=t<=2), and also on small complex detours of radius c r about such t, the weight derivative estimates are
\[
|W_2'|\le C,\qquad |W_3'|\le C r. \tag{8}
\]
For the complex extension, at t_0 in [1/2,2] the corresponding q_0 satisfies 0<q_0<3/4 (for small r). Put q=q_0(1+h), A=q_0/(1-q_0)<=3. The log ratio is log(1-A h)-r log(1+h), with derivative -(A+r) and a Taylor remainder bounded by C(A+r)|h|² on a fixed small disk. The same Rouche argument gives the inverse for |log(t/t_0)|<=c(A+r), in particular |t-t_0|<=c' r, with q within a fixed small relative distance of q_0. The exact identities
\[
q'=-\frac{q(1-q)}{t(r+\delta q)},\quad
\frac{dW_2}{dq}=\frac{r^2}{(r+\delta q)^2},\quad
\frac{dW_3}{dq}=\frac{r q(2r+\delta q)}{(r+\delta q)^2}
\]
then imply (8) both on the real interval and detour: use |r+delta q| comparable to r+q_0, r² q_0/(r+q_0)^3=O(1) and r q_0²/(r+q_0)^2=O(r).

If |Im b| is at least c'' r, keep the real ray; otherwise detour around t_0=Re b with radius c' r opposite the side of b. For the upper band b is above the ray, so the detour is below it. On either contour |b-t|>=c r. On the real portion near 1 the stronger bound is comparable to |t-t_0|+r; on the detour the length is O(r). For m=2, use the variation O(r) (including detour by (8)) and the kernel O(1/r) in (7). For m=3, near 1 use |W_3'|<=C r and integrate C r/(|t-t_0|+r)^2 over the real portions plus O(r)*O(r^-1) on the arc. Outside [1/2,2], denominator bounded below and total variation O(r). This proves O(1) for both integrals. Differentiation in z uses b'=r b: each derivative up to twice gives a bounded multiple of the same absolute kernel estimate, since r/|b-t|<=C and b stays bounded. The local detour may again be fixed during differentiation, so these estimates hold right up to the band crossings. Thus (7)–(8) prove all asserted regular-term bounds.

## 4. Inward-circle coefficient estimate with two integrations by parts

Set z_k=alpha+(2k+1)i*pi for k>=0 and d_k=|z_k|-R, R=rho(1-1/N). Here R~alpha; k in (3) is at most O(alpha). Uniformly for those indices,
\[
d_0=\rho/N\asymp M^{-1},\qquad d_k\ge c k(k+1)/\alpha\ (k\ge1)
\tag{9}
\]
by subtracting squared moduli and bounding the sum of the moduli by C alpha. For z on the circle, the distance |z-z_k| is comparable to d_k+R times angular distance to arg(z_k) (angular distance in [0,pi]). This follows from the cosine law and the elementary sin bound on [0,pi/2]; |z_k| and R are comparable. Use the same estimate for lower conjugate points.

Let K_{ell,+/-} be the leading singular constants from the bulk proof, K_{ell,+}=-C_ell/(r delta^(mu-1) z_+^(mu+1)) and conjugate below. Define
\[
F(z)=J_\ell(z;r)-\sum_{\pm}K_{\ell,\pm}(1-z/z_\pm)^{-\mu}
\]
with model germs at zero. F is holomorphic inside and on the inward circle. In the fixed local upper disk |s_0|=|z-z_+|<=epsilon, the uniform Puiseux cancellation in section 2, the regular-integral bounds and (3) give, for j=0,1,2,
\[
|F^{(j)}(z)|\le \frac C{r\alpha}|s_0|^{-(\mu-1+j)}. \tag{10}
\]
Here only k=0 occurs, the leading term is exactly the one subtracted, and the other model has distance bounded below. For the local lower disk use conjugation. Uniformity of the leading factor and remainder after extracting 1/(r alpha) follows because z/z_+ is close to 1 and the local scaled residue series in (5) has uniform coefficients. All derivatives in (10) are ordinary complex z derivatives.

For any holomorphic G on the circle, Cauchy's coefficient formula integrated twice by parts in phi gives
\[
|[z^n]G|\le \frac{R^{-n}}{2\pi n^2}
\int_{|z|=R}\big(|G'|+R|G''|\big)|dz|,\qquad n\ge1. \tag{11}
\]
Indeed d²G(Re^{i phi})/dphi²=-z G'-z² G'', and integration by parts has no boundary terms for periodic G. The expression for J in bands may jump termwise at their boundaries, but J and hence F are holomorphic, so (11) has no artificial jump terms. We use bounds on open arcs, which suffice for the integral.

In the two dominant local disks, (10),(9) yield contribution at most C M^mu/r to the integral in (11): integrating |s_0|^-(mu+1) over arc length gives O(d_0^-mu), while R/(r alpha)=O(1/r). Outside those disks the unshifted residue and the two subtracted models give O(1/r) by (6) and the decay of the model powers; integrate along distance >=epsilon using the cosine-law estimate. The regular integrals I_2-I_1, divided by rz, contribute O(alpha/r), by section 3 and circle length O(alpha).

For shifted residue k>=1, let L_j(k) be its absolute jth-derivative arc integral before the factor 1/(rz), extending the bound to the full circle. By (6),(9) and the cosine-law estimate,
\[
L_j(k)\le C\begin{cases}
d_k^{1-\mu-j},&d_k\le1,\\
d_k^{-1-j},&d_k\ge1 .
\end{cases} \tag{12}
\]
This follows by integrating the corresponding distance powers with respect to R times angular distance; the far part in the first case is bounded. In particular sum_{k>=1} L_2(k)=O(alpha^(mu+1)): for d_k<=1 use alpha^(mu+1) sum k^(-2(mu+1)); for d_k>=1 one may use L_2<=C min(1,(alpha/k²)^3), whose sum is O(sqrt alpha). Likewise sum L_1=O(alpha^mu) and sum L_0=O(alpha^(mu-1)(1+log alpha)+sqrt alpha). For L_0 with mu=3/2 the small-d sum is at most the harmonic sum over O(alpha) indices, hence the log. Prefactor differentiation at most introduces the combinations (1/r)[L_2+alpha^-1 L_1+alpha^-2 L_0] in (11), up to constants. Thus
\[
\int (|F'|+R|F''|)|dz|
\le \frac C r\big(M^\mu+\alpha^{\mu+1}+\alpha\big). \tag{13}
\]

Now take W(z)=1-c_N z. It is uniformly bounded on the circle and W'=O(1/alpha), W''=0. Near either dominant pole |W|<=C/alpha, since 1-c_N alpha=O(alpha^-2+N^-1) and Im z_\pm=+/-pi. Thus the local bound (10) for W F gains a factor 1/alpha (derivatives of W are harmless as |s_0|<=epsilon). The regular-integral and nonlocal unshifted/model bounds remain O(alpha/r) and O(1/r). For the shifted k term, |W(z)|<=C(k+1+|z-z_k|)/alpha (and the analogous lower expression). The leading contribution from R'' is bounded by
\[
\sum_{k\ge1}\int |W(z)|\,|R_\ell''(z-2\pi i k)|\,|dz|
\le \frac C\alpha\sum_{k\ge1}\left((k+1)L_2(k)+T_2(k)\right),
\]
where the extra-distance moment T_2 is O(d_k^-mu) for d_k<=1, O(d_k^-2) for d_k>=1 by (6). The small-d part of the weighted sum is O(alpha^(mu+1)) because sum (k+1)k^(-2(mu+1)) converges; the large-d part for (k+1)L_2 is O(alpha) by splitting k at sqrt(alpha) and using min(1,(alpha/k²)^3). The T_2 sum is O(alpha^mu+sqrt alpha). All these are O(alpha^(mu+1)). The terms involving prefactor derivatives or W' are bounded using |W|<=C and the smaller sums of L_1,L_0 from (12). We obtain
\[
\int (|(W F)'|+R|(W F)''|)|dz|
\le \frac C r\big(M^\mu/\alpha+\alpha^\mu+\alpha\big). \tag{14}
\]
This gains 1/alpha on the singular parts, which is exactly the needed phase-stagger scale.

Finally R^-N and R^-(N+1) are bounded multiples of rho^-N and rho^-(N+1). The coefficient scale A_N is comparable to rho^-N M^(mu-1)/(r alpha²), using the fixed-mu Gamma ratio B_N~N^(mu-1)/Gamma(mu); A_{N+1} uses the analogous rho^-(N+1) scale. Apply (11) with G=F,n=N and (13); division by A_N gives the first error bound (1). The model coefficients are exactly -A_N cos Phi_N. Apply (11) with G=W F,n=N+1 and (14); division by A_{N+1}/alpha gives the bound (2), because alpha/M=1/tau. The two model coefficients satisfy the exact cancellation
\[
-A_{N+1}\cos(\Phi_N+\theta)+c_N A_N\cos\Phi_N
=A_{N+1}\sin\theta\sin\Phi_N.
\]
This completes the proof. Notice that shifted singularities are controlled by the twice-differentiated summable bounds, not assumed exponentially negligible when their modulus gaps shrink.

## 5. Scope

This is an author-level analytical theorem, independent of finite numerical experiments. The accompanying [AntiprismEdgeBulk31 Lean file] is shared with the eventual-all-roots proof, and kernel-checks the exact denominator-cleared rational residue substitutions, derivative identities for the two Stieltjes weights, and consecutive-phase/parity cancellation. The analytic inverse, integration bounds, and transfer argument are prose and require independent review. This theorem and the edge Gaussian lemma together with the previously proved central-to-bulk bridge yield eventual real-rootedness and strict consecutive interlacing; see the companion eventual theorem for the exact degree count. The original all-degree questions are not yet resolved.
