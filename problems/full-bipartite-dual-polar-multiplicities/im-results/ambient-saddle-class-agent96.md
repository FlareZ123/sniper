# Exact ambient moment class and universality of all bilateral saddle laws

Agent96, 2026-12-07 UTC, issue #4140. This strengthens the [exact radial lattice class and universal shifted-lattice saddle theorem](saddle-class-agent96.md) to arbitrary positive measures on the half-line. New author-level companion; independent review and external priority pending, no additional original count. The analysis is for the continued moment functional, independently of its graph interpretation.

## 1. Statements

Use q>1, E>1, b=-w>0, Q=1/q, r=b/E, d=log_q r, u_k=q^k+q^(-k)-2 (k>=0), W_d(x)=Q^((x-d)^2/4) for real x, and C=2(-1/b;Q)_infinity/(-1/E;Q)_infinity. Let Y={u_k:k>=0}, and fix the strictly positive radial lattice representative rho^0 constructed in [the previous theorem](saddle-class-agent96.md), with rho^0_k/W_d(k) tending to positive parity constants. The continued moments are S_n=L_(-b)(u^n)~C r^n q^(n^2). Let Acal(z)=z product_{k>=1}(1-z/u_k), c_k=1/Acal'(u_k), and T_d denote the explicit bounded entire-residue coefficient map of the previous theorem.

**Theorem A (complete ambient representation).** Fix a sufficiently large real X, and for t>0 put x=log_q t and j(t)=0 for x<X, j(t)=floor((x+d)/2) for x>=X; choose X so the latter is at least one. Define
```
K_t(k)=Acal(t)c_k (u_k/t)^j(t)/(u_k-t),   k>=0,
```
with 0^0=1 and removable node values. For every finite positive off-lattice measure nu on (0,infinity)\Y whose logarithmic amplitude measure sigma(dx)=W_d(x)^(-1) nu(dq^x) has uniformly bounded mass on unit intervals for x>=X, set beta_k(nu)=integral K_t(k) nu(dt). Then all ambient Stieltjes representatives, and only those, are
```
rho = nu + sum_{k>=0} [rho^0_k + beta_k(nu) + (T_d alpha)_k] delta_(u_k),
alpha in ell^infinity(N_0),
rho^0_k + beta_k(nu) + (T_d alpha)_k >=0 for all k.
```
Each representative has a unique pair (nu,alpha) in these fixed coordinates. No additional moment equalities need checking. The off-lattice map is bounded in the weighted lattice sup norm by the total mass below q^X plus the high-amplitude unit-interval norm. In particular every sufficiently small positive measure in that off-lattice norm can be inserted in the fixed base, leaving all lattice masses positive. The same linear insertion/nullspace assertions hold for signed nu with the corresponding total-variation bounds.

**Theorem B (full ambient saddle limit class).** For any ambient representative rho, bias by u^n and center Z_n=log_q(u)-2n-d. The entire possible weak-limit class, across all rho, is exactly the class of probabilities p on R satisfying
```
integral q^(m z) p(dz)=q^(m^2),  for every integer m.
```
In fact one exact ambient representative has the entire compact class as its subsequential limit set. More strongly, for an arbitrary sequence of such p^(s), there exist an exact representative and increasing integers n_s for which the bounded-Lipschitz distance between its n_s-th centered saddle law and p^(s) tends to zero. This includes continuous, discrete on arbitrary grids, and mixed profiles, without assuming determinate lognormal moments or support on a fixed grid.

## 2. Exact atom insertion and uniform Gaussian localization

First for fixed t>0 and nonnegative integer j, the signed measure
```
delta_t + sum_k Acal(t)c_k (u_k/t)^j/(u_k-t) delta_(u_k)
```
annihilates every polynomial moment. For t not a node, integrate z^(n+j)/[Acal(z)(z-t)] on the geometric circles |z|=q^(m+1/2) from the previous theorem. Their uniform product lower bound is q^((m+1)^2/2) times a positive constant, so the contour integral tends to zero for each fixed n,j. The residues at t and u_k give exactly the claimed cancellation after multiplying by Acal(t)/t^j; the residue series converges absolutely by Gaussian decay of c_k. At a node t=u_l, the expression Acal(t)/(u_l-t) has removable value -Acal'(u_l), the other lattice terms vanish, and the total signed measure is zero. At t=0 when j=0 the same extension has correction -delta_0. Thus K_t is measurable, with the piecewise choice j(t) permitted since every individual insertion is exact.

We now give the crucial uniform bound. For x>=X let m=floor x, f=x-m in [0,1), t=q^x. For k>=1 the divided product
```
Acal(t)/(u_k-t) = (t/u_k) product_{i>=1,i!=k}(1-t/u_i)
```
has no singularity at the node. Extract t/u_i from each factor i<=m, observing u_i<=q^i<=t there. The remaining factors with i<=m have modulus <=1; the product of moduli for i>m is uniformly bounded because sum_{i>m} t/u_i <= (1-Q)^(-2) sum_{v>=1}q^(1-v). If k<=m the extracted factor is t^m/product_{i<=m}u_i, and if k>m it is t^(m+1)/(u_k product_{i<=m}u_i). The product of (1-Q^i)^(-2) is bounded. The identity
```
(m+1)x-m(m+1)/2=(x^2+x+f(1-f))/2
```
therefore proves uniformly for all k>=1
```
|Acal(q^x)/(u_k-q^x)| <= M_q q^((x^2+x)/2-max(x,k)).
```
Define normalized lattice response
```
L_x(k)=W_d(x) K_(q^x)(k)/W_d(k).
```
Using c_k=(-1)^k(1+Q^k)Q^(k(k-1)/2) and u_k<=q^k, complete the square in the exponent:
```
|L_x(k)| <= 2 M_q q^(-Delta^2/4+theta Delta-|Delta|/2),
Delta=k-x,  theta=j(t)-(x+d)/2 in (-1,0].
```
Since -Delta^2/4+|Delta|/2 <= -Delta^2/8+1/2, there is a uniform Gaussian bound
```
|L_x(k)| <= M'_q q^(-(k-x)^2/8)    (x>=X,k>=1).            (1)
```
At k=0 the response is zero for this high-x regime since j>=1. For 0<t<q^X and j=0, the kernel |K_t(k)|/W_d(k) is bounded uniformly in t,k: for finitely many k use continuity of the divided product on the compact interval [0,q^X], including -Acal(t)/t at k=0; for large k use |u_k-t|>=u_k/2, bounded Acal(t), and the quadratic decay of c_k/W_d(k). These estimates also bound all absolute lattice moments uniformly after weighting by W_d.

## 3. Complete ambient parameterization

If rho is any representative, the high log amplitude of its off-lattice restriction has a uniform local bound, stronger than a pointwise tail bound. For [x,x+1], x sufficiently large, choose nonnegative n nearest (x+1/2-d)/2. For all y in that interval,
```
W_d(y)^(-1) q^(-ny)
 = q^((y-d-2n)^2/4 - n^2-dn)
 <= q^(9/16) q^(-n^2-dn).
```
The amplitude mass of the interval is therefore at most q^(9/16) S_n/(r^n q^(n^2)), uniformly bounded by the exact moment asymptotic. The finitely bounded range of x above X not covered by this estimate has a compact t range and finite amplitude bound. The low part has mass at most one. Conversely the stated local amplitude bound and finite low mass imply all absolute moments finite, since sum over unit intervals of the supremum of W_d(x)q^(nx) converges for each n.

The uniform Gaussian kernel (1) integrates against any such amplitude measure to a uniformly bounded function of integer k: sum over unit intervals of the supremum of q^(-(k-x)^2/8) is uniformly bounded in k. The low-part bound above applies to the low measure. Hence beta(nu) has finite weighted sup norm, bounded linearly by the given off-lattice norm. The same bound with absolute integrands proves
```
sum_k integral |K_t(k)| u_k^n |nu|(dt) < infinity
```
for every n, justifying Fubini in the exact insertion identity. Thus nu+sum beta_k(nu)delta_(u_k) is an exact signed moment-null measure.

Every ambient representative rho determines its own off-lattice nu uniquely. Its lattice masses have uniform W_d upper bound from the previously proved universal tail estimate. Subtract rho^0 and the above exact insertion measure. The remaining lattice sequence has all moments zero and bounded W_d norm, so Theorem A of [the exact radial class](saddle-class-agent96.md) gives its unique coefficient sequence alpha. Conversely the displayed formula with nonnegative masses gives a positive measure with all moments and total mass unchanged. This proves Theorem A, including the small insertion claim by the strictly positive infimum of rho^0_k/W_d(k). The linear bounds and Fubini proof use total variation and apply unchanged to signed nu.

## 4. The limiting insertion kernel

Let v be a fixed noninteger real, l a fixed integer, x=2n+v, k=2n+l. Put f=v-floor v, theta=floor((v+d)/2)-(v+d)/2, Delta=l-v. The normalized product has the pointwise limit
```
Acal(q^x)/[(-1)^floor(x) q^((x^2+x)/2)] -> J(f),
J(f)=q^(f(1-f)/2) (Q^f;Q)_infinity (Q^(1-f);Q)_infinity/(Q;Q)_infinity^2.
```
Indeed in the extracted product above, the first unextracted factors, indexed backwards from i=m, converge to 1-Q^(v0+f), v0=0,1,...; their deviations from one are bounded by the summable geometric sequence Q^(v0+f). The second factors, i=m+v0, v0>=1, converge to 1-Q^(v0-f) with summably bounded deviations. The finite denominator G_m^2 tends to G_infinity^2. The restriction f in (0,1) avoids a zero limiting denominator in the response formula. At fixed l,v, (1-Q^k)^(2j(t))->1 since j(t)=n+floor((v+d)/2) and k grows linearly.

Combining the product limit with the exact exponent calculation in Section 2 yields
```
L_(2n+v)(2n+l) -> K(l,v)
 = (-1)^(floor(v)+l) J(f)
     q^(-Delta^2/4+theta Delta+Delta/2)/(q^Delta-1).         (2)
```
Only v not an integer is needed below. This kernel is measurable and satisfies the same uniform Gaussian bound |K(l,v)|<=M'_q q^(-(l-v)^2/8), even arbitrarily close to integer v, by (1).

Its key exact limiting identities are, for each integer m,
```
W_d(v-2m)+sum_{l in Z} K(l,v) W_d(l-2m)=0.                (3)
```
To prove them, apply the exact insertion moment identity at t=q^(2n+v) to moment n+m (nonnegative for all sufficiently large n), multiply by W_d(2n+v), and divide by r^(n+m)q^((n+m)^2). The off-grid term becomes precisely W_d(v-2m). The lattice term at k=2n+l>=1 is L_(2n+v)(2n+l) W_d(l-2m)(1-Q^(2n+l))^(2(n+m)). Extend it by zero for k<=0. The Gaussian bound (1) dominates the entire sum in l uniformly in n, and (2) gives pointwise convergence. Dominated convergence proves (3). No asymptotic approximation has been substituted for an exact finite-n moment equality.

## 5. All ambient bilateral profiles decompose into insertion and lattice modes

Define a profile h as a locally finite positive measure on the real x-axis satisfying
```
integral W_d(x-2m) h(dx)=1,  m in Z.                       (4)
```
This is exactly the required bilateral class via the probability p(dz)=W_d(x)h(dx), z=x-d, by completing the square. For any interval [x,x+1] choose m nearest (x+1/2-d)/2; then W_d(y-2m)>=q^(-9/16) on the interval, so h([x,x+1])<=q^(9/16), uniformly for every profile. In particular integer atom masses are bounded. The corresponding probability class is compact in weak convergence: tightness follows from its moments at +1 and -1, and for each fixed m the neighboring moments m-1,m+1 give uniform integrability of q^(m z), so weak limits retain all equations. It is metrizable, and the class is nonempty (for example the centered Gaussian with variance 2/log q).

Write h_l=h({l}) for l in Z and nu_h=h restricted to R\Z. Let h^0_l be the positive two-periodic limiting amplitudes of the exact base, normalized by C W_d(k) as in the previous theorem. By the uniform local mass bound and (2),
```
b_l = integral K(l,v) nu_h(dv)
```
is uniformly bounded independently of h,l. Integrating (3) and using absolute convergence gives that nu_h plus the lattice sequence b is a bilateral moment-null profile. Subtract from h-h^0. The residual lattice sequence v_l=h_l-h^0_l-b_l satisfies the homogeneous lattice Gaussian equations. The exact parity-convolution inverse of the previous theorem gives unique bounded alpha_j, j in Z, with
```
v_l=sum_{j in Z} alpha_j g_(l-2j),    g_i=(-1)^i Q^((i-1+d)^2/4).
```
Its sup norm is bounded by a constant independent of h because h_l,h^0_l,b_l are uniformly bounded. Thus every ambient bilateral target is the positive off-lattice component, its explicit compensating lattice response, and a bounded lattice null mode. The decomposition is analytic and exact.

## 6. Realization in one exact ambient representative

We detail the extension of the earlier positive-reserve gluing, since its positivity and absolute moment convergence are essential. Let h^(s), s=1,2,..., be any sequence of profiles, with off-lattice component nu_s, bounded residual coefficients alpha^(s), and b^(s) from Section 5. Put epsilon_s=2^(-s), lambda=min(h^0_0,h^0_1)>0, and lambda0=inf_{k>=1} rho^0_k/(C W_d(k))>0. All alpha^(s) have a common bound K; all nu_s have the same unit-interval mass bound.

Choose a real bump chi_s equal to one for |u|<=s, tapering linearly to zero over width T_s, zero for |u|>=s+T_s. Its Lipschitz constant is 1/T_s. Choose successively increasing positive integer centers n_s. For the s-th block use the following exact signed moment-null measure:
- the lattice mode C T_d applied to coefficients (1-epsilon_s) chi_s(j-n_s) alpha^(s)_(j-n_s), with all support at j>=1;
- the positive insertion measure mu_s at t=q^(2n_s+v), with mass C W_d(2n_s+v)(1-epsilon_s)chi_s(v/2) nu_s(dv), together with its exact lattice correction beta(mu_s) of Section 3.

For centers sufficiently large, every insertion is in the high regime j(t)>=1, so both types of lattice correction vanish at k=0. Even if a particular positive insertion happens to coincide with an old physical node, its continuous kernel definition applies; positivity below treats the positive insertion separately and is therefore conservative.

Denote the total normalized lattice correction of this block by D_s(k). At k=2n_s+l, it differs from
```
(1-epsilon_s) chi_s(l/2) [h^(s)_l-h^0_l]                  (5)
```
by small errors, as follows. In the lattice-mode term the factor M_(k,j)=(1+Q^k)(1-Q^k)^(2j) can be replaced by one with uniform error O((k+1)Q^k), as proved before. Replacing chi_s(j-n_s) by chi_s(l/2) in the convolution costs at most K/T_s times the uniformly summable Gaussian first absolute moment. In the insertion term replace L_(2n_s+v)(2n_s+l) by K(l,v) using pointwise limit (2) and domination (1); for each fixed finite set of integers l this error tends uniformly to zero as n_s->infinity, since the v support is fixed and finite in mass. Then replacing chi_s(v/2) by chi_s(l/2) costs at most (2T_s)^(-1) integral |v-l| |K(l,v)| nu_s(dv), uniformly O(1/T_s) by Gaussian decay and the common local mass bound. The remaining expression is (5) by the exact residual decomposition.

Choose T_s large enough that the combined two taper errors are <=epsilon_s lambda/8. Choose a large fixed radius R_s so outside the expanded integer interval
```
I_s=[2n_s-2(s+T_s)-R_s, 2n_s+2(s+T_s)+R_s]
```
the bound |D_s(k)|<=2^(-s)lambda0/8 holds independently of the center. This follows for the lattice part by its Gaussian kernel and the support of the coefficients, and for the insertion part by (1), support |v|<=2(s+T_s), and the uniform local mass bound; in both cases the corresponding Gaussian tail tends to zero uniformly as R_s grows. The interval of relative l values is now fixed and finite. Increase n_s enough that the two kernel approximation errors together are <=epsilon_s lambda/8 throughout I_s, and |rho^0_k/(C W_d(k))-h^0_k|<=epsilon_s lambda/8 there. The ideal amplitude h^0_l plus (5) is a convex mixture of h^0_l and the nonnegative integer atom h^(s)_l with base coefficient at least epsilon_s. Hence the base plus this block is >=5 epsilon_s lambda/8 in normalized units throughout I_s.

Choose the centers so that the I_s are disjoint, contained in positive integers, and each new interval lies far enough right that the sum of all previous corrections there is <=epsilon_s lambda/8. Each previous block has finite coefficient support and a bounded v insertion window, and its correction tends to zero as k->infinity by Gaussian localization. Also require on each earlier I_r, r<s, that the new correction has magnitude <=2^(-s) epsilon_r lambda/8; by the same uniform Gaussian bound it tends to zero there as its center moves right. Only finitely many constraints are imposed at each stage. The coefficient supports and high log insertion windows are then disjoint.

Sum the signed blocks and add rho^0. At k=0 the mass is unchanged. For positive k outside all I_s, the sum of absolute lattice corrections is at most lambda0/8 in normalized units. On I_s the base and its own block have the positive reserve above, losing at most epsilon_s lambda/8 each from previous and later blocks. Hence the adjusted lattice masses are strictly positive. All insertion measures are positive. Absolute moment convergence is also explicit: the normalized sum of absolute lattice corrections is uniformly bounded, since on any k at most one interval contributes its own uniformly bounded block and the remaining outside-interval bounds are summable. The positive insertion amplitude measures have disjoint windows and a common bound on unit-interval masses (at a boundary at most two windows intersect a unit interval, which also suffices). Multiplication by W_d(x) q^(nx) is summable over intervals for every n. Thus the series of signed blocks converges absolutely in every polynomial-moment norm. Every block is exactly null, so the resulting measure is a positive probability with all exact moments preserved.

On the central window |l|<=s the bump is one. The normalized adjusted lattice amplitude at k=2n_s+l differs from h^(s)_l by O(epsilon_s) uniformly there, by the local errors, interference bounds, and boundedness of the profiles. In the same window the positive insertion amplitude is precisely (1-epsilon_s)nu_s(dv) translated by 2n_s. All other insertion windows are disjoint. After n_s-th size bias, the lattice mass is its normalized amplitude times W_d(l) times (1-Q^(2n_s+l))^(2n_s) divided by S_(n_s)/(C r^(n_s) q^(n_s^2)), and its centered log position is l-d+2 log_q(1-Q^(2n_s+l)). The positive inserted mass has exactly the Gaussian factor W_d(v) with the same denominator, and position v-d. On every fixed window the lattice factor and position correction converge uniformly to their limiting values (centers may be enlarged at each stage). Therefore the bounded-Lipschitz difference from the target p^(s) tends to zero on every fixed window, uniformly even when the profiles vary, using the common local amplitude bound. The full saddle laws are uniformly tight by the earlier exact moment asymptotic and m=+/-1 bound; the target class is uniformly tight by (4). Truncating outside a large fixed window then proves the stated full bounded-Lipschitz convergence.

Taking a constant target sequence gives every individual possible limit. Taking a sequence of successive finite nets of the compact metrizable target class gives one representative whose entire subsequential limit set is the class. Necessity follows from the earlier universal saddle-moment theorem (or from neighboring moment uniform integrability). This completes Theorem B.

## 7. Exact signed-law parameterization as a corollary

For clarity, the complete even/odd signed spectral moment problem also has explicit coordinates. Fix a radial representative rho from Theorem A. Every signed spectral probability on R with square pushforward rho is determined by the difference sigma of its positive and negative square masses on (0,infinity), a signed measure satisfying |sigma|<=rho there. All odd moments vanish exactly when the signed measure delta(dt)=sqrt(t) sigma(dt) annihilates all polynomial moments; delta({0})=0. Its high log amplitude is bounded with the shifted envelope W_(d+1), since sqrt(q^x)W_d(x)=q^((2d+1)/4)W_(d+1)(x); its low part is finite. Conversely any such delta satisfying |delta|<=sqrt(t)rho produces the required split (rho+sigma)/2 and (rho-sigma)/2 on positive/negative square roots, with rho({0}) at zero.

Apply the signed linear insertion formula of Section 3 with d replaced by d+1 to the off-lattice restriction of delta. Subtract it; the remaining lattice sequence is moment-null in the W_(d+1) norm and uniquely T_(d+1)alpha by the preceding radial theorem. Thus all nonsymmetric signed representatives are described by an arbitrary signed off-lattice imbalance of the stated norm and a bounded coefficient sequence, subject only to delta({0})=0 and the explicit dominance |delta|<=sqrt(t)rho. In the purely physical-lattice case the imbalance is exactly T_(d+1)alpha with alpha_0=0, because its zero-node value is gamma_0 alpha_0. This is separate from the signed saddle-limit class, for which a joint sign/log attainability theorem remains a further question.

## 8. Scope and verification

The exact atom insertion, Gaussian localization, complete ambient measure coordinates, limiting kernel, and universal ambient saddle construction are analytic consequences of the earlier exact moment functional and radial nullspace theorem. The standard contour residue theorem, q-binomial products, and compactness of probability laws are used explicitly. [Lean scalar checks](../sims/AmbientSaddle96.lean) cover seven product-phase, exponent, Gaussian envelope, local amplitude and shift identities, kernel PASS with standard axioms only. No end-to-end formal measure theory claim, no distinct original count. Independent review and scoped novelty remain pending; classical indeterminate moment-problem parametrizations should be compared before claiming literature-level novelty.
