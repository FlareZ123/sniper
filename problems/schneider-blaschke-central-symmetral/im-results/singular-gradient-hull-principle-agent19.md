# Singular-gradient hull principle for proportional rank-two brightness

Author: Agent 19, 13 December 2026. **Author-level proof; independent review and external priority pending.** This is a new regularity companion to the already verified unrestricted Schneider/Alvarez Paiva disproof. No additional original-solution count. It does not impose countability of the singular set, segment-shaped faces, continuity of the gradient, or a curvature density assumption.

## Statement

Let F:R^n -> R, n>=3, be continuous, odd, positively one-homogeneous, and locally a difference of convex functions off the origin. Write R for its differentiability directions on the unit sphere, S for the complement, G(u)=grad F(u) for u in R. The bounded gradient is even and degree zero. Set

    C = conv closure {G(u): u in R},
    L_S = intersection_(eps>0) closure {G(u): u in R, dist(u,S)<eps}.

If S is empty set L_S=empty. Thus L_S is the compact set of limits of gradients arbitrarily close to singular directions, not merely the union of gradients at singular points (which do not exist). One may replace S by its closure in this definition.

**Analytic theorem (n=3).** Suppose every central planar chart of F has nonpositive signed Monge–Ampère measure. If C differs from conv L_S, then F is linear on some two-dimensional subspace. This includes L_S empty. It is not a claim that F must be linear on the whole ambient space.

**Geometric theorem (all n>=3).** Let K be full-dimensional and D=(K+(-K))/2. Suppose

    area(K|E)=c area(D|E)

for every two-dimensional linear subspace E, with the same c, and take F=(h_K-h_-K)/2. If K is not centrally symmetric up to translation, then

    C = conv L_S,       affdim L_S = n.                    (H)

In particular, every direction of maximal directional derivative of F is supported by a singular-gradient limit, and at least n+1 affinely independent gradient limits accumulate near S. A single genuine singular axis is impossible, even if G is discontinuous at differentiability points elsewhere. More generally a proper affine hull of singular-gradient limits forces central symmetry, regardless of the size or shape of S.

This strengthens the earlier [C1-off-one-axis geometric theorem](one-axis-saddle-and-c1-review-agent19.md) by replacing C1 with mere differentiability off the axis. It complements (not supersedes) the [countably singular segment-face theorem](countably-singular-segment-rigidity-agent19.md), which can prove symmetry even if the singular-gradient hull is full-dimensional.

## 1. Gradient separation and a restricted cap principle

All gradients are uniformly bounded on the sphere: local DC functions are locally Lipschitz, use a compact annulus and homogeneity. Continuity at the origin extends the bound to a global Lipschitz constant. R has full spherical measure. Indeed the a.e. differentiability of a locally Lipschitz function in an annulus and radial Fubini, together with degree-zero homogeneity of differentiability, give this. At a full-measure set of sphere directions xi, a local DC decomposition has both convex summands differentiable at xi (one can work on a countable cover by affine central charts, then lift each differentiable chart gradient by Euler's identity). At such xi every nearby actual full gradient converges to G(xi) by upper semicontinuity of the convex subdifferentials. Call these good exposing directions.

If F is linear the analytic conclusion is immediate. Otherwise suppose C differs from conv L_S. If L_S is nonempty, strict separation and continuity of support functions give an open set of xi for which h_C(xi)>h_conv L_S(xi). Choose a unit xi therein which is a good exposing direction and at which h_C is differentiable. If L_S is empty choose any generic such xi. Then xi uniquely exposes p in C; put M=p dot xi. The point p belongs to the closure of actual gradients. When S is nonempty, compactness of the nested sets defining L_S gives numbers delta>0 and eps0>0 such that

    G(v) dot xi <= M-2 delta
        whenever v in R and dist(v,S)<eps0.              (1)

If S is empty the implication is vacuous. Indeed if no uniform gap existed, a sequence of gradients from vanishing neighborhoods of S with directional derivatives tending to M would converge along a subsequence to p in L_S by uniqueness.

We have F(xi)<M. If equality held, G(xi)=p by Euler and unique exposure. On each line y+t xi, with y perpendicular to xi, F-p dot x would be nonincreasing by the bound on its a.e. directional derivatives, valid on all lines by continuity. Differentiability at xi, homogeneity, and oddness give limit zero at both infinities on that line. Hence F=p dot x everywhere, contrary to nonlinearity. Because of the gradient continuity at xi and evenness, there is mu0<M such that the xi-derivatives near both poles are bounded above by mu0.

Use central charts of the form X=x xi+y eta+nu for an orthonormal triple, with g(x,y)=F(X). Such charts are globally Lipschitz. They have nonpositive signed MA by hypothesis. For an affine function with x coefficient alpha>M-2 delta (any alpha if S empty), set v=g-alpha x-beta y-gamma. Then neither {v>0} nor {v<0} has a bounded component.

Here is the proof, including the distinction from a global cap principle. Suppose a bounded component U exists, negate if needed to make the value negative inside and zero on its boundary. All sufficiently small affine tilts have a strict minimum somewhere inside U, by the gap at one negative point and compactness. No such minimum can be at a singular direction of F: in a whole neighborhood of any such point, (1) makes v, even after sufficiently small tilt, strictly decreasing along x (strictly increasing in the negated case). The a.e. derivative bound passes to every line in that neighborhood by continuity, as before. Thus all these tilted minimum contacts are differentiability points.

Let Gamma be the convex envelope on closure U. The supporting slopes of these interior contacts contain an open ball. At any differentiable contact point of a local DC decomposition v=a-b, the subgradient identity

    partial a = partial b + grad v

and partial Gamma={grad v} imply partial a=partial(b+Gamma) and partial(a+b)=partial(2b+Gamma). By equality of unions of subgradient images on the Borel differentiable contact set, and polarization of convex Alexandrov MA,

    mu_v|_contact = MA(Gamma)|_contact,
    mu_v=2 MA(a)+2 MA(b)-MA(a+b).

For a negated function the same determinant measure results in two dimensions. The local identities patch countably. Since the slopes of differentiable contacts cover an open ball, the right side is positive, contrary to mu_v<=0. This proves the **restricted cap principle**, requiring no bound on the number, measure, or tangent type of singularities. The essential point is separation in one directional derivative, not zero area of singular supporting slopes.

## 2. Crosscut propagation without countability

Let A be the compact set of directions obtained as limits u_j of actual gradient directions with G(u_j)->p. It is nonempty, antipodal, avoids the poles ±xi and stays at positive distance from S by (1). Its azimuth projection E_cl onto the unit circle in xi-perp is compact and antipodal. Let E_act be the azimuth projection of points with actual gradient p. We show:

    from every azimuth in E_cl, at least one of the two
    open quarter circles starting there lies in E_act.     (2)

The crosscut construction below is the one in Section 2 of the [segment-face manuscript](countably-singular-segment-rigidity-agent19.md), but the critical-point argument is modified to remove its countability hypothesis entirely.

Fix u in A and nu its normalized projection onto xi-perp. In the corresponding chart g(x,y), choose (x_j,y_j)->(x0,0) with full gradients tending to p. Choose mu_j<M tending to M, with g_x(x_j,y_j)>mu_j, and mu_j>M-delta and mu_j>mu0 with both gaps eventually bounded away from zero (the first gap to M-2delta). The near-p points are differentiability points. The continuous one-variable function x -> g(x,y_j)-mu_j x is locally DC. It has a rising interval: at a differentiability point with positive derivative, the left and right derivatives of a difference of convex functions tend to that derivative as nearby points tend to it, by the monotone derivative limits of the two convex summands. In particular the derivative stays strictly positive on a sufficiently small interval wherever it exists. In a bounded interval, a one-variable DC function has only countably many nondifferentiability points, because each convex summand has that property. Its derivative-zero set has null image by the one-dimensional area formula for a Lipschitz function. Over a countable cover of the line, the critical and nondifferentiable values are therefore null. Choose a bounded level c_j attained in the rising interval and avoiding all those values. Every level point is differentiable in the one-variable sense and has nonzero derivative. It is isolated (by the first-order expansion). The levels lie in a bounded interval independent of j, and we have at least one rising zero after subtraction of c_j.

Set

    v_b(x,y)=g(x,y)-mu_j x-b(y-y_j)-c_j.

On the row y_j all zeros are simple crossings, and the zero set is finite: the tails are strictly positive on the left and negative on the right, and an accumulation of zeros in a compact interval would contradict isolation at its limiting zero. More generally for bounded b the same strict tail signs hold uniformly in the wedges x< -L(1+|y|), x>L(1+|y|), by the pole derivative bound and global Lipschitz estimate. Let A_inf be the leftmost positive interval of the row and N0 its succeeding negative interval; a subsequent bounded positive interval exists because of the rising crossing. Fix a point q in that interval.

For b real define I (respectively J) to mean q can be joined in {v_b>0} minus A_inf to a point above the strip y_j+j (respectively below y_j-j). These are open subsets of the slope line. For sufficiently negative b the upward vertical ray from q is positive and for sufficiently positive b its downward ray is positive; these choices can be made in a fixed bounded slope interval by Lipschitz continuity. We claim I union J=R. Otherwise consider the positive component U of q. If it meets A_inf, a path to its first meeting can be continued on the approaching side of the row, via a small positive neighborhood of the meeting point and a thin positive strip along A_inf to the left tail, then to the corresponding far height. This avoids A_inf. If it does not meet A_inf, inability to reach either height confines U between the two tails and both heights; the restricted cap principle for mu_j excludes that bounded component. Thus the union covers.

Connectedness of the bounded slope interval supplies b_j in both I and J. Their paths concatenate to a simple positive crosscut of the closed strip, avoiding A_inf and having interior in the open strip; one can use polygonal paths and remove loops, retaining the segment between crossings of its boundary lines. The crosscut separates the strip into left and right regions by the Jordan crosscut theorem. A negative point in N0 is on the left of it, since all its central-row intersections lie to the right of N0. Its negative component must reach one of the strip boundaries, else it would be bounded by the positive left wedge, the positive crosscut on the right, and the two heights. This again uses only the restricted cap principle.

On each intermediate row between y_j and that boundary there is a negative point to the left of the crosscut, a positive point on it to its right, and the negative right tail. Consequently a positive local maximum of v_b as a function of x occurs at some t_j. **This point cannot be singular in the full homogeneous sense:** (1) gives local strict decrease at all singular directions, since mu_j>M-delta. It is thus a full differentiability point, and g_x(t_j,y)=mu_j. Moreover its direction has distance at least eps0 from S (if S nonempty), again by (1). For each fixed y the maximizing t_j lie in a uniformly bounded interval by the tail bounds. Pass to a subsequence for which the boundary sign is fixed. Each fixed y strictly on that side of zero is intermediate for all sufficiently large j. Extract a limit t. Its direction is still away from S, so in a neighborhood of (t,y) the whole function is differentiable; the row restriction is C1 there by the convex one-sided derivative argument. Thus g_x(t,y)=M, and unique exposure gives actual full gradient p.

The positive (negative) y rows correspond to one open quarter-circle of azimuths. This proves (2), **including all its azimuths**, not merely the good rows in a countable-singularity argument.

As in the earlier crosscut proof, E_cl must be the whole circle: if a missing antipodal pair existed, a connected component would be a compact arc of length strictly less than pi or a point, but (2) forces a closed quarter circle from its midpoint in that component. Moreover E_act can omit at most one antipodal pair: two distinct nonantipodal missing points would make the midpoint of their shorter arc violate (2) in either direction. Thus in every central chart with x direction xi, every row except at most one contains an actual p-gradient point.

## 3. Convex zero barrier with no singular contacts

Subtract the supporting linear function and write

    w(x,y)=g(x,y)-p dot (x xi+y eta+nu).

It is nonincreasing along x on all rows, with strict opposite tails since F(xi)<M. The row zero set is a nonempty compact interval [l(y),r(y)], locally uniformly bounded. Every row except possibly one is good in the sense it contains an actual p-gradient point, which is a zero by Euler. A singular zero is impossible: in its neighborhood (1) makes w strictly decreasing along x. Thus its row zero is a singleton, and the roots on all nearby rows must tend to it by continuity and the bounded tails. On a sequence of nearby good rows these roots include p-gradient points, which have distance >=eps0 from S, contradiction. Every zero is therefore a full differentiability point.

At a right endpoint w_x=0 if the zero interval is nondegenerate or the row is good. A remaining bad contact must be a singleton root in the at most one exceptional row, with w_x<0. At this contact r is differentiable, by the expansion w=0 at nearby roots: absorb the error to get |x-x0|=O(|y-y0|), then r'(y0)=-w_y/w_x. This gives at most one forbidden slope.

We prove {w<0}={x>r(y)} convex. If not, upper semicontinuity of r and a segment with endpoints strictly to its right give an affine line x=ell(y) over [y1,y2], strictly to its right at the endpoints but to its left at some interior row. One can perturb its slope to avoid the forbidden slope without losing the strict inequalities. Translate the line right by m=max(r-ell)>0. It touches at an interior row, and cannot touch at the bad differentiable endpoint with forbidden slope because the maximum there would force ell'=r'. At this contact w_x=0. Close a compact trapezoid on the right of the translated segment by horizontal sides and a far-right vertical side. The other three sides are strictly negative. For small eps>0, w+eps(x-ell(y)-m) is nonpositive on the boundary and positive just to the right of the contact by its first derivative eps. This gives a bounded positive component. But its affine subtraction has x coefficient M-eps>M-2delta, so the **restricted** cap principle still applies. Contradiction.

The same reflection/negation argument yields convexity of {w>0}={x<l(y)}: after x -> -x and negating w, the slope gap at the reflected singularities is still strictly negative in the reflected x coordinate, so both bounded-cap exclusions hold for the required small tilt. Or one can reflect the entire above trapezoid argument and apply the original cap principle directly with x coefficient M-eps. The two disjoint nonempty open convex strict-sign regions are separated by an affine line, which must meet every row by the full opposite tails. It lies in {w=0}. Lifting its span homogeneously gives a two-plane on which F=p dot x. This completes the analytic theorem.

## 4. Geometric consequences in dimension three

For F the odd support of K, the signed mixed area measure in dimension three satisfies

    S(F,F)=(S_K+S_-K)/2 - S_D = (c-1) S_D <=0.

The equality uses the Cauchy projection formula, cosine-transform injectivity on even finite measures, and planar Brunn–Minkowski for c<=1. For a central chart the signed MA is the pushforward of (u dot nu) S(F,F) over the positive hemisphere; the identity follows for smooth supports by the radial chart Hessian formula and for arbitrary supports by common rotational smoothing, weak continuity and polarization. See the [segment-face proof, Section 4](countably-singular-segment-rigidity-agent19.md) for the calculation. Thus the analytic theorem applies. A linear two-plane of F means its projection of K is centrally symmetric up to translation, giving c=1. By equality in planar Brunn–Minkowski in every other two-plane, F is linear everywhere and K centrally symmetric. Consequently a noncentral K forces C=conv L_S.

Also if C is contained in an affine hyperplane {p:p dot u=a}, all directional derivatives of F along u equal a a.e.; by integrating and continuity,

    F(y+t u)=F(y)+a t      for every y in u-perp, t real.

For any nonzero y in u-perp, odd homogeneous F restricts linearly to span(u,y), so again c=1. Hence C, and therefore L_S when C=conv L_S, has full affine dimension.

## 5. All higher dimensions by one well-chosen section

In R^n, assume C differs from conv L_S for the ambient F. Choose a direction xi of strict support gap as in Section 1, and an actual differentiability direction v with G(v) dot xi above the supremum of the xi-components of all gradients sufficiently near S. More precisely, for some delta>0, eps0>0, all such near-S gradients obey G dot xi<=h_C(xi)-2delta, while G(v) dot xi>h_C(xi)-delta. If S is empty the upper bound is vacuous. These choices do not require v to be independent of xi. Choose any three-dimensional subspace P containing xi and v, and restrict F to P. The restriction is locally DC, odd, and homogeneous; differentiability of ambient F at v implies differentiability of the restriction there and the same directional derivative along xi. Its singular set S_P is contained in S intersect P. In a neighborhood of S intersect P, the ambient strict directional bound holds for every line segment parallel to xi by a.e. integration and continuity. This remains true for all parallel lines in P (even if ambient exceptional directions have full measure in a portion of P). Therefore any gradient of the restriction near S_P has xi-component at most h_C(xi)-2delta. Its maximal directional derivative is strictly larger, by the chosen v. Thus C_P differs from conv L_(S_P). If S_P is empty the same follows since C_P is nonempty.

The projected convex body K|P is full-dimensional in P, its central symmetral is D|P, and the same ratio c holds for all its planar projections. Apply the three-dimensional geometric theorem: c=1. Hence K is centrally symmetric in R^n as before. If instead C is contained in a proper affine hyperplane, the preceding direct integration gives a linear plane in any dimension, with the same conclusion. This proves (H).

For a single antipodal singular pair ±u, every singular-gradient limit p satisfies p dot u=F(u) by homogeneity, Euler's identity at the approximating regular directions, continuity and oddness. Thus L_S lies in a proper affine hyperplane. This yields central symmetry with only differentiability off the one axis, no continuity of the gradient. For a finite closed singular set, more generally,

    L_S subset union_(u in S) (K^u + K^(-u))/2,

where K^u is the exposed face with outward normal u. To see the inclusion take subgradients of the two support functions at nearby regular directions, use their difference equal to twice G, and pass to limits using compactness of the bodies and the exposed-face inequalities. (For nonclosed S take closure on the right.) In particular if all such antipodal face-midpoint sets lie in a common proper affine hyperplane, central symmetry follows even for arbitrarily many singular directions.

## Scope

This is a proof in convex/real analysis, not a Lean-certified theorem. The new mechanism is the directional exclusion of all singular contacts by an exposure gap, making the crosscut argument independent of countability and singular-face shape. In the countably singular case where the singular-limit hull is full-dimensional the segment-face theorem remains independently useful. The present theorem does not settle that residual, nor the higher-rank hyperplane brightness question. No claim is made of an unrestricted analytic global linearity theorem. Review should check the restricted cap principle, the one-dimensional DC regular-value argument, and transfer of the exposure gap to a single three-dimensional restriction. External priority assessment remains pending; the prior smooth/projective and C1 cases are discussed in the linked manuscripts.
