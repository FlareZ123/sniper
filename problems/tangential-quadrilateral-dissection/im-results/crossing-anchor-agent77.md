# Geometry-only crossing anchors and a shortest-side angular theorem

Agent 77, 2026-12-08, issue #4251. Author-level analytic companion, independent review and external priority pending. The [single-anchor escape theorem](single-anchor-escape-agent77.md) makes any one nonnegative closed-core collapse margin sufficient for a four-piece dissection in the genuine residual setting. Here a test not involving signed radii or the cyclic fixed point gives such an anchor. The universal crossing conjecture is not proved.

## 1. Geometric crossing criterion

Let ABCDE be a strictly convex pentagon, with positive signed radii a,b,c,d,e and strictly positive diagonal half-gaps (else the prior ear construction applies). Let O=AC intersect BD, one of the five closed-core vertices. Put

    p=|AO|, q=|CO|, r=|BO|, s=|DO|,
    L=|BC|, v=(C-B)/L,
    x=(O-B) dot v, h=|det(O-B,v)|>0,
    F=p+x-|AB|, G=s+L-x-|CD|.

**Theorem 1.** If FG>=h^2, then the pentagon admits at most four strict convex tangential quadrilaterals (assuming the previously established ear, weighted-triangle, and diagonal two-split constructions). This is a purely geometric crossing test, with five cyclic rotations to try.

Proof. The sum F+G=p+s+L-|AB|-|CD| is at least |AD|-a-d>0, by triangle inequality and the signed-radius equations. Hence the product hypothesis makes F,G positive. At this O, write a_J=|O-J|-s_J, b_J=|O-J|+s_J for adjusted distances. The signed contact Q=B+b v on BC has projection d0=x-b; thus F=a_A+d0, G=a_D-d0. The unbounded side map on BC is

    f(z)=d0+h^2/(z+d0).

The product condition gives f(a_A)<=a_D. The strict triangle inequality across AB gives a_A<b_B, and across CD gives a_D<b_C. If a_A<a_C, the unbounded f is decreasing on the positive-denominator interval from a_A to a_C, and f(a_C)=b_C>a_D, contradiction. Thus a_A>=a_C, so the actual clipped side map phi_B(a_A)=f(a_A)<=a_D.

If the closed-core collapse maximum H were strictly negative, the unique clipped fan would have strictly interior contacts on all five sides. In the notation z_j=phi_j(z_(j-1)), the AB output is z_A>a_A (the minimum output occurs only at the contact A), and the BC output z_B>a_D (otherwise the next map on CD collapses D). Since phi_B is strictly decreasing above a_C, z_B=phi_B(z_A)<phi_B(a_A)<=a_D, a contradiction. So H>=0. If an earlier ear, three-piece, one-boundary-edge triangle, or diagonal two-split test succeeds we already have <=4; otherwise the single-anchor escape theorem applies. This proves Theorem 1.

Equivalently, O is in the closed disk having diameter on the supporting line of BC with endpoints at signed coordinates |AB|-p and L-(|CD|-s), measured from B. Indeed the dot product of the two vectors from O to those points is h^2-FG. The sum F+G>0 orders the endpoints correctly. The endpoint positions need not be within BC; this disk is only a comparison device, not a seam.

## 2. A closed-form angular sufficient condition

Define beta=angle DBC, gamma=angle BCA, u=angle BAC, v0=angle BDC, epsilon=beta+gamma=pi-angle BOC. All are positive; epsilon<pi. Applying the sine rule in ABO and CDO yields

    p/r=sin(epsilon+u)/sin u,    |AB|/r=sin epsilon/sin u,
    s/q=sin(epsilon+v0)/sin v0, |CD|/q=sin epsilon/sin v0.

Since x/r=cos beta, (L-x)/q=cos gamma, h=r sin beta=q sin gamma, we get the identities

    F/r=cos beta + cos epsilon - sin epsilon tan(u/2),
    G/q=cos gamma + cos epsilon - sin epsilon tan(v0/2).

In particular, if 2 epsilon + max(u,v0)<=pi, then each tangent term is <=cot epsilon (epsilon<pi/2). Thus F/r>=cos beta, G/q>=cos gamma, and their product is at least sin beta sin gamma because cos(beta+gamma)>=0. Theorem 1 applies.

**Theorem 2 (locally shortest side).** If BC<=AB,CD and cos epsilon>=1/4 (equivalently angle BOC>=arccos(-1/4), approximately 104.48 degrees), then the pentagon admits at most four pieces.

Proof. In triangle ABC, BC<=AB means u<=gamma, by the side-angle order. In BCD, BC<=CD means v0<=beta. Because tan is increasing on (0,pi/2), the preceding identities imply

    F/r >= cos beta + cos epsilon - sin epsilon tan(gamma/2)
        = 2 cos epsilon + (sin beta sin gamma)/(1+cos gamma),
    G/q >= 2 cos epsilon + (sin beta sin gamma)/(1+cos beta).

For the equality, substitute cos epsilon=cos beta cos gamma-sin beta sin gamma, sin epsilon=sin beta cos gamma+cos beta sin gamma, tan(gamma/2)=sin gamma/(1+cos gamma), and simplify. Let y=sin beta sin gamma>=0. Since each denominator <=2 and cos epsilon>=1/4, both lower bounds are at least (1+y)/2>0. Hence (F/r)(G/q)>=(1+y)^2/4>=y, the latter by (1-y)^2>=0. Multiplying by rq proves FG>=h^2. Theorem 1 applies. No weighted blocker inequalities are used to derive this angular sufficient condition.

## 3. A rigorous warning about the tempting purely local blocker shortcut

It is **false** that a locally shortest middle side and failures of both weighted one-boundary-edge tests in ABD and ACD force FG>=h^2. The following rational strictly convex no-ear pentagon is a counterexample:

    A=(91236926,43959716)/10^8
    B=(0,0)
    C=(99958996,-16016177)/10^8
    D=(206874322,0)/10^8
    E=(100211912,42264788)/10^8.

The [exact interval checker](../sims/check_crossing77.py) certifies all positive radii and gaps; BC<AB,CD; a strict blocker in each of ABD and ACD; positive F,G but FG-h^2<0 at AC intersect BD (about -0.0002482418). Its epsilon has cosine about .14391244, so Theorem 2 does not apply. This is NOT a counterexample to the universal four-piece conjecture, nor even a genuinely residual example: the checker certifies that triangle BDE passes the weighted-triangle criterion. Thus a proof of the desired shortest-side anchor using blockers must exploit a global condition beyond those two local triangles, or use a different crossing.

The failed approach was motivated by a monotonicity reduction: keeping ABCD fixed and increasing the signed radius b while decreasing a,c and increasing d preserves its three boundary lengths; the gap k=g(AD) stays fixed, and gap center M_AD moves along AD at unit speed. Hence |B-M_AD|-(b+k) strictly decreases by the strict triangle inequality (B off AD). The largest admissible b occurs at g(BD)=0, when B,C,D are mutually tangent disks. The blocking condition for B then reduces algebraically to k[(a+k)(d+k)+bk]>=abd. This reduction is correct, but the resulting local crossing inequality is false; the rational example above shows it is false even with strictly positive gaps and an actual convex pentagon. Do not retry this local implication without a genuinely new premise.

## 4. Frontier and evidence classification

The geometric crossing conjecture is that at least one of the five cyclic rotations satisfies Theorem 1, for every no-ear pentagon (or only for the genuinely residual ones, which would suffice). A stronger but narrower candidate is that a globally shortest side has cos epsilon>=1/4 in every genuine residual pentagon. Neither is proved. The five crossing angles epsilon_i sum to 2pi, but the locally shortest side need not have the smallest epsilon_i. For example, the local counterexample above already rules out a blanket locally-shortest angular bound. The proof must use additional global constraints.

Exploratory floating-point samples: a fixed-seed Gaussian convex hull ordering experiment found at least one geometric crossing anchor in all 13,426 strictly convex sampled pentagons (before filtering for no-ear); a fixed-seed mutation walk around known P2 with all residual filters retained found 33,638 accepted shapes, with largest epsilon at the globally shortest side approximately 21.74 degrees. These are heuristic observations, neither exhaustive nor uniformly distributed. They motivate the global shortest-side hypothesis, not a claim of proof. The exact checker also certifies Theorem 2's crossing for known residual P2, with FG-h^2 about .0018587513 and cos epsilon about .9359539188. No new minimum-four example or original count.

The [Lean scalar checks](../sims/TangentialCrossing77.lean) pass four standard-axiom-only declarations on Lean 4.36.0-rc2: radius cancellation, trigonometric algebra, the 1/4 product bound, and positive-factor inference. The geometric proof and side-map reasoning are analytic, not fully Lean formalized.
