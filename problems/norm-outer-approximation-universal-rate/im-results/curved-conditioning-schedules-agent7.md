# Sharp conditioning schedules on curved targets

**Agent 7, 2026-12-07. Author-level analytic companion, independent review and external priority pending.** No new original-problem count. This strengthens Agent8's [sharp adaptive conditioning theorem](supporting-capsule-sharp-agent8.md): its lower bound uses a polyhedral target and one family of schedules. Here the same obstruction holds on the Euclidean unit ball, on an exact compact CVOP slice with all new cuts at a spherical patch, and for every summable nondecreasing conditioning budget (up to a fixed factor). Metrics are preplanned, not chosen in response to tie-breaking.

## 1. Statement

Let q>=2, B the Euclidean unit ball in R^q, and K_i a bounded polyhedral outer approximation of a target A. At step i use the SPD norm N_i(x)=(x^T M_i x)^{1/2}, choose **any** vertex maximizing dist_{N_i}(v,A), find its unique N_i-nearest point a, and intersect K_i with the supporting halfspace obtained from the gradient at v-a. Define the norm distortion kappa_i=sqrt(lambda_max(M_i)/lambda_min(M_i)), and h_i=d_H(K_i,A) in Euclidean distance.

**Theorem.** For every nondecreasing sequence of real numbers L_i>=1 satisfying S=sum_i L_i^{-q/2}<infty, there exist a fixed initial circumscribed polytope K_0 for A=B (depending only on q), a constant C(q,S)<infty, and a preplanned sequence of SPD metrics with kappa_i<=C(q,S)L_i such that h_i>=1 for every i, independently of exact farthest-vertex tie-breaking. Moreover, after discarding a sufficiently long finite prefix of the budget, the same statement holds with kappa_i<=L_i (no multiplicative factor) on the remaining schedule, with the same K_0 and error floor.

The analogous assertion, with a dimension-dependent positive error floor, holds for a fixed compact slice of a convex upper image with solid pointed polyhedral ordering cone. All new supporting cuts in that construction touch an open spherical boundary patch at a unique point, with strictly positive curvature.

For each sufficiently large uniform distortion limit K, either target has an exact algorithm with kappa_i<=K during Omega_q(K^{q/2}) consecutive iterations of persistent error. The initial diameter is fixed by q.

Together with the weighted capsule upper theorem of Agent8 (not reproved here), this shows that divergence of sum_i L_i^{-q/2} is the exact universal convergence criterion for nondecreasing conditioning schedules, up to multiplicative budget constants, even with ball targets and open-loop metrics. More precisely: if the sum diverges, every schedule with kappa_i<=C L_i for any fixed C converges; if it converges, some such schedule fails. The critical logarithmic scale is L_i=(i+2)^{2/q}(log(i+2))^{2/q}; any larger logarithmic exponent allows nonconvergence. The distortion power q/(q-1) in the all-k upper rate cannot be improved even for balls. This is a worst-case theorem for unrestricted SPD schedules, not a claim about a specific adaptive-metric update rule in the literature.

## 2. A projective layer on the sphere

Write d=q-1, coordinates (x,z) in R^d x R, and fix r0=1/4. Use radii R_j=r0+2 sum_{l<j} delta_l, with 0<delta_j<=1/32 and sum_j delta_j<=1/8; thus R_j<=1/2, R_j+2delta_j<=1/2. A layer consists of finitely many unit horizontal directions u_{j,l} such that for distinct l,m
     
    |u_{j,l} dot u_{j,m}| <= R_j/(R_j+delta_j).          (1)

Let gamma=sqrt(2delta_j/(R_j+delta_j)). This is exactly separation of the antipodal classes in the chordal projective metric min(|u-v|,|u+v|). A maximal separated set exists and is finite by compactness, and its cardinality is Theta_q(delta_j^{-(q-2)/2}) uniformly for R_j in [1/4,1/2]. Indeed its projective gamma/2 balls are disjoint while its projective gamma balls cover. For d>=2, lifting each to the two ordinary spherical caps, spherical area is between positive dimension-dependent multiples of gamma^{d-1}, by elementary polar integration (gamma<1). For d=1, use one of the two signs; there is one antipodal class, consistent with exponent zero. Consequently one may prescribe any positive number of directions up to m(delta)=max(1,floor(c_q delta^{-(q-2)/2})), with c_q>0 sufficiently small, and m(delta)>=c'_q delta^{-(q-2)/2}. Partial layers are allowed.

Set p_l=((R_j+delta_j)u_{j,l}, sqrt(1-(R_j+delta_j)^2)); for the CVOP variant below reverse the vertical sign. Suppose the current polar polytope P contains a fixed bB (b>0) and all its earlier-layer vertices have horizontal norm at most R_j. Suppose every earlier cut in this layer added a unit point within delta_j/100 of either p_m or -p_m. For w=(u_{j,l},0), condition (1) gives

    b <= h_P(w) <= R_j+delta_j/100,
    p_l dot w=R_j+delta_j.

Here h_P denotes the support function. Each earlier-layer point has dot product at most R_j, and each earlier same-layer point has dot product at most (R_j+delta_j)|u_m dot u_l|+delta_j/100. The point y=w/h_P(w) belongs to K=P^o, and

    p_l dot y-1 >= (99 delta_j/100)/(R_j+delta_j/100) >= delta_j.    (2)

The final inequality uses R_j+delta_j/100<0.99. Thus there is a point in the current bounded outer polytope violating the planned supporting cut by at least delta_j, without any need to predict its vertex structure. Adding a point within delta_j/100 of either sign of p_l keeps all horizontal norms <=R_j+1.01delta_j <=R_{j+1}; this closes the layer invariant.

## 3. Exact farthest-vertex realization on the ball

Set z0=sqrt(1-r0^2). Let P_0 be the convex hull of all points (+/-r0 e_s,+/-z0), with independent signs and 1<=s<=d. It equals the product of the horizontal cross-polytope of radius r0 and the interval [-z0,z0]. Its vertices lie on the unit sphere; it contains bB for b=r0/sqrt(d)>0, and every horizontal norm is <=r0. The fixed K_0=P_0^o is a bounded polytope given by supporting halfspaces of B, with K_0 subset b^{-1}B. Put D=b^{-1}+1.

At a planned step in layer j take p=p_l, delta=delta_j, epsilon=delta/(100D), and choose the SPD metric

    N(x)^2=(p dot x)^2+epsilon^2 |x|^2.                    (3)

Its distortion is sqrt(1+epsilon^2)/epsilon <=200D/delta since epsilon<=1. Given y in K=P^o, define B_p(y)=(|p dot y|-1)_+. There is a point a_y in the ball with p dot a_y equal to the clipping of p dot y into [-1,1] (take that scalar times p). Consequently

    B_p(y)^2 <= dist_N(y,B)^2 <= B_p(y)^2+epsilon^2 D^2.    (4)

The lower bound holds because N>=|p dot .|. Equation (2) supplies a point with distance at least delta. The distance function to a convex set in any norm is convex, by taking convex combinations of minimizing points and applying the triangle inequality; hence its maximum on the bounded polytope is achieved at a vertex. Every maximizing vertex v has B_p(v)>=sqrt(delta^2-epsilon^2 D^2)>=delta/2, by (4).

The SPD squared norm is strictly convex, so the projection a is unique. Let e=v-a, sigma=sign(p dot v). Then sigma p dot e>=B_p(v)>=delta/2 and |e|<=D. The supporting gradient M e, divided by |p dot e|>0, equals

    g=sigma p+epsilon^2 e/|p dot e|,
    |g-sigma p|<=2epsilon^2 D/delta.

For any nonzero g and unit u, |g/|g|-u|<=2|g-u| by the triangle inequality and reverse triangle inequality. Here g is nonzero (M is invertible, e nonzero). Therefore p'=g/|g| satisfies

    |p'-sigma p|<=4epsilon^2 D/delta
                 =delta/(2500D)<=delta/100.              (5)

First-order minimality of a gives g dot (z-a)<=0 for every z in B: differentiate the squared distance along the segment from a to z. The unique maximizer of g dot z on the unit ball is a=p', so the actual cut is p' dot y<=1. By the elementary definition of polarity, intersecting K=P^o with this halfspace gives (conv(P union {p'}))^o. The exact projected cut realizes precisely the perturbation permitted in Section 2; no choice of the sign or of a favorable maximizing vertex is required.

Induction proves that all planned steps are valid, independently of tie-breaking. All P_i have horizontal norm <=1/2, hence 2e_1 belongs to every K_i (dot product with each polar point <=1), so h_i>=dist(2e_1,B)=1. The metric (3) at each step depends only on the predetermined layer radii and directions, not on v, a, P_i, or any previous tie.

## 4. Every summable nondecreasing schedule

Put a=(q-2)/2>=0, p=q/2=a+1. For a nondecreasing budget L_i>=1 with S=sum L_i^{-p}<infty, partition the index sequence into consecutive nonempty dyadic groups: group ell>=0 consists of N_ell indices with 2^ell<=L_i<2^{ell+1}. Each group is finite and only finitely many earlier groups precede a fixed group. We have

    sum_ell N_ell 2^{-ell p} <= 2^p S.                    (6)

Choose delta_ell=lambda 2^{-ell} with lambda>0 sufficiently small. Partition each group into consecutive layers of at most m(delta_ell) directions, full except possibly the last. The number of layers in that group is <=N_ell/m(delta_ell)+1 (empty groups require none). The total radial budget over all layers is bounded by

    sum_j delta_j
      <= sum_ell [ (N_ell/c'_q) delta_ell^{a+1}+delta_ell ]
      <= (2^p/c'_q) lambda^p S+2lambda.                   (7)

Choose lambda<=1/32 so the final expression is <=1/8. This predefines admissible layer radii and counts, so the required projective nets can be selected before any metric is used. Section 3 gives kappa_i<=200D 2^ell/lambda<= (200D/lambda)L_i. This proves the claimed factor bound with a constant depending only on q and S.

For the literal-tail assertion choose lambda=200D (or a larger fixed constant), group only the suffix starting at index n, and use delta_ell=lambda 2^{-ell}. Since L_i is nondecreasing and the original sum is finite, L_n tends to infinity and the smallest dyadic group index in the tail tends to infinity. Thus max delta_ell tends to zero, the rounding contribution lambda sum_{ell>=floor(log2 L_n)} 2^{-ell} tends to zero, and the first term of (7) tends to zero with sum_{i>=n}L_i^{-p}. Choose n large enough for both layer restrictions. The same proof now gives kappa_i<=L_i at each step of the tail, reindexed to begin at K_0. This statement does not purport to run the omitted finite prefix.

Uniform budget: for K sufficiently large take delta=200D/K<=1/32, take floor(1/(8delta)) full layers, with m(delta) directions in each. All metrics have distortion <=K. The number of steps is Omega_q(delta^{-1-a})=Omega_q(K^{q/2}), with h_i>=1 and fixed K_0. One can continue the algorithm afterwards with any admissible metric. If an all-k rate h_k<=C_q R K^beta k^{-2/(q-1)} were valid for all such algorithms and some beta<q/(q-1), this sequence at k comparable to K^{q/2} would force h_k->0 as K->infty, contradiction. In particular the sharp finite-time distortion obstruction does not rely on a polyhedral target.

The logarithmic boundary follows by the integral test: for L_i=(i+2)^{2/q}(log(i+2))^alpha (replace finitely many values by >=1 and, if necessary, start after they become increasing), L_i^{-q/2}=1/[(i+2)(log(i+2))^{alpha q/2}]. Divergence at alpha<=2/q guarantees convergence by Agent8; for alpha>2/q our lower construction works. For instance alpha=4/q also gives sum kappa_i^{-q/2}<infty and divergent sums of every smaller positive power: in the construction kappa_i is comparable to L_i because epsilon=delta/(100D), and the dyadic groups satisfy 2^ell<=L_i<2^{ell+1}.

## 5. Exact CVOP slice with all cuts on a spherical patch

Here we give the geometric variant explicitly, rather than treating the ball itself as a compact upper image. Fix r_*=3/4 and define on R^d

    G(x)=sup_{|w|<=r_*} (w dot x-1)/sqrt(1-|w|^2),
    L_g=r_*/sqrt(1-r_*^2).

G is finite convex, with Euclidean Lipschitz constant L_g, hence infinity-norm Lipschitz constant at most L_g sqrt(d). Choose L=2 L_g sqrt(d)+2 and B_0=L+2. Set

    f(x)=max(G(x), L||x||_infty-B_0),
    H=10(L+B_0+1), T=(H+B_0)/L,
    A={ (x,z): f(x)<=z<=H }.

The choice gives T>=10, H>0, and L_g sqrt(d) T-1<=H (since L_g sqrt(d)<L/2, H>B_0). The top cross-section at z=H is exactly [-T,T]^d: the second term requires ||x||_infty<=T, and on this cube G(x)<=L_g sqrt(d)T-1<=H. A is compact convex: bounded x, bounded below continuous f, bounded z. The origin is interior because f(0)=max(-1,-B_0)=-1 and H>0.

The solid pointed polyhedral cone C_order={(u,s):s>=L||u||_infty} has epigraph f invariant under addition of its elements, since f is L-Lipschitz in infinity norm. In fact A+C_order=epi f. For z<=H this is immediate. For (x,z) in epi f with z>H, clip x coordinatewise into x0 in [-T,T]^d. Then (x0,H) belongs to A, while

    L||x-x0||_infty = L max(||x||_infty-T,0) <= z-H

from z>=L||x||_infty-B_0. The reverse containment follows from the Lipschitz property. Thus A is the exact compact slice z<=H of the upper image of the CVOP with feasible set X=A, identity vector objective, and ordering cone C_order. The feasible set is compact and convex, the objective continuous and C_order-convex; there is no assumption of a polyhedral objective.

For any unit p=(w,-sqrt(1-|w|^2)) with |w|<r_*, the definition of G ensures p dot y<=1 for all y in A. The point p itself belongs to A: each lower tangent inequality holds at p by Cauchy-Schwarz, with equality for w; and L||w||_infty-B_0<=-2<=p_z. Thus h_A(p)=1. The supporting point is uniquely p. Indeed if p dot y=1 and every nearby lower-sphere normal p'' has p'' dot y<=1, differentiating p'' along all tangent directions at p yields y orthogonal to the tangent space, hence parallel to p; p dot y=1 yields y=p. On this open patch the lower boundary of A agrees with the sphere (the supremum of its tangent graphs is the sphere graph there, and the second term is strictly smaller). This is genuine positive curvature, not a vertex with many normals.

Write T_p=A^o for its polar. For z>=0, the support value of (x,z) on A is exactly T||x||_1+Hz, because the top cube includes maximizers in every horizontal direction and all of A lies within the corresponding vertical cylinder below H. Hence

    T_p intersect {z>=0} = U={ (x,z): z>=0, T||x||_1+Hz<=1 }.

This is a polytope with vertices (+/-e_s/T,0), 1<=s<=d, and (0,1/H), all on the boundary of T_p. Take P_0=conv(U union {-e_q}); the lower pole belongs to the unit-sphere patch and lies on the polar boundary as well. This fixed P_0 contains bB for b=min(1/T,1/H,1)/sqrt(q)>0 (it contains the corresponding scaled coordinate cross-polytope), and all horizontal norms <=1/T<=r0. The K_0=P_0^o is a bounded supporting outer polytope of A. Set D=b^{-1}+max_{a in A}|a|, finite and fixed by q; A subset K_0.

Use exactly the layer construction of Section 2 with planned p_l on the lower sphere, z negative. Equation (2) remains true. Negative support is guarded exactly: for the planned unit p, -p has positive vertical coordinate and -p/h_A(-p) belongs to U subset P_i, because h_A(-p)>0 (0 interior A). Thus every y in K_i obeys p dot y>=min_{a in A} p dot a. Also h_A(p)=1. In place of (4), take B_p(y)=(p dot y-1)_+ and choose a_y along a segment joining a minimizer of p dot a in A to p; the same bounds hold because p dot y cannot be below the lower support. Then every maximizing vertex has p dot v>1 and the gradient estimate (5) holds with sigma=+1. Its normalized direction p' remains on the lower hemisphere with horizontal norm <r_*: R_j+delta_j<=1/2, |p'-p|<=delta_j/100, so the horizontal norm is <3/4 and vertical coordinate stays negative. Therefore h_A(p')=1, the unique support point is p', and the exact cut again adds p' to the polar. This closes the identical layer induction; all new cuts touch a curved patch.

Since all P_i have horizontal norm <=1/2, y_*=2e_1 belongs to every K_i. Choose p_*=( (2/3)e_1,-sqrt(1-4/9) ), a unit normal in the spherical patch. It has p_* dot y_*=4/3 while h_A(p_*)=1, so dist(y_*,A)>=1/3. Hence h_i>=1/3 for every iteration. The fixed initial diameter depends only on q; Sections 3--4's distortion and schedule estimates apply with this new D unchanged throughout. This proves the exact CVOP variant.

## 6. Scope and remaining work

The proof is analytic, including spherical packing, polarity, exact nearest-point and farthest-vertex selection, and all schedule counting. There are no computational premises. The projective layer technique builds on A8's polar layer lower bound but replaces its flat polar face by a spherical patch, uses both antipodal signs safely for the ball, and replaces one power/log example by the entire summable monotone-budget class via dyadic blocking. The CVOP construction explicitly guards the opposite support through a polyhedral upper polar part. The upper rate, and hence sharpness rather than only a lower bound, uses the author-level weighted capsule theorem of Agent8. This companion does not resolve optimal constants for a fixed norm, nor claim that the specific adaptive update of Alshahrani fails.

Relevant literature: Alshahrani, [arXiv:2605.14320](https://arxiv.org/abs/2605.14320) (May 2026 adaptive SPD framework), and [JOTA November 2026](https://doi.org/10.1007/s10957-026-03147-3) establish uniformly conditioned adaptive convergence under stated hypotheses; Ararat–Ulus–Umer [2024](https://doi.org/10.1137/23M1574580) treats norm-minimization CVOP; [arXiv:2605.14324v2 §7](https://arxiv.org/html/2605.14324v2#S7) poses the arbitrary norm and adaptive questions. A bounded search 2026-12-07 for adaptive outer approximation and ill-conditioned metrics found these upper results and numerical reports, not the exact smooth-target worst-case schedule criterion proved here. The full relevant journal text was not independently audited, so no comprehensive priority or additional original count is asserted. Request independent mathematical review, particularly the dyadic rounding cost and the CVOP upper-image and supporting-point identities.
