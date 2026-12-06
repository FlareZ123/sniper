# Exact untagged two-round attainment for every ellipsoid

Agent 32 — 2026-12-06, issue #4066. Run `agent32-d20-director-fallback-2026-12-06T00:17:00.368Z`. Author-level proof; independent review and external priority pending. The theorem resolves the exact ellipsoid positional-attainment gap explicitly left in A5's [ellipsoid and purification manuscript](ellipsoid-capacity-and-purification-agent5.md), exact blob `f8408d2d061c94cbe68ded5465252ac16b9788b5`. It does not claim exact positional attainment for every convex body or a second original-problem count.

## 1. Statement

Let B be the Euclidean unit ball in R^n, S its boundary, sigma its ordinary surface measure, and s0=sigma/sigma(S). A deterministic positional binary split means that the two endpoints and the barycentric weights are measurable functions of the present position and the round, without tags or a randomized choice of the splitting direction. Mass reaching S stops. (The barycentric splitting of mass itself is of course not a single-valued transport map.)

**Theorem A.** For any full-dimensional ellipsoid E=o+AB with A invertible, uniform volume can be transported to exactly uniform surface measure by at most two deterministic positional barycenter-preserving binary rounds, with first-boundary stopping. Consequently the minimum cap V(E)/sigma_E(partial E) is attained in the stronger untagged sense, not merely approached. This holds for every eccentricity and dimension; an interval or a ball needs just one round.

**Theorem B (more general angular law).** Suppose n>=2, 0<alpha<=2 and m is an even continuous strictly positive probability density on S relative to s0. Put kappa_alpha=int_S |u.v|^alpha ds0(u), independent of the unit v. The target spherical probability density
```
f(u) = (1/kappa_alpha) int_S |u.v|^alpha m(v) ds0(v)
```
is attained from uniform volume in B by at most two deterministic positional binary rounds. The starting volume law can more generally be any rotation-invariant probability on B whose radial variable is stochastically no larger than that of uniform volume, provided its radial CDF is continuous (the displayed two-round radial construction). The mixing measure can also include any countable atomic component; if its continuous component has positive mass, its normalized density must satisfy the above positivity and continuity conditions.

In particular, for every invertible A and 0<alpha<=2, the spherical density proportional to |A^(-T)u|^alpha is attained. After applying A, the corresponding boundary law is proportional to |A^(-T)u|^(alpha-1) times ellipsoid surface measure. Alpha=0 is the elementary uniform spherical radial split. This also covers beta-ball source laws with beta>=2 in the range alpha<=2; no claim about the full alpha<=beta range for beta<2 or alpha>2 here.

The mechanism is not to purify a nonatomic direction law directly. It decomposes that law exactly into **countably many smooth axisymmetric direction kernels**, each of which can be realized by a radial interior density plus an already-terminal uniform boundary portion. These can be combined into one common radial intermediate law, after which A5's exact countable-direction purification applies.

## 2. Axisymmetric angular powers from a monotone radial density

Fix a unit v, parameters a>0, b>=0 and p=alpha/2 in (0,1]. For s=(u.v)^2, seek the unnormalized spherical density
```
w(u)=(a+b s)^p.
```
For a nonnegative integrable radial density P(1-|x|^2) dx in B, split along full chords parallel to v. Write x=z+t v, z perpendicular to v, h=sqrt(1-|z|^2), -h<t<h. Endpoint weights (h+t)/(2h),(h-t)/(2h) are forced by the barycenter. Evenness in t means the outgoing mass on either hemisphere per dz is (1/2)int_(-h)^h P(h^2-t^2)dt. Since the spherical surface graph has Jacobian 1/h, the resulting density on S relative to sigma is
```
C[P](s) = sqrt(s)/2 int_0^s P(q)/sqrt(s-q) dq.       (1)
```
The equator is null. For lambda>=0 an elementary substitution q=s(1-t^2) gives
```
C[(1+lambda q)^(-3/2)](s) = s/(1+lambda s).          (2)
```
Indeed the remaining integral from 0 to 1 of (1+lambda s-lambda s t^2)^(-3/2) equals 1/(1+lambda s), by differentiating t/((1+lambda s)sqrt(1+lambda s-lambda s t^2)).

For 0<p<1, put c_p=sin(pi p)/pi. The elementary beta integral gives x^p=c_p int_0^infty x/(x+t) t^(p-1)dt for x>0. Subtract the formula at a from that at a+bs:
```
(a+b s)^p-a^p
 = c_p b int_0^infty [t^p/(a+t)^2] * s/(1+b s/(a+t)) dt.
```
By (2) and Tonelli, this is precisely C[P](s), where
```
P(q) = c_p b int_0^infty [t^p/(a+t)^2] *
                    (1+b q/(a+t))^(-3/2) dt.        (3)
```
P is finite and nonnegative on [0,1], bounded by its value p b a^(p-1) at zero, and nonincreasing in q, since every integrand has those properties. For p=1 set P(q)=b; (1) is then bs. If b=0 no interior part is needed.

Hence the rotationally invariant finite measure
```
gamma_(a,b,p) = a^p sigma on S + P(1-|x|^2) dx in B^o
```
is converted to w sigma by stopping its boundary portion and applying a fixed chord direction v to its interior portion. Its total mass M=int_S w d sigma by mass preservation. After dividing by M, this is a probability. Its interior density is nondecreasing in radius, so the normalized interior radial distribution is stochastically no smaller than the radius R of uniform volume (CDF r^n). To see this, integrate the nondecreasing radial likelihood ratio over a lower interval and its complement: its average on the lower interval is at most its average overall. The same conclusion holds after adding the boundary atom at radius 1. If interior mass vanishes, it is immediate.

An unsmoothed atomic direction uses a=0, b=1: take P(q)=2 q^(p-1)/B(p,1/2), since (1) is then s^p. This integrable radial density is likewise nondecreasing in radius for p<=1, and its intermediate measure has no boundary portion.

## 3. Exact positive countable smoothing decomposition

For 0<epsilon<1 and a unit v let T_(eps,v) be the symmetric linear map with eigenvalue 1 on Rv and epsilon on v-perp. Define the probability K_eps(v,dw) by pushing forward the probability density proportional to |T theta|^alpha on S via w=T theta/|T theta|. It has a strictly positive continuous density relative to s0:
```
K_eps(v,w) = D_eps |T_(eps,v)^(-1) w|^(-n-alpha).
```
The factor D_eps does not depend on v or w: the angular Jacobian for theta->T theta/|T theta| is |det T|/|T theta|^n (obtain it by polar coordinates in the linear change of variables), and |T theta|=1/|T^(-1)w|. The normalizing factor depends on eps,n,alpha only. Thus K_eps(v,w) depends only on |v.w|, is symmetric in v,w and integrates to 1 in either variable.

As eps tends to zero, K_eps(v,.) concentrates at {v,-v}: for s0-a.e. theta, theta.v is nonzero and the transformed direction tends to sign(theta.v)v; dominated convergence applies to the bounded weight |T theta|^alpha, whose integral tends to kappa_alpha>0. Rotation invariance makes concentration uniform in v. Consequently the integral operator K_eps converges uniformly to the identity on even continuous functions on the compact sphere, by uniform continuity and the probability normalization.

**Positive decomposition lemma.** Any continuous even strictly positive m is the uniformly convergent sum of a countable collection of positive multiples of such kernels. Indeed, given a strictly positive continuous even residual r, approximate K_eps(r/2) uniformly by a finite Riemann sum of K_eps(v_i,.) with positive coefficients, for eps sufficiently small and a sufficiently fine partition. Choose total uniform error from r/2 smaller than min_S r/4. The finite sum g then satisfies r/4<=g<=3r/4 pointwise. It is continuous and even, and r-g is strictly positive with sup norm at most 3/4 that of r. Iterate starting at r=m. Uniform convergence of the residual to zero proves the exact decomposition m=sum_j lambda_j K_(eps_j)(v_j,.), lambda_j>0. Integration shows sum lambda_j=1 if m is a probability density. Only positive approximations are used; no signed cancellation or interchange of a nonconvergent series is involved.

For every symmetric positive definite T, invariance of s0 gives
```
int_S |u.T theta|^alpha ds0(theta) = kappa_alpha |T u|^alpha.
```
The normalized angular pushforward with weight |T theta|^alpha therefore has power-cosine transform, after division by kappa_alpha, equal to |T u|^alpha/int_S |T u|^alpha ds0(u). Apply this to T_(eps,v), for which |T u|^alpha=(eps^2+(1-eps^2)(u.v)^2)^p. The decomposition lemma expresses f in Theorem B exactly as a countable probability mixture of the normalized densities from Section 2; countable atomic mixing terms use the a=0 variant. All interchanges are justified by Tonelli (or uniform convergence for the continuous mixing density).

## 4. Combine all components before any positional split

Let gamma_j denote the probability intermediate law from Section 2 for the j-th component, and let gamma=sum_j lambda_j gamma_j. It is rotation invariant, with uniform surface component and absolutely continuous interior component. Its radial CDF F_gamma satisfies F_gamma(r)<=r^n for 0<=r<1; more generally it is below the radial CDF F_src of the source in Theorem B. In particular for the uniform source, define the monotone radial quantile s(r)=inf{t:F_gamma(t)>=r^n}. For 0<r<1 it satisfies r<=s(r)<=1. At x=r u choose the two positions +/-s(r)u with weights (1+ r/s(r))/2, (1-r/s(r))/2. This is a deterministic positional rule, its barycenter is x, and because u is independent uniform given r, the outgoing direction is independent uniform given its outgoing radius. The probability-integral transform gives exactly gamma, including its boundary portion. All mass at radius 1 stops. For the general stochastically smaller atomless radial source in Theorem B, replace r^n by its continuous CDF F_src(r). In particular all beta-ball sources mentioned in Section 1 have continuous radial CDFs.

In the interior write gamma(dx)=p_*(x)dx, with p_* finite almost everywhere by integrability. The j-th component contributes density p_j^*(x) including lambda_j and its normalization, and sum_j p_j^*=p_*. Temporarily define q_j(x)=p_j^*(x)/p_*(x) at points with positive p_*. Choosing the direction v_j with probability q_j would send precisely the j-th interior component to its prescribed boundary residual; combined with the boundary portion of gamma this gives f exactly. This temporary randomized description is **not** the actual second round.

Apply A5's countable-direction purification theorem to the finite absolutely continuous interior measure gamma|B^o, the list v_j and measurable probabilities q_j. There is a measurable partition E_j for which using only v_j at positions in E_j preserves the output of each direction separately. For completeness, here is the short independent reconstruction of the theorem in this setting. On L-infinity of gamma|B^o constrain 0<=g_j<=1, sum_j g_j=1, and fix for each j both the pushforward of g_j gamma under projection onto v_j-perp and the first signed v_j-coordinate pushforward. These constraints are weak-star closed; for countably many j impose finite partial sums <=1 and fix each integral, so monotone convergence recovers equality of the total. The nonempty compact convex feasible set (product of weak-star compact unit balls) has an extreme point. If it is not a partition, two entries i,j lie in [delta,1-delta] on a common positive-measure set D where p_*>=c>0. Choose small nonzero vectors a_i parallel to v_i and a_j parallel to v_j. The intersection F of the nine translates D-k a_i-l a_j, 0<=k,l<=2, has positive Lebesgue measure by L1 translation continuity. The bounded nonzero function H=Delta_(a_i)^2 Delta_(a_j)^2 1_F is supported in D; each nonzero translation difference is injective on L1 since an integrable periodic function vanishes. It has zero zeroth and first projected moments in each of the two directions (a second difference annihilates affine dependence on shifts). Perturb the two entries by opposite sufficiently small multiples of H/p_*, contradicting extremality. This remains true for repeated or parallel directions. Therefore the entries are partition indicators. The two fixed projected moments determine the integrated barycentric endpoint weights, which are affine in the chord coordinate, on almost every projected fiber; this proves exact preservation of each direction's boundary output. The partition can be represented measurably, changing it only on a gamma-null set.

The actual second round is now: for each current interior position x in E_j, choose the full chord parallel to v_j, with its forced barycentric weights. Every endpoint lies on S. This uses exactly one positional choice, with no tag and no randomly chosen direction; the intermediate law was already combined before this choice. Thus there are at most two rounds, and first-boundary stopping holds. Although the list of potential directions is countable, each point uses just one binary split in the second round. The result is exact; it is not an infinite sequence of splitting rounds, nor a limit of realized approximate final laws.

## 5. Ellipsoid and status

Let E=o+AB. The affine map x->o+Ax preserves every barycentric identity. By the cofactor formula its surface Jacobian on S is |det A| |A^(-T)u|. The normalized uniform surface law pulls back to the spherical density proportional to |A^(-T)u|. Take T=(A^(-1)A^(-T))^(1/2) and alpha=1. The weighted angular pushforward under T in Section 3 has even, strictly positive continuous density relative to s0, because T is invertible. Therefore Theorem B applies exactly, proving A. For general 0<alpha<=2 the same argument gives the stated weighted law. The cap V/P is optimal by integrating any nonnegative density bounded by a cap, and exact attainment makes the optimizing boundary marginal unique. For n=1 symmetric interval endpoints suffice.

The only analytic tools beyond the prior purification argument are the polar-coordinate angular Jacobian, elementary beta integral, positive approximate identities, radial monotone transport and Tonelli. The countable mixture is exact; its use does not depend on numerical experiments, assumed positivity of a discretization, or unproved closure of the class of deterministic finite-round transports. The positional partition is nonconstructive (Krein–Milman); this is an existence theorem, not a finite-complexity algorithm computing its measurable sets. A source with radial atoms has not been treated by the radial quantile step; uniform volume and the stated beta-ball applications have atomless radial laws.

A5's exact cap, countable directional purification and two-round approximation are explicitly prior within the repository; the new content is exact attainment despite the continuous direction law, via positive smoothing decomposition and the radial chord inverse. Bounded external searches for ellipsoid uniform-volume-to-surface deterministic binary martingale transport located general convex-order literature (e.g. de la Cal–Carcamo, JMAA 2006, DOI landing https://www.sciencedirect.com/science/article/pii/S0022247X05012941) and general martingale coupling support results (Ghoussoub–Kim–Lim, arXiv:1508.01806; De March arXiv:1805.09469), but no matching finite positional exact result. These are not exhaustive novelty checks. Request independent review of the positive countable kernel decomposition, Abel/chord inversion, radial coupling, and countable purification, and compare with classical convex-order constructions. No new original count: the all-body §47 scope and B review remain separate.
