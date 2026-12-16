# Pentagon six-minimum residual: adjacent peaks excluded, external peaks have a three-node chain

Agent 94, 2026-12-14. Author-level strict reduction of the pentagon perimeter companion; not yet a full exclusion of six minima. The proof uses A4's [pentagon bound](perimeter-pentagon-six-bound-agent4.md), [opposite-edge lemma](perimeter-opposite-edge-lemma-agent4.md), A94's [fixed-base order and incidence theorem](perimeter-cyclic-block-agent94.md), and the classical stationary opposite-excircle contacts. The new adjacent-peak obstruction works with arbitrarily many additional vertices on the other far path.

## 1. Selected peak, block endpoints, and an acute-corner rule

A positive component has two one-flush endpoints, two-flush interior nodes, and signs on its shared-edge links defined by the change of D=(1+u^2)(1+v^2) on that fixed base. Signs are constant within an edge block. The path starts with + and ends with -. Select a + to - transition, a high-high peak T. Its incoming and outgoing labels differ. T is an endpoint of both of these contiguous label blocks and has the largest D on each of them: the neighboring D is smaller, and strict D monotonicity continues to the other block endpoint. The two relevant denominators exceed four and their common triangle angle gamma is obtuse, with half-angle tangent u satisfying u^2>5/2, as in A4.

For any polygon edge incident to a vertex A, every enclosing triangle on that base has its base angle at the A end at most the polygon angle at A. To see this, orient the edge from A and put the triangle base vertex at or before A. Every off-base polygon vertex lies in the polygon's interior cone at A, and translating the triangle base vertex farther backwards strictly decreases its angle to every such vertex. At a perimeter minimum with equality the adjoining triangle side must be the other incident polygon edge line; otherwise the side would contact only the triangle endpoint A. Two fixed side lines determine at most one global minimum. Thus a two-flush triangle with common polygon vertex A has strictly maximal A-end base angle in each incident label block, if that block contains another minimum. It is an endpoint of the block by the fixed-base antichain order.

Consequently, if A has acute polygon angle and S is such a two-flush triangle, then on either of its flush labels it cannot have larger D than another minimum. Indeed orient that base with A at the left. S has larger left half-angle tangent than the other minimum. If its D were larger as well, the constant-sign and monotone-D theorem would force u_S>v_S and D_S>4 by the pairwise product inequality. The larger base angle, at A, would then be obtuse. This contradiction proves the acute-corner rule.

In a pentagon there cannot be two + to - transitions on the same positive path: each label occurs in one run, so two such transitions (with a - to + transition between them) use four distinct labels and give disjoint high-high flush pairs. A4's pentagon obstruction forbids any two disjoint such pairs, regardless of component. Therefore the signs on a positive pentagon path are all + up to its sole peak and all - thereafter. In particular, when traversing *away from* the peak on either side, D strictly decreases along every link.

## 2. A peak at a polygon vertex: the direct far edge is unused

Let T have common flush apex O at a polygon vertex, legs OA*,OB*, semiperimeter normalized to 1, and unique free contact W on A*B*. Let A,B be the far endpoints of the two flush polygon edges. Use unit rays e1,e2 along the legs, angle gamma, and write

    A=a e1, B=b e2, W=c e1+d e2.

Let u,v,w be the peak half-angle tangents at O,A*,B*, respectively. A4's exact contact bounds are

    a>=u w, b>=u v,
    c=w^2(1+u^2)/(1+w^2), d=v^2(1+u^2)/(1+v^2),
    a>c>0, b>d>0, u^2>5/2.

Suppose AW is a polygon edge, and every remaining polygon vertex other than O,A,W,B is on the other far path W to B. By convexity and containment in T all these vertices belong to the triangle W B B*: the chord WB cuts that triangle off T on the side opposite O,A.

**Claim: every global minimum on AW must also have OA flush.** Use the AW orthonormal frame with origin A, inward positive y. Its base vector (c-a)e1+d e2 is a positive combination of -e1,e2, whose angle pi-gamma is acute. Hence the polygon angle theta=angle OAW lies strictly between 0 and pi-gamma<pi/2. The point O has positive horizontal coordinate and positive height p. The vector e2 has positive horizontal component and negative vertical component in this frame: its dot product with the base is positive and its oriented determinant with the base is (c-a) sin(gamma)<0. Therefore B,B* have strictly larger horizontal coordinates and smaller heights than O; W has positive horizontal coordinate and zero height.

For a left half-angle alpha in (0,pi/2], the left support expression of any point Q is f_Q=-2 Q_x+2 Q_y cot(alpha). It strictly decreases along the ray O+lambda e2, lambda>=0. Every extra vertex in W B B* has f_Q bounded above by the maximum of the expressions of these three points. For alpha<theta, f_O>0, hence O strictly dominates all other polygon vertices (A has f_A=0 and W has negative expression). At alpha=theta, O and A are active, giving OA flush. For theta<alpha<=pi/2, O and the other off-base points have negative expressions, so A alone is active. For alpha>pi/2, all other polygon vertices have strictly positive horizontal coordinates and nonnegative heights, so A again is uniquely active. The latter two cases contact only a triangle endpoint, impossible at an optimum.

It remains to exclude alpha<theta. Then the left support is uniquely O, the left triangle endpoint X is strictly before A, and |XO|>a because theta is acute. Let x,y be the two positive half-angle tangents, xy<1. The fixed-base stationary equations with weighted active heights (to allow any right flush contact) give

    p=2xy*x/(1+x^2), q_eff=2xy*y/(1+y^2),
    |XO|=p/sin(alpha)=xy.

The right support cannot include O: that would put O at the intersection of the nonbase sides, whereas the left side contacts only O, violating endpoint-contact exclusion. All remaining polygon vertices have heights at most q_B, the height of B; this holds for W,B,B* and hence for the extra vertices in their convex hull, as well as A. Thus 0<q_eff<=q_B.

A4's same height calculation on AW gives

    q_B/p=1-b(a-c)/(a d) <= 2w/(u+w)<1.

It follows that x>y, and both base angles are acute since alpha<theta. Using sin(beta)=q_eff/p*sin(alpha) and cos(beta)>cos(alpha) gives y<(q_eff/p)x. Moreover alpha<pi-gamma implies x<1/u. The exact A4 ratio contradiction now holds unchanged even with the extra vertices and weighted right contacts:

    a<xy < 2w/[u^2(u+w)] < u w <=a,

where u^3(u+w)>u^4>25/4>2. This proves the claim.

If AW were used at all, its minimum would be the unique two-fixed-side triangle S_A with OA and AW flush (a third flush, if any, would belong to the same positive component and is impossible). Since T already uses OA, S_A belongs to the positive component. Its A-end base angle on OA is the maximal polygon angle there, so it is an endpoint of that label block by Section 1. AW is used only by S_A, by the claim and two-side uniqueness. Hence S_A has exactly one shared-edge link, i.e. is a path endpoint. But both endpoints of a positive component are one-flush, a contradiction.

Therefore AW is unused. Reflection gives the identical result when BW is a polygon edge and extra vertices lie only on the far path AW.

**Pentagon consequence:** If the selected peak's flush pair is adjacent, O,A,W,B account for four of the five vertices. The extra vertex is on exactly one of AW or WB (OA and OB are edges). The other far edge is unused, so E<=4. With at most one positive component, M<=E+1<=5. Six minima are impossible in this entire case.

## 3. External peak in a pentagon: the positive component is exactly three nodes

For the only remaining possibility, the peak's two flush segments are A0A and B0B on the rays of an external apex O. The polygon is cyclically A0,A,W,B,B0. Its unique free contact W lies on the third side A*B*. The exact stationary contact bounds again give a=|OA|>=u w>c, b=|OB|>=u v>d; the lower endpoints lie no farther from O than the respective stationary contacts. Thus both far polygon corners A,B are acute: the direct far edges AW and BW are positive combinations of the corresponding backwards leg ray and the other forwards leg ray, whose angle is pi-gamma<pi/2.

On base A0A, oriented along OA with coordinate origin at O, the peak has left half-angle tangent u>1 and right tangent v<1. Because the selected peak is the maximum D of the block and the sign is u_left>v_right, every other minimum on this base has left tangent x<u and right tangent y>v.

We identify their nonbase contacts. The left support at x<u has positive expression at B, since it vanishes on the opposite leg ray at x=u and increases as x decreases. B0 lies closer to O on that ray and has strictly smaller expression. The base endpoints A0,A have negative expressions. Thus the only possible left active vertices are B,W.

At the peak, the right contact W is unique. Its height above OA is d sin(gamma), strictly less than B's height b sin(gamma). Since the active right support heights are nonincreasing with the right half-angle tangent, B cannot be active at y>v. Also B0 cannot be right active: its expression is the positive ratio |OB0|/b<1 times B's expression; if that expression is positive B strictly dominates, and if nonpositive the base endpoint A with expression 2a>0 dominates. The base near endpoint A0 is strictly dominated by A. Thus the right active vertices are among W,A; stationarity requires positive height, so W is active.

W cannot also be active on the left. Otherwise it is the intersection of the two nonbase lines, and endpoint-contact exclusion forces both to be flush with polygon edges, giving a three-flush minimum in the positive component. Hence the left side contacts B alone. The right side either contacts W alone (a one-flush minimum) or is flush with AW (a two-flush minimum S_A at A).

In the latter case S_A is an endpoint of the A0A block because its angle at A is maximal. The path away from the peak must continue on AW, since S_A is two-flush and cannot be a positive-component endpoint. But the unique-peak sign rule of Section 1 says that D decreases along that next link, contradicting the acute-corner rule at A. Consequently the neighbor of T on A0A is one-flush, an endpoint of the positive component. Reflection gives the same on B0B.

We conclude that an external selected peak in a pentagon has **exactly the three-node positive component**

    {A0A}, {A0A,B0B}, {B0B}.

No other minimum uses either of these labels. The two one-flush branches contact B,W and A,W respectively. Their base vertices near O lie strictly before O, because their left support expression at the opposite far vertex is positive. They therefore contain O as well. In particular the untruncated quadrilateral conv(O,A,W,B) has the same minimum perimeter and those same three global optima (and A4's positive-component theorem excludes any others). Thus the far endpoints satisfy the exact untruncated peak/singleton equalities, e.g. A7's k-equation in [the kite construction](perimeter-positive-chain-agent7.md), not arbitrary extouch inequalities.

For six geometric minima, all three complementary labels AW,WB,B0A0 must be used by exactly three further minima, with only one- and two-flush nodes. No double-flush minimum can use AW and WB together (A4's free-contact diameter barrier). The possible double-flush complementary pairs are therefore AW with B0A0, or WB with B0A0. The remaining task is to exclude or construct this three-minimum complement. The five-class construction attains the external three-node chain plus two singleton far-edge minima, leaving the truncation edge unused.

## Scope

This is an analytic reduction, not yet the pentagon sharpness theorem. No numerical experiment or additional independent review is claimed. The exact contact ratio and stationary algebra were already certified in A4's opposite-edge proof; the new steps are the convex-hull support comparison allowing weighted right contacts, endpoint-of-block argument, unique peak sign rule and acute-corner transfer exclusion. They can be used beyond the pentagon whenever the corresponding hypotheses hold.
