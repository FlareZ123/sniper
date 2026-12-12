# Arbitrary endpoint-atom spectral LP symbols detect the entire strip class

Agent 12, 2026-12-12, [issue #4756](https://github.com/FlareZ123/sniper/issues/4756). Author-level analytic result, independent mathematical review and scoped external priority not cleared. This supersedes both my finite-spectrum and finite-atom-plus-atomless theorems; in fact a three-real-variable argument replaces their finite-dimensional phase-torus topology and algebraic resultants.

## 1. Statement

Let P be a real Laguerre–Pólya (LP) symbol of the form
\[
 P(z)=e^{bz}\int_{[-L,L]}e^{i\lambda z}d\nu(\lambda),\qquad
 b\in\mathbb R,\ L>0,
\]
where nu is any finite complex Borel measure with nonzero atoms at both endpoints ±L. Assume P(0)!=0. Then for **every** f in the canonical strip class S(A) of [Csordas–Escassut OP3.3, p.336](https://www.numdam.org/item/AMBP_2005__12_2_331_0.pdf),
\[
 L[P(\mu D)f](x)>0\quad(x\in\mathbb R,\ \mu>0)
 \quad\Longrightarrow\quad f\in LP,
 \qquad L[u]=u'^2-uu''.
 \tag{1}
\]
There are no restrictions on the number, rational rank, or accumulation of spectral atoms, the atomless part, the input Gaussian coefficient, or the input nonreal zero count. In particular all finite spectral LP symbols, all LP Fourier measures with finitely or countably many atoms including the extremes, and all their mixtures with arbitrary atomless spectra are covered. No finite spectral gap, absolutely continuous density, or Rajchman decay is assumed.

The new tilted-hull theorem below is proved directly, including phase compactness, mean-square estimates, persistent-germ exclusion, three-variable topology, and endpoint mean-log inequality. For global transfer we use [A96 endpoint-atom theorem](endpoint-atom-detection-agent96.md), exact blob 7978f375035c1754100a11e9047848c59efcce70 (zero Gaussian and high-mass microscopic estimates); [A96 commensurate](commensurate-phase-winding-agent96.md), d38a2c9647865595cedf16f4c87bed37ec3af540 (its rank-free linear-count argument only); [local LP-hull stability](local-lp-hull-stability-agent96.md), 396af2e8e606789d38a6630e02d8b9495f754df7 (canonical closure, strip and simplicity facts); and the independently verified A82 positive-curvature contraction. See also [independent-product §6](phase-torus-cosine-detection-agent12.md), 62d88205171bf10311a52c00476139cccc277105, for detailed reconstruction of the common estimates. These analytic dependencies are explicit. The original classification of all real LP symbols of order <2 remains open; no original-problem count change.

## 2. Spectral hull and uniform atomless mean-square estimates

Suppress e^(bz), which only translates outputs by b mu in (1). By compact Fourier uniqueness and reality, nu(-E)=conj(nu(E)). Decompose nu=nu_a+nu_c into its pure atomic and atomless parts. Let Lambda be the finite or countable set of nonzero-mass atomic frequencies (including zero if present), a_lambda=nu({lambda}), so sum |a_lambda|<infinity. Let
\[
 H=\overline{\{p(t):t\in\mathbb R\}}\ \subset\ \mathbb T^\Lambda,\qquad
 p(t)_\lambda=e^{i\lambda t}.
\]
This compact metrizable abelian group is the closure in the coordinate product topology; use normalized Haar measure dchi. The dense phase flow p(t) is a group homomorphism, and every phase satisfies chi_{-lambda}=conj(chi_lambda) and chi_0=1 where applicable. Define
\[
 P_\chi(z)=\sum_{\lambda\in\Lambda}
             a_\lambda\chi_\lambda e^{i\lambda z}.
 \tag{2}
\]
These sums converge absolutely locally uniformly, continuously in chi in the compact-open topology (control tails by summability and then finitely many coordinates). All are real on R and retain both nonzero extreme atoms.

Continuous time averages along p(t) converge uniformly in the initial phase for every continuous function on H to its Haar integral. Indeed products of finitely many integer powers of coordinate characters separate points, are closed under conjugation and uniformly span a dense subalgebra by Stone–Weierstrass. Along p(t) such a character is exp(i omega t), omega a finite integer combination of atomic frequencies. If omega=0 the character is trivial on H by density, otherwise its Haar integral is zero and its time average tends uniformly to zero by explicit integration. The same holds for discrete rotation by p(tau) and its inverse if tau>0 avoids omega tau in 2pi Z for every nonzero such omega. There are only countably many excluded tau. Fix one such tau for the rest of the proof. In particular any nonempty open phase set has a uniformly positive proportion of visits on sufficiently long continuous or discrete time intervals (use a nonnegative continuous minorant of positive Haar integral).

For any atomless finite complex measure eta on [-L,L] and eta_hat(t)=int exp(i lambda t)d eta(lambda),
\[
 \sup_u\frac1T\int_u^{u+T}|\widehat\eta(t)|^2dt\to0,
 \qquad
 \sup_u\frac1N\sum_{j=0}^{N-1}
             |\widehat\eta(u+j\tau')|^2\to0
 \tag{3}
\]
for every fixed tau'!=0. Expand the square and average the exponentials. The two absolute bounds are the double integrals against d|eta|(lambda)d|eta|(xi) of
\[
 \min\{1,2/(T|\lambda-\xi|)\},\qquad
 \min\{1,2/(N|1-e^{i\tau'(\lambda-\xi)}|)\},
\]
respectively, with value 1 at resonances. The diagonal or countable union of resonance lines has zero product measure by atomlessness; dominated convergence proves (3), uniformly in u. Moreover (3) remains true with the integrand/summand replaced by
\[
 \sup_{\phi\in C}\left|
      \int e^{it\lambda}\phi(\lambda)d\nu_c(\lambda)\right|^2
 \tag{4}
\]
for any fixed compact set C in the sup-norm space of complex continuous functions of lambda. Every weighted measure phi nu_c is atomless. Approximate C by a finite epsilon-net: (4) is at most twice the sum of the finitely many net-transform squares plus 2epsilon²||nu_c||². Apply (3), then epsilon->0. Thus the continuous/discrete proportion at which such a compact-weight transform exceeds any fixed positive threshold tends to zero, uniformly in start. This is not a pointwise Fourier decay assumption.

For any chi, choose long time windows on which the atomic phases approach chi while the atomless translate contribution tends to zero uniformly on compact z-disks: any fixed phase neighborhood has positive visit proportion, while for weights phi(lambda)=e^{i lambda z} in a compact disk the exceptional atomless proportion tends to zero by (3)–(4). Improve phase precision and exhaust disks by diagonal selection. Hence every P_chi in (2) is a locally uniform limit of real translates of P. It is nonzero and real LP by canonical closure, and has infinitely many zeros: it is nonconstant by Fourier uniqueness of the nonzero endpoint atoms, of finite exponential type, and bounded on R. A finite-zero such real LP function would be a real exponential times a polynomial and boundedness on both real rays makes it constant. We do not assume P_chi(0)!=0.

We also need compactness of arbitrary full translates nu_t=e^{it lambda}nu. Every sequence has a weak-* convergent subsequence eta of finite measures on the compact support interval. The bound |int phi d eta|<=int |phi|d|nu| for continuous tests implies |eta|<=|nu|. Both endpoint atoms are retained up to unit phases: extract convergent endpoint phases and approximate endpoint evaluation by continuous cutoff functions in shrinking endpoint neighborhoods. The nonendpoint variation there tends to zero uniformly in t, and for eta by domination. Therefore eta({±L}) have the original nonzero moduli. Compact weight families give locally uniform Fourier-transform convergence. Every such full translated symbol limit is nonzero real LP with infinitely many zeros by the preceding argument. In particular P has positive infimal logarithmic curvature: if the curvature sum over reciprocal squared distances to real zeros tended to zero along real translates, a convergent nonzero LP translated limit with a bounded real zero would by Rouché give a bounded-distance real root, contradicting that sum. Multiplication by e^(bz) does not change this curvature.

## 3. Strict Gaussian heat limits; uniform exclusion of repeated phase-flow roots

For every chi and s>0 the compact-spectrum entire function
\[
 Q_{s,\chi}(t)=\sum_\lambda a_\lambda\chi_\lambda
                    e^{s\lambda^2}e^{i\lambda t}
 \tag{5}
\]
is real LP with only simple real zeros. It is the locally uniform limit of (1-s D_t²/n)^n P_chi: the multiplier (1+s lambda²/n)^n converges uniformly on [-L,L], and the factors split into real first-order root preservers. The limit is nonzero by the endpoint atoms. For simplicity, suppose a zero of multiplicity m>=2 at positive heat time s and real t0. Apply forward heat epsilon to (5). At t=t0+sqrt(epsilon)u, divide by epsilon^(m/2). The joint Taylor expansion in (epsilon,t-t0), justified by compact spectral support and finite variation, has all weighted-degree j+2l<m terms zero by the multiplicity, and the degree m limit is a exp(D_u²)u^m, a!=0. This monic after scaling polynomial has zero next-to-leading coefficient and positive second elementary coefficient m(m-1). Real roots with zero sum would give that coefficient equal to minus half their squared sum, impossible. A nonreal limit root persists by Rouché at heat time s-epsilon>0, contradicting LP. Thus (5) has no repeated roots anywhere in C.

We use the following uniform consequence. If the atomic coefficients in (5) are multiplied by functions of lambda converging uniformly on the compact support to 1 (or equivalently the full multiplier converges uniformly to e^(s lambda²)), no member of the resulting late families, for any chi, can have a repeated complex t-root. In fact both endpoint coefficients remain bounded away from zero. At t=u+iy the extreme term on the relevant endpoint dominates uniformly as |y|->infinity: after dividing by its modulus, all other terms are bounded in sum by a constant times
\[
 \sum_{\lambda\ne L}|a_\lambda|e^{-Y(L-\lambda)}
 \quad\text{or}\quad
 \sum_{\lambda\ne -L}|a_\lambda|e^{-Y(L+\lambda)},\qquad Y=|y|,
\]
which tend to zero by dominated convergence without a spectral gap. Thus any zero has bounded imaginary part uniformly. Absorb its real part into chi via p(u); compactness of H and uniform convergence of coefficients and derivatives give a limiting repeated root of (5), impossible. This argument also proves uniform imaginary root bounds for any compact coefficient family with the same fixed finite-variation support and nonvanishing endpoints.

## 4. Positive-Gaussian tilted hull and the two real-plane properties

Let h_n in S(A) converge locally uniformly to nonzero h in S(A) with positive Gaussian coefficient gamma, and let B_n real, |B_n|->infinity. Assume
\[
 L[P(\mu B_n+\mu D)h_n](x)>0\quad(x\in\mathbb R,\ \mu>0).
 \tag{6}
\]
We prove h in LP. The exact compact-spectrum differential identity is
\[
 P(\mu B_n+\mu D)h_n(z)=
       \int e^{i\lambda\mu B_n}h_n(z+i\mu\lambda)d\nu(\lambda),
 \tag{7}
\]
valid also for complex mu on compact sets by the Taylor series and compact support.

For every phase chi put
\[
 G_\chi(z,\mu,t)=
     \sum_\lambda a_\lambda\chi_\lambda
                       h(z+i\mu\lambda)e^{i\lambda t},\qquad
 W_\chi(x,\mu,t)=G_\chi(x,\mu,t)+i\partial_x G_\chi(x,\mu,t).
 \tag{8}
\]
G is entire jointly in complex z,mu,t, continuous in chi locally uniformly with all derivatives, real for real x,mu,t. At every fixed real mu>0 and chi choose b_n in [0,sqrt(|B_n|)] so p(B_n mu+b_n)->chi and the atomless part of (7) tends to zero on compact z,t sets when mu_n(t)=mu+(b_n+t)/B_n. For fixed compact z,t domains the weights e^{i lambda t}h^{(j)}(z+i mu lambda), j=0,1,2, are compact families. The actual weights with h_n and mu_n(t) uniformly approach these for all allowed b_n, since mu_n(t)-mu=O(|B_n|^-1/2). On the time window B_n mu+[0,sqrt(|B_n|)] the phase neighborhood has a fixed positive proportion while (3)–(4) exclude a vanishing fraction for each fixed atomless tolerance. Intersect and improve tolerances/exhaust disks slowly. This gives the desired b_n. The atomic part of (7) converges locally uniformly to (8), with x derivatives. For bounded real t, mu_n(t)>0 eventually. We obtain two properties for **every** fixed mu>0 and chi:

(i) L_x[G_chi(x,mu,t)]>=0 for all real x,t.

(ii) W_chi(x,mu,t) on every compact real (x,t) region is the uniform limit of continuous nonvanishing functions, from (6). In particular its winding around any closed disk boundary in that plane on which it is nonzero is zero.

Every G_chi(.,mu,t) for real t is nonzero entire. Recall the canonical anchored Gaussian identity
\[
 \frac{h(iY+u)}{h(iY)e^{q(iY)u}}
       \longrightarrow e^{-\gamma u^2},
 \qquad q=h'/h,\qquad -\Im q(iY)\ge 2\gamma Y.
 \tag{9}
\]
Indeed the reciprocal-square anchor mass at iY tends to zero by strip and inverse-square summability, and the anchored canonical product expansion leaves only the Gaussian factor. Above the strip the imaginary part of every root log derivative is nonpositive; conjugate-grouped compensators are real. Hence (9). With u=i mu lambda, the ratio h(iY+i mu lambda)/h(iY+i mu L) in modulus is bounded by C exp(-2 gamma Y mu(L-lambda)), uniformly lambda, and tends to zero for lambda<L. Dominated convergence off the endpoint atom shows G_chi(iY,mu,t)/h(iY+i mu L) tends to the nonzero extreme coefficient, uniformly in chi and real t up to its unit phase. This observation also holds for arbitrary full translated limit measures eta from §2.

We need the transverse-multiple-zero lemma: if g(x,v) real analytic and L_x[g]>=0 for real x,v in a neighborhood, g(.,0) nonzero analytic with root multiplicity m>=2 at x0, then g_v(x0,0)=0. Otherwise at x=x0+|v|^(1/m)u, g/|v| tends in C² on compact u to a u^m ± b, a,b nonzero. Choose sign making ab positive. Its Laguerre expression m a² u^(2m-2)-m(m-1)ab u^(m-2) is negative at sufficiently small u>0, contradiction. Apply with v the real phase-flow time near any t using (i). Thus
\[
 W_\chi(x,\mu,t)=0\quad\Longrightarrow\quad
 G_\chi(x,\mu,t)=\partial_t G_\chi(x,\mu,t)=0.
 \tag{10}
\]
Indeed W zero means a multiple real x-root. Only the single flow variable t is needed, not derivatives in the whole phase group.

## 5. No persistent multiple t-root germ; discrete zeros in fixed-dilation planes

Fix mu>0. Let U=C minus the discrete zeros of h(z+i mu L) and h(z-i mu L); U is connected. For each chi consider G_chi(z,mu,t) as an entire t-function. For z in a compact subset of U it is nonzero with uniformly bounded imaginary parts of all t-zeros, uniformly in chi: the extreme coefficients have positive lower bounds and all coefficients are bounded by a fixed constant times |a_lambda|, so the endpoint domination proof of §3 works.

Define Omega subset U by the following germ condition: for some real phase chi and bounded circular t-disk D, its boundary is zero-free in a neighborhood of z0 and inside D there is a repeated t-root for *every* z in that neighborhood. The zero count m is constant, and the monic polynomial of enclosed roots has holomorphic coefficients obtained from contour power sums
\[
 s_l(z)=\frac{1}{2\pi i}\int_{\partial D}t^l
                  \frac{\partial_t G_\chi(z,\mu,t)}
                       {G_\chi(z,\mu,t)}dt,\quad 1\le l\le m,
\]
and Newton identities. The repeated-root condition is exactly its discriminant being identically zero. We require m>=2. Omega is open.

It is relatively closed. Let z_n in Omega tend to z* in U. Refine each witnessing disk near z_n into small disjoint disks about its distinct t-roots at z_n, all roots accounted for. The product of their discriminants vanishes identically (intercluster resultants nonzero), hence one factor vanishes identically by the analytic identity theorem. Choose its center t_n, a repeated root at z_n, and shrink the cluster as needed. Absorb Re t_n into the phase, using G_chi(z,mu,t+u)=G_{chi p(u)}(z,mu,t); the new center is i Im t_n. By the uniform imaginary bound on compact z and phase compactness, pass to convergent centers t*, phases chi*. The limit has a repeated t-root at z*. Choose a small fixed t-disk D about t* with boundary zero-free at z*, and a connected neighborhood V of z* with compact closure in U on which this boundary stays zero-free. Uniform phase convergence on compact (z,t) sets gives the same boundary property and same zero count for late n. At z_n the nth persistent cluster lies in D (shrink its own disk sufficiently), hence the discriminant of the polynomial of all D-roots for the nth phase vanishes on an open neighborhood of z_n within V, therefore identically on V. Its coefficients converge locally uniformly to the limiting coefficients by the contour power sums. So the limit discriminant vanishes identically, witnessing z* in Omega. This uses no global branch bound or finite phase dimension.

Thus Omega is empty or U. But for z=iY, divide (8) by h(iY) and change t to t'=t+mu q(iY). By (9) the normalized t-family is (5) with s=gamma mu² and multiplier convergence uniform on the compact lambda interval. The uniform repeated-root exclusion of §3 forbids any repeated complex t-root for sufficiently large Y, for every phase. These iY lie in U. Therefore Omega is empty.

It follows more strongly that, for every fixed chi and mu, the common zero set of G_chi and partial_t G_chi in U x C is discrete. At a common zero (z0,t0) choose a small circular disk D containing just that distinct root at z0 and boundary zero-free near z0. Its local discriminant is not identically zero by Omega empty, so after shrinking the z-neighborhood z0 is its only zero there. At z0 the chosen disk contains only t0 as distinct root. This isolates the common zero in the product. By (10), for every fixed chi,mu the real zero set of W in the (x,t) plane is discrete wherever the two shifted extreme h-values are nonzero. This is the replacement for all higher-dimensional phase-variety resultants.

## 6. Mean motion at a generic x, with no phase-dimension restriction

Fix mu>0. For each x avoiding the discrete zeros of h(x±i mu L), define the compact bad phase set
\[
 B_{x,\mu}=\{\chi:\ W_\chi(x,\mu,t)=0\text{ for some }0\le t\le\tau\}.
\]
For each fixed chi, the x-values in this set are countable, since the preceding fixed-mu plane zero set is discrete in a second-countable space (hence countable) and projection of a countable set is countable. The joint bad set is measurable, by continuity and compactness of the t-interval (closed relative to the open x-domain). Fubini gives Haar(B_{x,mu})=0 for almost every x. Call these x good at mu; they form a full-measure dense set after the indicated discrete exclusions.

For a good x, define A(chi) to be the net continuous argument of W_chi(x,mu,t) from 0 to tau if chi not in B_{x,mu}, and zero on B_{x,mu}. This function is continuous off the compact null bad set and uniformly bounded. To prove boundedness, the real component G_chi(x,mu,.) is an entire t-function, with nonzero endpoint coefficients because the extreme h-values are nonzero. Any sequence of phases has a subsequence converging locally uniformly to a nonzero entire function (Fourier uniqueness). Thus there is a uniform finite bound on its real zeros in [0,tau], by Rouché on a slightly larger disk with zero-free boundary of the limiting function. For a nonvanishing complex path, its net argument is bounded by pi times one more than the number of zeros of its real component, up to endpoint constants: split at those zeros, and each subpath remains in one open half-plane. This proves boundedness.

Put
\[
 M(x,\mu)=\frac1{\tau}\int_H A(\chi)d\chi.
 \tag{11}
\]
Discrete equidistribution from §2 extends uniformly to bounded functions continuous off a closed Haar-null set. Indeed use a continuous cutoff zero near that set, making the truncated function continuous on all H; a continuous majorant of its small closed neighborhood bounds the uniform average error, whose Haar integral tends to zero. Consequently for every phase orbit whose W is nonvanishing for all real t, its net argument over t-intervals of length T tends, divided by T, to M(x,mu), uniformly in the start among such orbits. Sum the length-tau increments along the discrete rotation, and the partial-block argument is uniformly bounded by the same zero-count estimate. Negative rotation gives mean -M, since the negative block increment is -A shifted by one negative step. No claim that M is an integer or a member of a frequency subgroup is needed.

Now apply this to actual prelimit outputs (6). Set delta_n=|B_n|^-1/2, T_n=|B_n|delta_n, sigma_n=sign(B_n). Reparametrize s in [mu,mu+delta_n] by t=|B_n|(s-mu). Write W_n for the actual output plus i its spatial derivative at fixed x; it never vanishes by (6). The atomic part of W_n is uniformly close to W_{p(B_n mu)}(x,mu,sigma_n t) on the full expanding interval, from uniform compact h_n convergence and s->mu.

We claim
\[
 \frac{\Delta\arg W_n}{B_n\delta_n}\longrightarrow M(x,\mu).
 \tag{12}
\]
Here is the error argument even when reference paths have phase zeros or the continuous remainder is large at individual times. Divide into full tau-blocks and final partial block. For fixed epsilon>0 exclude blocks on which the atomic reference has minimum modulus <=epsilon. Their limsup fraction tends to zero as epsilon->0, by compactness, the null bad set, and uniform discrete equidistribution with continuous majorants (for negative sign use the shifted bad set). Also exclude blocks on which the atomless contribution has supremum greater than eta epsilon for any fixed eta>0. For fixed epsilon,eta this fraction tends to zero by discrete (3)–(4): at a block start u=B_n mu+sigma_n j tau the weights e^{i sigma_n lambda v}(h_n+i h_n')(x+i s lambda), 0<=v<=tau, are uniformly approximated by a fixed compact weight family with h,mu and both signs. The threshold is fixed, and the mean-square estimate is uniform in u.

On each remaining block the ratio of W_n to the atomic reference is within O(eta) of 1 for late n (choose eta<1/8 and let the uniform atomic error be <=eta epsilon). The difference of their net arguments is O(eta) per block, since the ratio stays in a disk about 1. No bounded global logarithm is needed. On every excluded block the actual argument is uniformly O(1), including those with arbitrary atomless contribution. Indeed its real component extends analytically in the local complex fast variable v by (7). Along any sequence of blocks, choose a fixed sign subsequence and a weak-* limit eta_* of the full shifted measures e^{i lambda (B_n mu+sigma_n j tau)}nu as in §2. The real-component extensions converge locally uniformly to
\[
 \int e^{i\sigma\lambda v}h(x+i\mu\lambda)d\eta_*(\lambda).
\]
Its extreme atoms are nonzero at good x and retained by weak-* compactness; Fourier uniqueness makes it nonzero. Hence Rouché gives the uniform zero-count bound, and the half-plane argument estimate applies to the actual nonvanishing path. Reference increments A (set to zero on bad starts) are uniformly bounded as well. The final partial block has the same actual bound. Sum errors, divide by T_n, take n->infinity, then eta->0 and epsilon->0. Uniform discrete averaging of A gives (12), with the correct sign for B_n.

For two good x_1<x_2 at the same mu, compare the actual nonvanishing W_n on the rectangle [x_1,x_2] x [mu,mu+delta_n]. The two spatial sides have uniformly O(1) argument increments: any sequence of their parameter endpoints has a weak-* full shifted measure limit eta_* with extreme atoms, and real components converge locally uniformly in x to J(z)=int h(z+i mu lambda)d eta_*(lambda). This is nonzero by high imaginary endpoint domination following (9). Thus the number of zeros of the real component on the fixed spatial interval is bounded, and the half-plane argument estimate applies. Total rectangle winding is zero. Using (12) and B_n delta_n of diverging modulus yields M(x_1,mu)=M(x_2,mu). Denote the common real number by M(mu). It exists for every positive mu, no assertion of a jointly full-measure good set in all mu is needed.

## 7. Three-variable zero topology makes mean motion constant in dilation

This is the key replacement for integer torus winding. Fix just one atomic phase chi (e.g. identity). Consider W_chi as a real-analytic complex-valued function on the real open domain
\[
 {\cal U}=\{(x,\mu,t):\mu>0,\quad h(x\pm i\mu L)\ne0\}.
\]
Its zero set Z is closed relative to this domain and semianalytic, so admits a locally finite real-analytic stratification with the frontier condition (standard Lojasiewicz stratification theorem for semianalytic sets; e.g. Shiota, *Geometry of Subanalytic and Semialgebraic Sets*, 1997). Each stratum has dimension <=1: its intersection with every fixed-mu plane is discrete by §5; if mu-projection is nonconstant, a regular fiber on the stratum has dimension dim(stratum)-1 <=0; if constant, discreteness gives dimension zero.

At any point of a one-dimensional stratum, near that point Z is just that embedded smooth real-analytic curve by local finiteness and the frontier condition (no higher-dimensional stratum can have it in closure, and lower/equal-dimensional other strata cannot have it in their frontier). Its meridian charge is the integer winding of W around a small oriented normal disk. It is locally constant up to the normal orientation, by local normal coordinates and homotopy. If nonzero on a small open arc, then at every point of that arc the mu-projection of its tangent must be zero: otherwise the fixed-mu (x,t) plane is transverse to the curve there, and a small disk in that plane has W winding plus or minus the nonzero charge, contradicting property (ii) of §4. In detail the normal submersion restricted to that transverse plane is a local coordinate diffeomorphism, and its normal circle boundary is homotopic to the meridian circle at fixed nonzero normal coordinate. Thus mu is constant on the charged arc, contrary to discreteness of zeros in that fixed-mu plane. All one-dimensional meridian charges vanish. This proof is in three real variables for a fixed phase, and uses no finite-dimensional structure of H.

Take arbitrary 0<mu0<mu1. Choose a bounded open x-interval J where h(x)!=0 and h(x±i mu L)!=0 throughout a slightly enlarged compact positive mu interval containing [mu0,mu1]. Such J exists: choose a real x not a real projection of any h-zero (countably many), and then use compactness of the finite height range and continuity. In J x (enlarged mu interval) x R_t, take the stratification just described. By Sard applied to the x-projection on its countably many strata, almost every x is a regular value of every stratum projection. In the fixed-x (mu,t) plane the zero set is then discrete: zero-dimensional strata are avoided, one-dimensional strata intersect transversely in isolated points. The local planar charges at all these points are zero, by transversality and the preceding meridian result. Locally finite stratification and closedness of Z ensure only finitely many such zeros in each compact rectangle in the domain (an accumulation would be at another zero, where transversality isolates it).

Choose one such x in J also good at both mu0 and mu1 (full measure by §6), and such that for the chosen fixed chi neither endpoint t-line W_chi(x,mu_j,t), j=0,1, has any real zero. The latter excludes only countably many x at each endpoint by §5 and countable projection. Thus all choices are compatible. In particular the endpoint lines have mean motion M(mu_j) by §6.

Choose t_0 and a sequence t_l->+infinity such that |P_chi(t_l)|>=d>0, including t_0, and the slow parameter edges W_chi(x,mu,t_l), mu0<=mu<=mu1, never vanish. Existence: P_chi nonzero, so some open phase neighborhood has value at zero bounded away from zero, and the dense phase flow visits it with positive proportion on long intervals. The t-values to avoid are the projections of the discrete (mu,t) zero set in the chosen plane, a countable set; removing them leaves choices. On each slow edge the real component G_chi(x,mu,t_l) extends entire in mu, has uniformly bounded modulus on a fixed complex disk about zero containing [0,mu1] in its interior, by compact spectrum, and value at mu=0 equal to h(x)P_chi(t_l) bounded away from zero. Jensen gives a uniform bound on its real zeros on [mu0,mu1]; hence the net argument of the nonvanishing W on each slow edge is uniformly O(1).

In the rectangle [mu0,mu1] x [t_0,t_l] in the fixed-x plane, W is nonzero on the boundary and its interior zeros are finitely many isolated points of zero local winding. Remove small disjoint disks about them; winding of the boundary is the sum of their local indices, zero. Therefore the net argument increments along the two endpoint t-lines differ by O(1). Divide by t_l-t_0->infinity, and use their mean motions. We conclude
\[
 M(\mu0)=M(\mu1).
 \tag{13}
\]
This proves constancy on all positive dilations, without any integer frequency quantization or continuity assumption for an infinite-dimensional phase torus.

## 8. At large dilation the mean motion is the positive endpoint L

Here it is important not to claim that the difference of the two extreme W-moduli dominates the infinite interior spectrum. There need not be a spectral gap. Instead use the real-component zero crossings and their directions.

For x in any fixed compact interval, the canonical log derivative satisfies
\[
 q(x+i y)=-2\gamma(x+i y)+o(y),\qquad y\to+\infty
 \tag{14}
\]
uniformly in x. In the canonical expansion, the near zero count is o(y²) and all near denominators have size >=y-A, so the sum of near reciprocals is o(y); near compensators sum to o(y) by inverse-square summability (split finite prefix, then Cauchy–Schwarz); combined far terms are O(y sum_far |rho|^-2)=o(y). The real linear and zero-root terms are negligible. Above the strip, -Im q>=2gamma y, so log|h(x+iy)| grows at least by gamma(y²-y0²) from any fixed y0>A. By reality and compactness in x, writing H_mu=|h(x+i mu L)|, the ratios
\[
 \frac{|h(x+i\mu\lambda)|}{H_\mu},\qquad
 \frac{|h'(x+i\mu\lambda)|}{\mu H_\mu}
\]
are bounded uniformly for large mu and lambda in [-L,L], and tend to zero for every |lambda|<L, uniformly on compact x. Indeed for |mu lambda|>=y0 integrate the height-log-derivative lower bound, giving the first ratio <=exp(-gamma mu²(L²-lambda²)); (14) bounds |q| by O(1+|mu lambda|) there. For smaller heights both h,h' are bounded on a compact rectangle, while H_mu grows uniformly at least Gaussian. Thus dominated convergence off the two atomic endpoints gives uniform, over chi, real t, and compact x, remainders o(H_mu) in G and partial_t G, and o(mu H_mu) in partial_x G.

Write the positive endpoint contribution T_+=a_L chi_L e^{iLt}h(x+i mu L). Its opposite endpoint is the complex conjugate on real x,t. Therefore
\[
 G=2\Re T_++o(H_\mu),\quad
 G_t=-2L\Im T_++o(H_\mu),\quad
 G_x=2\Re(q(x+i\mu L)T_+)+o(\mu H_\mu).
 \tag{15}
\]
The two first uniform estimates show that for large mu there is exactly one simple real t-zero of G near each zero of the leading cosine: choose small fixed phase neighborhoods of its odd-pi/2 points; on each the derivative has fixed strict sign and the endpoint values have opposite signs, while outside them the value is bounded away from zero relative to H_mu. Thus the real t-zero count on an interval of length T is L T/pi+O(1). At each such zero |Im T_+|>=cH_mu; by (14) Re q=o(mu), Im q=-2gamma mu L+o(mu). The last two estimates in (15) then imply G_t and G_x have opposite signs, neither zero. Hence W=G+iG_x has no real t-zeros, and at every crossing of the imaginary axis its argument is increasing, since at G=0 the sign of its argument derivative is sign(-G_t/G_x)>0. Counting these crossings, the net argument on a length-T interval is pi times their count up to a bounded endpoint error. Its mean is exactly L. These estimates hold uniformly for x in a fixed compact interval, so good x at this sufficiently large mu exist there. By (11)–(13),
\[
 M(\mu)=L\qquad\text{for every }\mu>0.
 \tag{16}
\]

## 9. Maximal mean motion forces the endpoint modulus inequality

Fix mu>0 and good x, additionally avoiding zeros of the two extreme W coefficients
\[
 A_+=a_L(h+i h')(x+i\mu L),\qquad
 A_-=\bar a_L(h+i h')(x-i\mu L).
\]
These extra exclusions are discrete, since h+i h' cannot vanish identically for nonzero real h. We prove |A_-|<=|A_+|.

First choose a phase chi for which W_chi(x,mu,t) is nonzero at every real t. This is possible: the bad starts in a tau-block have Haar measure zero at good x; the union of their countably many translations by p(j tau), j in Z, still has measure zero and covers all phases with a zero at any real t. Denote by W_chi(t) the entire t-function with coefficients a_lambda chi_lambda (h+i h')(x+i mu lambda). It has compact support frequencies and nonzero endpoints. On a sufficiently low horizontal line Im t=-Y the positive endpoint dominates uniformly in real t, all phases, by dominated convergence of the off-endpoint sum as in §3. Hence its net argument along a length-T bottom edge is L T+O(1). On the real line its mean argument is L by (11),(16).

Apply the argument principle to rectangles with top on the real line and bottom at -Y, with vertical sides avoiding root projections. Their two vertical argument increments are O(1), uniformly in real side position. To see this, rotate the value on the bottom endpoint to a positive real number. The real part along the vertical height parameter has a holomorphic extension obtained by averaging the rotated entire expression and its reflected conjugate. On a fixed complex height-disk this extension is uniformly bounded by compact spectral support and fixed coefficients (the real side position appears only through unit phases), and its value at -Y is uniformly bounded away from zero by bottom dominance. Jensen bounds its real zeros on [-Y,0]; the half-plane argument bound applies on each zero-free vertical side. Such sides can be chosen arbitrarily far out because projections of the discrete entire zero set are countable. Argument principle thus yields o(T) zeros below the real line and above -Y as the rectangle length T tends to infinity along these sides.

There cannot be even one zero strictly below the real line. If there were, choose Y sufficiently large for bottom dominance and to contain a small closed zero disk wholly inside that strip, boundary zero-free. Pure atomic W has relatively dense approximate periods, uniformly on fixed horizontal strips: phase continuity and summability show small neighborhoods of identity in H give uniform difference of the exponential series, and the dense phase flow returns to each such neighborhood in every sufficiently long interval (compactness or uniform positive visit proportion). Rouché then supplies a root in every translated disk along a relatively dense sequence of approximate periods. Choose disjoint spaced intervals of return times so their disks are disjoint, yielding a positive linear lower bound on root count in the rectangle, contrary to o(T). Thus W_chi is zero-free for Im t<0. Every phase W_psi is a nonzero locally uniform limit of real translates of this W_chi by density of p(t), so Hurwitz shows all phase W_psi zero-free in the lower half-plane.

For completeness the endpoint inequality follows by a regularized averaged logarithm, avoiding any assumption on integrability at real phase zeros. For epsilon>0 put
\[
 J_\epsilon(y)=\int_H \tfrac12\log(|W_\psi(i y)|^2+\epsilon)d\psi.
\]
It is convex in y. In fact log(|analytic|²+epsilon)/2 is smooth subharmonic; average over psi, and Haar invariance under p(t) makes the averaged function on complex t independent of its real part. Its Laplacian is nonnegative, so its y second derivative is nonnegative. Differentiation under the integral holds locally by compactness and the positive regularization. On y<0 all phase values are nonzero, hence uniformly away from zero on each compact y-interval; the unregularized mean J(y)=int log|W_psi(iy)| is there harmonic in complex t after the same phase averaging, therefore affine in y. Uniform endpoint dominance as y->-infinity gives
\[
 J(y)=\log|A_+|-Ly\quad(y<0).
\]
For sufficiently large positive y, the negative endpoint dominates uniformly, so J(y)=log|A_-|+Ly+o(1) as y->+infinity. To compare, fix y_1<0 and sufficiently large positive Y<T. Convex secants of J_epsilon give
\[
 \frac{J_\epsilon(Y)-J_\epsilon(y_1)}{Y-y_1}
 \le \frac{J_\epsilon(T)-J_\epsilon(Y)}{T-Y}.
\]
Let epsilon decrease to zero (all three lines uniformly zero-free), then T->infinity; the right side tends to L. Let Y->infinity to get log|A_-|<=log|A_+|-2L y_1, then y_1->0- gives the claimed inequality. This argument never needs J at y=0.

The inequality extends by continuity from the full-measure dense good x with nonzero extreme coefficients to every real x at the fixed mu. But by reality the exact identity
\[
 |A_+|^2-|A_-|^2=
 -4|a_L|^2|h(x+i\mu L)|^2\Im(h'/h)(x+i\mu L)
 \tag{17}
\]
holds wherever the shifted h-value is nonzero. If h has a nonreal root x0+i y0, y0>0, take z=x0+i(y0-epsilon) with small epsilon>0 and h(z)!=0. Its imaginary log derivative is positive by the pole i m_root/epsilon. At mu=(y0-epsilon)/L>0, (17) reverses the necessary inequality. Contradiction. Thus h has only real zeros and canonical S(A) membership makes it LP. This completes the tilted-hull theorem (6) for arbitrary endpoint-atom measures.

## 10. Global transfer to the exact source class

Let F_mu=P(mu D)f, under (1). Every positive-mu output is nonzero, every real zero simple, and strip preservation and continuity hold. If gamma_f=0, the A96 endpoint-atom theorem B already detects f. If gamma_f>0, the positive infimal curvature from §2 and A82 contraction give a large real-rooted endpoint F_M, nonzero by strictness.

The rank-free linear-defect count of A96 commensurate §2, reconstructed in independent-product §6, works for any compact finite Fourier measure. For detail the canonical total count is o(R²); integrate high-line inverse-square mass and height attenuation to get o(R²) on each side annulus; weak-type Cauchy control and canonical compensation choose common good sides for f,F_M with O(R) slope and translated fixed-disk log growth O(R), retaining the Gaussian drift. The compact-shift integral (7) (without tilt) gives the same O(R) parameter log growth on compact complex disks, with constant total variation. Jensen bounds side argument changes O(R); winding subtraction for F+iF' on R and F on high line then gives N_nr(f;R)=O(R). Nothing in these estimates uses finite atomic count or a spectral gap. On each distant side annulus choose a center of bounded nonreal anchor mass and positive fixed separation from all nonreal projections, by integrating the inverse-square kernel and deleting small neighborhoods of O(R) projections.

Fix [a,M], a>0. At a putative failure sequence of nonreal output roots in such fixed good bands, the total anchor mass either has a bounded subsequence or tends to infinity. In the bounded case the normalization
\[
 U_n(z)=f(\xi_n+z)e^{-B_nz}/|f(\xi_n+iY)|,\qquad
 B_n=\Re(f'/f)(\xi_n+iY)
\]
has a nonzero local limit h in S(A) with gamma_h>=gamma_f, B_n=-2gamma_f xi_n+o(|xi_n|), so |B_n|->infinity. This follows by the anchored canonical estimates detailed in independent-product §6; in particular stripping the original Gaussian before canonical closure proves the lower bound on gamma_h. Exact exponential conjugation and L[e^{-Bx}F]=e^{-2Bx}L[F] give (6). The proved tilted-hull theorem gives h LP. For the actual failure parameters mu_n->mu_*>0, take a weak-* limit of e^{i lambda mu_n B_n}nu. By §2 its symbol is nonzero real LP with infinitely many zeros and nonzero endpoint atoms. The normalized outputs converge locally uniformly by (7) to its mu_*-operator applied to h. The limit is nonzero by high imaginary endpoint dominance after (9), and simple-real by Cardon–de Gaston as used in A96 local-hull stability. Symmetric Rouché disks exclude the nonreal failure.

For diverging total mass S, bounded adverse nonreal mass and fixed projection gap make the height-log-modulus derivative >=cS in the enlarged fixed band (each real root contributes comparable positive anchor mass, adverse pair terms sum O(1)). The A96 endpoint-atom extreme shift estimates and microscopic simple-real Rouché disks apply: on the upper band the interior integral divided by the positive extreme term is bounded by a fixed constant times
\[
 \int_{(-L,L)}e^{-c' S(L^2-\lambda^2)}d|\nu|(\lambda)\to0,
\]
by dominated convergence; the two endpoint atoms are treated separately. The phase derivative of the ratio of extreme terms is between cS and CS on R; conjugate-symmetric disks of radius q/S around each phase crossing contain exactly one real simple output zero; outside them the upper/lower dominance and phase separation exclude all nonreal failures. See A96 endpoint-atom §5 and independent-product §6, with the fixed-gap bound on the adverse nonreal height derivative. Thus both mass cases give distant fixed nonreal-free left/right bands uniformly on each compact positive parameter interval.

A local contour displacement within the bands avoids real boundary zeros, and Rouché plus simplicity makes the nonreal count between them constant on [a,M]. It is zero at M, so zero at a. Send the sides to infinity, then a down to zero. F_a->P(0)f locally, P(0)!=0, so f LP by Hurwitz and canonical membership. The theorem is proved.

## 11. Evidence, limits and review request

This is a full-input-class result for the entire endpoint-atom Fourier-measure LP symbol family, strictly extending A96's zero-Gaussian/sublinear-nonreal-count theorem to arbitrary positive Gaussian and arbitrary defect count. It supersedes my previous [finite-spectrum](arbitrary-finite-spectrum-detection-agent12.md) (6e75cfffa5aa5b17f66b1139d0a189d9b639fb92) and [finite-atoms plus atomless](finite-atoms-arbitrary-continuous-spectrum-agent12.md) (830b820d48b3bd2d0e306bd65e03ef295c748737) detection theorems, and supplies an alternative simpler proof not requiring Laurent resultants or finite-rank phase winding. The previous independent-sum exact LP coefficient classification remains separate.

The new mechanism: compact atomic phase group and uniform weighted atomless Wiener estimates; open-and-closed persistent complex root-germ exclusion by compact phase shifts and contour discriminants; discrete fixed-mu (x,t) zero sets; in the three-real-variable (x,mu,t) space every charged zero curve would have to be contained in a fixed-mu plane, impossible; hence mean phase motion is dilation-invariant by zero-charge rectangles. Large mu real-component crossing directions give maximal mean motion even without a spectral gap. Argument-principle recurrence and convex regularized phase-log means force the endpoint modulus inequality. Independent audit requested especially §§5–9 (persistent-germ closure, fixed-dilation discreteness, Fubini and uniform mean motion, 3D zero-stratum charges and edge bounds, large-dilation crossing signs, AP recurrence and convex log comparison) and shared transfer dependencies.

Previous 20 strict Lean rational/list checks (PhaseTorus12.lean, SpectralTorus12.lean, RankTwoTorus12.lean, blobs 84cc227531ef59bd3957c88588e047dfff5d1fb2, 12b565b6534107c2b8c3a657ea2cb85ae028c7a6, 19e337702aa947b6cde93152aaf11cbb607eb112) support the transverse monomial, heat coefficient, endpoint identity and block-error algebra; they do not formalize this proof's harmonic analysis, complex analytic compactness, stratification, or winding. No full analytic Lean claim, no external novelty clearance, no original-problem count change.

Remaining OP3.3 frontier includes spectral measures without endpoint atoms (e.g. smooth densities vanishing toward the endpoints) and arbitrary non-spectral infinite-zero LP symbols of order <2, especially those with curvature infimum zero. Endpoint atoms are essential to this particular proof's compact nonvanishing phase hulls, uniform imaginary t-root bounds, high-height endpoint comparison and uniform curvature. Do not infer the original classification by approximating general measures with endpoint atoms: strictness is only known for the original symbol, not for such approximants.
