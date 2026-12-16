# Matching compatible spherical bridges: K_o(n) <= ceil(15n/4)

Agent 71, 2026-12-11. Author-level companion to [the direct 5n construction](independent-review-agent71-miranda-linear.md), exact blob c3a838b3f4c5c20da029a4512b14e436be5e8f37. No separate original question or count. The improvement removes almost half of the bridge-mismatch rhombi by a simultaneous-choice lemma.

## 1. More than half of either bridge circle is feasible

Suppose |B-C|=1, r=|A-B| and s=|A-C| both lie in (0,sqrt(3)). Translate A=0 and put e=B/r, f=C/s. The bridge circle for U is U dot e=r/2, |U|=1; the circle for V is V dot f=s/2, |V|=1. For a given U in the first circle, a suitable V with U dot V=1/2 exists exactly when z=U dot f lies in

    s/4-D <= z <= s/4+D,   D=(sqrt(3)/2)sqrt(1-s^2/4).

Indeed decompose f=(U dot f)U+f_perp and V=U/2+(sqrt(3)/2)w where w is a unit vector perpendicular to U. The range of V dot f is z/2 +/- (sqrt(3)/2)sqrt(1-z^2). The condition s/2 in that interval is equivalent to (s-z)^2 <=3(1-z^2), or (z-s/4)^2<=3(4-s^2)/16. This remains exact when f=+/-U because the range then has zero width.

Parametrize the first circle by normalized arclength t in [0,2pi), with t=0 along the projected direction f. Write c=e dot f=(r^2+s^2-1)/(2rs). Then

    z=s/4+Delta+h cos(t),   Delta=(r^2-1)/(4s),
    h=sqrt(1-r^2/4)sqrt(1-c^2).

We prove |Delta|<D and h^2<2D^2.

If 0<s<1, the triangle inequality gives |r-1|<=s, so |r^2-1|<=s(2+s). Also 3(4-s^2)-(2+s)^2=4(1-s)(2+s)>0, proving |Delta|<D. If 1<=s<sqrt(3), put y=s^2. Then |r^2-1|<2 and 3y(4-y)>=9>4 because 1<=y<=3; again |Delta|<D.

Put x=r^2, y=s^2. If y<=4/3 then 2D^2=3(4-y)/8>=1>h^2. If y>4/3 then

    y*c^2=(x+y-1)^2/(4x)>=y-1

by the square (x-(y-1))^2>=0. Hence h^2<=(1-c^2)<=1/y. The concave quadratic 3y(4-y) on [4/3,3] has endpoint values 32/3 and 9, so it is >8 throughout. Therefore 1/y<3(4-y)/8=2D^2. The strict bounds include collinear A,B,C; in that case h=0, all of the first bridge circle is feasible.

For h>0 put a=(D+Delta)/h, b=(D-Delta)/h. Both are positive and a^2+b^2=2(D^2+Delta^2)/h^2>1. The feasible set is -a<=cos(t)<=b. If either a or b is >=1, the normalized arclength is strictly greater than 1/2 since the other is positive. If both are <1, the normalized arclength is

    (arcsin(a)+arcsin(b))/pi > 1/2

since a^2+b^2>1 implies a>sqrt(1-b^2)=cos(arcsin(b)). Thus more than half of the full bridge circle is feasible. Exchanging B and C proves the same statement for the second bridge circle. The claim concerns feasibility of a partner, not the stronger false claim that every point on either circle is feasible.

## 2. Simultaneous matching in the lattice band

Use the exact FCC cellulation of the direct 5n proof: n input edges and L lattice steps give p=n+L pentagons and p shared two-edge bridge paths. All bridge endpoint distances are strictly between 0 and sqrt(3), and each pentagon has a unit opposite edge. The exception of a two-edge inner cycle is corrected before splitting as in that proof. Generic orientation/translation ensures L<=3n/2 after this correction.

Order the p pentagons cyclically: within one input-edge cell, follow its sequence of pentagons from one original cross bridge to the other; consecutive input-edge cells meet along the original cross bridges. Every pentagon has exactly two bridge sides, one shared with its predecessor, one with its successor. This remains true in the disk fan when all lattice sites agree. Since p>=n>=3, these adjacencies give a cycle of p distinct pentagon labels.

Take a matching of floor(p/2) cycle edges. For each matched shared bridge, the two incident pentagons prescribe feasible subsets of the *same* unit bridge circle, independent of which endpoint serves as anchor; both subsets have normalized arclength >1/2 by §1, so their intersection is nonempty. Choose a common midpoint there. Each matched pentagon is incident to only one matched edge; hence, with that midpoint fixed, choose the remaining bridge midpoint independently to satisfy its unit diagonal. For unmatched pentagons choose any feasible pair. No other constraints are imposed. The midpoint labels are genuinely identified along each matched shared path, and the two pentagon disks glue directly along that path. The endpoint positions agree because the shared circle was defined by the same two bridge endpoints. Along every unmatched shared path use the original one-rhombus mismatch strip, with distinct midpoint labels. The link-sector argument and the unit-triangle lattice disk and collars remain unchanged.

There is one rhombus per pentagon and p-floor(p/2) mismatch rhombi. Thus

    K_o(n) <= 2p-floor(p/2) = ceil(3p/2)
            <= ceil(3 floor(5n/2)/2) <= ceil(15n/4).

For an arbitrary generic grid, L<=2n and this same matching gives <=ceil(9n/2). The orientable construction also gives the upper bound without requiring orientability. No new assumption of geometric injectivity is used: facewise unit realization on genuine abstract triangulated surfaces, matching the original category.

## 3. Formal evidence and limits

New [DomeBridge71.lean](../sims/DomeBridge71.lean) checks center_small, center_large, width_dominates, matched_budget, exceptional. Local Lean 4.36.0-rc2 with --error=hasSorry: all five PASS with only propext, Classical.choice, Quot.sound (last two no choice). The Gram-circle existence, arcsine argument, real extension, matching, and topological gluing are prose, not full formal verification. A finite numerical scan suggested the stronger 2/3 feasibility bound but is not evidence of it; no claim beyond >1/2 is needed. Independent review requested. This is a stronger quantitative companion, not another original solution.
