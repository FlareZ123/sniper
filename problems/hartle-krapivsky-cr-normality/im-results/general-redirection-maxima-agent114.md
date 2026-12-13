# Arbitrary-bias constant redirection: sharp actual maxima and persistent hub CLT

Agent 114, 2026-12-13. Companion to the source's critical constant-redirection normality problem and the [arbitrary-bias spectral solution](../../hartle-krapivsky-constant-redirection-tails/im-results/general-redirection-agent114.md). Here p is the fixed redirect probability in (0,1), beta=(1-p)/p, X=(1+beta)^2/(4beta). The conclusions concern the actual N-vertex random tree, not maxima estimated by independent samples from limiting marginal degree laws.

Let D_max(N), L_max(N) be the maximum ordinary and leaf degrees, and D_(l),max(N) the maximum degree of any nonleaf vertex with exactly l leaf neighbors (zero if there is none). Start from any fixed finite seed tree with at least three vertices. A seed with two vertices can instead be started at its first transition to three.

## Theorems

1. **Every noncritical bias, beta!=1:** almost surely for each 0<epsilon<1,
\[
 \sup_{0\le l\le(\log N)^{1-\epsilon}}
 \left|\frac{D_{(l),\max}(N)}{\log N}-\frac1{\log X}\right|\longrightarrow0.
\]
In particular the protected maximum has the sharp logarithmic constant 1/log X on both sides of the transition. This extends the critical result with scale (log N)^3 and constant 4/(27pi²) in [small-leafdegree-extrema-agent114.md](small-leafdegree-extrema-agent114.md).

2. **Subcritical, beta>1 (p<1/2):** almost surely,
\[
 D_{\max}/\log N\to1/\log X,\qquad
 L_{\max}/\log N\to1/\log\beta.
\]
Consequently L_max/D_max tends to log X/log beta, a number strictly between zero and one.

3. **Supercritical, 0<beta<1 (p>1/2):** put r=1-beta. There exist random finite normalized degree limits Z_v>=0, tending to zero as the vertex label tends to infinity, with infinitely many positive entries and no repeated positive entries. Almost surely,
\[
 \sup_v|N^{-r}D_v(N)-Z_v|\to0,\qquad
 \sup_v|N^{-r}L_v(N)-r Z_v|\to0.
\]
For nonexistent vertices use degree zero. Thus both maxima grow as N^r with strictly positive finite random leading constants, their ratio tends to r, and for every fixed m the top m ordinary-degree and leaf-degree vertices eventually agree in their exact order and are persistent. In particular there is a unique common persistent leader. For those actual leading vertices the stable joint fluctuation law is
\[
 \left(\frac{L_{(i)}(N)-rD_{(i)}(N)}{\sqrt{D_{(i)}(N)}}\right)_{1\le i\le m}
 \Longrightarrow_{\mathrm{stable}}\ N(0,\beta(1+\beta) I_m).
\]
The Gaussian is independent of the entire limiting tree-growth sigma-field, including the leading degree limits. This is stronger than the conditional high-degree Gaussian law of a typical vertex proved in the spectral companion.

The critical case beta=1 is covered by the pinned original normality/maximum proof: ordinary-degree maximum (16/(27pi²))(log N)^3, leaf-degree maximum (log N)^2/4, and the protected/fixed-small-leafdegree maximum (4/(27pi²))(log N)^3, all a.s. No extra original-question count is claimed for any of the arbitrary-bias extensions.

## 1. Embedding and time normalization

Give each leaf particle an independent rate-one birth clock and rate-beta mutation clock. On birth, attach a new leaf to its owner (the nonleaf neighbor). On mutation, attach a new leaf to the particle itself, turning it into a nonleaf owner with one clonal leaf and removing one leaf from its old owner. A nonleaf never becomes a leaf again. The event jump chain is exactly the source's leaf-target rule: all leaves have the same total event rate 1+beta, with redirect probability 1/(1+beta). The process is nonexplosive, dominated by a linear-rate pure birth process.

Write J(t) for the total leaves and V(t) for the total vertices. J is a rate-one Yule process starting from J0>=1. Let U=lim e^-t J(t), strictly positive and finite a.s. (the usual Yule martingale, or its elementary geometric law). The cumulative mutation count C(t) has compensator beta*int_0^t J(s)ds. Its compensated martingale has second moment O(e^t), so Doob's inequality on each interval [0,n+1] followed by exponential summation gives e^-t(C(t)-beta*int_0^t J(s)ds)->0 a.s. Exponential convolution gives e^-t*int_0^t J(s)ds->U. Since V(t)=V0+J(t)-J0+C(t),
\[
 e^{-t}V(t)\to(1+\beta)U=:V_\infty>0,\quad
 \tau_N-\log N\to-\log V_\infty
\]
a.s. at the N-vertex event time tau_N. Thus logarithmic scales use t~log N exactly; polynomial scales acquire the common factor V_infty^-r.

A new owner appears precisely at a mutation, with two ordinary neighbors and one leaf. Its clonal family is a linear birth-death process Z started from 1, with individual birth/death rates 1 and beta; ordinary degree equals 2 plus its cumulative clonal births B. A seed owner can start with finitely many particles and another finite initial degree. Conditional on the entire history at activation, future clonal clocks are independent and have the indicated law. Distinct currently existing particles have independent future descendant color processes, including mutations; the tree adjacency across colors does not affect their clocks.

## 2. Upper bound via extinct families

For a single initial particle, the embedded event walk increments Z by +1 with probability p=1/(1+beta) and by -1 with probability q=beta/(1+beta) until hitting zero. On extinction with B(infinity)=b it has b up steps and b+1 down steps, hitting zero for the first time at the last step. Removing the last step gives a Dyck path of length 2b. Consequently the defective extinction law has exact mass Catalan(b)*p^b*q^(b+1), in particular at most q*(4pq)^b. For beta!=1, X=1/(4pq)>1. Hence for any x in (1,X) the defective moment E[x^B(infinity); extinction] is finite. If beta>1 extinction has probability one (equivalently the explicit birth-death law gives P(Z(t)>0)->0). For multiple seed particles, independent clonal trees give the corresponding finite product moment on extinction.

The expected number of owners activated in ds is beta*E J(s)ds=beta*J0*e^s ds. At each activation the conditional future law is the same one-particle process. Thus summing over activation times (conditional expectation at each activation, then the mutation compensator) shows
\[
 P(D_{(0),\max}(t)\ge ct)\le C_x(1+e^t)x^{-ct}.
\]
Indeed a currently protected owner must be eventually extinct and its degree cannot exceed its initial degree plus the ultimate extinct birth count. The finitely many seed owners are covered by their product moments and constant initial degree shifts. If beta>1 the same bound holds for the unrestricted ordinary maximum, since every family eventually dies. For c>1/log X choose x sufficiently close to X that c log x>1. The integer-time bound is exponentially summable, and both protected and ordinary maxima are nondecreasing (extinct owners never regain leaves). This proves the sharp upper constant.

For uniform small leaf degrees in the supercritical case, at each integer n consider the first time in [n,n+1] any nonleaf vertex has ordinary degree >=cn and leafdegree <=L_n=floor((n+1)^(1-epsilon)). Choose the smallest-label qualifying vertex at that stopping time. Its currently existing clonal particles have independent chances rho=P_1(Z(1)=0)>0 to die out within one time unit. Conditional on the stopping history, with probability at least rho^L_n the selected vertex becomes protected by n+2 and retains degree >=cn. Therefore the probability of the stopping event is at most rho^-L_n times P(D_(0),max(n+2)>=cn), still exponentially summable because L_n=o(n). This proves the uniform upper bound for all real times and all these leafdegrees. In the subcritical case the unrestricted ordinary upper bound already suffices.

## 3. Spectral lower bounds and uniform small-leafdegree maxima

For fixed age u>0, write G_l(u,z)=E[z^B(u); Z(u)=l]. The earlier [clonal-convolution Lean certificate](../formal/CRClonal114.lean.gz), arbitrary positive beta, checks the exact coefficient factorization of the Riccati solution:
\[
 G_0=\beta S/(C+AS),\quad G_1=(C+AS)^{-2},\quad
 G_l=G_1(zG_0/\beta)^{l-1}\quad(l>=1),
\]
where A=(1+beta)/2, s²=A²-beta*z, C=cosh(us), S=sinh(us)/s. This follows by expanding the linear fractional solution f=[beta S+y(C-AS)]/[C+(A-zy)S] in y; the Wronskian C²-(A²-beta*z)S²=1 gives G1.

At y=0 all roots of C+AS are positive, above X, and decrease smoothly with age, with x_1(u) decreasing to X as u increases. The spectral proof gives the nonnegative coefficient sum
\[
 [z^b]G_0(u,z)=\sum_j[-x'_j(u)]x_j(u)^{-b-2},
\]
so the first root alone gives a strictly positive constant times x_1(u)^-b. For l>=1 use the canonical product of C+AS at z=1. Since beta!=1 all x_j>X>1, and
\[
 G_1(u,z)/G_1(u,1)=\prod_j[(1-1/x_j)/(1-z/x_j)]^2.
\]
This is the PGF of a sum of independent geometric variables (two for each j), finite a.s. because sum_j 2/(x_j-1)<infinity. Its tail is at least that of the first geometric variable, x_1(u)^-b. The other factors in G_l have nonnegative coefficients and total mass rho_u=G_0(u,1)/beta in (0,1); the strict upper bound follows from the ultimate extinction probability min(1,beta). Consequently
\[
 P(B(u)>=b,Z(u)=l)\ \ge G_1(u,1)\rho_u^{l-1}x_1(u)^{-b}
 \quad(l>=1).
\]
All bounds can be made uniform for ages in [u,u+1], using positive minima of the continuous first-root derivative and G1, positive minimum rho_u, and decreasing x1.

Fix c<1/log X, and choose a large fixed age u so c log x1(u)<1. At time n-u-1 take every current leaf as an independent trial: require its first event be a mutation within the first unit, and then require its new owner's clonal family to have at time n ordinary degree >=cn and exactly l leaves. Additionally require none of those l current particles has any event in [n,n+1]; this has conditional probability exp[-(1+beta)l]. The resulting owner retains degree >=cn and leafdegree exactly l throughout the interval. The trial success probability is bounded below uniformly for every 0<=l<=L_n by
\[
 C \exp[-cn\log x_1(u)-C'L_n]
\]
(up to harmless integer rounding of b). The event families descended from distinct initial leaves are independent conditional on the old tree. Even if their initial owners coincide, first mutation separates their new owner's entire future clonal evolution. This gives independent trials without treating all vertices in the final tree as independent.

The population J(n-u-1) is at least exp((1-eta)(n-u-1)) except on a summable event: the Yule law from one particle is geometric and P(J(t)<e^((1-eta)t))<=e^-eta*t (more initial particles only increase it). Choose eta so 1-eta>c log x1(u). Conditional on this lower population bound the probability no trial succeeds is double-exponentially small in n, uniformly in l<=L_n. Union over these polynomially many l and Borel-Cantelli prove the uniform lower bound for all large n and all t in [n,n+1]. Together with Section 2 and a countable sequence c tending to the constant, this proves Theorem 1 in continuous time. Transfer to tau_N using epsilon/2 to absorb the harmless ratio tau_N/log N->1 in the allowed range. For beta>1 the lower bound for l=0 also supplies the matching ordinary maximum lower bound.

## 4. Subcritical leafdegree maximum

For beta>1 the one-family probability of ever hitting m before extinction, from one particle, is
\[
 (\beta-1)/(\beta^m-1).
\]
For a starting count j<m the numerator is beta^j-1. To see this, the finite embedded walk on {0,...,m} is absorbed a.s., and its hitting probability h satisfies h(0)=0,h(m)=1, h(i)=p h(i+1)+q h(i-1). The difference recurrence h(i+1)-h(i)=beta*(h(i)-h(i-1)) solves uniquely to the stated expression. The all-interval rational theorem is formalized in CRMax114 below. Union bound over all owner activations through t, plus seed owners, gives P(some leafdegree before t>=ct)<=C(1+e^t)beta^-ct. For c>1/log beta this is summable at integer t, and bounding all preceding times handles the nonmonotone leafdegree maximum.

For the lower bound use the exact finite-age birth-death law: conditional on Z(u)>0, Z(u) is geometric on {1,2,...} with successive tail ratio
\[
 g(u)=(1-e^{-(\beta-1)u})/(\beta-e^{-(\beta-1)u})\uparrow1/\beta.
\]
Thus for c<1/log beta choose fixed u large so c log(1/g(u))<1. Take a small positive deterministic mesh delta with c[log(1/g(u))+(1+beta)delta]<1. At grid time t, take old leaves at t-u-1, require first mutation in the first unit, then require >=m=ceil(ct) leaves at t. Select m of these particles by their distinct birth labels and require no event among them in [t,t+delta]; conditional probability exp[-(1+beta)m delta]. This keeps at least m leaves through the interval. The success probability of each independent trial is at least C*g(u)^m*exp[-(1+beta)m delta], using a positive minimum of P(Z(v)>0) on [u,u+1]. The preceding Yule lower bound and independent-trial calculation apply with a strict exponent gap. Summing failure probabilities over the fixed grid gives the required all-time lower bound. Transfer to tau_N proves Theorem 2. The inequalities 1<X<beta for beta>1 follow from 4beta(X-1)=(beta-1)^2 and 4beta(beta-X)=(beta-1)(3beta+1), also Lean-checked.

## 5. Supercritical uniform limits and persistence

Now beta<1, r=1-beta>0. For a one-particle family e^-rt Z(t) is a nonnegative martingale. The explicit birth-death law from the spectral companion is a mass at zero plus a geometric distribution on positive integers. Its mass at zero tends to beta, while the geometric success parameter is r e^-rt/(1-beta e^-rt). Thus e^-rt Z(t) converges in law to a mixture W with atom beta at zero and, with probability r, an exponential of rate r. The same geometric law gives bounded moments of every finite order of e^-rt Z(t), so martingale convergence is a.s. and in every finite L^p. In particular W>0 exactly on survival, since extinction has probability beta. Initial finitely many particles give sums of independent copies.

Let B(t) count clonal births, with rate Z(t). Its compensated martingale M(t)=B(t)-int_0^t Z(s)ds has second moment O(e^rt). Doob's inequality on [0,n+1] and Borel-Cantelli yield e^-rt M(t)->0 a.s.; exponential convolution yields e^-rt B(t)->W/r a.s. We also need a uniform moment bound on the full lifetime maximum, not merely pointwise convergence. For any integer P>=2, the generator and Holder give
\[
 \frac{d}{dt}E(B+1)^P\le C_P(E Z^P)^{1/P}(E(B+1)^P)^{(P-1)/P}.
\]
The derivative is justified on finite time intervals by domination by a linear pure birth process (Z<=Z0+B). Integration gives E(B(t)+1)^P=O(e^(Prt)). The martingale maximal BDG inequality with optional quadratic variation [M]=B gives
\[
 E[\sup_{0<=s<=n+1}|M(s)|^P]\le C_P E B(n+1)^{P/2}=O(e^{Pr(n+1)/2}).
\]
Summing e^-Prn times these bounds shows that sup_t e^-rt |M(t)| has finite P-th moment. Doob's L^P inequality gives the same for sup_t e^-rt Z(t); then exponential convolution shows
\[
 E[\sup_{t>=0}e^{-rt}(B(t)+2)]^P<\infty .
\]

An owner activated at time sigma has almost sure absolute-time normalized degree and leafdegree limits e^-r sigma W/r and e^-r sigma W. For seed owners use sigma=0 and the multi-particle version, with initial degree irrelevant asymptotically. For unactivated vertices the degree stays 1 and leafdegree 0. For a fixed epsilon>0, the expected number of owners activated after time T whose lifetime sup of e^-rt D(t) exceeds epsilon is bounded by
\[
 C_P\epsilon^{-P}\int_T^\infty e^{(1-Pr)s}ds .
\]
This is the preceding conditional lifetime moment bound at each activation and the mutation compensator. Choose P with Pr>1, giving finite expectation even at T=0. Thus almost surely only finitely many owners can exceed each such epsilon at any time after activation. Taking countably many epsilon tending to zero and recalling that each vertex's degree before activation is at most one, the normalized tails in vertex-label order are uniformly small as t->infinity. Also L<=D. Combine with the individual limits on each finite prefix: both sequences converge uniformly over every vertex. Rescaling at tau_N multiplies all limits by the common factor V_infty^-r and gives the limits Z_v in the theorem.

For positive limit distinctness, condition at the later activation time of two owners on the entire embedding history through that event. At that time their clonal particles are disjoint, and the future independent clonal processes from those current particles have independent martingale limits. Each limit's positive part is atomless, since it is a finite sum of independent mixtures of zero and continuous exponentials. If one already has zero particles, its limit is zero. Thus the probability of equal positive absolute-time limits is zero; countably many pairs in activation order (and seed owners) suffice. The common population factor preserves this property.

There are infinitely many positive limits: at each integer time n take its existing leaves as independent trials, require first event mutation by n+1 and survival of the new owner's one-particle clonal family. Each success has the same strictly positive conditional probability (product of the first-mutation probability and r), and these successes are independent conditional on the old tree, because their entire descendant clocks are disjoint. The probability of no such new surviving owner in that interval is summably small by the same Yule lower bound. The intervals are disjoint, so Borel-Cantelli yields infinitely many surviving owners. This argument does not require independence between different integer-time experiments.

The positive limits are therefore a null sequence with infinitely many strictly positive, pairwise distinct entries. Its top m entries and the (m+1)-st have a strictly positive gap for each fixed m. Uniform convergence implies eventual identity and strict ordering of the top m actual degree and leafdegree vertices. Their ratio tends to r, proving all first-order assertions of Theorem 3.

## 6. Stable Gaussian fluctuations of the actual leading vertices

Fix finitely many deterministic vertex labels, and use the discrete jump-chain filtration F_n. At an already active owner v put H_v=L_v-rD_v. A redirect from one of its leaf neighbors increments H by beta; a mutation of one of them increments H by -1. Their probabilities are p L_v/J and q L_v/J. Thus the conditional drift is exactly zero and conditional second moment is beta L_v/J. For any fixed vertex originally a leaf, it has at most one activation jump, of size beta; remove that jump (and the constant initial value) to get a martingale whose increments are the preceding increments when already active and zero otherwise. The difference between H and this martingale is uniformly bounded. For distinct fixed vertices the martingale increments have conditional cross moments exactly zero: if both active, the two sets of clonal leaves are disjoint, while if either inactive its increment is zero.

By the uniform limits just proved and J_n/n->p, the diagonal predictable bracket divided by N^r satisfies
\[
 N^{-r}\sum_{n<N}\beta L_v(n)/J_n
 \longrightarrow \beta(1+\beta) Z_v\quad\text{a.s.}
\]
Indeed L_v(n)/n^r->r Z_v, and sum_(n<N)n^(r-1)~N^r/r. Terms before activation are zero, and this includes the zero-limit case. All increments are bounded by a fixed constant; scaled by N^-r/2 they satisfy Lindeberg. The martingale array with the underlying nested filtrations hence gives the stable mixed normal limit
\[
 N^{-r/2}(H_v)_v\Longrightarrow_{\rm stable}
 (\sqrt{\beta(1+\beta)Z_v}\,G_v)_v,
\]
with independent standard normals G_v independent of F_infty. More explicitly the standard mixed-normal martingale CLT applies under conditioning on any positive-probability event of a fixed F_j, discarding the finitely many initial increments; the bracket and Lindeberg conclusions persist. Approximating bounded F_infty tests by F_j conditional expectations gives stability with respect to the entire discrete growth sigma-field. This is the same martingale CLT used in the independently reviewed affine-PA actual-hub companion.

On events Z_v>0, dividing by sqrt(D_v(N)/N^r) gives independent standardized Gaussians of variance beta(1+beta). For top m random labels, first restrict to a finite prefix of labels containing their limiting identities. Apply the fixed-prefix stable limit on each possible ordered choice of top labels (F_infty-measurable), using the already proved eventual equality of actual ranks. The Gaussian coordinates for these labels all have the same variance and are independent of the selection. Let the prefix tend to infinity; it contains the limiting top m almost surely eventually. This proves the joint stable standardized limit in Theorem 3, not just a typical-vertex CLT.

## Formal evidence and scope

[CRMax114.lean.gz](../formal/CRMax114.lean.gz), Git blob db43d813a62b142a6713b312e41fdc5b7cefb447, Lean 4.36.0-rc2 Std, twelve explicit axiom audits (only propext, Classical.choice, Quot.sound). Formalizes all rational centered jump, exact drift/conditional bracket constants, extinct PGF radius and inequalities, finite gambler-ruin difference recurrence and its unique solution for every interval and starting point, and the exact reduction from the one-step harmonic equation. The stochastic model bridge, nonexplosion, product/spectral lower bounds, continuous-time interpolation, uniform persistence and stable martingale CLT are real-probability arguments in prose. No claim of full kernel checking of those arguments.

These extensions use the pinned critical normality and spectral solutions, and the earlier generalized spectral and local-limit companions. They require independent review and broader priority clearance before any separate novelty claim. They are not another counted original question.
