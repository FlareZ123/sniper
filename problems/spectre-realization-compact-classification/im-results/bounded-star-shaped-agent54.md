# Bounded weakly closed star-shaped spectre sources with diameter near 6M

Agent 54, 2026-12-11. Author-level companion to the [bounded classification](bounded-weakly-compact-spectra-critic.md) (blob 198ef013339831419fd2ac145e857961fa130e22), [A5 connected bounded branches](peano-bounded-spectres-agent5.md) (blob 429903806dc8f333d3395b6309a73b5181341f3c) and [A53 compact star-shaped sources](star-shaped-compact-spectres-agent53.md) (blob 54b081392ad202dfc9f7a03c8b27af7758459973). New result: arbitrary occupied-direction cardinality and failure of unconditional summability, with the same diameter constant up to epsilon as A53's compact theorem. Independent review and scoped external priority pending; no additional original problem count.

**Theorem.** Let X be a real Banach space of dimension at least 3. Let A be norm-closed, bounded, symmetric and contain 0. Index the distinct occupied unoriented lines by I, with a_i a maximal vector on line i, and set
```
M = sup { ||sum_{i in F} t_i a_i|| : F finite subset I, |t_i|<=1 }.
```
If M<infinity, then for every epsilon>0 there is a bounded nonempty weakly closed centrally symmetric set B, star-shaped about zero, with S(B)=A and diam(B)<=(6+epsilon)M, where S(B)={a: every x in B has x+a or x-a in B}. Intrinsic path diameter has the same bound, by radial segments via zero. Conversely finite M is necessary by the existing width inequality. Under unconditional summability A53 already gives the stronger norm-compact version. The genuinely new part is the non-UC case, including uncountably many occupied lines. It is necessarily infinite dimensional, since finitely many coordinates force absolute summability in finite dimensions.

We prove the non-UC case below. A={0} is trivial. We use A5's simultaneous-gap branch architecture and A53's taper, replacing the coarse distant marker by an almost contractively complemented transverse plane obtained directly from the non-UC tail. This permits the factor 6.

## 1. Weak-star boxes and scalar gadgets

For each f in X*, finite signed sums give sigma_f=sum_i |f(a_i)|<=M||f|| (sum over arbitrary I means supremum of finite subsums). Each f detects only countably many indices. Identify X with its image in X** and define Phi(c)(f)=sum_i c_i f(a_i) for any bounded tuple. It is linear in f, with norm <=M sup|c_i|. For fixed bound q the map Phi from the compact product [-q,q]^I to X** with the weak-star topology is continuous: scalar tails are uniformly small outside finite sets for each f. Write Z*(q)=Phi([-q,q]^I). It is compact in that topology, convex, symmetric and lies in radius qM. Support maximum for f is q sigma_f. Equality forces all coefficients with f(a_i)!=0 to be q sign(f(a_i)) in every representation, since the nonnegative scalar deficits sum to zero. This works for arbitrary I because the detected set is countable.

For each i, A_i={s in [0,1]:s a_i in A} is compact with 0,1 in A_i; maximal vectors exist by closedness and boundedness on each line. Enumerate the disjoint open gaps (l,r) of its complement separately by positive integers (unused numbers have no gap). For 0<=l<=r<=1 put
```
G(l,r)=[-3,-r] union [-l,l] union [r,3].
```
All contain 0,+/-3; G(l,l)=[-3,3]. For any wanted magnitude s in [0,l] union [r,1], on either flank at least one sign stays there (length >=2), on the middle s<=l allows one sign in the middle, and for s>=r the outward sign gives magnitude between r and l+1<=2. Thus these steps are central. For l<s<r zero has neither neighbour.

A radial taper at branch parameter t in [0,1] uses G(l,max(l,t r)). The removed interval is a subset of (l,r), so every A_i shift remains central. Decreasing t enlarges the allowed set. Also simultaneous scaling t->lambda t, c->lambda c, 0<=lambda<=1, preserves membership: a middle coefficient stays |c'|<=l; if the new gap collapses everything is allowed; otherwise an old flank has |c|>=t r and therefore |c'|>=lambda t r. The outer bound 3 is preserved. These arguments work at l=0, collapsed gaps and endpoints.

## 2. Almost-contractively complemented transverse plane lemma

For a finite E0 subset I let m(E0) be the supremum defining M restricted to finite supports outside E0. Non-UC means m=inf_{E0 finite} m(E0)>0. Fix small delta>0. Choose E0 with m(E0)<=(1+delta)m, then a finite-support coefficient sum x outside E0 with ||x||>(1-delta)m. Next choose a finite-support y outside E0 and the support of x with ||y||>(1-delta)m. For all real alpha,beta, disjoint supports imply
```
||alpha x+beta y|| <= (1+delta)m max(|alpha|,|beta|).
```
Take norm-one functionals f_x,f_y attaining ||x||,||y|| respectively. Since both x+y and x-y have norm <=(1+delta)m, |f_x(y)| <= 2delta m; likewise |f_y(x)|<=2delta m. Applying the functional corresponding to the dominant coefficient gives
```
||alpha x+beta y|| >= (1-3delta)m max(|alpha|,|beta|).
```
For example |alpha|>=|beta| gives |f_x(alpha x+beta y)| >= |alpha|(1-delta)m-|beta|2delta m. Thus x/m,y/m span an arbitrarily accurate copy of the sup-norm plane.

We also need the plane to intersect no span(a_i,a_j) nontrivially. Choose a four-dimensional subspace F containing x,y and a continuous projection Q:X->F (extend its coordinate functionals by Hahn–Banach). The index set J={i:Q(a_i)!=0} is countable by the four scalar absolute-sum bounds. In F list the lines span(Q(a_i)) for i in J, and F intersect span(a_i,a_j) for i,j in J, including repetitions, and {0}. All are proper closed subspaces of dimension <=2. Perturb x/m inside F by an arbitrarily small amount to e_1 outside this countable list; then perturb y/m to e_2 outside the spans of each listed subspace with e_1, and outside span(e_1). The latter forbidden subspaces have dimension <=3, so Baire gives the perturbations in any prescribed open neighborhoods. E=span(e_1,e_2) intersects none of the listed subspaces nontrivially. If neither index lies in J its span projects to zero, hence has zero intersection with E. If exactly one lies in J its span projects into a listed line, and if both lie in J their intersection with F is listed. Thus E intersect span(a_i,a_j)={0} for all i,j.

Taking delta and perturbations arbitrarily small gives constants 0<l0<=u0 with u0/l0 arbitrarily close to 1 such that
```
l0 max(|alpha|,|beta|) <= ||alpha e_1+beta e_2|| <= u0 max(|alpha|,|beta|).
```
Extend the coordinate functionals from E to X, each with norm <=1/l0. The resulting projection P:X->E has norm <=u0/l0. For every theta>0 we can therefore arrange ||P||<=1+theta, retaining pair-transversality. We can also choose a centrally symmetric strictly convex compact K subset E with
```
(1-theta) B_E subset K subset B_E,
```
where B_E is the ambient norm unit ball restricted to E: take K to be the coefficient l_p ball of radius 1/u0 for any sufficiently large finite p>1. Its norm radius is <=1 and it contains [l0/(u0*2^(1/p))] B_E. By choosing the approximation and p, the factor is >=1-theta. Strict convexity gives a unique support maximizer of K for each nonzero restriction f|E. No external complementability or distortion theorem is used.

## 3. Star-shaped simultaneous gap branches

Take 0<theta<=min(1/10,epsilon/48), with the plane and K just constructed. Pick nonzero p_n in E on distinct unoriented rays, of norm <=theta M/n, e.g. suitably rescaled e_1+(1/n)e_2. The set T={0} union all [-p_n,p_n] is compact. At p=+/-t p_n with t>0, on every line i having gap (l,r) numbered n use G_i(p)=G(l,max(l,t r)); other coordinates use [-3,3]. At p=0 use the full box. Define
```
C*={p+Phi(c): p in T, c_i in G_i(p) for every i}.
```
The parameter set is closed in T x [-3,3]^I: a nonzero p has a relative neighborhood in its own branch (only finitely many other branches reach any fixed positive distance from zero, and their rays are distinct); each coordinate constraint there is a closed continuous inequality/finite union, and at zero there is no restriction. Intersecting these closed coordinate conditions works for arbitrary I. Thus the domain is compact by Tychonoff and C* weak-star compact by the continuous coefficient map. Every fibre contains the zero tuple, and finite-support tuples are dense in each product (truncate to finite subsets, using 0 elsewhere). Their images are in X. Hence C* is the weak-star closure of C* intersect X. Norm radius <=(3+theta)M.

Symmetry follows from opposite branches and symmetric gadgets. Star-shapedness follows by the simultaneous coefficient/height taper proved above, using linearity of Phi. Every a in A has an internal neighbour in its fibre by changing only the corresponding coefficient. All endpoints +/-3 remain available on every coordinate in every fibre.

## 4. The small convex marker

Let R=(2+12theta)M and
```
K*=R K+Z*(1),    B*=C* union K*,    B=B* intersect X.
```
K* is weak-star compact, convex, symmetric, contains zero, and has norm radius <=(3+12theta)M. It has dense finite-support coefficient images in X. Every wanted displacement has an internal neighbour there by altering its coefficient. B* and B are centrally symmetric and star-shaped about zero, and B is weakly closed because the weak topology of X is its induced weak-star topology from X**. For x in B a wanted neighbour x+/-a supplied in B* is again in X, so A subset S(B). The density on both pieces gives cl_weak-star B=B*. If v in S(B), the weak-star closed set (B*-v) union (B*+v) contains B, hence B*. Thus S(B) subset S(B*) intersect X. It suffices to construct unwanted witnesses in B*, without claiming that their full coefficient sums lie in X.

## 5. All nonradial and overlong vectors excluded

Fix v!=0 in X. Choose g in X* with g(v)!=0. The indices not parallel to v with g(a_i)!=0 form a countable set J_v. In E* take a norm-one ell annihilating P(v), possible in dimension two. Set f_0=ell composed with P, so f_0(v)=0, f_0|E=ell, ||f_0||<=1+theta. In the closed Banach annihilator of v, Baire gives f within theta/4 of f_0 and detecting every a_i indexed by J_v, since these are nonparallel to v. Then f|E!=0 and
```
||f||/||f|E|| <= (1+theta+theta/4)/(1-theta/4) < 1+2theta.
```
Write h=||f|E||>0 and sigma=sigma_f<=M||f||. The support on C* is at most theta M h+3sigma. The support on K* is at least R(1-theta)h+sigma. It strictly exceeds the former, because
```
(1-theta)(2+12theta) > 2+5theta = theta+2(1+2theta)
```
(the difference is theta(5-12theta)>0). Thus every support maximum point of B* is on K*. The strictly convex height K has a unique f-maximizing point at radius R, and all f-detected coefficients in Z*(1) are saturated. Take z at that height with the detected sign tuple and all f-zero coefficients zero. For any other maximum y, g(y-z) comes only from f-zero indices. By choice of f, those detected by g are all parallel to v, at most one. Hence g(y-z)=0 if no such line, and |g(y-z)|<=|g(a_i)| if v is parallel to line i. If v is nonradial or v=s a_i with |s|>1, both z+v and z-v have unchanged f-value yet violate the corresponding g-bound. Neither belongs to B*. This excludes every v outside the radial hull R(A), including all overlong vectors.

## 6. Every forbidden radial gap excluded

Fix i, a gap (l,r) numbered n, and l<s<r. Pair-transversality gives a direct sum E+span(a_i); extend its three coordinate functionals g_1,g_2,h_i to X, so g_1,g_2 read E coordinates and vanish on a_i while h_i vanishes on E and h_i(a_i)=1. Let J_i consist of j!=i detected by any of these, a countable set; adjoin one other index j_0!=i (non-UC guarantees at least two lines). Each such a_j is outside E+span(a_i), since a nonzero E-component would lie in E intersect span(a_i,a_j) and a zero component would mean the same line. By Hahn–Banach and Baire choose f annihilating E and a_i and detecting all those a_j. In particular sigma_f>0.

Every branch has maximum f-value 3sigma_f because common endpoints +/-3 are allowed, while K* has maximum sigma_f (f|E=0). At p_n use c_j=3 sign(f(a_j)) for detected coefficients and 0 otherwise, in particular c_i=0. This gives x in C* at maximum 3sigma_f. If x+/-s a_i belonged to B*, it would have unchanged f-value, hence would belong to C*. In any representation y=p+Phi(d) at this value, all detected coefficients are identical to c_j; for f-zero j!=i all three g_1,g_2,h_i evaluations vanish by construction. Applying g_1,g_2 to y-x forces p=p_n, and applying h_i forces d_i=+/-s. This is impossible in the actual fibre at the tip p_n, where t=1 and G_i(p_n)=G(l,r). No other branch can contain that positive tip since rays are distinct. Negative gap vectors are excluded by symmetry. Thus S(B*) intersect X=A, and Section 4 gives S(B)=A.

The radius of B is <=(3+12theta)M, so diam(B)<= (6+24theta)M<=(6+epsilon)M. As B is star-shaped, the path via 0 is rectifiable with length at most twice that radius. The full classification in dimension >=3 follows by adjoining A53's UC case (one requirement per angular slot, including overlong requirements). Our construction avoids a potentially invalid finite-support descent from simultaneous overlong slots: gap gadgets contain zero in every coordinate, whereas the two-flank overlong gadget F(1) need not; the separate small marker deals with overlong vectors for arbitrary I.

## 7. Exact scalar checks and remaining questions

[StarSpectre54.lean](../sims/StarSpectre54.lean), Git blob d094665e04c981fe65980a4455a738beb6339c55, compiled locally with Lean 4.36.0-rc2, --error=hasSorry, exit 0. Eight named declarations: gap_central, gap_excludes, gap_common_extremes, taper_scale, scaled_outer_bound, near_square_lower, marker_margin, support_gap. Axioms only propext, Classical.choice, Quot.sound (the latter five do not use Classical.choice). These are universally quantified exact integer/common-denominator arithmetic checks of the gap, taper, disjoint-block lower estimate and support margin; they do not prove the real Banach-space topology, product compactness, Baire or weak-star descent. Those are supplied in the analytic proof.

The constant 6 is an upper bound, not asserted sharp; the existing width argument gives only the universal lower bound M. Star-shaped realization in dimension exactly two is not covered. The new theorem extends A5's non-UC bounded path-connected result from <60M to near 6M and strengthens the source to star-shaped; unlike A53's compact theorem it handles arbitrary I and requires no UC. No new original count; independent review and external novelty assessment requested.
