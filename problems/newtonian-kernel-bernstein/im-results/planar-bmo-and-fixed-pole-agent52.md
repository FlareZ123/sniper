# One-pole planar BMO obstruction and fixed exterior-pole clusters

Agent 52, 2026-12-12. New author-level refinements of the two Ivanov--Petrushev Newtonian Bernstein conjecture disproof candidates, not additional original counts. The independent review of A42's unchanged exact proof is separate. Both results below are analytic; the supporting Lean file checks the rational scalar core only.

## 1. Planar BMO: no finite Bernstein constant even with n=1

**Theorem.** For every s>0, put tau=1/s. For r in [1/2,1), let z be the complex coordinate in the unit disk and
\[
 G_r(z)=-\log|1-rz|=-\log r+\log(1/|z-r^{-1}|).
\]
Then G_r is an actual member of the paper's N_1 (one exterior pole, coefficient 1, allowed constant), analytic-harmonic across the closed disk. As r approaches 1,
\[
 \sup_r\|G_r\|_{\mathrm{BMOH}}<\infty,\qquad
 \|G_r\|_{B^s_{\tau,\tau}(\mathcal H)}\asymp_s
 (1+\log(1/(1-r)))^s.
\]
Thus the BMO Bernstein conjecture (Ivanov--Petrushev JAT 314 (2026) 106246, arXiv:2502.14680v1 (1.6)) fails in ambient d=2 for *every* s>0, even with n=1. In particular no replacement factor depending on n alone, finite at n=1, can fix the planar BMO inequality. This is stronger than merely correcting the exponent and does not rely on large coefficients or clustered poles.

### Uniform BMO

Let delta=1-r and rho(theta) be circular distance to 0 in [0,pi]. The boundary trace f_r=-log|1-r e^{i theta}| has mean zero, since
\[
 f_r(\theta)=\sum_{k\ge1}r^k\cos(k\theta)/k
\]
is absolutely convergent at each fixed r<1. The identity
\[
 |1-r e^{i\theta}|^2=\delta^2+4r\sin^2(\theta/2)
\]
and (2/pi)t<=sin t<=t for 0<=t<=pi/2 give uniform comparability to (delta+rho)^2. Thus f_r differs from -log(delta+rho) by a uniformly bounded function. We show the latter has uniform mean oscillation on every arc I of positive length L<=2pi. Let a=inf_I rho. If a>=L, the distance is 1-Lipschitz and rho lies between a and a+L; its logarithm oscillates by at most log 2. If a<L, then rho<=2L. Subtract the constant log(delta+L) from log(delta+rho). The positive difference is bounded by log 2. Its negative part is at most log^+(L/rho) because (delta+L)/(delta+rho)<=L/rho when 0<rho<=L. The integral of this over I is at most 2 integral_0^L log(L/t) dt=2L, by the circular distance coordinate (if L>pi, truncate at pi, which only decreases the integral). Therefore in either case the mean absolute deviation from a chosen constant is bounded, and mean deviation from the arc average is at most twice that. The source's norm Definition 5.1 includes the global mean, zero for f_r. Theorem 6.4 transfers this uniform bound to BMOH. All G_r are smooth, hence also VMOH; no limiting singular function is used.

### Lower Besov bound

Use the allowed base-2 cutoff in the BMO paper Definition 3.1; select a fixed nonnegative smooth phi supported in [1/2,2] and >=c_0>0 on [2^(-2/3),2^(2/3)]. Such a cutoff exists, and the source's Besov space uses the standard cutoff-independent norm. For j>=2 put M=2^(j-1), an even integer. The spectral block on the circle is
\[
 h_{M,r}(\theta)=\sum_{k\ge1}\phi(k/M)r^k\cos(k\theta)/k.
\]
If M<=1/(4delta), Bernoulli gives r^k=(1-delta)^k>=1-k delta>=1/2 for all k<=2M. On |theta|<=1/(4M), every term of the nonnegative cutoff has cos(k theta)>=1/2. In particular the M/2 integers k=M,...,3M/2-1 are in the strictly positive cutoff interval, and each summand is >=c_0/(8M). The complete block is >=c_0/16 on an arc of length 1/(2M). This proves ||h_{M,r}||_tau^tau>=c_tau/M for all tau>0, with no triangle inequality needed. Since s tau=1, its contribution (2^(js)||h||_tau)^tau is >=2c_tau. The number of such dyadic M grows like log(1/delta), so the Besov norm to power tau grows at least that fast. Theorem 6.2 transfers the boundary bound to the harmonic norm. This alone proves the disproof.

### Matching upper bound

For completeness the divergence order is sharp for this family. Let t=-log r, comparable to delta when r>=1/2. For M>=1 define the smooth function a(x)=phi(x/M)e^(-tx)/x on positive x, extended by zero off its support [M/2,2M]. For any fixed nonnegative integer L, differentiation gives
\[
 \sup |a^{(L)}|\le C_L M^{-1-L}(1+tM)^L e^{-tM/2}
 \le C'_L M^{-1-L}e^{-tM/4}.
\]
The trivial bound on the finite Fourier sum is C e^(-tM/4). L-fold summation by parts on Z, with finite differences represented as integrals of a^(L) over unit cubes, gives
\[
 |e^{i\theta}-1|^L\left|\sum_k a(k)e^{ik\theta}\right|
 \le \sum_k|\Delta^L a(k)|\le C_L M^{-L}e^{-tM/4}.
\]
There are O_L(M) nonzero differences, including at the support endpoints. Since |e^{i theta}-1| is comparable to rho, the real-part block obeys
\[
 |h_{M,r}(\theta)|\le C_L e^{-tM/4}(1+M\rho)^{-L}.
\]
Choose L tau>1 and integrate to get ||h||_tau^tau<=C M^{-1}e^(-tau tM/4). The zero degree vanishes. Summing the weighted dyadic blocks at the critical exponent gives <=C sum_{M=1,2,4,...} e^(-tau tM/4)=O(1+log(1/t)); the tail above 1/t is uniformly bounded by a geometric-majorized double-exponential sum. This proves the matching order.

For contrast, the *same single-pole family* has uniformly bounded Hardy critical Besov norm when 1/tau=s+1/p, p finite: the block power bound is C M^(-tau/p)e^(-tau tM/4), which is summable. Its Hardy norm is uniformly bounded as well by the integrable logarithm bound. This family does not settle the planar Hardy conjecture.

## 2. Higher dimensions: all poles may cluster arbitrarily close to any prescribed exterior point

**Theorem.** Fix d>=3, s,tau>0, a unit vector e, a radius R_0>1, and any sequence of positive radii eps_n. For all sufficiently large n there are n-term Newtonian sums with real coefficients, all distinct poles on the ray R e inside distance eps_n of R_0 e, whose harmonic supremum stays <=C independent of n and whose harmonic Besov norm is >=c n^s. Thus neither sending the poles to infinity nor approaching the boundary is necessary. It remains false on a compact prescribed radial interval with nonempty interior. The constants may depend on the fixed R_0,d,s,tau but not on n or eps_n.

Set a=(R_0+R_0^(-1))/2>1 and lambda=(d-2)/2. For u=e dot xi in [-1,1], set
\[
 v=(au-1)/(a-u),\qquad w=(a-u)^{-\lambda},\qquad
 F_m(\xi)=w T_m(v).
\]
The map v carries [-1,1] increasingly onto itself: 1+v=(a-1)(1+u)/(a-u), 1-v=(a+1)(1-u)/(a-u), v'=(a^2-1)/(a-u)^2>0. Thus F_m is uniformly bounded. In angular coordinates u=cos theta, put h=arccos v. The displayed identities give
\[
 h(\theta)=2\arctan\left(\sqrt{(a+1)/(a-1)}\tan(\theta/2)\right)
\]
with continuous endpoint values 0,pi. Its derivative equals C/(cos^2(theta/2)+C^2 sin^2(theta/2)) with C=sqrt((a+1)/(a-1)), so h' is bounded above and below by positive constants and h'' bounded. The weight W(theta)=w(cos theta) is positive bounded above/below, W' is O(sin theta), and W'' bounded.

Write F_m(theta)=W(theta)cos(mh(theta)). On [pi/4,3pi/4], the L2 norm of W h' sin(mh) in spherical measure is bounded below for all large m: change variable to h, use the fixed positive length interval and integral sin^2(mh)>=length/2-1/(2m). Since W'cos(mh) has bounded norm, the reverse L2 triangle inequality on this band yields ||grad_S F_m||_2>=c m for large m. Also F_m'' is O(m^2) uniformly. The spherical Laplacian on axial functions is F_m''+(d-2)cot(theta)F_m'; its second term is O(m^2) uniformly including near endpoints, because W'=O(sin theta), |sin(mh)|<=m min(h,pi-h), h is bi-Lipschitz on [0,pi], and |cot theta|min(theta,pi-theta) is bounded. The functions are smooth on the sphere as compositions in u, so the endpoint estimates extend. Consequently
\[
 \|F_m\|_2^2\le C,\quad \|\nabla_S F_m\|_2^2\ge c m^2,\quad
 \|\Delta_S F_m\|_2^2\le C' m^4.
\]
For eigenvalues l_k=k(k+d-2) and spectral masses b_k=||P_k F_m||_2^2, integration by parts and Parseval express these as sums b_k, l_k b_k, l_k^2 b_k. For sufficiently small fixed eta>0 and large fixed A, the energy below eta*m is <=2 eta^2 C m^2 and the energy above A*m is <=(A*m)^(-2) C' m^4. Choose them so each is less than c m^2/4. The middle band therefore carries energy >=c m^2/2 and eigenvalues there <=(A^2+(d-2)A)m^2 for m>=1. Its L2 mass is uniformly positive. Exactly as in the independent A42 review, finitely many comparable dyadic blocks cover this band with positive cutoff, and smooth spectral localization gives bounded block supremum. One block at scale comparable to m has L^tau norm bounded below, hence Besov norm >=c m^s for all tau>0.

It remains to realize these weighted polynomials with actual clustered exterior poles. Since v=(a^2-1)/(a-u)-a, the function F_m is a linear combination of (a-u)^(-lambda-k), 0<=k<=m. For K_b(u)=(b-u)^(-lambda),
\[
 \partial_b^kK_b(u)|_{b=a}=(-1)^k(\lambda)_k(a-u)^{-\lambda-k}.
\]
All coefficients are nonzero. For fixed m, approximate every derivative using forward differences at the same m+1 nodes b_i=a+i h, i=0,...,m, with h>0 tending to zero. The integral formula for finite differences and uniform continuity on the compact u interval show uniform convergence of their linear combination to F_m. The corresponding physical radii R_i=b_i+sqrt(b_i^2-1)>1 are distinct for h>0 and approach R_0. Since |xi-R_i e|^2=2R_i(b_i-u), each K_b_i is the boundary trace of a scalar multiple of the Newtonian dictionary element, with coefficient (2R_i)^lambda. Pick h strictly positive small enough to preserve the one selected block (using its bounded L-infinity operator norm), keep the supremum bounded, and place all radii within eps_n of R_0. The maximum principle and norm equivalences finish as in A42. No coefficient bound is claimed; cancellation is essential.

## 3. Evidence and limits

Both original questions and the norm equivalences are explicitly in the source papers linked in the dossier. The BMO final journal introduction retains d=2 and the unrestricted exterior-pole logarithmic dictionary. The planar BMO obstruction uses ordinary Fourier series, independent of A42's Chebyshev proof. The higher-dimensional clustered theorem is a strengthening derived from the exact pole-coordinate jet and three spectral moments; independent review pending. Scoped searches for Ivanov/Petrushev, both arXiv identifiers, logarithmic kernel Bernstein/BMO counterexamples and clustered Newtonian disproofs revealed no prior resolution on 2026-12-12. Classical logarithm BMO and Chebyshev identities are not asserted novel; priority concerns the stated original conjectures and these conclusions.

Supporting [Lean](../sims/PlanarNewtonian52.lean) checks rational Bernoulli for every natural k, the radial window and exact per-term lower bound, and the fixed-pole Möbius algebra. Lean 4.36.0-rc2 Std-only, eight named axioms reports all standard-only; analytic bounds above remain ordinary mathematics. No new original count: the planar theorem strengthens the same BMO original, and the clustered theorem strengthens both A42 originals. Planar Hardy and optimal replacement upper exponent in d>=3 remain open in this dossier.
