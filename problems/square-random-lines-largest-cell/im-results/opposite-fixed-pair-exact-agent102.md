# Exact optimizer for one fixed pair of opposite sides, at every area

Agent102, 2026-12-15. **Author-level analytic theorem; independent review pending.** This is a companion to [MO277067](https://mathoverflow.net/questions/277067/is-the-circle-in-the-square-best-at-avoiding-random-lines). The 2017 answer by Will Sawin derives a parabolic candidate for an opposite-side model and conjectures optimality. Here we prove unrestricted global optimality when the two sides are a **fixed opposite pair** (e.g. left and right). No assumption that the competing body spans the width, touches the top/bottom, is symmetric, or has smooth boundary is made. We also obtain all areas and characterize equality. If opposite pairs are themselves chosen uniformly, that is a different optimization problem; our theorem bounds each summand separately and does not by itself prove the optimum of their average.

## Theorem

Let Q=[0,1]^2 and choose U,V independently uniformly on [0,1]. The chord joins (0,U) to (1,V). For 0<a<1,

    max_{K convex compact subset Q, |K|=a} Pr(chord misses int K)
      = { 1-6a^2,                   0<a<=1/6,
          (6/5)(1-a)^2,             1/6<=a<1. }             (O1)

Up to reflection in the horizontal midline, the unique optimizer is

    K_a = {(x,y) in Q : y >= b_a(x)},

where

    b_a(x) = { 1-6a x(1-x),                  0<a<=1/6,
               (6/5)(1-a)(1-x+x^2),         1/6<=a<1. }      (O2)

Thus at half area the sharp probability is 3/10, attained by the parabola y>= (3/5)(1-x+x^2). This confirms the fixed-pair version of the conjectured parabolic optimum and its value without a variational smoothness hypothesis. The same candidate, if one additionally chooses between the two opposite orientations uniformly, has average avoidance probability 3/20 because every top-bottom chord meets it at the top boundary and, except for a null set of endpoints/tangencies, in its interior.

## 1. Endpoint duality and a clipped sumset

For a compact convex K subset Q of positive area define the endpoint-domain downsets

    B = {(u,v) in Q : (1-x)u+xv <= y for every (x,y) in K},
    A = {(u,v) in Q : (1-x)u+xv <= 1-y for every (x,y) in K}.

Both are compact, convex, coordinatewise downward closed, and contain (0,0). Up to null tangent boundaries, B describes all chords below K, and the coordinate-reflected domain (1,1)-A describes all chords above K. A line which misses a convex body's interior must lie on one of these two sides. Since positive area precludes a line lying both below and above K, the domains B and (1,1)-A have disjoint interiors (indeed no common chord with both inequalities). Hence

    p_parallel(K)=|B|+|A| <= 1.                             (O3)

Write h_B(x)=max_{(u,v) in B}[(1-x)u+xv], and similarly h_A(x). The support constraints give K subset {(x,y): h_B(x)<=y<=1-h_A(x)}. Therefore, with d=1-a,

    integral_0^1 min(1,h_B(x)+h_A(x)) dx <= d.              (O4)

The minimum is essential: K need not span the width.

Let C=B+A be the Minkowski sum, and D=C intersect Q. The sets C,D are convex downsets. Their support functions obey

    h_D(x) <= min(1,h_C(x)) = min(1,h_B(x)+h_A(x)),

so L(D):=integral_0^1 h_D(x) dx <= d. Moreover

    |D| >= |B|+|A|.                                        (O5)

Here is a short proof of (O5) using the classical torus sumset inequality. Let pi:R^2 -> (R/Z)^2 be the quotient map, with Haar probability measure. Because C is a downset in [0,2]^2, reducing each coordinate modulo one leaves a point of C intersect Q (boundary exceptions have zero area). Conversely every point of D maps into pi(C). Thus mu(pi(C))=|D|. Also mu(pi(B))=|B| and mu(pi(A))=|A|. The compact connected abelian group sumset inequality (Macbeath for tori, or Kneser in general) gives mu(pi(B)+pi(A))>=min(mu(pi(B))+mu(pi(A)),1); both compact sets are nonempty. Since pi(C)=pi(B)+pi(A), (O3) proves (O5).

For the exact classical input see T. Tao, *An inverse theorem for an inequality of Kneser*, arXiv:1711.04337, equation (1), https://arxiv.org/abs/1711.04337. The cited inequality is for all nonempty compact subsets of a compact connected abelian group. We use only this elementary sumset bound, not an inverse or stability theorem.

We have reduced the problem to maximizing |D| among all convex downsets D subset Q with L(D)<=d. The reduction handles both sides of K at once, including overlap of their complement bands outside K's horizontal projection.

## 2. Unconstrained endpoint Wulff inequality

For a convex downset D in the first quadrant, let U_D={(x,y): (|x|,|y|) in D} be its unconditional reflection. It is a centrally symmetric convex compact body, |U_D|=4|D|, and its support function h on the first quadrant is that of D. If theta is the outward unit normal angle, put

    rho(theta)=1/(|cos theta|+|sin theta|)^3.

The substitution x=sin theta/(cos theta+sin theta) gives

    integral over 0..2pi h(theta) rho(theta) dtheta = 4 L(D).

Indeed dx/dtheta=1/(cos+sin)^2 and (1-x,x) is the unit normal divided by cos+sin. Let W be the unconditional convex body of angular curvature (surface-area measure) rho(theta)dtheta. Existence follows, for example, from the explicit support integral h_W(theta)=(1/4) integral |sin(theta-phi)|rho(phi)dphi. Its support in the chart (1-x,x) is

    h_W^chart(x)=(1-x+x^2)/2.

To verify this without any numerical integration: for n(x)=(1-x,x), the unnormalized support H(x) of a body with curvature density rho has H''(x)=rho(theta) det(n,n')^2/||n||^3. Here det(n,n')=1 and rho(theta)=||n||^3, so H''=1. Unconditional and coordinate-swap symmetry force H'(0)=-H(0) and H'(1/2)=0, giving the displayed quadratic. Equivalently extend this chart support by symmetry; its matching first derivatives and positive angular curvature yield the same W.

Consequently L(W intersect first quadrant)=5/12, and the area identity 2|W|=integral h_W rho=4*(5/12) gives |W|=5/6. Let V denote planar mixed area. Minkowski's mixed-area inequality gives

    (2 L(D))^2 = V(U_D,W)^2 >= |U_D| |W|
               = 4 |D| (5/6).

Thus

    |D| <= (6/5) L(D)^2 <= (6/5)d^2.                       (O6)

If D has positive area, equality in the first step holds only if U_D is homothetic to W. Since both are centered by unconditional symmetry, the homothety has no translation. The scaled Wulff downset D_* with L(D_*)=d has chart support (6/5)d(1-x+x^2). It belongs to Q iff its two axial intercepts (6/5)d are <=1, i.e. d<=5/6 or a>=1/6. This proves the claimed sharp bound and uniqueness of the reduced downset in that range.

## 3. Box-constrained endpoint Wulff inequality for small areas

Suppose 0<a<=1/6 and set alpha=6a in (0,1]. Define the candidate downset D_* by the lower region of the decreasing boundary arc in endpoint space

    (u(x),v(x)) = (1-alpha x^2, 1-alpha(1-x)^2),  0<=x<=1,

together with its vertical and horizontal segments to the axes. This is a convex downset: the normal to the arc is proportional to (1-x,x), and its unnormalized support is b(x)=1-alpha x(1-x). Directly, the support tangent inequality follows since (1-z)u(x)+z v(x)=b(z)-alpha(x-z)^2. The line segments on the axes and sides give no larger support. Hence L(D_*)=1-alpha/6=d. Its area is

    |D_*| = 1-alpha^2 integral_0^1 2x(1-x)^2 dx
          = 1-alpha^2/6 = 1-6a^2.

Let W_* be the unconditional reflection U_{D_*}. The chart second derivative of b is 2alpha, so in each open quadrant the curvature density is 2alpha rho. The axial surface-area atoms correspond to the vertical/horizontal faces, each of length 2(1-alpha); these are the only atoms. This can also be checked directly from the arc and its symmetric copies. For any feasible D, h_{U_D}<=1 at the four axial normals. Therefore

    2 V(U_D,W_*) = integral h_{U_D} dS_{W_*}
        <= 8alpha d + 8(1-alpha)
         = integral h_{W_*} dS_{W_*} = 2|W_*|.

The inequality uses L(D)<=d and the axial box constraints; the candidate attains equality in both. Minkowski's inequality now yields |U_D|<=|W_*|, with equality only if they are homothetic, and then the equal areas and unconditional symmetry force U_D=W_*. This proves the sharp box-constrained bound for all small areas, including the seam a=1/6.

## 4. Attainment and equality for the original bodies

For either range, write b_a for the unique optimal downset support from Sections 2-3. It satisfies 0<b_a(x)<=1 and integral b_a=d. The epigraph K_a in (O2) is compact convex with area a and contains the full top side. Every endpoint chord described by the downset D_* lies below this epigraph, because h_{D_*}=b_a. Thus p_parallel(K_a)>=|D_*|. Combined with (O3)-(O6) or the constrained bound this gives equality in (O1). In fact the upper endpoint domain A is just {(0,0)} because K_a includes both top corners, and the lower endpoint domain equals D_*.

Now let an arbitrary K attain (O1). Its D=(B+A) intersect Q must equal the unique optimal downset D_*. Clipping must be inactive. Indeed if C=B+A contains a point with first coordinate >1, then h_C(x)>1 for x near zero. In the range a>1/6 the support h_{D_*}(0)<1, immediately contradicting equality in (O4) and L(D_*)=d. In the range a<=1/6, h_{D_*}(0)=1 but h_{D_*}(x)=1-alpha x(1-x)<1 for all 0<x<1, giving the same contradiction on an interval of positive length. The other coordinate follows by symmetry. Thus C=D_*. Since |C|=|B|+|A| and C has positive area, ordinary Brunn-Minkowski in R^2 implies that at least one of B,A has zero area (otherwise sqrt(|C|)>=sqrt(|B|)+sqrt(|A|) gives strict inequality). A nontrivial compact convex zero-area downset contains an axis segment of positive length. Adding such a segment to the other positive-area downset strictly increases its area by segment length times the perpendicular width (Fubini on the slices). Hence the zero-area domain must be exactly {(0,0)}.

If A={(0,0)}, then B=D_* and K subset K_a by its lower-support constraints. Both have area a; inclusion of compact convex bodies of positive area and equal area forces equality (a proper convex enlargement increases area). If B={(0,0)}, horizontal reflection reduces to the former case. This proves the full equality characterization, with no regularity or projection assumptions.

## Scope and relationship to the main problem

The result is unconditional and analytic, using the classical torus sumset and planar mixed-area inequalities. It solves the fixed-opposite-pair subproblem suggested in the 2017 discussion, with a precise all-area extension. The model choosing both opposite orientations uniformly is not reduced to a fixed pair; its exact optimum requires a coupled estimate. The full six-side-pair half-area problem is addressed separately by the [unrestricted switch-cycle candidate](unrestricted-switch-cycle-agent102.md). Do not count this companion as a separate verified original result without independent review and source classification.
