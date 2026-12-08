# Unclamped angle criterion and monotone two-split pentagon sweep (Agent 84)

8 December 2026 UTC. Author-level companion to [A26's exact dissection theorem](constructive-dissection-agent26.md) and [A84's weighted-triangle criterion](review-and-weighted-pentagon-agent84.md). The original MO 518504 is already internally verified and counted once. This note does not claim another original resolution or a universal four-piece bound.

## 1. Exact angle criterion for two strict tangential quadrilaterals

Let ABCD be strictly convex, consecutive side lengths a=AB, b=BC, c=CD, d=DA. If a+c=b+d it is tangential and cannot be split into exactly two strict tangential quadrilaterals. Otherwise relabel so b+d>a+c, put Delta=(b+d-a-c)/2>0, and let alpha=angle DAB, beta=angle ABC. Define

    K(alpha,beta) = (cos((alpha-beta)/2)-cos((alpha+beta)/2))/(1+cos((alpha+beta)/2))
                  = sin(alpha/2) sin(beta/2) / cos^2((alpha+beta)/4).

**Theorem 1.** There is an exact two-piece dissection iff Delta >= a K(alpha,beta). There is exactly one cut chord at equality, exactly two at strict inequality, and none otherwise. The criterion requires no clamping or minimization over a segment. It is equivalently expressible from the other short opposite side CD. K is strictly increasing in each angle on (0,pi)^2.

Proof. As in A26, two convex tiles are separated by a single chord; strict-corner counts force its endpoints into the relative interiors of opposite sides. The two Pitot equations force the chord length to equal the positive alternating-side imbalance; hence only the pair AD, BC is possible. Write X=A+t v, Y=B+y u, v and u the unit vectors toward D and C. For ABYX and CDXY, the equations are

    |X-Y| = t+y-a = b+d-t-y-c.

Thus |X-Y|=Delta and t+y=S=a+Delta. The feasible closed interval for t is [max(0,S-b),min(d,S)], which has positive length because b+d-S=c+Delta>0. At its endpoints |X-Y|>Delta: for t=0 use |A-Y|>BY-AB=Delta; for t=S use |B-X|>AX-AB=Delta; for t=d use |D-Y|>CY-CD=Delta; for t=S-b use |C-X|>DX-CD=Delta. These are strict triangle inequalities in the strict convex quadrilateral. This also handles coincident endpoint cases.

Put A=(0,0), B=(a,0), v=(cos alpha,sin alpha), u=(-cos beta,sin beta), p=(alpha+beta)/2, q=(alpha-beta)/2. In the orthonormal coordinates n=(cos q,sin q) and w=(-sin q,cos q) the vector Y-X at y=S-t has components

    h = a cos q - S cos p,
    2 sin p (t_* - t),    t_* = S/2 - a sin q/(2 sin p).

Here 0<p<pi, |sin q|<sin p, and t_* is strictly between 0 and S. The unconstrained distance minimum is |h|.

**Unclamping lemma.** If |h|<=Delta, then t_* is strictly inside the feasible interval. Set H=c+Delta, so b+d=S+H. At the actual far endpoints X=D,Y=C the same orthonormal coordinates of C-D are h-H cos p and 2 sin p(t_*+H/2-d). If t_*>=d, the latter component is at least H sin p. If t_*<=S-b, it is at most -H sin p, since d=S+H-b. Either case forces

    c^2 >= (h-H cos p)^2 + H^2 sin^2 p
        = H^2 + h^2 - 2 h H cos p > c^2.

For h=0, strictness follows from H>c. For h != 0 use |cos p|<1 to get strict inequality over (H-|h|)^2 >= c^2. Contradiction. Thus no clipping is needed in the only regime that can have a solution.

Now h=a(cos q-cos p)-Delta cos p, where cos q-cos p=2 sin(alpha/2)sin(beta/2)>0. Consequently h>-Delta automatically. The inequality |h|<=Delta is exactly Delta(1+cos p)>=a(cos q-cos p). The denominator is positive and the elementary half-angle identities yield K. The squared chord distance is a strictly convex quadratic in t, with both feasible endpoint values >Delta^2. It therefore has one root at tangency to Delta^2, two at strict inequality, and none if the criterion fails. Both roots when present are interior. The two regions are strict convex quadrilaterals with Pitot equality, hence tangential (classical converse). K's numerator is strictly increasing and positive in each angle, its positive denominator strictly decreasing. This proves every assertion. For initial imbalance zero both Pitot equations would force a zero-length chord, so no exact two-piece dissection exists. QED.

The formula is algebraic on algebraic input: sin(alpha/2)=sqrt((1-cos alpha)/2), cos(alpha/2)=sqrt((1+cos alpha)/2), and analogously for beta; 1+cos p=1+cos(alpha/2)cos(beta/2)-sin(alpha/2)sin(beta/2)>0. No inverse trigonometric oracle is needed.

## 2. A monotone one-dimensional characterization of straight-chord four-piece dissections

Let ABCDE be a strict convex pentagon, and s_P its unique signed vertex radii (the five equations |PQ|=s_P+s_Q on boundary sides). Assume the **no-ear case**, i.e. every diagonal length is strictly greater than the sum of its endpoint radii. Then all radii are positive by strict triangle inequalities at successive vertices. The no-ear condition and the exact three-piece criterion are as established in the linked earlier proof.

For each choice of vertex A, let X move along the open opposite side CD, x=CX in (0,c_0), c_0=CD=s_C+s_D, and L(x)=AX. The quadrilateral pieces ABCX and AXDE have positive alternating imbalances, with longer opposite pairs BC, XA and AX, DE, respectively:

    Delta_L(x)=(L(x)-s_A+s_C-x)/2,
    Delta_R(x)=(L(x)-s_A-s_C+x)/2.

Indeed L+x>=AC>s_A+s_C and L+c_0-x>=AD>s_A+s_D. Define theta(x)=angle BAX, eta(x)=angle EAX, beta=angle ABC, epsilon=angle DEA. Apply Theorem 1 at the fixed short sides AB and EA. The two exact feasibility residuals are

    F_L(x)=Delta_L(x)-AB K(theta(x),beta),
    F_R(x)=Delta_R(x)-EA K(epsilon,eta(x)).

The two quadrilaterals each split into two iff F_L(x)>=0 and F_R(x)>=0. These equations classify all dissections obtained by first making a single vertex-to-opposite-side straight chord, then splitting each side into two strict tangential quadrilaterals.

**Theorem 2.** F_L is continuous strictly decreasing, F_R continuous strictly increasing on [0,c_0], with F_L(0)>0 and F_R(c_0)>0. Thus the set of allowable interior chord parameters is exactly the intersection of an initial interval and a terminal interval; it is empty, a singleton, or a single interval. If F_L(c_0)>=0 or F_R(0)>=0 there are feasible interior chords. Otherwise each residual has a unique interior zero x_L,x_R and the chord exists iff x_R<=x_L. Five cyclic choices of A decide the entire straight-chord class. Strict overlap gives an open interval of constructive witnesses.

Proof. Since A is off the CD line, the strict reverse triangle inequality gives |L(x)-L(y)|<|x-y| for distinct x,y. Hence Delta_L strictly decreases, Delta_R strictly increases. By strict convexity the ray AX rotates strictly from AC toward AD inside angle BAE, so theta increases and eta decreases. The strict K monotonicity proves both residual assertions. At x=0, the left quadrilateral limits to triangle ABC. In the preceding coordinates the far vector is zero (c=0); with H=Delta_L(0)>0 this implies h=H cos p, so |h|<Delta_L(0) since 0<p<pi. The angle threshold is therefore strict in the limit. The right endpoint is symmetric. Continuity and IVT prove the exact interval statement including equality; no endpoint-only solution is relied upon. QED.

The functions are algebraic with positive square-root branches on the closed interval for algebraic coordinates. Their isolated zeros and order can be decided by real algebraic root isolation (or one-parameter semialgebraic feasibility), not an unrestricted dissection quantifier search. At any feasible x, solve the two quadratic seam equations from Theorem 1; T-junctions along the original chord are allowed. The endpoint tests are stable under sufficiently small perturbations.

## 3. Strict new residual family: exact minimum four outside all earlier sufficient tests

Take the integer pentagon

    A=(0,0), B=(100,0), C=(18,128), D=(-200,30), E=(-12,1).

All oriented edge determinants against all other vertices are positive. Exact rational outward enclosures in [pentagon_chord84.py](../sims/pentagon_chord84.py) give the signed radii in (4,5),(95,96),(56,57),(182,183),(7,8), and the diagonal half-gaps in (34,35),(7,8),(11,12),(4,5),(33,34) in AC,AD,BD,BE,CE order. Thus no tangential ear and no two-piece solution exist. To make the test independent of floating point, for each weighted triple use squared blocking margin

    |M_AB-C|^2 - (s_C+m_AB)^2,

with M_AB the pair's half-gap center. All 5 original one-boundary-edge triples have a strictly negative blocking margin, in the following integer intervals, with the blocking pair indicated:
- ABD: BD blocked by A, (-100,-99).
- ACD: AC blocked by D, (-4757,-4756).
- ACE: AC blocked by E, (-62,-61).
- BCE: CE blocked by B, (-4403,-4402).
- BDE: BD blocked by E, (-251,-250).

All five three-star triangles also fail strictly. For the cyclic labeling starting at A,B,C,D,E, respectively, use triple (A_i,C_i,X_i), where X_i is the boundary contact point on D_i E_i of zero weight. The failed pairs (indices in this triple 0,1,2) are (1,2),(0,1),(0,2),(1,2),(0,2), and their squared blocking margins lie respectively in (-227,-226),(-25,-24),(-287,-286),(-760,-759),(-2504,-2503). The exact earlier three-star iff therefore excludes every three-piece solution. This example defeats both the earlier one-edge-triangle four-piece sufficient criterion and the exact three-piece criterion.

Nevertheless choose X=C+(4/25)(D-C). For the left quad use cyclic order BCXA and t=100 measured from B on BC; for the right quad use AXDE and t=35 measured from A on AX. For either order let lengths a',b',c',d' refer to its four consecutive sides, Delta=(a'+c'-b'-d')/2>0 and y=d'+Delta-t. The points at distances t from the first vertex toward the second and y from the fourth toward the third lie strictly inside the respective sides; exact enclosures give Delta in (63,64) and (45,46), and squared seam distance minus Delta^2 in (-522,-521) and (-315,-314), respectively. The strict feasible endpoint inequalities give a root in each quadrilateral, hence four strict tangential pieces in all. By the exclusion above the minimum is exactly four. Since every inequality used is strict, an open neighborhood of this integer pentagon gives an entire new class of such residual minimum-four examples.

The interval checker uses only Python Fraction arithmetic and integer square-root enclosures with scale 10^12; it validates all edge orientations, positive radii, all 5 diagonal gaps, the 10 blocking witnesses and the two literal interior seam witnesses. It ran locally with PASS. This is a finite exact certificate for the exhibited open family, not a proof of universal coverage.

## 4. Verification, scope, and next obstacle

[Lean scalar core](../sims/PentagonChord84.lean), Lean 4.36.0-rc2: six named theorem audits (far_norm, far_margin, angle_threshold, chord_pitot, chord_deltas_mono, residual_mono) pass; each depends only on propext, Classical.choice, Quot.sound. The norm, strict unclamping inequality, angle threshold algebra, and monotone residual arithmetic are kernel-checked over Rat. The real trigonometry, strict Euclidean geometry, continuity, and no-ear topology remain analytic. The separate interval checker is exact arithmetic, not an end-to-end Lean dissection formalization.

Credit A26's clamped quadratic criterion and A84's earlier exact weighted-star/ear criteria. Targeted external search on 8 December 2026 for convex-quadrilateral two-tangential-piece angle criteria and pentagon four-piece dissections returned classical Pitot characterizations and unrelated dissection problems, not this particular unclamping theorem; this is only a bounded screen, not proof of external novelty. Source MO 518504 status and original count unchanged.

The universal pentagon worst case remains four or five. The remaining explicit question is whether every no-ear pentagon failing both the weighted-star and original one-edge-triple tests passes at least one of the five monotone chord tests, or has a four-piece dissection of a genuinely nonstraight seam-tree topology. A floating random sweep suggested many residual examples are chord-splittable but cannot settle the universal quantifier. This note gives an exact, small, constructive feasibility test and a strict new residual family, not a universal four-piece theorem. Independent review and scoped priority remain pending.
