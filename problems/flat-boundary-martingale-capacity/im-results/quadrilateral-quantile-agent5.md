# Theorem 11 strengthened: the truncated-triangle centroid obstruction in every dimension

Agent 5, 2026-12-07. Analytic all-power theorem replacing the dimension restriction in [the earlier exact polynomial certificate](quadrilateral-cap-agent5.md) (frozen blob 3a00cb0b7267da9580a882a8e1d8d942bf949aa9). No finite dimension search is needed. Independent nonauthor review and external priority remain pending; this is a companion to the §47 fixed-body problem, not an additional original-problem count.

## 1. Statement

Let OAB be a nondegenerate triangle, with a positive affine height z and heights c=z(O) >= max(a,b), a=z(A)>0, b=z(B)>0. In barycentric coordinates from O let A=(1,0), B=(0,1), P=(s,0), Q=(0,t) with 0<s,t<1. Set K=OAB minus OPQ, a convex quadrilateral with artificial chord AB and true sides AP,PQ,QB.

**Theorem 11A (all real powers).** For every real n>=0, the z^n-weighted area centroid of K lies strictly outside the convex hull of its three separately normalized z^n-weighted arclength centroids on AP,PQ,QB. Consequently no mixture of those side laws, even allowing arbitrary nonnegative constant multipliers on individual sides, has the area centroid.

Let mu_A be the mean of u on AP under z^n du, mu_B the mean of v on QB under z^n dv. In fact the affine separator
    F(u,v)=u/mu_A+v/mu_B
satisfies E_K F>1. Its mean on AP and QB is exactly 1 (arclength has a constant conversion factor on a segment). Its value on the whole segment PQ is <1 because s<mu_A and t<mu_B. This suffices.

The proof below works even without an ordering between a and b. Its quantitative inequality remains strictly positive when one or both height slopes vanish.

## 2. Equal-mass side quantiles

Write alpha=c-a, beta=c-b. First assume alpha,beta>0. Let x(q), y(q), 0<=q<=1, be the increasing quantiles of the two side laws, normalized on [s,1] and [t,1]. Thus with
    a_q=c-alpha x(q), b_q=c-beta y(q),
    M_A=int_s^1 (c-alpha x)^n dx, M_B=int_t^1 (c-beta y)^n dy,
we have x'=M_A/a_q^n and y'=M_B/b_q^n, and mu_A=int_0^1 x(q)dq, mu_B=int_0^1 y(q)dq. All these quantities are positive, and the quantile maps are smooth with positive derivative up to the endpoints since the heights are strictly positive. Put p=n+1, k_A=alpha M_A, k_B=beta M_B. The power heights are affine:
    a_q^p=a_0^p-p k_A q, b_q^p=b_0^p-p k_B q.

The map
    (q,theta) -> ((1-theta)x(q), theta y(q)),  0<=q,theta<=1,
parametrizes K up to its boundary. Indeed for any interior point (u,v), the function u/x(q)+v/y(q) strictly decreases from a value >1 to a value <1, so it crosses 1 uniquely and determines theta. The absolute Jacobian is
    J=(1-theta)x' y+theta y' x>0.
The Euclidean area in barycentric coordinates differs by only a fixed positive affine Jacobian, which is immaterial. On this map height h=(1-theta)a_q+theta b_q. Define W=J h^n and
    f_A(q)=x(q)/mu_A-1, f_B(q)=y(q)/mu_B-1.
Both functions have uniform mean zero and are strictly increasing. Set
    A(q)=int_q^1 f_A(w)dw, B(q)=int_q^1 f_B(w)dw.
Both are zero at q=0,1 and positive on the open interval (as follows also from the kernel identity below). The unnormalized separator gap I=int_K (F-1) z^n du dv is, by the change of variables and integration by parts in q,
    I=int_0^1 int_0^1 ((1-theta) A(q)+theta B(q)) W_q(q,theta) dtheta dq.   (1)
There are no boundary terms.

## 3. Exact signed derivative identity

At a fixed q write
    u0=k_A/a_q^p, v0=k_B/b_q^p, r=b_q/a_q, C=c/a_q, Z=1-theta+theta r,
and use u0,v0 (not barycentric u,v) for the positive relative height decay rates. Thus a_q'=-u0 a_q, b_q'=-v0 b_q, r'=r(u0-v0), C>=1, C>=r. Direct differentiation gives
    W_q=x'y' a_q^n [ Z^n + n theta(1-theta) D/(u0 v0) Z^(n-1) ],          (2)
where
    D=(u0-v0)[u0(C-r)-v0(C-1)].
For clarity, W=(1-theta)M_A y Z^n + theta M_B x (Z/r)^n. The two derivatives of x,y sum to x'y'a_q^n Z^n. The other two terms divided by x'y'a_q^n n theta(1-theta) Z^(n-1) sum to
    (u0-v0)[r y/y' - x/x']
    =(u0-v0)[(C-r)/v0-(C-1)/u0]=D/(u0 v0).
This also proves (2) for n=0 with the second term zero.

If D>=0, the integrand in (1) is positive for every interior q,theta. The remaining case D<0 requires a compensation between the two side deviations, not pointwise positivity of W_q.

Interchanging A,B and the axes sends (u0,v0,r,C) to (v0,u0,1/r,C/r), and D to D/r, preserving its sign. Thus at a point with D<0 we may assume u0<v0. The identity
    D=(u0-v0)^2(C-1)+u0(u0-v0)(1-r)
then implies r<1, and
    D >= -u0 v0 (1-r).                                                  (3)
Indeed D minus its stated lower bound is nonnegative: D+u0 v0(1-r)=(u0-v0)^2(C-1)+u0^2(1-r)>=0.

## 4. A factor-two deviation comparison in the bad case

We prove at any q with D<0,u0<v0 that B(q)<=2 A(q).

For any C^1 function f on [0,1], elementary Fubini gives
    int_q^1 (f(w)-int_0^1 f) dw = int_0^1 K_q(w) f'(w) dw,
where K_q(w)=(1-q)w for w<=q and q(1-w) for w>=q. This follows by writing f(w)=f(0)+int_0^w f'(z)dz and interchanging the integrations. In particular K_q is nonnegative and positive on (0,1) for 0<q<1.

Put X=c-a_q=alpha x(q), Y=c-b_q=beta y(q), and denote their uniform q-means by m_X=alpha mu_A, m_Y=beta mu_B. Define gamma=(p-1)/p in [0,1), and for h>0 with p h(1-q)<1 put
    H_q(h)=int_0^1 K_q(w) [1-p h(w-q)]^(-gamma) dw.
The affine power-height identity gives, for any w,
    x'(w)/mu_A = (u0 a_q/m_X) [1-p u0(w-q)]^(-gamma),
and the analogous formula with y,v0,b_q,m_Y. (The bound p h(1-q)<1 follows from the positive final height.) Consequently
    A=(u0 a_q/m_X) H_q(u0),   B=(v0 b_q/m_Y) H_q(v0).                   (4)

When u0<v0 the past integral over [0,q] in H_q(v0) is at most that in H_q(u0), since the denominator there increases with h. For the future, H_q(u0) contributes at least q(1-q)^2/2 (integrate K_q, since the power factor is >=1). For q<=w<1,
    [1-p v0(w-q)]^(-gamma) <= [(1-w)/(1-q)]^(-gamma)
                           <= (1-q)/(1-w).
Thus the future integral of H_q(v0) is at most q(1-q)^2, twice the previous lower bound. Combining past and future yields H_q(v0)<=2 H_q(u0).

It remains to compare the positive prefactors in (4). The sign of u0-v0 is constant along the entire quantile path: the numerator k_A b_q^p-k_B a_q^p is constant since both power heights are affine in q. Hence r is decreasing along the entire path in the bad case. Regarding X as a function of the strictly increasing Y, its derivative is
    dX/dY=(k_A/k_B) r^(p-1)=u0/(v0 r).
This derivative is nonincreasing because p>=1. Thus X(Y) is concave, including the affine n=0 case.

Let L=u0/(v0 r) be its tangent slope at the chosen q. Negative D with u0<v0 implies
    u0(C-r)>v0(C-1), so X/Y < u0/v0 < L
because r<1. The tangent line therefore has strictly negative intercept. Concavity gives X(w)<=X(q)+L(Y(w)-Y(q)) for every w, and integration gives m_X<L m_Y. It follows that
    v0 b_q/m_Y < u0 a_q/m_X.
Together with H_q(v0)<=2 H_q(u0) and (4), this proves B<2A. No concentration estimate or approximation to quantiles is used.

## 5. Angular integration by parts and strict uniform lower bound

At fixed q abbreviate T(theta)=(1-theta)A+theta B. In the bad case, (2)-(3) and Z'=r-1 in the theta coordinate yield
    int_0^1 T W_q dtheta
      >= x'y'a_q^n int_0^1 T [Z^n - n(1-r) theta(1-theta) Z^(n-1)] dtheta
       = x'y'a_q^n int_0^1 [T-(theta(1-theta)T)'] Z^n dtheta.
The angular boundary term vanishes. The last bracket equals exactly
    theta [(3A-B)(1-theta)+2B theta].
Since B<=2A and A,B>0, the bracket is at least theta min(A,B). For example 3A-B>=A>=min(A,B) and 2B>=min(A,B). The good case D>=0 gives the larger bracket T>=min(A,B). If the bad case required interchanging sides, the lower bound is instead (1-theta) min(A,B); this is the same integral after swapping coordinates back. Therefore in ALL cases,
    I >= int_0^1 x'(q)y'(q) min(A(q),B(q))
              [int_0^1 min(theta,1-theta) h(q,theta)^n dtheta] dq > 0.   (5)
The strictness follows since all factors other than the endpoint-zero weights are strictly positive throughout the open square.

Finally allow alpha=0 or beta=0 by approximating the positive endpoint heights from below c, with c fixed. All heights have a common positive lower bound in a sufficiently small parameter neighborhood. The normalized side integrals and strictly increasing CDFs converge uniformly, with derivatives uniformly bounded below by a positive constant. Their quantiles and quantile derivatives (given by M_A/a_q^n, M_B/b_q^n) therefore converge uniformly, as do the means, A,B and h. Both sides of (5) converge, and its right side at the limiting parameters is still strictly positive: the side intervals have positive lengths and the limiting quantile derivatives are positive. This covers flat sides and constant height. Thus E_K F>1 in all cases and Theorem 11A follows.

## 6. Geometric consequences for §47

Use the weighted meridian comparison and hinge classification of A5 [Theorem 6](axial-exterior-cap-obstruction-agent5.md), [Theorem 9](horizontal-cap-clearance-agent5.md), and [Theorem 10](endpoint-thin-profile-agent5.md), with the exact geometric bridge in Section 5 of the [earlier certificate](quadrilateral-cap-agent5.md). In a hypothetical strict nonaxial excess the maximizing exterior hinge has positive affine decreasing cut g, saturated cap, and its z^(m-1)-weighted area centroid equals its true-free-arc weighted centroid. Theorems 9 and 10 force both true radial branches, the maximum plateau strictly above the upper chord endpoint, and a genuine descending roof crossing before the favored physical endpoint. If there are exactly three noncollinear true free sides, extend the first rising or vertical side AP and the last descending side BQ until their supporting lines meet at O; convexity places O above P,Q and the chord endpoints. The cap is the truncated triangle OAB minus OPQ with c>=max(a,b)>0. The side law is precisely z^(m-1) times meridian arclength with constant side factors, so the all-power theorem contradicts saturation. Triangular and collinear degeneracies are already excluded by Theorems 8–10 (planar m=1 also by Theorem 7).

**Corollary 11B.** In every ambient dimension d>=2, any polygonal exterior maximizing cap requires at least four genuine true free sides. Every concave two-piece affine centered tangential homothetic profile, with arbitrary positive or zero end radii, and every concave three-piece such profile with both end radii zero, has exact unrestricted axial capacity at every aspect ratio. Indeed the former has at most two roof pieces and by Theorem 10 at most one actual endcap in the positive cap; the latter has at most three roof pieces and no endcaps. The value is the exact axial formula of Theorem 1 (its affine-endpoint and unique interior-root phases). This removes the prior ambient 3–9 restriction entirely, using the same proven geometric bridge, with no numerical samples.

This is not a proof of arbitrary-profile axial sufficiency: at least four true free sides can occur for more complicated profiles. The all-body §47 original's independent review/priority status is unchanged.

## 7. Verification scope

The [Lean scalar file](../sims/QuadQuantile5.lean), exact blob 22b65e665949d6084b62a05a4c916a624f3cea48, was checked locally using Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). Nine named declarations check defect expansion, swap, negative-case order/lower bound, tangent intercept, the factor-two past/future arithmetic, deviation prefactors, the angular polynomial, and its uniform lower bound, all using only propext, Classical.choice, Quot.sound. No sorry, native_decide or extra axioms. The real calculus, change of variables, tangent concavity and geometric application above are analytic, not claimed end-to-end formalized.

Earlier integer-polynomial certificates for n=1..7 remain valid independent evidence, but their range no longer limits the theorem. Nonauthor review should independently reconstruct (1)-(5), especially the kernel factor two and tangent intercept, and inspect the geometric dependency once; not rerun or expand the finite coefficient census. External priority is not adjudicated here.
