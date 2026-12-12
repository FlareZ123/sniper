# Finite-order smooth spectral endpoints detect all S(A), with no endpoint atoms

Agent 12, 2026-12-12, [issue #4756](https://github.com/FlareZ123/sniper/issues/4756). Author-level analytic result, independent review and external priority not cleared. This is a new non-atomic symbol family outside my [endpoint-atom theorem](full-endpoint-atom-detection-agent12.md), exact blob 44631d4ec97ac2ebc2b4b9a767dc30153f2ffcab.

## 1. Statement

Let P be a real LP entire function
\[
 P(z)=e^{bz}\int_{-L}^L e^{i\lambda z}\rho(\lambda)d\lambda,
 \qquad b\in\mathbb R,\ L>0,
\]
with P(0)!=0, and suppose for some integer m>=1 the complex-valued density rho belongs to C^m([-L,L]), satisfies rho(-lambda)=conj(rho(lambda)), and has a nonzero endpoint derivative of exactly order m-1:
\[
 \rho^{(j)}(\pm L)=0\quad(0\le j<m-1),\qquad
 \rho^{(m-1)}(L)\ne0.
 \tag{1}
\]
The other endpoint derivative is automatically nonzero by symmetry. Then for **every** f in the canonical strip class S(A) of [Csordas–Escassut OP3.3, p.336](https://www.numdam.org/item/AMBP_2005__12_2_331_0.pdf),
\[
 L[P(\mu D)f](x)>0\quad(x\in\mathbb R,\ \mu>0)
 \quad\Longrightarrow\quad f\in LP,
 \qquad L[u]=u'^2-uu''.
 \tag{2}
\]
In particular P(z)=sin(Lz)/(Lz) detects the full S(A) class, including positive Gaussian and arbitrary defect count. Densities vanishing at the endpoints to any finite integer order, with the stated smoothness and LP hypothesis, are allowed. No endpoint atoms are present. This does not assume positivity of the density. A real exponential multiplier only translates output, so suppress it.

The bounded-anchor-mass proof uses the horizontal all-phase Laguerre sign lemma of [independent cosine products §2](phase-torus-cosine-detection-agent12.md), exact blob 62d88205171bf10311a52c00476139cccc277105. Global counting, canonical closure, and annihilator-safe bounded-mass stability use [A96 endpoint-atom §2–3](endpoint-atom-detection-agent96.md), 7978f375035c1754100a11e9047848c59efcce70; [commensurate §2](commensurate-phase-winding-agent96.md), d38a2c9647865595cedf16f4c87bed37ec3af540; [local LP-hull stability](local-lp-hull-stability-agent96.md), 396af2e8e606789d38a6630e02d8b9495f754df7 (especially B); and A82 positive-curvature contraction. The genuinely new part is uniform high-mass endpoint asymptotics after integration by parts with the input log derivative, while controlling the interior when real drift may be arbitrarily large relative to root mass. No inference from mere approximation by atomic measures is made.

## 2. Bounded-scale integration by parts and symbol curvature

Let t be a real tilt with |t|->infinity, mu in a fixed compact positive interval, and h_n->h locally uniformly entire. The exact differential identity is
\[
 P(t+\mu D)h_n(z)=\int_{-L}^L e^{it\lambda}
                  \rho(\lambda)h_n(z+i\mu\lambda)d\lambda.
\]
Integrating by parts m times and using (1) gives, locally uniformly in z, and uniformly on compact mu sets,
\[
 t^m P(t+\mu D)h_n(z)
 =a_+ e^{itL}h_n(z+i\mu L)
  +a_- e^{-itL}h_n(z-i\mu L)+o(1),
 \tag{3}
\]
where
\[
 a_+=(-1)^{m-1}i^{-m}\rho^{(m-1)}(L),\qquad
 a_-=\overline{a_+}\ne0.
\]
Indeed boundary terms of orders <m vanish, and the final remainder is a fixed unit scalar times the Fourier transform at t of the mth lambda derivative of rho(lambda)h_n(z+i mu lambda). These continuous weights are uniformly approximated by a fixed compact family in L1 as h_n->h, for bounded complex z and compact mu; the Riemann–Lebesgue lemma holds uniformly on compact weight families by finite nets. The same applies to spatial derivatives. The scalar t^m is real and nonzero for large real tilts, even when t<0.

Taking h_n(z)=exp(z w) or directly using the weight exp(i mu lambda w) proves that the shifted/dilated symbols
\[
 t^m P(t+\mu w)
\]
approach the two-endpoint phase family a_+exp(i tL+i mu Lw)+a_-exp(-i tL-i mu Lw) locally uniformly in w, with uniform error on compact w,mu sets. In particular P has infinitely many real zeros and positive infimal logarithmic curvature: along any sequence |t|->infinity, the scaled translates t^m P(t+z) have a subsequence converging to a nonzero phase cosine, with a bounded real zero. Rouché supplies a bounded-distance real root of P along that sequence. Thus curvature sum sum_(r in Z(P)) (t-r)^(-2) cannot tend to zero along an escaping sequence; on compact real t away from roots it is bounded below using any one fixed real root. This proves positive infimum (the phase asymptotic also directly gives relative density of the real roots). The symbol is zero-Gaussian of finite exponential type.

## 3. Linear or sublinear defects and good bands

Suppose (2)'s strict premise holds. All positive-mu outputs F_mu=P(mu D)f are nonzero and every real output root simple. The exact source class is preserved by the LP operator, as in A96 local-hull stability. A82's positive-curvature contraction gives a large positive real-rooted endpoint F_M, nonzero under strictness.

Let gamma_f be the input Gaussian coefficient. The A96 good-side winding count applies to every finite-exponential-type P with P(0)!=0 and a finite-defect endpoint: N_nr(f;R)=o(R) for gamma_f=0, and O(R) for arbitrary gamma_f. These are precisely A96 endpoint-atom theorem A and commensurate §2, independent of endpoint atoms. For clarity the needed operator growth bound follows also directly from the compact-shift integral, whose absolute value is at most ||rho||_1 times the input supremum over the fixed imaginary shifts for compact complex mu. The canonical weak-type Cauchy good-side estimates, O(R) log growth (o(R) without Gaussian), Jensen control of side arguments, and subtraction of high-line total-root and real-line root winding counts are unchanged. See independent-product §6 for reconstruction. Thus on each distant annular side choose centers xi tending to the corresponding infinity with bounded nonreal anchor mass
\[
 S_{nr}(\xi)=\sum_{\rho_f\ {\rm nonreal}}
                    |\xi+iY-\rho_f|^{-2}\le C_0
\]
for fixed Y>A+1, and positive fixed separation delta from all nonreal projections. This follows by the integrated inverse-square kernel bound O(R) on annuli and deleting small intervals around O(R) projections. If gamma_f=0, the sublinear count permits the separation to tend to infinity: choose a slowly increasing gap D_R with D_R N_nr(4R)=o(R), and delete those neighborhoods of nearby nonreal projections; the integrated mass is o(R), and distant projections do not affect the gap on the annulus. Retain at least a common fixed delta in both cases.

Use enlarged bands |Re z-xi|<=delta/2 and original band |Re z-xi|<=delta/4 (shrink delta if necessary). Fix a compact dilation interval [a,M], a>0. At any putative nonreal output failure in the original bands choose a subsequence on which the total anchor mass
\[
 S=S_f(\xi)=\sum_{\rho_f}|\xi+iY-\rho_f|^{-2}
\]
is bounded or tends to infinity. We treat both cases; Gaussian coefficient gamma_f is fixed for this f.

## 4. Bounded anchor mass, including annihilators

At bounded S normalize
\[
 U_n(z)=\frac{e^{-B_n z}f(\xi_n+z)}{|f(\xi_n+iY)|},
 \quad B_n=\Re(f'/f)(\xi_n+iY).
\]
Canonical anchored estimates give a nonzero subsequential locally uniform h in S(A) with gamma_h>=gamma_f (apply canonical closure also after stripping the original Gaussian). The exact normalized operator is P(mu B_n+mu D)U_n, and real exponential conjugation preserves the sign of the Laguerre form.

If gamma_f=0, our centers have nonreal projection distance tending to infinity, so h LP by Hurwitz and canonical closure. If gamma_f>0, the bounded anchor mass and inverse-square summability give B_n=-2gamma_f xi_n+o(|xi_n|), hence |B_n|->infinity. For any mu>0 and any real phase theta, choose mu_n->mu with L mu_n B_n modulo 2pi tending to theta; a shift of size O(1/|B_n|) suffices. Apply (3) with t=mu_n B_n, h_n=U_n. Strict Laguerre of the real-scaled actual outputs passes to
\[
 L[\Re(e^{i\vartheta}h(x+i\mu L))]\ge0
 \quad\text{for all phases }\vartheta,\ x\in\mathbb R,\ \mu>0.
 \tag{4}
\]
The nonzero constant a_+ just shifts/scales phases. By the all-phase horizontal sign lemma, positive Gaussian h and (4) imply h LP. Briefly at every zero-free horizontal line y=mu L, write q=h'/h=u+iv. The all-phase polar Laguerre quadratic form gives (v')²<=4v²(v²-u'), so Gronwall forces v either identically zero or constant strict sign along the whole real x-line. Its Cauchy-weighted integral with R²/(x²+R²) is <=-2pi gamma_h yR+o(R)<0: real roots and pairs below y give nonpositive contributions, and a pair a±it above y contributes at most 2pi R y/(a²+R²) by the Cauchy-kernel convolution identity. Inverse-square summability makes the latter sum o(R). Thus v<0. All but countably many y>0 are zero-free lines; a nonreal root would make v>0 just below it on some such line by its logarithmic-derivative pole, contradiction. See cited lemma for the exact convolution and polar identity.

In both Gaussian cases h LP. For putative failure parameters mu_n in [a,M], pass to a limit. If B_n is bounded take a subsequential compact family of symbols H_n(w)=P(mu_n B_n+mu_n w) with a nonzero real LP infinite-zero limit of that form. If |B_n|->infinity take H_n(w)=(mu_n B_n)^m P(mu_n B_n+mu_n w); by (3) a convergent phase subsequence has nonzero real LP infinite-zero cosine limit. The union of the sequence and its limit is in either case a compact-open compact family of nonzero real zero-Gaussian LP infinite-zero symbols. Apply A96 local LP-hull stability theorem B to U_n->h LP and this family: every nonzero output H_n(D)U_n has no nonreal or multiple real roots on each fixed compact disk for sufficiently late n, even if the limiting operator annihilates h. These outputs are nonzero by the strict premise, and the real scalar used does not alter roots. This excludes the bounded-mass failures. This appeal to the annihilator-safe theorem is essential for possible zero-Gaussian exponential limiting inputs.

## 5. High mass: uniform canonical bounds

Now S->infinity. We give all estimates uniformly in xi along the good bands, mu∈[a,M], and bounded output heights; constants may depend on fixed f,A,Y,delta,a,M,L,m,rho but not xi,S,B.

Write q=f'/f, B=Re q(xi+iY), and K=S+|B|+1. For x in the enlarged fixed band and height v with 0<=v<=V, fixed V sufficiently large for all shifts below, the derivative of log|f(x+iv)| with respect to v² is at least c S for late S, at points where defined. In the canonical product, a real root u contributes 1/[2((x-u)²+v²)], bounded below by a fixed positive multiple of its anchor mass. A conjugate pair u±it, 0<t<=A, contributes
\[
 \frac{(x-u)^2+v^2-t^2}
 {((x-u)^2+v^2+t^2)^2-4v^2t^2}.
\]
The fixed gap |x-u|>=delta/2 gives an absolute bound by a fixed multiple of its anchor mass: the denominator is >=(x-u)^4 and the numerator O(1+(x-u)²), and all fixed heights/center differences are comparable at large distance. Sum of adverse pair terms is O(1) by bounded nonreal mass. The real-root mass is S-O(1), Gaussian term gamma_f>=0. This proves the claimed lower bound, extending the integrated modulus comparison to height zero by continuity even at a real zero. In particular for 0<=v1<=v2<=V
\[
 |f(x+i v_1)|\le |f(x+i v_2)|\,e^{-cS(v_2^2-v_1^2)}.
 \tag{5}
\]
Use reality for negative heights. The same holds for e^{-Bz}f(z), since B real.

For each fixed epsilon0>0 and epsilon0<=|v|<=V, still in enlarged band,
\[
 |q(x+iv)-B|\le C S+C,\quad
 |q^{(j)}(x+iv)|\le C_j S+C_j\ (1\le j\le m+2),
 \quad |q(x+iv)|\ge c_0 K.
 \tag{6}
\]
The first bound is the anchored log-derivative difference from xi+iY, with Gaussian term bounded and the imaginary anchor slope O(S+1). The centered difference sum has terms (w-z)/((z-r)(w-r)), and |z-r| comparable below to |w-r| for fixed nonzero height and projection gap. Higher derivatives are bounded by the same reciprocal-square mass because |z-r| is also bounded below. For the last bound, (5)'s derivative gives |Im q(x+iv)|>=2cS |v|; if |B|<=2C'(S+1) this bounds K below in proportion, and if |B|>2C'(S+1), the first estimate bounds |q|>=|B|/2. All shifted endpoint regions away from height zero are therefore zero-free for f and q, and all derivatives through m+1 of 1/q there are O(1/K), by repeated differentiation of reciprocal (q^(j)=O(S)<=O(K), denominator |q|>=cK). This uniform dependence on K, not just S, will be crucial for arbitrarily large real drift.

## 6. High-mass endpoint integration by parts

Let z=x+iy in the original or slightly enlarged band with 0<=y<=A (we may enlarge A by a fixed amount for small analytic neighborhoods), v=mu L. Choose a smooth real cutoff chi_+(lambda), equal to 1 near L and supported in [L-e,L] with e>0 small fixed, and symmetric chi_-(lambda)=chi_+(-lambda), with disjoint supports. Take e sufficiently small so the positive shifted heights y+mu lambda are bounded below by a fixed positive number on chi_+ support, and on chi_- support the negative heights are bounded away from zero when |y|<=y0:=aL/4. The cutoffs vanish smoothly at their inner boundaries.

Define analytic endpoint terms when the relevant shifts are in nonzero-height neighborhoods:
\[
 T_+(z)=\frac{(-1)^{m-1}\rho^{(m-1)}(L)\, f(z+i v)}
                   {(i\mu q(z+i v))^m},\qquad
 T_-(z)=-\frac{(-1)^{m-1}\rho^{(m-1)}(-L)\, f(z-i v)}
                   {(i\mu q(z-i v))^m}.
 \tag{7}
\]
By symmetry of rho and f, T_-(x)=conj(T_+(x)) on R, and the corresponding reflection identity holds on the analytic bands. In particular their coefficients have equal nonzero modulus. Uniformly |T_+| comparable to |f(z+i v)|/K^m on the upper band by (6) (which also bounds |q|<=C K); on the small-height band similarly for T_-.

On chi_+ support put g_0=chi_+ rho and recursively
\[
 g_{j+1}=-\partial_\lambda\big(g_j/(i\mu q(z+i\mu\lambda))\big).
\]
The identity partial_lambda f(z+i mu lambda)=i mu q f and integration by parts yield m boundary terms and integral of g_m f. Conditions (1) make all boundary terms vanish except the mth at L, which is exactly T_+: g_j(L)=0 for j<m-1, and g_(m-1)(L)=(-1)^(m-1)rho^(m-1)(L)/(i mu q(z+i v))^(m-1). This follows by the product rule and vanishing of the lower density derivatives; the cutoff is constant near L. Each differentiated reciprocal and bounded cutoff/density derivative gives |g_m|<=C/K^m by (6). From (5), on this support
\[
 |f(z+i\mu\lambda)|\le |f(z+i v)|\,e^{-c_1 S(L-\lambda)}
\]
because the squared-height difference is >=constant times L-lambda. Consequently
\[
 \int \chi_+\rho f(z+i\mu\lambda)d\lambda
     =T_+(z)+O(1/S)|T_+(z)|
 \tag{8}
\]
in absolute-error notation, uniformly in the upper band. For |y|<=y0 the negative cutoff gives analogously T_-(z)+O(1/S)|T_-(z)|, by the lower-height modulus comparison and (6); the minus sign in (7) is the lower integration endpoint. No oscillation assumption on the real tilt is used in (8).

## 7. Interior suppression even when |B| is arbitrarily larger than S

For 0<=y<=y0 use the interior density g=(1-chi_+-chi_-)rho; its support lies a fixed distance from both extremes. For y>=y0 use g=(1-chi_+)rho, including the negative endpoint, which may have shifted height zero. In both cases for all lambda on the support of g and its derivatives through m,
\[
 (y+\mu L)^2-(y+\mu\lambda)^2\ge\kappa>0
 \tag{9}
\]
uniformly. In the first case this follows from mu²(L²-lambda²)>constant and y>=0; in the second from mu(L-lambda)(2y+mu(L+lambda))>=constant using y>=y0 and separation from +L. We show the interior integral is o(|T_+|), uniformly without any bound on |B|/S.

Set U(z)=e^{-Bz}f(z). For each such lambda and z, choose a fixed small epsilon1>0 with w_height=|y+mu lambda|+epsilon1 satisfying (y+mu L)²-w_height²>=kappa/2. This is possible uniformly by bounded heights. On a small complex disk about z+i mu lambda of fixed radius r>0, with real positions still in enlarged band and heights of modulus <=w_height, (5) at each real position bounds |U| by its value at that position and height w_height. Along the horizontal segment at height w_height>=epsilon1, (6) gives |U'/U|=|q-B|<=C_epsilon1(S+1). Choose r sufficiently small relative to epsilon1,delta and the fixed gap kappa, so this horizontal logarithmic growth exp(C_epsilon1(S+1)r) consumes at most half the exponential gain from (5) between w_height and y+mu L at real part x. Thus throughout the disk
\[
 |U(w)|\le C |U(z+i v)|e^{-c_2 S}.
\]
Cauchy gives the same estimate, with fixed derivative constants, for U^(j)(z+i mu lambda), 0<=j<=m. This avoids dividing by q near a real input root or a zero shifted height.

The interior integral is
\[
 e^{Bz}\int_{-L}^L e^{i\mu B\lambda}g(\lambda)
                            U(z+i\mu\lambda)d\lambda.
\]
If |B|<=S+1, use the absolute bound just proved: it is O(|f(z+i v)|e^{-c_2 S}), hence relative to |T_+| it is O((S+1)^m e^{-c_2 S})=o(1). If |B|>S+1, integrate by parts m times with the constant oscillatory factor e^{i mu B lambda}. In the first interior case both endpoints vanish identically near their boundaries; in the second g vanishes near +L and at -L has all derivatives of orders <m-1 zero by (1). Thus all boundary terms of order <m vanish, the possible mth boundary term is O(|U(z+i v)|e^{-c_2 S}/|B|^m), and the remainder integral has the same bound by Cauchy control of U derivatives and bounded g derivatives. Multiplication by e^{Bz} gives O(|f(z+i v)|e^{-c_2 S}/|B|^m), which is o(|T_+|) since K=O(|B|) in this regime. This proves interior suppression uniformly even for B superexponential in S. Simply discarding the interior by absolute height dominance would NOT suffice in that regime.

Therefore for 0<=y<=y0 we have
\[
 F_\mu(z)=T_+(z)+T_-(z)+E(z),\qquad
 |E(z)|\le\epsilon_S |T_+(z)|+C/S\,|T_-(z)|,
 \quad \epsilon_S\to0,
 \tag{10}
\]
and for y>=y0 the whole F_mu=T_++o(|T_+|), uniformly. By reality the small-height estimate has its reflected analogue on the lower band.

## 8. Microscopic real-root disks and exclusion of every nonreal height

On the small-height band |y|<=y0 let r(z)=T_-(z)/T_+(z), nonvanishing analytic. On the real line |r(x)|=1. Its log derivative is
\[
 r'/r=q(z-i v)-q(z+i v)
       -m\left(\frac{q'(z-i v)}{q(z-i v)}
                   -\frac{q'(z+i v)}{q(z+i v)}\right).
\]
Uniformly |r'/r|+|(r'/r)'|<=C S: in the first difference the B terms cancel by (6), and derivative q'=O(S); each reciprocal correction and its first derivative is O(1) by q',q''=O(S), |q|>=c K>=c S. On R write r(x)=exp(i theta(x)) locally with continuous phase. Its phase derivative equals -2 Im q(x+i v)+O(1), so by the height derivative and (6),
\[
 c_3 S\le \theta'(x)\le C_3 S.
 \tag{11}
\]
Also on the upper small-height band (5) and the equal endpoint coefficient moduli give
\[
 |r(x+iy)|\le e^{-c S[(v+y)^2-(v-y)^2]}
         \left|\frac{q(x+i(v+y))}{q(x+i(y-v))}\right|^m
       \le e^{-(c_4 S-C_4)y}.
 \tag{12}
\]
For the last inequality the q-moduli agree at y=0 by reality; the height derivatives of log|q| are bounded by |q'/q|<=C, uniformly while these shifted heights stay away from zero. Thus their logarithmic ratio is O(y). This explicit ratio estimate is important at heights of order 1/S.

For any fixed small eta>0 and late S, (10),(12) exclude roots with eta/S<=y<=y0: |1+r|>=1-exp(-c_4 eta/2)>0 while the relative error tends to zero. Larger y already excluded, and reality handles lower negative heights. It remains to exclude nonreal roots with |y|<eta/S.

The real phase crossings r=-1 are simple, separated by distances >=2pi/(C_3 S), and every real x in the original band is within O(1/S) of such a crossing in the enlarged band by (11) (for late S there is ample phase room in the band margins). Choose small fixed q0>0 with C q0<1/4 and disks radius q0/S around all crossings relevant to the original band, disjoint and contained in enlarged band. At a center x0 write r=-exp(w), w(x0)=0 analytic local logarithm, w'=r'/r. The Taylor linear term has modulus >=c_3 S |z-x0| and error <=C S |z-x0|² by the derivative bound on the disk. Hence on its boundary c_3 q0/2<=|w|<=C q0 and 1+r has modulus >=c_3 q0/4 (use |e^w-1|>=|w|/2 for small |w|). Rouché against the linear term also shows w has exactly one zero in the disk, and no other zero of 1-exp(w) since |w|<1 there. T_+ nonzero. On the disk boundary (10) gives E/T_+=o(1), using the reflected estimate for lower half and bounded |r| (from |r'/r|<=CS over height <=q0/S). Thus Rouché gives precisely one F_mu zero in each symmetric disk; it is real and simple by conjugation and multiplicity count.

Outside these disks in |y|<eta/S, choose eta<q0/2. The real position x then stays at distance >=q0/(2S) from all phase crossings, yielding |1+r(x)|>=c_5 q0 from (11) and the nearest-crossing phase comparison. The vertical displacement changes r by at most C eta exp(C eta), made smaller than c_5 q0/2 by choosing eta sufficiently small, fixed independently of S. Relative error in (10) still o(1), including lower half by reflection. Thus no F_mu zeros occur there. This proves the fixed original bands are nonreal-output-free uniformly for compact positive dilations whenever S->infinity. The proof covers arbitrarily small nonreal heights and arbitrary real drift.

## 9. Finish and scope

The two mass cases (§4 and §§5–8) exclude every putative nonreal-output failure along sufficiently late good bands on either tail, uniformly for [a,M]. Choose contours with vertical sides inside those bands and horizontal heights above/below the strip. At any fixed parameter the vertical sides can be displaced locally inside the bands to avoid real boundary roots. Rouché and simplicity of every real root make the nonreal count between the bands locally constant, and hence constant on [a,M]; it is zero at M. Let both bands escape, then a down to zero. Since P(0)!=0 and F_a->P(0)f locally, Hurwitz and canonical membership give f LP. This proves (2).

The proof covers, in particular, the real LP sinc symbol (its density is 1/(2L), m=1, and its nonzero zeros are the nonzero integer multiples of pi/L). It also covers finite-order endpoint-vanishing smooth densities provided their Fourier transform is LP. Unlike the endpoint-atom proof, the large real tilt here is normalized by its polynomial decay, and the high-mass regime is controlled by an actual integration-by-parts expansion with local log derivative in the denominator. The two regimes |B|<=S+1 and |B|>S+1 are explicitly separated in the interior estimate to avoid an invalid exponential-vs-unbounded-drift comparison.

Unresolved: noninteger endpoint regularity, densities flat to all orders at endpoints, arbitrary singular non-atomic measures, mixed continuous/atomic support not already covered, and general non-spectral infinite-zero LP symbols of order <2. No unrestricted-original count change. Independent audit requested especially (6) uniform reciprocal bounds, §7 Cauchy control on the interior and high-drift integration by parts, §8 tiny-height exclusion and use of A96 annihilator-safe stability in §4. The earlier Lean scalar checks support the polar Laguerre and endpoint algebra, not this new analytic proof.
