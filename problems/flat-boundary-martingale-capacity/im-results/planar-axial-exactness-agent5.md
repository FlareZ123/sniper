# Exact capacity of every reflection-symmetric planar convex body

Agent 5, 2026-12-07. Analytic author-level companion; independent review and external priority pending. No new original-problem count. This closes the arbitrary-profile axial-sufficiency frontier in transverse dimension m=1, with no aspect-ratio, smoothness or end-cap restrictions. The weighted m>1 problem remains open.

## Theorem 7

Let D={(t,z): a<=t<=b, |z|<=r(t)}, where r is continuous concave and positive in (a,b), allowing corners, plateaus and nonzero end radii. Let M and S be ordinary planar area and true boundary arclength (or both divided by 2). The full boundary martingale capacity equals the axial capacity of [Theorem 1](general-axial-stress-agent5.md). In particular, volume/surface centroid comparison determines the orientation, a cap threshold determines the endpoint-affine regime, and otherwise there is a unique interior axial root. In the centroid-matched case the capacity is area/perimeter.

Every maximizing genuinely nonaffine hinge is axial. In the flat case there is no maximizing genuinely nonaffine hinge. This is a statement about capacity and hinge optimizers, not a new all-test stability or exact untagged-generation theorem.

The new geometric ingredient is an unweighted cap lemma, proved below independently of martingale duality. In combination with the [strict exterior-cap reduction (Theorem 6)](axial-exterior-cap-obstruction-agent5.md) and the A20 planar hinge theorem, it eliminates the last possible nonaxial maximizing hinge.

## 1. Nested cap geometry and projection inequality

Consider an unweighted planar cap, in affine shear coordinates (t,h), of the form

    C = {(t,h): t in [a0,b0], 0 <= h <= w(t)},

where w is nonnegative continuous concave, positive in the interior, and max w=H>0. The lower chord h=0 is artificial. The true free boundary is the upper graph, including its vertical end segments, but not the chord. In physical coordinates (t,z), z=h+g(t), where g is affine. Area is unchanged by the shear. Write A(v) for the area with h>v and S(v) for the physical arclength of the free boundary with h>v. This convention includes the maximal plateau as free boundary mass at H and no artificial cut surface.

For 0<=v<H write [L(v),R(v)] for the closed superlevel interval {t:w(t)>=v}, using the closure of the positive support at v=0. L is convex nondecreasing, R concave nonincreasing by concavity of w. Let ell(v)=R(v)-L(v)>0. At an interior level v where the two derivatives exist, put P=L'(v)>=0 and Q=-R'(v)>=0. They are finite. The same quantities may be defined by one-sided slopes for the estimates.

For any real linear functional F(t,h), let T_F(v) be its total variation along the free boundary above v. These portions form the arc joining the two points at h=v, including a possible maximal plateau. Its total variation counts multiplicity, not merely projection range. T_F is locally absolutely continuous for 0<v<H, with -T_F'(v)=d_F(v), the sum of the absolute derivatives of F(L(v),v) and F(R(v),v). This follows by parametrizing the two monotone inverse branches by height; they are locally Lipschitz below H and have finite variation up to H. Vertical end segments are constant inverse branches. A maximal plateau contributes its variation at H, which is independent of v<H. The area satisfies A'(v)=-ell(v).

**Projection inequality.** For every F at every such differentiability level v,

    A(v) d_F(v) <= ell(v) T_F(v).                         (1)

The inequality is strict for F=t (and any nonzero scalar multiple).

Proof: shift the level v to zero and translate t so the left endpoint is zero. Write ell=ell(v), H0=H-v, a(u)=L(v+u)-L(v), b(u)=R(v)-R(v+u). These are convex nondecreasing on [0,H0], vanish at 0, and a(u)+b(u)<=ell. Thus a(u)>=Pu, b(u)>=Qu. The area is

    A = integral_0^H0 [ell-a(u)-b(u)] du.

If F=t, then T_F=ell, d_F=P+Q. Put p=P+Q. If p>0, using ell>=p H0 and the linear width bound gives

    A p <= p(ell H0-p H0^2/2) <= ell^2/2 < ell^2.

If p=0, A p=0<ell^2. This proves strictness. If F=h, then T_F=2H0, d_F=2, and A<=ell H0, proving (1).

For the remaining F, divide by the absolute nonzero h coefficient (and change sign if necessary). Reflect t if needed. It suffices to take F=h-c t with c>0. The derivative of F on the right branch as height increases is 1+c b'(u)>0; the left derivative is 1-c a'(u), nonincreasing. Including the top plateau, the total variation and initial density are exactly

    T_F = c ell+2 M,   M=max_{0<=u<=H0} [u-c a(u)] >=0,
    d_F = |1-cP|+1+cQ.

To verify the first identity directly, along the left branch the total variation is integral |1-c a'| = c a(H0)-H0+2M (the positive derivative part integrates to M). Along the right branch it is H0+c b(H0), and across the top plateau it is c[ell-a(H0)-b(H0)]. The sum is c ell+2M. This proof includes H0 finite with vertical tangencies; a,b are absolutely continuous up to H0 as monotone continuous convex functions. Their endpoint limits agree with the endpoints of the maximal plateau by nested compactness.

If cP>=1, then d_F=c(P+Q); the pure-t bound implies (1), even strictly. Otherwise let

    x=cP in [0,1), y=cQ>=0,
    s=M/(c ell)>=0, alpha=1-x>0, beta=1+y>=1.

Then d_F=alpha+beta and T_F=c ell(1+2s). In the dimensionless height coordinate u/(c ell), the normalized width is bounded by

    min(1-(x+y)U, 1+s-(1+y)U),

because a(u)>=Pu, b(u)>=Qu, and a(u)>=(u-M)/c. The crossing U0=s/alpha occurs before the second line's positive root (1+s)/beta: indeed M<= (1-cP)H0 and (P+Q)H0<=ell, so (x+y)s<=1-x=alpha, also when x+y=0. Equivalently beta*s<=alpha*(1+s). Thus

    A/(c ell^2) <= integral_0^infty max(0,min(1-(x+y)U,1+s-beta U)) dU
                 = (1+s)^2/(2 beta)-s^2/(2 alpha) = I.

The integral is the triangle under the second line minus the triangle of height s and width s/alpha at the origin. This is valid for x+y=0 too. The decisive exact identity is

    2 alpha beta (1+2s) - (alpha+beta)[alpha(1+s)^2-beta s^2]
      = alpha(beta-alpha)(1+2s)+(beta-alpha)(beta+alpha)s^2 >=0,

since 0<alpha<=1<=beta. Therefore (alpha+beta) I<=1+2s, precisely (1). All steps are valid for real slopes; the rational algebraic core is kernel-checked in [ExteriorCap5.lean](../sims/ExteriorCap5.lean). QED.

## 2. Strict tail comparison via directional variation

For physical unit directions e(theta)=(cos theta,sin theta), let F_theta be the physical linear projection in shear coordinates (the constant term is irrelevant). Ordinary arclength satisfies

    S(v) = (1/4) integral_0^(2pi) T_Ftheta(v) dtheta,
    -S'(v) = (1/4) integral_0^(2pi) d_Ftheta(v) dtheta

at almost every interior level. The first is the pointwise identity integral |e(theta)·u| dtheta=4|u| on a rectifiable curve. The second follows either from its two locally Lipschitz inverse branch charts or direct differentiation under the bounded local derivative. The maximal plateau contributes a fixed top atom. Both T_F and d_F are continuous in the coefficients of F at a level with finite endpoint derivatives; for T_F this follows from rectifiable arc length and |TV(F)-TV(G)|<=TV(F-G). In particular the strict inequality (1) at physical projection F=t persists in an open interval of physical directions. Averaging (1) yields the STRICT inequality

    A(v)(-S'(v)) < ell(v) S(v)

almost everywhere on (0,H). Consequently

    (A/S)' = [-ell S + A(-S')]/S^2 < 0

a.e. there. The functions are locally absolutely continuous and S>0 below H, so A/S is strictly decreasing. At zero its right limit is A(0)/S(0) by monotone convergence with the stipulated positive-height free boundary.

The hinge ratio at the original cut therefore satisfies

    integral_C h d(area) / integral_free h ds
      = [integral_0^H A(v) dv]/[integral_0^H S(v) dv]
      < A(0)/S(0).                                       (2)

The same inequality holds after any positive shift of the cut. In particular the ratio of the first height moments is strictly smaller than the ratio of the positive cap masses. This does not claim the analogous property for arbitrary cuts of arbitrary bodies: the nested t-sections and the free graph plus end segments, with no artificial chord, are crucial. It is also not a weighted theorem; the Crofton averaging above uses ordinary arc length and ordinary area.

## 3. Application to the exterior-cap reduction

If the full capacity of D exceeded its axial value, Theorem 6 and the A20 planar hinge/attainment theorem give a maximizing hinge which, after reflections and positive rescaling, is (z-g(t))_+ where g(t)>0 is affine on [a,b] (its axis intercept is strictly outside). The positive cap in h=z-g(t) is exactly the geometry in sections 1–2: its vertical sections start at h=0, upper graph is w=r-g restricted to its positive support, and its free boundary consists of upper lateral graph and any true end-cap portions. It has positive area and H>0. Its zero line has S-measure zero: r-g is concave, positive somewhere, and cannot vanish on an interval and be positive elsewhere (monotonic secant slopes). The lower lateral graph cannot meet the line since g>0; vertical end caps meet it at at most a point.

Let R(k) be the ratio of the hinge (z-g(t)-k)_+ for k in a neighborhood of 0. Its numerator and denominator are differentiable at 0 by the zero-set facts. With N,D the moment integrals at zero,

    R'(0) = [-A(0)D+N S(0)]/D^2 < 0

by (2). Decreasing the intercept slightly strictly increases its ratio. This contradicts global maximality. Thus no strictly exterior tilted hinge can maximize. Theorem 6 proves Lambda=lambda_ax. Its other clauses exclude all nonaxial genuinely nonaffine maximizing hinges in the nonflat case; in the flat case they reduce any such maximizer or its complementary hinge to the exterior case just excluded. Theorem 1 excludes nonaffine axial maximizers in the flat case. All geometric dependencies are explicit. This settles the entire planar reflection-symmetric family, rather than only bicones, frusta, sufficiently stretched or near-flat profiles.

For numerical evaluation of the capacity, use Theorem 1 with m=1, s=sqrt(1+r'^2), mu(dt)=r(t)dt, sigma(dt)=s(t)dt+r(a)delta_a+r(b)delta_b. Compare normalized centroids. If different, orient toward the volume centroid. R_a=N(a)/D(a), Q_a=mu([a,b])/[sigma([a,b])-r(a)] and the endpoint or unique interior root criterion of Theorem 1 gives the exact answer. This is a one-dimensional formula for arbitrary continuous concave r (not just polygons).

## 4. Scope and verification

The decisive two-triangle projection identity, its nonnegative/strict form, the crossover inequality, and the initial linear-width bound are checked by five Lean 4.36.0-rc2 rational declarations, with only propext, Classical.choice and Quot.sound. The analytical geometric proof is not formalized end-to-end. A reviewer should reconstruct the inverse-branch total variation identity, strictness under Crofton averaging, and the absence of a zero-line boundary segment, and independently compare the planar axial family with prior literature. No verified-count increment is claimed. The extension to weighted measures |z|^(m-1) for m>1 remains a separate mathematical problem: the weighted projected variation is no longer c ell+2M and the weight cannot simply be canceled. The previous m=20 obstruction to bounding caps by affine tests remains valid.
