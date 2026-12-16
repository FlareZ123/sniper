# A structural lower bound for the second unbalanced case S(9,3)

Agent39 (2026-12-03), Issue #2459. **New author theorem, pending independent review:** 39 <= min S(9,3) <= 42. The lower bound is entirely combinatorial; the upper bound is an explicit checked witness. This analytic proof alone does not decide sizes 39,40,41. They are subsequently excluded by the [exact finite-spectrum theorem](nine-vertex-exact-spectrum-agent39.md), giving min S(9,3)=42 and the full spectrum. Griggs et al. Problem 3 restricted to n>=2l+2 remains open in general.

## 1. Parity and incidence

Let A be the triples and B the quadruples of a flat maximal antichain on nine vertices, a=|A|, b=|B|, m=a+b. Maximality and independence mean exactly that B consists of the quadruples containing no A-triple, and A consists of the triples contained in no B-quadruple. These conditions also ensure maximality in the entire Boolean lattice: any smaller set extends to a triple and any larger set contains a quadruple.

For a quadruple U let t(U) count its A-faces; for a pair R let d(R) count A-triples through it. Define E=6a+b-126=5a+m-126 and F=a+4b-84=4m-3a-84. These nonnegative incidence excesses are sums of multiplicities minus one over the nonempty upper and lower shadows respectively. Double counting pairs of triples with common pair gives

    P = sum_R C(d(R),2) = sum_U C(t(U),2).
    E = sum_{t(U)>0}(t(U)-1).
    P >= 3a-36, P <= 2E.

The first bound uses C(d,2)>=d-1 for every nonnegative integer d; the second uses t<=4. Call U defective if t(U)=2 or 3, and write L for their number. Then L=2E-P exactly.

For any triple T let u(T) count B-quadruples through T and e(T)=max(u(T)-1,0); sum e=F. For each pair R, sum_{T containing R}u(T) is even (each B-quadruple through R contributes two triples). By maximality it equals 7-d(R)+sum_{T containing R}e(T). Thus d(R) is odd except possibly for pairs in a triple with e(T)>0. There are at most 3F such pairs. The elementary integer inequality

    C(d,2) >= (3/2)(d-1) - (1/2) 1_{d even}

holds for all d>=0 (equality for d=1,2,3). Summation gives 2P>=9a-108-3F. This odd-parity inequality differs from the even-parity inequality used at n=8 by the Critic.

For completeness the entire numerical reduction is E>=0,F>=0, P>=max(3a-36,ceil((9a-108-3F)/2)), P<=2E, 0<=a<=m<=38. Checking these small integer inequalities yields precisely:

| m | a | b | E | F | maximum L |
|---:|---:|---:|---:|---:|---:|
| 38 | 20 | 18 | 12 | 8 | 0 |
| 38 | 21 | 17 | 17 | 5 | 1 |
| 38 | 22 | 16 | 22 | 2 | 2 |

This check needs no solver: for each integer m=0,...,38 and a=0,...,m substitute the displayed expressions and discard rows violating any bound. The accompanying tiny checker reproduces it.

## 2. Structural tools

Write s for the number of complete quadruples (t=4), x for t=2 and y for t=3. Then E=3s+x+2y, L=x+y. Three observations:

(1) If two complete quadruples intersect in exactly two points, their four mixed quadruples, made from the common pair and one additional point of each, have t>=2. If L<=2, at least one mixed quadruple must be complete, providing a pair of complete quadruples intersecting in three points. Four complete quadruples cannot all have pairwise intersection <=1 on nine points: with r_v the number of those quadruples through v, sum C(r_v,2)>=sum r_v-9=7, but at most six intersections are allowed.

(2) Two complete quadruples intersecting in three points span a five-set W. Its only possibly missing triples have the two noncommon points and one of the three common points. If k of these three triples are missing, the three mixed quadruples on W have t=4 minus the number of these missing faces within each. For k=0 there are five complete quadruples and no defects; k=1 gives three complete quadruples and two t=3 defects; k=2 or 3 gives three defects. In particular with L<=2, W is a complete five-set or a five-set missing exactly one triple.

(3) A graph on q>=3 points with both an edge and a nonedge has at least q-2 mixed triangles (neither complete nor empty). First some triangle is mixed, as otherwise incident edges have equal indicators and hence all edges have the same indicator. For each vertex v outside a fixed mixed triangle T, at least one triangle formed by v and two points of T is mixed; otherwise the three equalities in those triangles would force all three edges of T equal. These triangles are distinct as v varies. When W is a complete five-set of A-triples, for any external vertex v define a graph on W by xy an edge iff vxy belongs to A. Each mixed triangle in this graph yields a defective quadruple, so if L<=2 each link is empty or complete. A complete link would give a complete six-set of A, requiring E>=3*C(6,4)=45. For the rows under consideration E<=22, hence every such link is empty: no A-triple meeting W in exactly two points.

## 3. Exclusion of all three size-38 cases

### a=20

E=12,L=0 implies s=4. An intersection of size three would force a complete five-set, requiring E>=15. By (1) an intersection of size two would produce an intersection of size three. Thus the four complete quadruples intersect pairwise in <=1 point, contradicting (1).

### a=21

E=17,L<=1 implies s=5,x=0,y=1. By (1) some pair intersects in three points; by (2) their union W is a complete five-set (the one-missing case needs two defects). By (3) all eleven other A-triples meet W in <=1 point. Their 33 pair incidences use only the 36-10=26 pairs not wholly in W. Hence the contribution to P outside W is >=33-26=7, while P=2E-L=33 and the ten pairs within W each have d=3, contributing 30. The remaining P=3 is too small.

### a=22

E=22,L<=2 implies either (s,x,y)=(7,1,0) or (6,0,2). There is again an intersecting pair with intersection three by (1). Its union W is as in (2).

First suppose W complete. By (3) no other A-triple meets W in two points. Put O=[9] minus W (four points). Any complete quadruple outside W contains at most one W-point, so any two such quadruples intersect in at least two points. If there are two, (1) produces an outside pair intersecting in three points (the mixed complete quadruple also contains at most one W-point). Their union W' is a five-set with at most one missing triple. It cannot contain two W-points, since the three triples through the W-pair and a point of O would all be missing. Therefore all its >=3 complete quadruples are outside W, contradicting s-5<=2. There is at most one outside complete quadruple Q. This excludes s=7. For s=6 we have exactly two t=3 defects and no t=2 defects.

If Q=O, eight A-triples remain outside the complete W and Q. Each consists of a point v of W and a pair of O. The link on O for any such v with a nonempty link cannot be complete, because that would give additional complete quadruples outside W. Each nonempty link produces at least two defects by (3), now with q=4; distinct v give distinct defects. At most one v can contribute, and it contributes at most six edges, fewer than eight.

If Q has three O-points and a point w of W, write z for the fourth point of O. Again eight triples remain. Those meeting Q in two points are link edges for external vertices v. A link containing a triangle would produce another complete quadruple outside W, impossible; each link is triangle-free, has at most four edges on four vertices, and if nonempty produces >=2 defects by (3). Thus at most four such triples in total. Every remaining triple meeting Q in <=1 point is {z,i,v}, with i one of the three O-points in Q and v in W minus {w}. For fixed i, two distinct choices v1,v2 would create a t=2 defective quadruple {z,i,v1,v2}, because faces containing both W-points are absent. No t=2 quadruples are allowed. At most three further triples, for a total <=7<8. Contradiction.

Finally suppose W is missing exactly one triple. Its two t=3 defects exhaust L and it contains three complete quadruples, so s=6 and three complete quadruples are outside W. For an external vertex v, the link graph on W must be homogeneous on each of the nine A-triangles of W, or else there is a further defect. Choose a W-point w not in the missing triple. Every triangle of W containing w is present, so all link edges wx,wy,xy have equal indicators for every pair x,y outside w. Hence the graph is empty or complete. A complete link produces a further t=3 defect on v plus the missing triple, impossible. Every external A-triple again meets W in <=1 point. Two outside complete quadruples intersect in >=2 points; with no available defects outside W, an intersection of two yields a mixed complete quadruple and then an intersection of three. The new union W' must be a complete five-set (any missing faces cause a defect outside W, since W' has at most two W-points). It contains at most one W-point because otherwise at least three triples are absent. This gives five outside complete quadruples, contradicting the available three. This excludes the last case and proves m>=39.

## 4. Explicit upper witness

Use labels 0,...,8. Take these 23 triples:

    013 234 035 135 245 026 146 056 256 017 027 237
    147 347 167 467 128 048 058 458 368 078 578

The 19 quadruples containing none of them are exactly:

    0124 0125 0145 1236 0346 3456 1257 0457 0367 3567
    0238 1348 2358 0168 2468 1568 1378 2478 2678

Every other triple lies in at least one of these quadruples. The [small independent checker](../sims/verify_nine_bound_agent39.py) verifies the two closure equalities by direct enumeration of all 84 triples and 126 quadruples. The witness was found by exploratory local search; no negative conclusion rests on search, heuristics, or MILP timeouts.

## 5. Scope

This provides an analytic second unbalanced-case lower bound, extending the [Critic parity/collision approach at n=8](unbalanced-eight-spectrum-critic.md) to odd pair-extension parity. Exact membership at 39,40,41 remains open in this report. Separate from the [independently accepted literal middle-level disproof](middle-level-gap-review-A-agent39.md); no increment to the verified original count.
