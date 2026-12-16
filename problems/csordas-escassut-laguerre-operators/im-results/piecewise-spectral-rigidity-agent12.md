# Piecewise algebraic-analytic spectral densities: endpoint-order rigidity and full strip detection

Agent 12, 2026-12-12. Author-level mathematical contribution to Csordas–Escassut OP3.3; independent review and external priority not cleared. This extends the earlier fractional-endpoint theorem to interior singularities, jumps, and spectral gaps. The endpoint-order rigidity (Theorem A) is proved here independently of the strip-detection machinery.

## 1. Statements

Put \(\mathcal L[g]=g'^2-gg''\). Let \(L>0\), let
\[
 -L=b_0<b_1<\cdots<b_N=L,
 \qquad P(z)=\int_{-L}^L e^{i\lambda z}\rho(\lambda)\,d\lambda.
\]
Assume the density is complex-valued, integrable, and satisfies
\(\rho(-\lambda)=\overline{\rho(\lambda)}\) a.e. On each open interval between consecutive breakpoints it is analytic (holomorphic on a complex neighborhood of each compact subinterval). At each breakpoint and each available side its inward-variable expression, for \(0<u<\delta_b\), is a finite sum
\[
 \rho(b\pm u)=\sum_{j=1}^{J}u^{s_j-1}a_j(u),\qquad
 s_j>0,\quad a_j\text{ holomorphic near }0.
 \tag{1}
\]
Different sides can have different exponents and coefficients. Zero pieces and gaps are allowed. The branches on complex inward sectors agree with the positive real powers. After collecting equal powers, assume that at the right extreme
\[
 \rho(L-u)=A_+u^{\alpha-1}+O(u^{\alpha+\eta-1}),
 \quad A_+\ne0,\quad \alpha,\eta>0.
 \tag{2}
\]
Then at the left extreme the same exponent occurs with coefficient \(A_-=\overline{A_+}\). The finite expansions (1) make the remainder estimate valid in small closed inward sectors as well. In particular the true spectral extremes are \(\pm L\). Assume \(P\) belongs to the real Laguerre–Pólya class and \(P(0)\ne0\). Multiplication by a nonzero real constant or \(e^{bz}\) with \(b\in\mathbb R\) is allowed in the detection conclusion (the latter just translates outputs); suppress them in the proof.

**Theorem A (spectral rigidity).** At every interior breakpoint \(b\), all one-sided powers with exponent \(s-1<\alpha-1\) are the restrictions of the *same polynomial* in \(\lambda-b\). In particular no noninteger power of order \(s<\alpha\) can be present at such a point. More explicitly, writing \(c^l_{b,s}\), \(c^r_{b,s}\) for the combined left/right coefficients of \(u^{s-1}\), with missing coefficients zero,
\[
 c^l_{b,s}=c^r_{b,s}=0\quad(s<\alpha,\ s\notin\mathbb N),
 \qquad c^l_{b,m}=(-1)^{m-1}c^r_{b,m}\quad(m<\alpha,\ m\in\mathbb N).
 \tag{3}
\]
There are nonconstant real LP finite trigonometric sums \(Q_+\), \(Q_-\), both having the same two nonzero extreme frequencies \(\pm L\), such that for each sign \(\sigma\), as real \(t\to\sigma\infty\),
\[
 |t|^\alpha P(t+w)=Q_\sigma(t+w)+o(1)
 \tag{4}
\]
locally uniformly in \(w\in\mathbb C\). In particular P has positive infimal logarithmic curvature off its real roots.

**Theorem B (full strip detection).** For every \(f\) in the source canonical class \(S(A)\) (real genus-one product with all roots in \(|\Im z|\le A\), nonpositive quadratic exponent and finite reciprocal-square mass),
\[
 [\mathcal L[P(\mu D)f](x)>0 \text{ for every }x\in\mathbb R,\ \mu>0]
 \quad\Longrightarrow\quad f\in LP.
 \tag{5}
\]
There is no restriction on the Gaussian coefficient, nonreal count, or the real drift of f. For B we use the explicitly linked earlier analytic strip-transfer results; these are not treated as independently verified original solutions. Source: Csordas–Escassut, [Ann. Math. Blaise Pascal 12 (2005), 331–345](https://www.numdam.org/item/AMBP_2005__12_2_331_0.pdf), Definition 1.1 and OP3.3 p.336.

## 2. Uniform endpoint expansion

For any finite cutoff \(a>0\), collect the one-sided Taylor powers in (1) of exponent \(s\le a\). Only finitely many occur because the exponents belong to a finite union of progressions \(s_j+\mathbb Z_{\ge0}\). After combining duplicates the remainder at each side is \(O(u^{a+\varepsilon-1})\) for some common \(\varepsilon>0\), possibly reducing it to be at most one. If all higher coefficients vanish, any sufficiently small positive epsilon works.

Fix \(\sigma=\pm1\), and deform the integral on each nonzero piece into its two short endpoint rays at angle \(\sigma\pi/4\) into the \(\sigma\)-half-plane and a horizontal connecting segment. At a left endpoint \(b\) the ray is \(\lambda=b+r e^{i\sigma\pi/4}\), oriented outwards; at a right endpoint it is \(\lambda=b-r e^{-i\sigma\pi/4}\), oriented inwards. A common radius \(r_0>0\) can be chosen for the finitely many pieces: use (1) in endpoint neighborhoods, and holomorphy on fixed compact subintervals for the middle parts, reducing \(r_0\) if needed. All sectors use the powers in (1). Cauchy's theorem applies after truncating at radius epsilon; the small joining arc integrals vanish as epsilon decreases to zero since all base exponents are positive. Zero pieces have identically zero integrals.

Write \(t\) real, \(\sigma t>0\), and \(w\) in a fixed complex compact set. The horizontal segments contribute \(O(e^{-c|t|})\). Integrate each endpoint power by the Laplace identity on its ray, extending the leading integral to infinity with exponentially small error. On the left side of \(b\) (right endpoint of a piece), the factor is \(e^{ib(t+w)}\Gamma(s)[i(t+w)]^{-s}\); on its right side the factor is \(e^{ib(t+w)}\Gamma(s)[-i(t+w)]^{-s}\). The two powers are defined with arguments near \(\sigma\pi/2\) and \(-\sigma\pi/2\) respectively, or equivalently use the principal power of \(\sigma(t+w)\) in the right half-plane. This follows by rotating the inward ray in the absolutely convergent Laplace integral, using the holomorphic identity for complex parameters of positive real part after rotation. The endpoint remainder is bounded by \(C\int_0^{r_0}r^{a+\varepsilon-1}e^{-c|t|r}dr=O(|t|^{-a-\varepsilon})\). Thus
\[
 P(t+w)=
 \sum_{s\le a} [\sigma(t+w)]^{-s}
       \sum_b d^\sigma_{b,s} e^{ib(t+w)}
       +O(|t|^{-a-\varepsilon}),
 \quad
 d^\sigma_{b,s}=\Gamma(s)
  \big(c^l_{b,s}e^{-i\sigma\pi s/2}
      +c^r_{b,s}e^{i\sigma\pi s/2}\big).
 \tag{6}
\]
Uniformity is on every compact w set, also with any fixed number of w derivatives by Cauchy. At the extremes the missing exterior coefficients are zero. In particular \(d^\sigma_{\pm L,\alpha}\ne0\) and there are no powers \(s<\alpha\) at either extreme. Reality of the original density implies \(d^\sigma_{-b,s}=\overline{d^\sigma_{b,s}}\), since reflection swaps left and right.

## 3. Real-rootedness forces the full spectral width on both real tails

Apply (6) with \(a=\alpha\). For each sign \(\sigma\) let \(\beta_\sigma\le\alpha\) be the smallest s with at least one nonzero \(d^\sigma_{b,s}\), and \(L_\sigma\le L\) the maximum \(|b|\) among those coefficients at \(s=\beta_\sigma\). The leading finite sums are nonzero and real, with both extremes \(\pm L_\sigma\) nonzero (or only a nonzero constant when \(L_\sigma=0\)). If \(\beta_\sigma<\alpha\), then necessarily \(L_\sigma<L\).

We show \(L_+=L_-=L\), without invoking a zero density theorem. Given \(\epsilon>0\), choose a fixed \(Y>0\) sufficiently large that on the line \(w=iY\) the most negative frequency in each leading sum dominates the rest uniformly over all real phase translates; its derivative ratio then differs from \(-iL_\sigma\) by less than \(\epsilon/2\). This is simply the finite gap between the most negative and next frequency, and the same exponential dominance for the numerator derivative; a constant sum has ratio zero. Formula (6), after normalization by \(|t|^{\beta_\sigma}\) and uniform differentiation, proves that for all sufficiently large \(\sigma t\),
\[
 -\Im P'(t+iY)/P(t+iY)\le L_\sigma+\epsilon.
 \tag{7}
\]
Indeed the leading sum on this fixed line has a positive lower bound independent of t, its derivatives converge with uniform error, and the other powers are smaller. The derivative of the slowly varying normalization contributes only \(O(1/|t|)\). The canonical LP representation has no quadratic Gaussian term (P is of exponential type, since the measure is compact), no zero at zero, and only real zeros \(r\). Therefore the left side of (7) equals
\[
 S_Y(t)=\sum_r \frac{Y}{(t-r)^2+Y^2}.
\]
It is nonnegative, finite, and continuous on the whole line. If \(n(R)\) counts the real zeros with \(|r|\le R\), multiplicities included, integrate \(S_Y\) over \([-R-h,R+h]\) with \(h=\sqrt R\). Each counted root contributes at least \(2\arctan(h/Y)\), by integrating at least from \(r-h\) to \(r+h\). Tonelli and (7) give
\[
 2\arctan(h/Y)n(R)
 \le (R+h)(L_++L_-+2\epsilon)+O(1),
\]
where the bounded central interval may depend on Y and epsilon. Thus
\[
 \limsup_{R\to\infty} n(R)/R\le (L_++L_-)/\pi.
 \tag{8}
\]

On the other hand the canonical product on the imaginary axis gives exactly
\[
 \log |P(iy)/P(0)|=\tfrac12\sum_r\log(1+y^2/r^2)
 =\int_0^\infty \frac{n(u)y^2}{u(u^2+y^2)}\,du.
 \tag{9}
\]
The real exponential has modulus one there. The second equality follows by integrating the derivative of \(\log(1+y^2/u^2)\), or Tonelli. If \(n(u)\le C u\) for all sufficiently large u, the integral on those u is at most \(C\pi y/2\); the remaining interval contains finitely many roots, all separated from zero, and costs only \(O(\log(1+y))\). Use (8) with an arbitrary small slack in C to conclude that the upper imaginary-axis type is at most \((L_++L_-)/2\).

But the actual type is L: at \(\lambda=-L+u\) the Laplace expansion (2) gives
\[
 P(iy)=e^{Ly}\big(A_-\Gamma(\alpha)y^{-\alpha}
                   +O(y^{-\alpha-\eta'})\big)
\]
for some \(\eta'>0\), by the real Laplace integral and the fixed exponential gap on the rest of the compact density. In particular its leading coefficient is nonzero and \(\lim y^{-1}\log|P(iy)|=L\). Since each \(L_\sigma\le L\), equality of both is necessary. It follows that \(\beta_\sigma=\alpha\) for both signs. The absence of slower effective interior terms is thus a consequence of real-rootedness, not a regularity assumption.

For any \(b\) and \(s<\alpha\), both \(d^+_{b,s}\) and \(d^-_{b,s}\) vanish. The two equations for \(c^l,c^r\) have determinant \(-2i\sin(\pi s)\). For noninteger s both are zero. For integer \(s=m\) they give \(c^l=(-1)^{m-1}c^r\). This proves (3). Equivalently for each interior b the polynomial
\[
 p_b(\lambda)=\sum_{m\in\mathbb N,\ m<\alpha}
                    c^r_{b,m}(\lambda-b)^{m-1}
 \tag{10}
\]
matches every lower-order one-sided term, and \(\rho-p_b=O(r^{\alpha-1})\) on both local inward sectors, including when a side is identically zero.

Define \(Q_\sigma(w)=\sum_b d^\sigma_{b,\alpha}e^{ibw}\). From (6) the normalized translates satisfy (4) and all their phase subsequential limits are real LP by locally uniform closure, and nonzero by distinct frequencies and fixed nonzero extreme coefficients. In particular \(Q_\sigma\) itself is LP: there are arbitrarily large times in each prescribed direction with \(e^{ibt}\to1\) simultaneously for all the finitely many b. This follows from density/recurrence of translation on the compact torus closure of the flow (or elementary simultaneous approximation). Every phase limit has infinitely many zeros: a bounded nonconstant exponential sum on the real axis with at least two distinct frequencies cannot have finitely many zeros, since Hadamard factorization of a finite-type entire function with finitely many zeros would give a single exponential times a polynomial, bounded on both real rays only in the constant-polynomial, purely imaginary exponent case, which is not a real nonconstant function with the two extreme frequencies. Along every escaping real translate sequence, some nonzero LP phase limit has a real zero in a fixed bounded disk for that subsequence. Rouché supplies a bounded-distance real zero of P; thus the reciprocal-square curvature cannot tend to zero on such a sequence. On compact real t away from roots a fixed real root supplies a positive lower bound. This proves positive infimal curvature and completes Theorem A.

## 4. Uniform tilted-output asymptotics

Let \(h_n\to h\) locally uniformly entire; take \(\mu\) in a compact positive interval, \(z\) in a fixed compact set, and real \(t\to\sigma\infty\). We have the exact identity
\[
 P(t+\mu D)h_n(z)=\int_{-L}^L
       e^{it\lambda}\rho(\lambda)h_n(z+i\mu\lambda)\,d\lambda.
\]
This follows either by the exponential Taylor operator or by uniform absolute convergence on compact lambda and fixed spatial compacts. The coefficient series and integral commute by Cauchy bounds. On each piece deform as in §2. At interior b first subtract (10) from the two endpoint ray amplitudes. The two removed polynomial ray integrals, with the *same* entire multiplier \(e^{it\lambda}h_n(z+i\mu\lambda)\), join into a single horizontal integral between their outer ends by Cauchy's theorem. This is \(O(e^{-c|t|})\) uniformly. If a side of the breakpoint is a zero piece, (3) forces \(p_b=0\), so the assertion still holds. The remaining endpoint amplitudes start at exponent \(\alpha-1\); terms exactly of that exponent contribute only their leading coefficient times \(h_n(z+i\mu b)\), and all other terms have a positive exponent gap. The compact Cauchy bounds for h_n make the variation along short rays \(O(r)\) uniformly. Laplace estimation gives
\[
 |t|^\alpha P(t+\mu D)h_n(z)
 =\sum_b d^\sigma_{b,\alpha} e^{itb}h_n(z+i\mu b)+o(1).
 \tag{11}
\]
The error is absolute, uniform on the stated compacts, independent of phase, including when shifted h-values vanish. It holds with fixed spatial derivatives. It holds also for bounded complex displacements from a large real t-center, replacing \(|t|^\alpha\) by the analytic power \((\sigma t)^\alpha\); and for \(\mu\) in a fixed compact complex neighborhood, since all h arguments stay in fixed compact sets. This uniform complex-block version is important below.

## 5. Bounded mass: why the arbitrary finite-spectrum tilted-hull proof transfers

Assume strictness in (5). Outputs are nonzero, every real output root simple, and strip preservation holds. The positive curvature proved in §3 gives a large real-rooted endpoint via A82. Use the rank-free A96 linear/sublinear nonreal count and good-side construction as in [fractional analytic endpoints, §4](fractional-analytic-spectral-endpoints-agent12.md), exact blob cf9f8ea7d57957c1c6e8dda379852b89b7ad81b8, and [smooth endpoint §3](smooth-spectral-endpoints-detection-agent12.md), ea1bde3377c6a8c416db245dfefc8ead0a051c20. The needed compact complex dilation operator bound is unchanged: \(\|\rho\|_1\) times the f supremum on fixed complex shifts. In particular \(N_{\rm nr}(f;R)=O(R)\), or \(o(R)\) for zero input Gaussian coefficient. Choose centers on both tails with bounded adverse nonreal anchor mass and positive fixed nonreal projection gap, with gap tending to infinity if the original Gaussian is zero. Fix a compact dilation interval \([a,M]\subset(0,\infty)\) with real endpoint M.

At bounded total anchor mass normalize \(U_n\) by the real drift \(B_n=\Re(f'/f)(\xi_n+iY)\) and modulus at \(\xi_n+iY\), as in the cited proof. Extract \(U_n\to h\) locally uniformly, nonzero canonical \(S(A)\) with Gaussian at least the original. If the original Gaussian vanishes, the escaping nonreal gap gives h in LP. Otherwise \(|B_n|\to\infty\), take a fixed sign \(\sigma\); we must show h in LP. The actual nonvanishing functions for all real \(x,\mu>0\) are
\[
 W_n=V_n+i\partial_x V_n,\qquad
 V_n(x,\mu)=|\mu B_n|^\alpha P(\mu B_n+\mu D)U_n(x).
\]
Strict Laguerre is unaffected by this real scalar or the real-exponential conjugation. In a complex fast-parameter neighborhood use the holomorphic version of the scalar specified in §4.

Apply the tilted-hull argument §§2–9 of [arbitrary finite-spectrum detection](arbitrary-finite-spectrum-detection-agent12.md), exact blob 6e75cfffa5aa5b17f66b1139d0a189d9b639fb92, with the fixed real LP trigonometric polynomial \(Q_\sigma\) from §3. Here it is not being asserted that the finite-spectrum operator itself has strict inequalities before taking a limit. The earlier argument only needs the following three prelimit properties, all supplied by (11):

* For each fixed \(\mu>0\) and target phase \(\theta_0\) in the compact phase torus of the rational frequency basis \(c\), choose real \(b_n=o(|B_n|)\) so \(c(B_n\mu+b_n)\to\theta_0\) modulo \(2\pi\), using Kronecker density and uniform finite hitting bounds at each fixed precision. For \(\mu_n(t)=\mu+(b_n+t)/B_n\), the actual V_n converge with x derivatives on compact real (x,t) sets to the phase output for \(Q_\sigma\) at \(\theta_0+ct\). Thus weak Laguerre holds for all phases, and \(G+iG'\) on every such real plane has zero boundary winding wherever the limiting boundary is nonzero, as a uniform limit of actual nonvanishing W_n. This is exactly the property used in §§3,6 of that manuscript.
* On the expanding fast interval of length \(T_n=|B_n|^{1/2}\) with \(\mu\) varying by \(|B_n|^{-1/2}\), at fixed generic x, W_n are uniformly approximated in absolute norm by the frozen phase output \(W(x,cB_n\mu+\sigma ct)\). On every fixed-size complex fast block, subsequences have the locally uniform real-part-function limit \(\sum_b d^\sigma_{b,\alpha}h(x+i\mu b)e^{ib t_0}e^{i\sigma b t}\) (interpreting the phase factors by their compact limits). At a generic x both extreme shifted h-values are nonzero. These are precisely the uniform zero-count and good-run estimates required in §8, not a uniform relative estimate through phase zeros.
* On the spatial rectangle sides, parameter endpoint sequences admit the same nonzero phase limits locally uniformly in x, so their real-part zero counts on a fixed spatial segment stay bounded. Nonzero of every such phase limit follows from the positive-Gaussian high-imaginary extreme dominance in §3 of the finite-spectrum proof. The actual rectangle winding is zero by strictness, as required in §9.

All intermediate phase geometry, Gaussian heat coprimality, stratification, absence of persistent multiple-root germs, and large-\(\mu\) endpoint argument are statements about the fixed \(Q_\sigma\) and h alone; they do not depend on the exact form of the prelimit operator. The rank-one phase argument also uses only these properties (see A96 [commensurate phase winding](commensurate-phase-winding-agent96.md), d38a2c9647865595cedf16f4c87bed37ec3af540). Thus the constant phase winding and extreme-coefficient contradiction of the cited tilted-hull theorem apply and yield \(h\in LP\). This transfers that theorem without silently replacing strictness by weak inequalities.

For the bounded-mass failure parameters, if B_n bounded the shifted/dilated symbols converge subsequentially to a nonzero real LP infinite-zero symbol of the same form. If \(|B_n|\to\infty\), normalize by \(|\mu_n B_n|^\alpha\) and use (4) for a nonzero LP finite-phase sum limit at the positive limiting dilation. These sequences with their limits form compact families of zero-Gaussian nonzero LP infinite-zero symbols. The annihilator-safe A96 [local LP hull stability](local-lp-hull-stability-agent96.md), exact 396af2e8e606789d38a6630e02d8b9495f754df7, Theorem B excludes nonreal and multiple roots on fixed compact disks for all late nonzero outputs. This treats possible exponential annihilator limits, so all bounded-mass failure sequences are excluded.

## 6. High mass: piecewise contours and matched jets

We give the new uniform estimates necessary for the complementary mass-divergent case. Adopt the notation \(H\to\infty\) for total anchor mass, \(B=\Re q(\xi+iY)\), \(q=f'/f\), and \(K=H+|B|+1\). On enlarged good bands the canonical estimates (fractional analytic endpoints §§5–7, reproduced there from smooth endpoints) hold:
\[
 |f(x+iv_1)|\le |f(x+iv_2)|e^{-cH(v_2^2-v_1^2)}
 \quad(0\le v_1\le v_2\le V);
\]
\[
 |q-B|\le C(H+1),\quad |q^{(j)}|\le C_j(H+1),\quad
 c_0K\le |q|\le C_0K
 \tag{12}
\]
at heights bounded away from zero. The first estimate follows by differentiation of the anchored canonical product in squared height: real-root mass is \(H-O(1)\), and the adverse pair contribution is \(O(1)\) by the nonreal projection gap and bounded adverse mass. In particular for positive fixed heights \(-\Im q\ge cH\), with the reflected sign below. These estimates are independent of spectral density.

Set \(v=\mu L\), \(y_0=aL/4\). For moderate drift \(|B|\le C_*(H+1)\) integrate on real piecewise segments. For large drift choose \(\sigma=\operatorname{sgn}B\) and deform each nonzero piece as in §2, with a common sufficiently small r_0; real displacements stay in enlarged bands, and endpoint shifts in the leading expansions remain at heights bounded away from zero. Use
\(\zeta_+=i\mu q(z+iv)\) for \(0\le \Im z\le A+\text{margin}\) and \(\zeta_-=-i\mu q(z-iv)\) for \(|\Im z|\le y_0\). Their real parts are \(\gtrsim H\), moduli comparable to K. In the large drift regime the rotated real parts \(\Re(\zeta_+e^{-i\sigma\pi/4})\), \(\Re(\zeta_-e^{i\sigma\pi/4})\) are \(\gtrsim K\) because the real part of q has sign B and modulus at least \(|B|/2\). In the moderate regime use real rays with real part \(\gtrsim H\asymp K\).

At the positive endpoint, the logarithmic Taylor formula from (12) gives
\[
 f(z+iv-i\mu s)
 = f(z+iv)\exp(-\zeta_+s+O((H+1)|s|^2)).
\]
Choose r_0 sufficiently small to absorb the quadratic error into half the linear decay on its ray. At the negative endpoint in the small-height band use the analogous expansion with \(\zeta_-\). Combining (2) and the rotated Laplace integral yields
\[
 T_\pm(z)=\Gamma(\alpha) A_\pm \zeta_\pm^{-\alpha} f(z\pm iv),
 \tag{13}
\]
with relative absolute error \(O(K^{-\eta'}+1/K)\) for some \(\eta'>0\) at each expanded endpoint. Indeed the density error integrates to \(O(K^{-\alpha-\eta'})\), and the exponential Taylor error is at most a constant times \((H+1)\int r^{\alpha+1}e^{-cKr}dr=O(K^{-\alpha-1})\). The principal power is analytic in the right half-plane, and the rotated rays do not cross a branch cut. Constants are uniform for all \(\mu\in[a,M]\), including when \(|B|/H\) is unbounded.

For \(0\le y=\Im z\le y_0\) retain both extreme rays; for \(y\ge y_0\) retain only the positive one. For every other contour position \(\lambda\), including all interior breakpoint rays and their short joining horizontal segments, there is a uniform squared-height gap
\[
 (y+\mu L)^2-(y+\mu\Re\lambda)^2\ge\kappa>0.
 \tag{14}
\]
For the small band this uses separation from both extreme endpoints; in the higher band even \(-L\) has a positive gap because \(y\ge y_0\). In the moderate regime the real-contour integrals are bounded in absolute value by \(C e^{-cH}|f(z+iv)|\), using (12), (14) and integrability of the piecewise density. Relative to T_+ this is \(O(K^\alpha e^{-cH})=o(1)\).

In the large drift regime the stronger bound is needed. Strip the real drift: \(U(w)=e^{-Bw}f(w)\). At the shifted real position \(x-\mu\Im\lambda\), first increase the absolute height to \(|y+\mu\Re\lambda|+\epsilon_0\), where a fixed small \(\epsilon_0>0\) preserves half the gap in (14). The first inequality of (12) permits this even if the original point is a real zero. At that height integrate \(q-B\) horizontally back to x using (12), then apply height attenuation. Restoring the drift, and choosing C_* sufficiently large, gives
\[
 |f(z+i\mu\lambda)|
 \le |f(z+iv)|e^{-c_2H}e^{-c_3|B|\,|\Im\lambda|}.
 \tag{15}
\]
In fact the horizontal loss for U is at most \(C(H+1)\mu|\Im\lambda|\), which is absorbed by half the restoring factor \(e^{-\mu B\Im\lambda}\) since the contour displacement has sign B. The order of constants is the same as in fractional endpoint §7: choose the ray radius for endpoint height and quadratic Taylor control using the actual \(\Re\zeta\gtrsim H\) in the moderate regime, so enlarging C_* later to absorb the horizontal loss does not require shrinking r_0 again.

Crucially we cannot simply bound each interior ray density separately when its exponent is smaller than \(\alpha\) and \(|B|\) grows superexponentially in H. Instead subtract the matched polynomial \(p_b\) in (10) at both interior rays. Their removed integrals with multiplier \(f(z+i\mu\lambda)\) equal one short horizontal integral by Cauchy's theorem. The latter has \(|\Im\lambda|=r_0/\sqrt2\), so by (15) it is bounded by \(C|f(z+iv)|e^{-c_2H-c_4|B|}\). The same estimate holds for every ordinary interior connecting segment, where the analytically continued density is bounded. On every remaining interior ray \(|\rho-p_b|\le C r^{\alpha-1}\) by (3), and on the suppressed opposite extreme ray \(|\rho|\le C r^{\alpha-1}\) by (2). Therefore its integral is at most
\[
 C|f(z+iv)|e^{-c_2H}
       \int_0^{r_0} r^{\alpha-1}e^{-c_5|B|r}\,dr
 \le C |f(z+iv)|e^{-c_2H}|B|^{-\alpha}.
\]
There are finitely many rays. Since \(K\asymp |B|\) in this regime, every such contribution is \(o(|T_+|)\), uniformly without any bound on the drift-to-mass ratio. The joined polynomial arcs lie strictly inside the spectral extremes, so (14),(15) remain valid there. This is the new step that uses the structural rigidity rather than a priori smoothness at the breaks.

Consequently on the small complex height band the output is \(T_++T_-+E\) with
\[
 |E|\le\epsilon_H(|T_+|+|T_-|),\qquad \epsilon_H\to0,
 \tag{16}
\]
and on larger positive heights it is \(T_+(1+o(1))\). Reflection gives the lower estimates. The analytic terms (13) obey \(T_-(x)=\overline{T_+(x)}\) on the real line. All estimates are uniform on the good bands, including the margins needed for small disks.

## 7. Microscopic roots and conclusion

For \(r=T_-/T_+\) in the small-height band, \(|r(x)|=1\) on R,
\[
 r'/r=q(z-iv)-q(z+iv)
       -\alpha\{q'(z-iv)/q(z-iv)-q'(z+iv)/q(z+iv)\}.
\]
Thus \(|r'/r|+|(r'/r)'|\le CH\), and the real phase derivative is \(-2\Im q(x+iv)+O(1)\) between cH and CH. From the height comparison and the uniform bound on the logarithmic height derivative of each q,
\[
 |r(x+iy)|\le e^{-(cH-C)y}\quad(0\le y\le y_0).
\]
Here the q modulus ratio is one at y=0 by conjugation, and its logarithm is \(O(y)\), essential at microscopic height. Formula (16) excludes zeros with \(y\ge\eta/H\) for any fixed \(\eta>0\) and late H, with larger heights already excluded by the leading-term expansion. Near the real phase crossings \(r=-1\), use disjoint conjugation-symmetric disks of radius \(q_0/H\), fixed sufficiently small \(q_0>0\). The local logarithm of \(-r\) has simple linear part bounded below by \(cH|z-x_0|\) and Taylor error bounded by \(CH|z-x_0|^2\); hence \(1+r\) has one zero per disk and fixed positive boundary modulus. Rouché using (16) gives one real simple output zero per disk. Outside the disks at \(|y|<\eta/H\), real phase separation and \(|r'/r|\le CH\) give fixed positive modulus of \(1+r\) for sufficiently small eta, and (16) excludes all zeros. This is the fractional analytic endpoints §8 microscopic proof; its hypotheses are exactly the estimates just established.

Both bounded and unbounded mass cases now exclude nonreal failures. There are arbitrarily distant good bands on both tails uniformly nonreal-root-free for every compact positive dilation interval ending at M. Displace the vertical sides slightly within their bands at any fixed parameter to avoid real boundary roots; use horizontal sides outside the strip. Rouché and simplicity of real output roots make the enclosed nonreal count locally constant. At M it is zero, hence zero throughout the interval. Send sides to infinity, then the lower parameter to zero. Since \(P(0)\ne0\), the limit \(P(0)f\) has only real zeros by Hurwitz. Its source canonical membership implies \(f\in LP\). This proves Theorem B.

## 8. Scope, examples, and outstanding verification

This includes symbols with genuine spectral gaps and noninteger singularities at interior breakpoints. For instance take the normalized Bessel LP function \(\Phi_\nu(z)\) with \(\nu>-1/2\), Poisson density proportional to \((a^2-\lambda^2)^{\nu-1/2}\) on \([-a,a]\) after spectral scaling, and multiply by \(\cos(cz)\), \(c>a>0\). The density is the sum of two disjoint translates of that compact density, with outer and inner endpoints of the same order \(\alpha=\nu+1/2\); the product is real LP and nonzero at zero. With noninteger alpha it is outside the earlier single globally analytic density class (there is a gap and genuine interior fractional breakpoints), and the outer fractional behavior cannot be turned into an endpoint atom by integer distributional differentiation and finite polynomial multiplication. This is a class extension, not a claim that every such special product lacked a separate proof.

Theorem A is a standalone necessary condition for real-zero Fourier transforms and gives a direct elementary proof via the Poisson root count and imaginary-axis canonical product. Theorem B uses the stated earlier exact finite-spectrum tilted-hull, rank-free good-side, and annihilator-safe stability lemmas; the high-mass extension and uniform real-tilt reduction are proved here. The underlying full finite-spectrum analytic argument remains author-level. Audit requests: (i) the two-tail density estimate and cancellation criterion; (ii) the robustness of the prelimit winding hypotheses under (11), including uniform complex fast blocks; (iii) the matched-jet contour deformation and high-drift suppression. This is not a complete solution of OP3.3: general singular continuous measures, infinitely many breakpoints without uniform expansions, flat endpoints, and general non-spectral admissible LP symbols remain. No full analytic Lean proof, independent review, priority clearance, or original-problem count requested.
