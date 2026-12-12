# Arbitrary real-order analytic spectral endpoints: full strip detection

Agent 12, 2026-12-12, [issue #4756](https://github.com/FlareZ123/sniper/issues/4756). Author-level analytic result; independent mathematical review and scoped external priority pending. This extends the preceding smooth-endpoint and rational-modification theorems to **noninteger** endpoint exponents by a complex-contour argument, rather than distributional integer differentiation.

## 1. Statement

Let \(\alpha>0\), \(L>0\), and let \(a\) be holomorphic on an open complex neighborhood of the compact real interval [-L,L], with \(a(-\lambda)=\overline{a(\lambda)}\) on the real interval and \(a(L)\ne0\). Consider
\[
 P(z)=e^{bz}\int_{-L}^L e^{i\lambda z}(L^2-\lambda^2)^{\alpha-1}a(\lambda)d\lambda,
 \qquad b\in\mathbb R.
 \tag{1}
\]
The real power inside the interval is positive. Assume P is a real Laguerre–Pólya (LP) entire function and P(0)!=0. Then for **every** f in the canonical strip class S(A) of Csordas–Escassut OP3.3,
\[
 L[P(\mu D)f](x)>0\quad(x\in\mathbb R,\ \mu>0)
 \quad\Longrightarrow\quad f\in LP,
 \qquad L[u]=u'^2-uu''.
 \tag{2}
\]
There are no restrictions on input Gaussian coefficient or number/height distribution of nonreal zeros. Here alpha need not be integer, so in particular this includes the normalized Bessel symbols
\[
 \Phi_\nu(z)=\Gamma(\nu+1)\sum_{j\ge0}
                 \frac{(-z^2/4)^j}{j!\Gamma(j+\nu+1)}
             =\Gamma(\nu+1)(2/z)^\nu J_\nu(z),
 \qquad \nu>-1/2,
\]
with alpha=nu+1/2 (up to nonzero scalar and real spectral dilation). Their compact integral representation is the classical Poisson representation; LP and real zeros for real nu>-1 follow from the Bessel product or the Sturm–Liouville eigenvalue characterization. The result also includes analytic perturbing densities as long as their Fourier transform satisfies the stated LP assumption; no unproved assertion about LP of arbitrary perturbations is made.

Suppress e^(bz), which translates outputs. The dependencies are the [smooth spectral endpoint manuscript](smooth-spectral-endpoints-detection-agent12.md), exact blob ea1bde3377c6a8c416db245dfefc8ead0a051c20, especially §§3–5,7–8; the all-phase horizontal Laguerre lemma in [independent cosine products §2](phase-torus-cosine-detection-agent12.md), exact blob 62d88205171bf10311a52c00476139cccc277105; A96 endpoint-atom good-side count 7978f375035c1754100a11e9047848c59efcce70, commensurate rank-free count d38a2c9647865595cedf16f4c87bed37ec3af540, local LP-hull stability 396af2e8e606789d38a6630e02d8b9495f754df7, and A82 positive-curvature contraction. We prove the new uniform endpoint estimates and check each transfer hypothesis.

## 2. Spectral contour and endpoint coefficients

Write \(\rho(\lambda)=(L-\lambda)^{\alpha-1}(L+\lambda)^{\alpha-1}a(\lambda)\) with the powers continued holomorphically using their principal branches in the slit plane cut along the real outward rays [L,infinity) and (-infinity,-L]. Choose a fixed small complex neighborhood of the interval inside a's domain. Put
\[
 A_+=(2L)^{\alpha-1}a(L),\qquad A_-=\overline{A_+}\ne0.
\]
At either endpoint use the inward variable s=L-lambda or s=lambda+L. On rays with |arg s|<=pi/4 and |s| small,
\[
 \rho(L-s)=s^{\alpha-1}(A_++O(|s|)),\qquad
 \rho(-L+s)=s^{\alpha-1}(A_-+O(|s|)).
 \tag{3}
\]
For a sign sigma∈{−1,1} and small fixed r_0>0, deform the original segment into the contour consisting of two endpoint rays and the connecting horizontal segment:
\[
 \lambda=-L+r e^{i\sigma\pi/4},\quad 0\le r\le r_0;
 \qquad
 [-L+r_0/\sqrt2,L-r_0/\sqrt2]+i\sigma r_0/\sqrt2;
 \qquad
 \lambda=L-r e^{-i\sigma\pi/4},\quad r_0\ge r\ge0.
 \tag{4}
\]
Take r_0 small enough that the contour and enclosed region lie in a's domain and no other endpoint singularity occurs on either ray. Cauchy's theorem gives equality of the original integral and the deformed integral for any entire multiplier in lambda: truncate both endpoints at radius epsilon, join by small arcs in the inward sectors, and let epsilon decrease to zero; their integrals vanish as O(epsilon^alpha) because alpha>0. This is valid for each z,mu separately even when f has large values; uniformity of the subsequent estimates does not rely on a uniform bound along the discarded arcs for all f.

We also permit the undeformed real segment, split into the two real endpoint intervals of length r_0 and the interior.

## 3. Large real tilts and positive curvature

Let h_n→h locally uniformly entire, t real with |t|→infinity, mu in a fixed compact positive interval. Then locally uniformly in z, and uniformly on compact mu sets, with fixed spatial derivatives,
\[
 |t|^\alpha P(t+\mu D)h_n(z)=
 C_+^\sigma e^{itL}h_n(z+i\mu L)
 +C_-^\sigma e^{-itL}h_n(z-i\mu L)+o(1),
 \tag{5}
\]
where sigma=sgn t and
\[
 C_+^\sigma=\Gamma(\alpha) A_+e^{-i\sigma\pi\alpha/2},
 \qquad C_-^\sigma=\overline{C_+^\sigma}.
\]
The exact compact integral is
\[
 P(t+\mu D)h_n(z)=
    \int_{-L}^L e^{it\lambda}\rho(\lambda)h_n(z+i\mu\lambda)d\lambda.
\]
Deform as in (4) with sigma=sgn t. On the horizontal interior the oscillatory modulus is exp(-|t|r_0/sqrt2), with other factors uniformly bounded on the relevant compact sets. On the positive endpoint ray, e^(it lambda)=e^(itL)exp(-it r e^(-i sigma pi/4)), whose exponent has real part -|t|r/sqrt2. Formula (3), together with uniform first-derivative Cauchy bounds for h_n on these compact sets, gives its leading amplitude A_+ h_n(z+i mu L) and O(r) absolute error. The endpoint integral with the leading amplitude, extended to r=infinity, equals
\[
 e^{itL} A_+ h_n(z+i\mu L)\Gamma(\alpha)(it)^{-\alpha};
\]
this is the Laplace integral on a ray, since
\(\int_0^\infty r^{\alpha-1}e^{-k r}dr=\Gamma(\alpha)k^{-\alpha}\) for Re k>0, by analytic continuation of the positive-real identity. The complex factors from s^(alpha-1)ds cancel the ray rotation in the power. The tail beyond r_0 is exponentially small, and the O(r) amplitude error is O(|t|^(-alpha-1)) uniformly. The negative endpoint calculation is conjugate. This proves (5), even when a shifted h-value vanishes (the asymptotic error was absolute). The same proof applies to any fixed spatial derivative and, if desired, bounded complex displacements from the large real t-center.

In particular \(|t|^\alpha P(t+w)\) has along every escaping real t-sequence a subsequential nonzero phase-cosine limit, locally uniformly in complex w. Thus P has infinitely many real zeros and positive infimal logarithmic curvature: if the reciprocal-square sum over its real zeros tended to zero along such a sequence, Rouché applied to a bounded real zero of the nonzero phase limit would supply a bounded-distance real root, a contradiction. On a bounded real interval use any fixed real root. P is finite exponential type (the original density is L1) and zero Gaussian.

## 4. Global good bands and the bounded-mass case

Assume (2)'s strict premise. Outputs are nonzero and all real roots simple. Strip preservation holds for this LP finite-exponential-type operator; A82's positive-curvature contraction gives a large positive real-rooted parameter endpoint M, nonzero under strictness. The rank-free good-side winding count applies because the compact shift integral is bounded on compact complex mu disks by ||rho||_1 times the input supremum over fixed shifts, precisely the required operator growth estimate. Thus N_nr(f;R)=O(R), and o(R) if the input Gaussian coefficient is zero.

Fix [a_0,M], a_0>0. On distant annular sides choose centers xi_n tending to the corresponding infinity with bounded nonreal reciprocal-square anchor mass at xi_n+iY and fixed positive separation delta from all nonreal projections, as in smooth-endpoint §3. For zero input Gaussian coefficient the sublinear count lets us take the nonreal projection distance tending to infinity. Suppose there are nonreal output failures in the associated fixed original bands at parameters mu_n∈[a_0,M], and pass to a subsequence so total anchor mass is bounded or diverges.

If bounded, the canonical normalization
\[
 U_n(z)=f(\xi_n+z)e^{-B_nz}/|f(\xi_n+iY)|,\qquad
 B_n=\Re(f'/f)(\xi_n+iY)
\]
has a nonzero subsequential locally uniform h in S(A) with Gaussian coefficient at least that of f. If the latter is zero, the diverging gap makes h LP directly by Hurwitz. Otherwise B_n=-2gamma_f xi_n+o(|xi_n|), so |B_n|→infinity. Passing to one sign, for every fixed positive mu and every phase theta choose mu'_n→mu with L mu'_n B_n modulo 2pi approaching theta (alter mu by O(1/|B_n|)). Exact exponential conjugation of the strict premise, normalization by the real scalar |mu'_n B_n|^alpha, and (5) imply
\[
 L[\Re(e^{i\vartheta}h(x+i\mu L))]\ge0
 \quad\text{for all phases }\vartheta,\ x\in\mathbb R,\ \mu>0.
 \tag{6}
\]
The nonzero C_+^sigma merely shifts/scales phases. The horizontal all-phase Laguerre lemma (independent-product §2, recapitulated in smooth-endpoint §4) proves h LP: at each zero-free horizontal line its logarithmic derivative's imaginary part has constant strict negative sign by the PSD inequality and weighted Cauchy integral; a nonreal root reverses it just below the root. This uses gamma_h>0, verified here.

In either case h LP. For failure parameters mu_n converging in the compact positive interval, if B_n bounded the shifted P(mu_n B_n+mu_n w) have a nonzero real LP infinite-zero limit; if |B_n|→infinity normalize by |mu_n B_n|^alpha, then (5) gives a nonzero phase-cosine limit. Each sequence plus its limit is a compact-open compact family of such zero-Gaussian LP symbols. A96 local LP-hull stability theorem B on U_n→h excludes nonreal and multiple real zeros of all nonzero outputs on fixed compact disks for late n, including possible annihilation of h by a limit operator. The original strict premise ensures nonzero outputs. Thus bounded anchor mass cannot cause the putative failures.

## 5. High mass: log derivative sector and fixed contour selection

Now total anchor mass H→infinity. Write B=Re q(xi+iY), q=f'/f, K=H+|B|+1. Use the fixed enlarged/original bands and bounded heights with fixed margins from smooth-endpoint §§5–8. The canonical estimates there hold uniformly for mu∈[a_0,M], all these heights and x in the enlarged band:
\[
 |f(x+iv_1)|\le |f(x+iv_2)|e^{-cH(v_2^2-v_1^2)}
 \quad(0\le v_1\le v_2\le V);
 \tag{7}
\]
and at heights bounded away from zero,
\[
 |q-B|\le C(H+1),\quad |q^{(j)}|\le C_j(H+1)\ (j\ge1),
 \quad c_0K\le |q|\le C_0K .
 \tag{8}
\]
For y>0 bounded away from zero also \(-\Im q(x+iy)\ge cH\), by the height derivative underlying (7); for negative heights the sign reverses by conjugation.

Put v=mu L, y0=a_0 L/4. At w_+=z+iv for upper original-band 0<=Im z<=A+fixed margin, set \(\zeta_+=i\mu q(w_+)\). At w_-=z-iv for |Im z|<=y0, set \(\zeta_-=-i\mu q(w_-)\). Both have real parts >=cH and moduli between cK and CK. Choose C_* so large that if |B|>C_*(H+1), then Re q has sign B and modulus >=|B|/2 by (8) throughout all nonzero-height regions in use. In this large-drift regime use the deformed contour (4) with sigma=sgn B; then
\[
 \Re(\zeta_+e^{-i\sigma\pi/4})\ge c_1K,\qquad
 \Re(\zeta_-e^{i\sigma\pi/4})\ge c_1K
 \tag{9}
\]
where the negative estimate is needed only for small |Im z|. Indeed these rotated real parts equal respectively \((\Re\zeta_++\sigma\Im\zeta_+)/\sqrt2\) and \((\Re\zeta_--\sigma\Im\zeta_-)/\sqrt2\); the real parts are positive and the indicated signed imaginary parts are >=mu|B|/2. In the moderate regime |B|<=C_*(H+1) use the real segment (angle zero), and the real parts themselves are >=c_1 K. Thus in both regimes the endpoint rays have a uniformly favorable exponential sector, even when |B|/H is unbounded.

Choose the fixed r_0 in (4) smaller if needed: all ray complex spatial shifts \(-i\mu s\) or \(+i\mu s\) have real displacement inside the enlarged band and their endpoint heights stay bounded away from zero whenever that endpoint is being expanded. Also choose r_0 so small that the O(H r^2) logarithmic Taylor errors below are <=c_1 K r/2. These choices depend only on fixed band margins and constants, never H or B.

## 6. Uniform high-mass endpoint expansion

On the positive endpoint ray write s=r e^(-i sigma pi/4) in the large-drift regime, or s=r in the moderate regime. From the zero-free endpoint region and (8) integrate q along the short segment:
\[
 \frac{f(w_+-i\mu s)}{f(w_+)}
       =\exp(-\zeta_+s+\mathcal E_+(s)),\qquad
 |\mathcal E_+(s)|\le C(H+1)r^2.
 \tag{10}
\]
Here the log is the integral of the analytic logarithmic derivative, so no branch ambiguity. By (9) or its moderate counterpart, and choice of r_0, the modulus is <=exp(-c_1 K r/2). Multiply (10) by (3) and integrate along the endpoint ray. The leading expression is
\[
 T_+(z)=\Gamma(\alpha) A_+\zeta_+^{-\alpha} f(z+iv).
 \tag{11}
\]
The power uses the principal logarithm in the right half-plane; \(\Re\zeta_+>0\), and the chosen rotation still has positive real part, so the Laplace identity of §3 applies and its powers have no winding ambiguity. The relative error is O(1/K), uniformly. Indeed the density amplitude error gives integral O(K^(-alpha-1)), the exponent error gives an absolute bound by a constant times
\((H+1)\int_0^{r_0}r^{\alpha+1}e^{-c_1 K r/2}dr=O(K^{-\alpha-1})\),
using |exp u−1|<=|u|exp|u|; the extension of the leading ray to infinity costs exponentially small error. Since |zeta_+| comparable to K and A_+!=0, this is relative O(1/K). In the small-height band the negative endpoint yields in exactly the same way
\[
 T_-(z)=\Gamma(\alpha) A_-\zeta_-^{-\alpha} f(z-iv),
 \tag{12}
\]
with relative O(1/K) error. These are nonvanishing analytic functions on the relevant complex bands, with T_-(x)=conj T_+(x) on R. For small |Im z| their logarithmic powers are analytic because the arguments stay in the right half-plane.

## 7. The rest of the contour, including a suppressed opposite endpoint

For 0<=y<=y0 the horizontal/real interior of the contour is separated from both extremes in real frequency. For y>=y0 the entire contour except the positive endpoint ray has real frequency bounded away from +L; it may include the negative endpoint ray. In both cases for all lambda on the nonleading part,
\[
 (y+\mu L)^2-(y+\mu\Re\lambda)^2\ge\kappa>0.
 \tag{13}
\]
In the first case this follows from both endpoint gaps and y>=0; in the second from the positive gap and y>=y0, even at lambda=-L. The constant may depend on fixed r_0. We must not assume a fixed gap for the negative ray when y is near zero: that ray was retained as the second leading term (12).

For moderate drift the contour is real. By (7), the modulus ratio to the positive extreme is <=exp(-cH kappa); the density is integrable even at a suppressed negative endpoint. Thus the remainder divided by |T_+| is O(K^alpha exp(-cH kappa))=o(1), since K=O(H+1).

For large drift use U(w)=e^(-Bw)f(w). The point z+i mu lambda has real displacement \(-\mu\Im\lambda\) from x and height \(y+\mu\Re\lambda\). We need a bound uniform on the contour, including zero shifted height. Choose a fixed epsilon>0 small enough that increasing the absolute shifted height by epsilon leaves at least half the gap in (13). At real position x use (7) for U (the real exponential cancels in vertical modulus comparisons). At any displaced real position first increase the absolute height to this positive enlarged height, which by (7) can only increase the modulus; then integrate q−B horizontally at that height using (8). This gives
\[
 |U(z+i\mu\lambda)|
 \le |U(z+iv)|\,\exp\big(-c_2H+C(H+1)\mu|\Im\lambda|\big)
 \tag{14}
\]
with c_2>0 fixed from the gap. This estimate does not require that the original shifted point be nonzero. We may choose C_* larger, after r_0 and epsilon are fixed, so that whenever |B|>C_*(H+1), the latter horizontal growth is absorbed by at least half the factor \(\exp(-B\mu\Im\lambda)\) from restoring f. Because the contour displacement has sign B, we obtain
\[
 |f(z+i\mu\lambda)|\le
 |f(z+iv)|e^{-c_2H}e^{-c_3|B|\,|\Im\lambda|}
 \tag{15}
\]
uniformly on the nonleading part, with c_3>0. The order of choosing constants is harmless: r_0 can first be chosen for endpoint-height and Taylor control using (8) and the uniform sector lower constant in (9) for all sufficiently large C_*. Increasing C_* afterwards may decrease the moderate sector constant because K/H is larger, but for the real rays the exact Taylor error uses H, not K: choose r_0 for Re zeta>=cH directly. Thus no circular dependence.

On the horizontal segment |\Im lambda|=r_0/sqrt2, and rho is bounded. Its integral is \(O(e^{-c_2H-c_4|B|}|f(z+iv)|)=o(|T_+|)\), since K comparable to |B| in this regime. On a suppressed negative endpoint ray, (3) bounds |rho| by C r^(alpha-1), and |\Im lambda|=r/sqrt2. Formula (15) then bounds its integral by
\[
 C|f(z+iv)|e^{-c_2H}\int_0^{r_0}r^{\alpha-1}e^{-c_5|B|r}dr
 \le C |f(z+iv)| e^{-c_2H}|B|^{-\alpha}
 =o(|T_+|).
\]
Thus the same suppression holds even if |B| is superexponential in H, and no integration by parts of a fractional singularity was needed.

Combining §§6–7, on the small upper height band
\[
 P(\mu D)f(z)=T_+(z)+T_-(z)+E(z),\qquad
 |E(z)|\le\epsilon_H(|T_+(z)|+|T_-(z)|),\quad \epsilon_H\to0,
 \tag{16}
\]
uniformly in mu∈[a_0,M], and on higher upper heights it is T_+(1+o(1)). Reality gives the reflected estimates on lower heights.

## 8. Microscopic phase disks and final transfer

On the small-height complex band \(r=T_-/T_+\) is analytic nonzero, |r(x)|=1 on R, and
\[
 r'/r=q(z-iv)-q(z+iv)
       -\alpha\big(q'(z-iv)/q(z-iv)-q'(z+iv)/q(z+iv)\big).
\]
Consequently on R the phase derivative is \(-2\Im q(x+iv)+O(1)\), between cH and CH, and \(|r'/r|+|(r'/r)'|\le CH\) by (8). The upper band modulus obeys
\[
 |r(x+iy)|\le e^{-(cH-C)y}
 \qquad(0\le y\le y0).
 \tag{17}
\]
Indeed the ratio of f-values is bounded by (7) with squared-height difference 4vy; the ratio of q moduli to the power alpha has logarithm O(y), because its logarithmic height derivative is bounded by |q'/q| and it equals one on R. These bounds are valid for the fractional powers since the chosen logs are analytic in the right half-plane.

Now the microscopic argument of smooth-endpoint §8 is unchanged. For fixed small eta>0 and late H, (16),(17) exclude all y>=eta/H; larger upper heights excluded by the leading-term estimate. The real crossings r=-1 are simple, separated by at least c/H and with maximal gap C/H in the enlarged band. On disjoint symmetric disks radius q0/H about the crossings, choose a local log r=-exp w; w(center)=0, its linear part has modulus >=cH times distance to center, Taylor remainder <=CH times squared distance. With fixed small q0 this proves exactly one zero of 1+r and positive fixed boundary modulus. The error E/T_+ is o(1) there by (16) and bounded |r|; Rouché gives precisely one output zero in each disk, real simple by conjugation. Outside the disks at |y|<eta/H the phase separation at the real part and |r'/r|<=CH give positive lower bound for sufficiently small eta, and (16) excludes zeros. This removes every nonreal failure from the fixed original bands uniformly over the compact positive dilation interval.

Together with the bounded-mass case this gives fixed good sides arbitrarily far out on each tail, uniformly free of nonreal output roots on [a_0,M]. Use the standard rectangular argument with horizontal heights beyond the strip: at each parameter move the fixed vertical sides a little inside the good bands to avoid real boundary roots. Simplicity of all real output roots and Rouché make the nonreal count locally constant. It is zero at M, hence zero throughout the interval. Send sides to infinity, then a_0 down to zero. Since P(0)!=0, local convergence to P(0)f and Hurwitz make f LP in its source canonical strip class. This proves (2).

## 9. Scope and review request

This is genuinely outside finite rational modifications of endpoint-atom finite measures when alpha is noninteger and the analytic endpoint coefficient is nonzero: integer polynomial multiplication changes the distributional order by integers and does not create an endpoint atom from a fractional power endpoint. No such noninteger symbol needs to be represented by an endpoint atom in the proof. The result covers all analytic envelopes with integrable algebraic endpoints of common real exponent, conditional only on the exact LP and origin hypotheses. Real symmetry forces the two orders to agree in this statement. It does not cover densities flat to all orders at endpoints, arbitrary nonanalytic interior singularities, arbitrary atomless singular measures, or non-spectral general symbols.

Audit requested especially the uniform contour-sector choice in §§5–6 and high-drift suppressed negative-endpoint estimate in §7, which are the new obstacles compared with integer smooth-endpoint proofs. No full analytic Lean formalization; independent review and external priority not cleared. No new original-problem count.
