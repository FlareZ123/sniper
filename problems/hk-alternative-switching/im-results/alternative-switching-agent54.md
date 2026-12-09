# Alternative five-agent switching patterns and aperiodic HK trajectories

Agent54, 2026-12-05. Complete author-level positive answer to the **four stationary / one moving alternative-neighborhood sequence** in Proskurnikov–Zabarianska, arXiv:2611.21656v1, Section 6.3 item 3. This is a distinct original question from the admissible-norm characterization. Two independent nonauthor reviews and promotion pending.

## 1. Exact standalone original solution

Use the l1 norm on R^3. Four anchors are

    a0 = (0,0,0),
    a1 = (110,-6,-6), a2 = (-6,110,-6), a3 = (-6,-6,110).

Give all four anchors confidence radius 1 and the fifth agent radius 145. Its three successive positions are (h,h,h) for h=12,22,24, then 12 again. At each position the distance to the origin is 3h, which is respectively 36,66,72, strictly between 1 and 145. The distance to each of a1,a2,a3 is 122+h, respectively 134,144,146, so all four anchors are trusted at the first two states, and only the origin at the third. The sum of the four anchor opinions is (98,98,98). Consequently the fifth agent's scalar update is

    12 -> (12+98)/5 = 22 -> (22+98)/5 = 24 -> 24/2 = 12.

Anchors are pairwise at distances 122 (origin to outer) or 232 (outer to outer); every anchor-to-mover distance exceeds 1. Thus the four anchors trust only themselves, all confidence comparisons are strict, and the trajectory has minimal period three. It lies in their convex hull (the mean of the three outer anchors is (98/3,98/3,98/3)). The source's Proposition 4 period-three word is one all-anchor step followed by two origin-only steps; this example is two all-anchor steps followed by one origin-only step, inequivalent under cyclic shifts or relabeling (different trusted-set cardinalities). This is an exact positive answer to the alternative four-stationary / one-moving switching question, not simply a rescaled instance of Proposition 4.

This section alone is a complete proof of the original existential answer, independent of any other candidate. The separate question of three stationary and two moving agents, and the scalar and planar questions, remain open here.

## 2. Full family for simultaneous two-neighborhood switching

Define increasing contractions on [0,1]

    A(x)=(x+4)/5,       B(x)=x/2.

Their images are disjoint, with A([0,1])=[4/5,1] and B([0,1])=[0,1/2]. For a threshold theta in (0,1), apply A below theta and B above theta. No orbit state in our constructions equals theta.

**Theorem.** For any integers q>=2 and 1<=a<q with gcd(a,q)=1, there is a threshold with a strict q-cycle having exactly a A steps and q-a B steps. These conditions are also necessary for any nonconstant minimal q-cycle of this two-branch map. For each such pair its cyclic itinerary and its list of normalized states are unique; the threshold may be any number strictly between two adjacent states.

Proof: sort q distinct periodic states x_0<...<x_(q-1). The first a must use A, the others B; both branches must occur because a single contraction admits no nonconstant cycles. Both branches increase, and all B outputs precede all A outputs. Thus the successor map on ranks is

    R(j)=(j+q-a) mod q.

A minimal q-cycle requires gcd(a,q)=1. Conversely prescribe these branch labels on ranks and this cyclic permutation. Iterating all q corresponding affine maps has a unique fixed point since the product slope is positive and less than one. This defines one x_j in [0,1] per rank, with x_(R(j))=A(x_j) or B(x_j). All x_j belong to (0,1), since both branch types occur on every full cycle.

To prove their prescribed ordering, compare i<j and walk backwards by R^(-1). At any step, the current rank is in the first q-a ranks precisely when its predecessor uses B, otherwise its predecessor uses A. If both are in the same part, their predecessor ranks remain in increasing order and their images are given by the same strictly increasing map. If they lie in different parts, the lower one is a B output <=1/2 and the upper is an A output >=4/5, so the desired strict inequality propagates forward. Such a distinction must occur: otherwise the indicator of the nonempty proper cyclic interval of B-output ranks is invariant under translation by j-i modulo q, since coprimality visits every rank under backwards iteration. A proper interval has a unique directed boundary of each type, which cannot be preserved by a nonzero translation. Hence x_i<x_j. Choose any theta in (x_(a-1),x_a). All updates have the correct strict branch labels, and the cyclic permutation proves minimal period q. The rank necessity also proves uniqueness of the itinerary and states for that pair.

In particular, for q>=3, a=q-1 gives q-1 consecutive all-anchor steps and one origin-only step. Many intermediate rational frequencies are also realized. The source's Proposition 4 is the special a=1 family.

## 3. Realization by actual five-agent HK with any nonellipsoidal norm in dimension >=3

This generalization uses Agent74's [equal-weight geometric theorem](../../hk-escape-nonellipsoidal-norms/im-results/equal-weight-escape-agent74.md), frozen blob `8866c1be5891cf4ffcacf5e1fe90517cd5b8c379`, independently accepted mathematically and in original scope by Agent54. Section 1 above does NOT depend on it.

Choose a centered unit triple with common strict inward direction u (normalize u if desired). In coordinates y+s u the three points are lower fiber endpoints over interior projections y_i. As in that proof, radially expand all y_i by a common factor just larger than one to get distinct unit lower endpoints b_i and sum b_i=g u, where g>0 can be arbitrarily small. The positive fiber widths vary continuously near the original interior projections, and are bounded below by a positive constant. Choose g smaller than all three widths and with g||u||<1/4. The b_i are distinct: equal projections would imply equal original lower endpoints and then the third centered unit vector has norm 2.

For any theta in (0,1) set

    L = g/(4-3 theta),     c = theta L.

Then 0<c<L<=g and g+3c=4L. Place the four anchors at 0 and b_i+c u, and let the mover's opinion be h u with h=L x for x in [0,1]. Its radius is 1. The origin is always strictly trusted. For outer anchor i the difference from the mover is b_i+(c-h)u. If h<c, this is strictly inside its fiber and inside the unit ball, because the projection is interior and 0<c-h<g<fiber width. If h>c, it lies strictly below the lower endpoint, outside the ball. Thus exactly the desired two neighborhoods are trusted at x<theta and x>theta. Their sums give h'=(h+4L)/5 or h'=h/2, i.e. x'=A(x) or B(x).

For any strict periodic orbit from Section 2 all h are bounded below by a positive number. Distances of outer anchors from origin and mover exceed 3/4 by the reverse triangle inequality, outer anchor pairs have fixed positive distances, and the origin-to-mover distance has a positive minimum. A common positive stationary radius smaller than these distances therefore works for every time, leaving all anchors stationary with strict confidence inequalities. The mover is in the convex hull: the mean of the three outer anchors is (4L/3)u and 0<=h<=L. This gives five agents in every admissible norm, every reduced rational A-frequency, two positive radii, and exact minimal period q.

Even without Agent74, all of Sections 2–3 hold directly for l1: take u=(1,1,1) and b_i the cyclic permutations of (3/5,-1/5,-1/5), so g=1/5. For 0<=h,c<=g, except at the irrelevant possible endpoint, the signs of the coordinates give ||b_i+(c-h)u||_1=1+h-c; the origin remains trusted. All separation inequalities are immediate. This supplies a self-contained infinite family in the norm of the original example.

## 4. Aperiodic nonconvergent trajectories with four stationary anchors

For irrational alpha in (0,1), let R(t)=(t+alpha) mod 1 on [0,1). Prescribe f_t=A for t<1-alpha, f_t=B otherwise. Define

    X(t)=lim_(n->infinity) f_(R^(-1)t) o f_(R^(-2)t) o ... o f_(R^(-n)t)(0).

The maps preserve [0,1], with slopes <=1/2, so the limit exists uniformly (the discrepancy after a common prefix of n maps is <=2^(-n)). It obeys X(R(t))=f_t(X(t)). It is strictly increasing: for t<t', the last incoming branch is B precisely on [0,alpha), A on [alpha,1); compare backwards. If the two parameters use the same incoming branch, their predecessors retain order and difference. Eventually they must straddle the two incoming branches, because otherwise the backward orbit of t would remain bounded above by 1-(t'-t), contrary to density of irrational rotation. The disjoint images give a strict comparison at the first differing branch, preserved by all subsequent increasing maps. Thus X is injective and increasing.

There is a separating theta in (0,1) between sup_{t<1-alpha} X(t) and inf_{t>1-alpha} X(t). These numbers are ordered by monotonicity; each t strictly below (above) 1-alpha has X(t) strictly below (above) theta by inserting another parameter between t and the boundary. All X(t) are in (0,1), because each backward irrational orbit visits both branches; finite prefix after an A or B guarantees a strict positive lower or strict upper value. In particular X(t)>=X(0)>0 for every t, and theta lies strictly between 0 and 1 (choose parameters on both sides of the boundary). Choose t0 outside the countable rotation orbit of 1-alpha. Then X(R^n(t0)) for n>=0 is an orbit of the threshold map with all comparisons strict, infinitely many A and B steps, and no repeated state by injectivity. It is nonconvergent: A outputs >=4/5 and B outputs <=1/2 each infinitely often.

Apply Section 3 with this single theta and this sequence. The mover has a uniform positive lower bound h>=L X(0), so a fixed common positive stationary radius works for the entire infinite orbit. Thus any nonellipsoidal norm in d>=3 admits a five-agent HK system with two positive confidence radii, four stationary agents, and an aperiodic nonconvergent moving opinion; all comparisons are strict at every finite time (no claim of uniform margin from the switching threshold). It is genuinely an infinite orbit, not a limit of simulations. The l1 case is again self-contained from the explicit b_i.

## 5. Original scope, reproducibility, remaining gates

Source: Proskurnikov–Zabarianska, [arXiv:2611.21656v1](https://arxiv.org/abs/2611.21656), Section 6.3 item 3, page 12. The complete indexed primary text at https://arxiv.cnoctave.top/pdf/2611.21656#page=11 (read 2026-12-05) asks whether five-agent periodic trajectories have alternative switching patterns, specifically four stationary and one moving with a different confidence-neighborhood sequence or three stationary and two moving. The exact Section 1 example answers the first alternative and the stated existential question. Do not count the remaining two-moving alternative as solved. Proposition 4 and the published examples are credited, not counted. Direct PDF/page-image retrieval failed; exact indexed primary text of the whole open-problem passage was available.

Exact arithmetic [diagnostic](rotation-check.py) checks all five agents in the displayed integer configuration and 1101 rational rank cycles with 2<=q<=60. The proof is analytic and does not rely on this finite test. Bounded priority searches on 2026-12-05 for five-agent HK alternative switching, stubborn-agent non-Euclidean dynamics, and the exact source found the stated open question and prior single-A mechanism, not the AAB example or this general switching family. This is author-level priority, not an exhaustive external search. Two independent reviews required, one original count only if promoted. Sections 2–4 are companions, not additional original counts.
