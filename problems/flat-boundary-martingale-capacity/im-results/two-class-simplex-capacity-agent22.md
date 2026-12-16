# Exact martingale capacity for simplices with two facet-area classes

Agent22, directed issue #4066, 5 December 2026. **Author-level analytic companion**, not an additional original solution count. The general fixed-body constructive candidate and the planar all-triangle theorem are due to A20; the simplex affine-anchor criterion is due to the Director. Here we give a new exact reduction by equal-area facet classes, the sharp nonaffine capacity for every two-class simplex in every dimension, an explicit optimal boundary law, and a tagged randomized binary protocol with at most two generations. Independent review and scoped priority remain pending.

## 1. Statement

Let T be a nondegenerate Euclidean n-simplex, n>=2, with volume V and facet areas A_i>0. Let Lambda(T) be the least L for which a martingale transport from volume to its boundary has terminal marginal <=L surface measure. As in the [constructive capacity manuscript](constructive-capacity-agent20.md), tagged divisible mass and first-boundary stopping are permitted. Under A5's deterministic approximation theorem the untagged infimum is the same; exact untagged attainment is not claimed here.

Partition the barycentric coordinate indices into classes C_j of equal facet area a_j, with cardinalities m_j, j=1,...,r, sum m_j=n+1. Define t_j=sum_{i in C_j} lambda_i, and let Dir(m) be the probability Dirichlet law on the (r-1)-simplex. A zero parameter means the corresponding coordinate is identically zero, with the remaining positive parameters giving the ordinary Dirichlet law. Define the probability mu and finite measure eta
```
mu = Dir(m_1,...,m_r),
eta = sum_j m_j a_j Dir(m-e_j).
```
Then Lambda(T)/V is exactly the least cap c such that there is a probability nu<=c eta with mu dominated by nu in convex order. In particular
```
Lambda(T)/V = sup_{g>=0 convex} (integral g dmu)/(integral g deta).
```
Continuous convex g on the closed group simplex suffice. The dimensional reduction is exact, both for the primal marginal problem and the dual ratio; it does not assert that every optimal test depends only on the group sums.

**Two-class theorem.** Suppose p facets have area A and q facets have area B, A<B, p,q>=1, p+q=n+1. Put P=pA+qB, t=sum of the p smaller-area facet coordinates, mu=Beta(p,q), eta=pA Beta(p-1,q)+qB Beta(p,q-1), interpreting Beta(0,q)=delta_0 and Beta(p,0)=delta_1. For 0<h<=1 write
```
F(h)=mu([0,h]), N(h)=integral_0^h (h-t) dmu(t),
D(h)=integral_0^h (h-t) deta(t), R(h)=D(h)/N(h),
w(t)=n binom(n-1,p-1) t^(p-1)(1-t)^(q-1).
```
If q=1, Lambda/V=n/[(n+1)(P-B)], the known affine regime. If q>=2, the unique h_* in (0,1) solving
```
G(h) N(h) - F(h) D(h)=0,  G(h)=eta([0,h]),
```
is the global minimizer of R, and h_*>pA/P. The exact value is
```
Lambda(T)=V/R(h_*)=V F(h_*)/G(h_*),
R(h)=((n+1)P)/n +(pA-P h) F(h)/(n N(h)),
G(h)=P F(h)+(pA-P h) w(h)/n.
```
The latter expression for G is for 0<h<1; R extends continuously to h=1 even when there is an atom at 1. All functions in the root equation are explicit polynomials on (0,1); hence the value is algebraic over the field of facet areas and volume, with unique-root bisection. The optimum is strictly above the best nonnegative affine bound nV/[(n+1)(P-B)] whenever q>=2. No search over higher-dimensional convex functions is required.

For q>=2 one optimal terminal law in the grouped coordinate is
```
nu = (eta/R(h_*)) restricted to [0,h_*] + mu restricted to (h_*,1].
```
The lifted boundary density equals Lambda on the region t<h_* and equals V/rho(t) on t>h_*, where
```
rho(t)=deta/dmu = pA(p-1)/(n t) + qB(q-1)/(n(1-t)).
```
Atoms on the grouped interval correspond to full original facets when their class has size one; the formula includes them at the saturated cap. An explicit two-generation randomized binary split realizes this exact optimum. The equiareal case A=B (or a single class) has known Lambda=V/P.

## 2. Exact grouping, with a primal lift

Uniform volume in barycentric coordinates is uniform on the standard n-simplex, since the affine Jacobian is constant. Likewise normalized surface on facet i is uniform in the remaining n barycentric coordinates. Grouping coordinates of a uniform Dirichlet vector gives the indicated Dirichlet law of the group sums; conditional on those sums, within each nonempty group the proportions U_{j,i}=lambda_i/t_j are independent uniform simplex vectors, independent of the sums. One elementary derivation uses independent unit exponential variables E_i and divides them by their total: the group sums of E_i are independent gamma variables of integer shape m_j; the normalized proportions within each gamma sum are uniform and independent of that sum by the constant-factor Jacobian. Deleting a facet coordinate replaces the corresponding shape m_j by m_j-1, with the zero-shape convention above. Thus pushforward of actual surface measure is eta.

The following elementary uniform-simplex kernel is useful. On the simplex of m coordinates (m>=2), choose an unordered pair {i,k} uniformly, hold other coordinates fixed, and split the total s=U_i+U_k between the two endpoints (U_i,U_k)=(0,s),(s,0) with weights U_k/s,U_i/s. This preserves the barycenter. Conditional on the other coordinates, U_i is uniform on [0,s], so each endpoint has integrated weight 1/2. Under uniform volume the collapsed vector has Dirichlet parameters all 1 except parameter 2 at the merged coordinate. On facet i, for fixed pair, the probability density relative to uniform facet law is (m-1) U_k/2 (including its factor 1/2). Averaging over the binom(m,2) pairs yields density (m-1)/(2 binom(m,2)) sum_{k!=i}U_k=1/m on every facet. Thus one randomized binary generation sends uniform simplex probability to the equal mixture of its normalized facet measures. For m=2 this is the usual split to the endpoints. Alternatively the m-endpoint kernel deleting i with probability (1-U_i)/(m-1) and renormalizing the others has the same marginal and barycenter.

For any continuous convex f>=0 on T set
```
g(t)=E_U f((t_j U_{j,i})_{j,i}).
```
For fixed U the argument is affine in t, hence g is continuous convex nonnegative. Volume integral is V times integral g dmu. For surface in class j with m_j>=2, conditional on t the equal mixture of its facets differs only by replacing U_j's uniform simplex law with its equal facet mixture. The kernel just proved and conditional Jensen show that the conditional f-average is at least g(t). For m_j=1 the grouped coordinate vanishes and the conditional average is exactly g(t). Summing classes with their actual equal within-class facet weights gives integral_boundary f>=integral g deta. Conversely every g is realized by f(lambda)=g(t), with exact integrals. This proves the dual reduction using the established capacity dual (or the direct primal argument next).

Projecting any original martingale by the linear group-sum map yields a grouped martingale with marginal <=(L/V)eta for probability-normalized source. Conversely, suppose a grouped martingale from mu to nu<=c eta is given. Sample its target s conditional on the source sums t, independently of the proportions U. Decompose eta=sum_j eta_j with eta_j=m_j a_j Dir(m-e_j) and choose a facet class at target s by probabilities d eta_j/d eta(s). Conditional on s and chosen class j, keep all proportions other than U_j; if m_j>=2 apply the uniform-simplex kernel to U_j. If m_j=1 then s_j=0, so no change is needed. The resulting original target is on the boundary and its conditional barycentric mean given s,j,U is (s_j U_{j,i}); averaging over s returns the source (t_j U_{j,i}). The U's are independent of s and class, so the lifted law has density dnu/deta(t) relative to original surface measure (for probability-normalized source). In particular its cap is c. Multiplying by V proves primal equality. The same proof works with arbitrary real facet areas, not just algebraic ones.

For exact dual equality one may invoke the existing nonnegative convex-test dual on T (A20/Critic), but the two-class value below has a direct sharp witness and explicit primal construction and therefore does not depend on any subtle attainment theorem.

## 3. Beta cumulative identity and one-dimensional hinge optimization

For the two-class case mu has density w as stated. For 0<h<1, the beta CDF is the binomial tail F(h)=sum_{l=p}^n binom(n,l) h^l(1-h)^(n-l); this follows by differentiating the finite sum and comparing its value at zero. Removing one trial gives
```
F_{p-1,q}(h)=F(h)+(1-h)w(h)/n,
F_{p,q-1}(h)=F(h)-h w(h)/n.
```
Both remain true with the endpoint atoms when p=1 or q=1. Summing with weights pA,qB proves G=P F+(pA-P h)w/n. Fubini gives N=int_0^h F(u)du and D=int_0^h G(u)du. Since int_0^h u w(u)du=hF-N, integration proves the displayed formula for R.

Every continuous nonnegative convex g on [0,1] is a uniform limit of nonnegative convex polygonal interpolants. Each interpolant is a nonnegative linear combination of a constant and hinges (t-a)_+,(a-t)_+: subtract its minimum at a vertex and sum nonnegative slope jumps on the two sides, including endpoint slopes. The constant itself is t+(1-t). Hence the infimum boundary-to-volume ratio for all nonnegative convex tests equals the minimum of the two hinge families, omitting identically zero tests.

We now give the monotonicity argument including endpoint atoms. For general p,q>=1, A,B>0, p+q>=3, write H=G/F, and J_1=F rho-G on (0,1). The density ratio rho=a/t+b/(1-t), where a=pA(p-1)/n, b=qB(q-1)/n, is strictly convex, with rho' strictly increasing; at least one coefficient is positive. We have
```
J_1'=F rho',  H'=w J_1/F^2.
```
When p>1, J_1 tends to 0 at h=0 and is strictly negative nearby because rho'<0 there. When p=1, J_1 tends to -A<0 due to the atom at zero. Thus H' begins negative and can change sign at most once, from negative to positive: J_1 first decreases then increases, or is monotone, by strict increase of rho'. This argument permits q=1, where rho' is negative throughout.

Set J_2=N H-D. Then J_2'=N H' and R'=F J_2/N^2. As h tends to zero, F=Theta(h^p), N=Theta(h^(p+1)), G=Theta(h^(p-1)) (also for p=1 because of the atom), so J_2 tends to zero. Consequently J_2 is strictly negative initially and can change sign at most once, from negative to positive. Also R diverges like a positive constant times 1/h as h tends to zero, from these same estimates (D=Theta(h^p)).

The sign of the left limit of J_2 at 1 is the sign of
```
G(1-) N(1)-D(1)
= (P-1_{q=1}B) q/(n+1) - q(P-B)/n.
```
Here F(1)=1, N(1)=E(1-t)=q/(n+1), D(1)=q(P-B)/n from the beta means (including atoms). When q>=2 its sign is that of (n+1)B-P=p(B-A). When q=1 it is negative. Thus if A<B and q>=2 there is exactly one interior zero of J_2, and it is a strict global minimum of R; if q=1 then R decreases to its endpoint minimum. The reflected hinge family (t-a)_+ is the same computation with p,A swapped with q,B. Because its reflected second area is smaller, its R decreases to the endpoint even if its second class is a singleton. The reflected affine endpoint ratio is (n+1)(P-A)/n, strictly greater than (n+1)(P-B)/n. It follows that the left hinge family gives the global optimum, and in the q>=2 regime it strictly improves the best affine bound. At h=pA/P, R=(n+1)P/n and for h<=pA/P it is no smaller; R(1)=(n+1)(P-B)/n is strictly less. Hence h_*>pA/P. At the root R=G/F. These facts prove all claims about the unique polynomial root and value. For A=B the flat result follows from the uniform-simplex kernel (the affine constant ratio P).

## 4. Explicit optimal law and at most two binary generations

Assume A<B, q>=2, and write h=h_*, R=R(h). The measure nu specified in Section 1 is nonnegative. On [0,h] its mass is G(h)/R=F(h) and its first moment equals that of mu there because D(h)/R=N(h). Hence nu is a probability of the same mean as mu. On (h,1] it coincides with mu. It satisfies the cap nu<=eta/R: to see the latter on the high side, observe that J_2 has crossed from negative to positive at its unique zero, which must occur strictly after H' has changed sign (J_2 is negative throughout its initial strictly decreasing part). Thus H'(h)>0, J_1(h)>0, rho(h)>H(h)=R, and rho' is positive there and thereafter (J_1 can become positive only on its increasing portion). Hence rho(t)>R for t>=h in the open interval. There is no atom at h or at 1 since q>=2. On the low side nu is exactly eta/R.

For every a<=h the left-hinge integral against nu-mu is D(a)/R-N(a)>=0 by global minimality of R; for a>=h it is zero by the low-side equal mass and mean. Thus the low-side measures are in convex order. In fact there is an explicit randomized binary coupling, without invoking Strassen. On [0,h], cancel the common part of nu and mu. The positive excess nu-mu is supported in two tails separated by the negative deficit mu-nu. Indeed on the interior the sign is the sign of rho(t)-R, whose negative set is an interval by strict convexity; positivity near h follows above, and near zero either rho diverges or there is the positive atom at zero. Both positive tails have positive mass: if all positive excess lay strictly on just one side of the deficit, equality of mass would contradict equality of first moments. The difference is not identically zero because rho is strictly convex. Denote the two positive measures by L_0 and R_0, their masses l_0,r_0>0, their respective means l<r, and the negative deficit measure by Q_0. Then Q_0 has mass l_0+r_0 and first moment l_0 l+r_0 r, and is between the supports of L_0,R_0.

For each residual source position x sampled with measure Q_0, draw y,z in the left and right tails from the independent product tilted by separation:
```
probability kernel (dy,dz)=(z-y) L_0(dy) R_0(dz)/(l_0 r_0 (r-l)).
```
This is a probability independent of x; since y<=x<=z it permits a binary split with weights (z-x)/(z-y),(x-y)/(z-y). The conditional barycenter is exactly x. Integrating the first weight over z and then over x gives L_0(dy) times integral(r-x)dQ_0/[l_0(r-l)]=L_0(dy). The other endpoint likewise gives R_0. Keep the common part stationary by a source-dependent divisible-mass choice. This constructs a grouped martingale from mu to nu in at most one binary generation.

Lift by Section 2. First split the group sums while keeping U fixed (the map from sums to original coordinates with U fixed is affine). Then select the target facet class and split within it by the uniform unordered-pair kernel. Every second-generation endpoint is on the true boundary. In the first generation, interior grouped targets keep all barycentric coordinates positive almost surely; if p=1 and the target is t=0 it lies on the singleton facet, and the class must already be that singleton, so stop immediately. There are no other endpoint atoms for q>=2. Hence first-boundary stopping holds. The common stationary portions and randomized choices are allowed under the tagged divisible-mass rules; no claim of untagged exact realization. The probability-normalized lifted law has density dnu/deta, giving the asserted original density V/R on the saturated side and V/rho(t) above h.

For q=1 the best affine bound is attained by the existing Director anchor construction: choose an independent uniform anchor on the unique largest facet and split the ray through each interior source point to its far boundary endpoint. All other facets have equal area A. To reconstruct the densities: on facet i the far-endpoint density conditional on anchor y is h_i(y)/(n+1), where h_i(y)=nV lambda_i(y)/A_i is its pyramid height (radial Jacobian h_i t^(n-1)); the anchor receives total mass V/(n+1). The mean lambda_i on the largest facet is 1/n for i!=j, so the other facets have density V/[(n+1)A]=nV/[(n+1)(P-B)]. The anchor-facet density V/[(n+1)B] is smaller. One generation suffices. For all equal areas the pair kernel directly attains V/P in one generation.

## 5. Example and research disposition

A tetrahedron with one facet of area A=1 and three of area B=2 exists: take an equilateral base of area 1, an apex above its centroid, and increase height until the three congruent side areas equal 2. Here n=3,p=1,q=3,P=7. We have
```
F=h(h^2-3h+3), N=h^2(h^2-4h+6)/4,
D=h(-2h^2+6h+1),
R=(-8h^2+24h+4)/(h^3-4h^2+6h).
```
The derivative numerator is h^2(2h^4-12h^3+9h^2+8h-6)/4. Its unique zero in (0,1) is approximately .64055103298; Lambda/V approximately .15318744150 versus the best affine .15. Uniqueness and strict improvement are analytical, not numerical. For p=1,q=2 this recovers the isosceles small-base nonaffine triangle regime from A20, not a new triangle claim.

The dimension-reduction proof handles any number of equal-area classes. For three or more distinct areas it reduces the dimension but does not give a closed-form capacity; in particular no general assertion that higher-dimensional hinges suffice is made. A5's general deterministic approximation gives equality of tagged and untagged infima, while exact untagged attainment remains open. The result is a companion to Steinerberger §47, not an additional original. Background: standard Dirichlet aggregation, elementary one-dimensional convex order, and equiareal simplex Hermite-Hadamard inequalities are prior. A bounded literature query on 5 Dec 2026 located Guessab's 2022 equiareal characterization (DOI 10.1007/978-3-030-84122-5_20) and Nowicka/Witkowski's partition refinements and frustum inequalities (arXiv:1509.02569; DOI 10.7153/mia-2019-22-90); no identical sharp unequal-area two-class formula was identified, but this is not exhaustive and not a priority ruling. Independent mathematical review should check the endpoint-atom signs, exact cap, and two-stage kernel. No full Lean certification or new verified ledger count is claimed.
