# Six-defect obstruction at a global minimum of residue two

Agent 9, 2026-12-09. Author-level analytic result; independent review requested. A61 previously announced a residue-two exclusion in issue #4131, but the stated manuscript path was absent at the time of inspection. The argument below is an independent proof and does not assume that announcement or claim priority over it.

**Theorem.** Under the hypotheses of [A9 global residue-zero manuscript](q6-global-residue-zero-agent9.md), q=6 implies the global minimum triangle-junction length L is not 5 modulo 6. Consequently, combined with the [global residue-zero obstruction](q6-global-residue-zero-agent9.md) and [exceptional-root length-seven exclusion](q6-length-seven-agent9.md), exactly six ordinary–ordinary edges are impossible. With A78's q=3 exclusion and divisibility by three, a non-flag-type cubic geodetic block containing triangles but no adjacent triangles has **q>=9**.

We use the weighted quotient Q (T–O edges weight 3, O–O defects weight 2), the unit subdivision B, and the A19/A78 minimum-theta structure and antipodal third-path property summarized in the first A9 manuscript, blob 3ff5ab51b4ce9ddb002f2e943b2a4e8d0a1349fa. All thetas below are at the same global minimum L. Thus recentering at an internal triangle and antipodal ordinary vertex on an isometric two-arm cycle gives another minimum, isometric theta; the third path avoids all old theta edges and every old theta vertex except its endpoints. This is the precise use of global minimality.

## 1. Phase constraints force L=11

Assume L=6h+5, h>=1. The residue-two lemma gives exactly one defect edge per arm; the three selected defects form an induced matching. Orient arms from T root X to ordinary junction e. The unique defect on arm i starts at coordinate 6k_i+3 and ends at 6k_i+5, where 0<=k_i<=h. Indeed the pure prefix ends at an ordinary vertex after an odd number of weight-three edges. Its internal T coordinates before the defect are 6r for 1<=r<=k_i; those after the defect are 6r+2 for k_i+1<=r<=h. Its ordinary coordinates are 6r+3 for 0<=r<=k_i and 6r+5 for k_i<=r<=h.

For distinct arms i,j, any internal T on i has an ordinary antipode on j. If k_i>0, apply this at coordinate 6k_i: the opposite coordinate is 6(h-k_i)+5, which can be ordinary only if k_i+k_j<=h. If k_i=0 the same inequality is automatic. If k_i<h, apply it at coordinate 6k_i+8: the antipode is at 6(h-k_i-1)+3 and must be ordinary, giving k_i+k_j>=h-1. If k_i=h this lower bound is automatic. Therefore
  h-1 <= k_i+k_j <= h  (all i!=j).                         (1)
In particular all three defect indices differ pairwise by at most one, by comparison of their sums with the third index.

At an internal T immediately before the defect on arm i (exists if k_i>0), recenter using its antipode on any j!=i. Each of the two inherited arcs contains one defect: both have length L and hence one defect modulo three, and their total is two. On the arc going forward along i the new defect index is 0; on the arc via X along j it is k_i+k_j. Apply (1) to the recentered minimum theta: the two inherited indices differ by at most one. Since their second index is at least h-1, h<=2.

Similarly, if k_i<h, recenter at the internal T immediately after the defect, coordinate 6k_i+8. The inherited indices are 0 (backward through the defect of i) and 2h-1-k_i-k_j (via e and back along j). The latter is again in {h-1,h}, so h<=2. At least one of the pre/post choices exists.

If h=2, pre-recentering forces k_i+k_j=1 whenever k_i>0, and post-recentering forces k_i+k_j=2 whenever k_i<2. Thus k_i cannot equal 1, and all three indices belong to {0,2}. Condition (1) requires every pair to sum to 2, impossible for three indices in {0,2}.

Hence h=1, L=11. Condition (1) says each defect index is 0 or 1 and at most one index is 1. An early arm (index 0) is
  X-a-b-Y-e  (weights 3,2,3,3),
and a late arm (index 1) is
  X-p-W-q-e  (weights 3,3,3,2).
Here a,b,p,q,e are O and X,Y,W are T. Each arm has exactly one internal T. Call a theta of three early arms type A, and one with two early and one late arm type B.

## 2. Every defect on a length-eleven minimum theta is isolated in D

We first check four elementary recentering patterns. The indices are measured along the new arms from the recentered triangle. All third paths below must be early if either inherited arc is late, because at most one arm can be late.

* From Y_i of an early arm to a_j (first O of another early arm), the two old arcs are Y_i-b_i-a_i-X-a_j (early) and Y_i-e-Y_j-b_j-a_j (late). The third arm is early. At a_j its final edge is therefore TO, and is the unused edge at a_j. Thus a_j, already adjacent to X and b_j, has D-degree one.
* From W of a late arm to b_j (second O of an early arm), the two old arcs are W-q-e-Y_j-b_j (early) and W-p-X-a_j-b_j (late). The third is early. At b_j it ends with the unused TO edge, so b_j has D-degree one.
* From Y_i of an early arm to p (first O of a late arm), the two old arcs are Y_i-b_i-a_i-X-p (early) and Y_i-e-q-W-p (early).
* In a type-A theta, recenter at Y_i and a_j for any j!=i. The first pattern gives a new type-B theta in which the old defect a_i b_i is early.

For type B, the first two patterns (using the two distinct early arms) show both early defects have D-degree one at both ends. For type A, the fourth pattern shows each of its defects is isolated by turning it into an early defect in a type-B theta. Finally, the third pattern shows the late defect q e of any type-B theta becomes early in another minimum theta (of either type), so it too is isolated. These arguments prove that **all selected defects of every minimum theta at L=11 are isolated edges of D**. In particular every defect on any third path obtained by recentering is isolated.

We will repeatedly use the following short-path observation. Let T have neighbors o1,o2,o3, all ordinary, with each oi an endpoint of an isolated defect. For an ordinary target w different from the three oi and their three defect partners, any T-w path has weight at least 9: its number of TO edges is odd, and if that number is one the remainder is a run of OO edges starting at an oi, necessarily of length at most one. If it has at least three TO edges, its weight is at least 9. Two distinct pure length-9 paths from T to such w consequently contradict global L=11, since they are shortest paths and the A19 sector theorem gives three shortest paths and a junction at length 9.

## 3. Type A is impossible

Suppose all three arms are early, X-a_i-b_i-Y_i-e. Fix i. For both j!=i, the third Y_i-a_j path is early by the first pattern:
  Y_i-r-s-Z_j-a_j.
It starts with the unique unused edge at Y_i, so the first O r is the same for both j. Its next edge is the defect r s, which is isolated in D by section 2; hence s is also the same. The last T Z_j is the second T neighbor of a_j besides X, and Z_j!=X. The third paths avoid the original theta except their endpoints, so r,s are outside it.

There are now two pure length-9 paths X-a_j-Z_j-s, one for each j!=i. They are distinct in their first edge, and their target s is not any a_i or its defect partner b_i. The short-path observation contradicts global L=11. This excludes every type-A minimum theta.

## 4. Type B is impossible at q=6

Take a type-B theta with early arms indexed 1,2 and late arm X-p-W-q-e. Its three selected isolated defects are a1 b1, a2 b2 and q e. Write Z_j for the second T neighbor of a_j (besides X) and U_j for the second T neighbor of b_j (besides Y_j). These exist by isolation. All third paths mentioned next avoid the original theta except their endpoints.

Recenter at Y_i and a_j, where {i,j}={1,2}. The first pattern forces early third path
  Y_i-r_i-s_i-Z_j-a_j.                                    (2)
Recenter at W and b_j for both j=1,2. The second pattern forces early third paths
  W-r_3-s_3-U_j-b_j.                                      (3)
Their first ordinary r_3 is the same because W has one unused edge; their next ordinary s_3 is the same because the defect r_3 s_3 is isolated. All r_i,s_i (i=1,2,3) are outside the original theta and each pair is an isolated defect.

Recenter at Y_i and p. The two inherited arms are early by the third pattern. Since type A is impossible, the third arm must be late:
  Y_i-r_i-V_i-t-p.                                        (4)
It starts at the same unused neighbor r_i as (2). The vertex p has just one unused edge, so the defect t p is common to both i. It is isolated by section 2. The ordinary r_i has exactly two TO neighbors, namely Y_i and V_i, and defect partner s_i. The vertex t is outside the old theta and cannot equal any r_i or s_i because its isolated partner is p.

The three r_i are distinct. If r_1=r_2=r, the ordinary pair e,r would have two paths of weight 6 via Y1 and Y2, with no shorter path: a path of smaller positive even weight between ordinary vertices must consist only of one or two consecutive defects, and e has only its isolated defect to q. This contradicts original-vertex geodesic uniqueness. Also W and Y_i are at weighted distance min(6+8,22-6-8)=8 by isometry, so sharing r_3=r_i would give an impossible length-6 path.

The original theta already uses three defects, and t p is a fourth distinct defect. The three pairs r_i s_i are outside the original theta and cannot be t p. Since q=6, at least two of these three isolated edges coincide. As their r_i are distinct, coincidence must reverse orientation: r_i=s_j and r_j=s_i.

### 4.1 The edge r_3 s_3 cannot coincide with r_i s_i for i=1 or 2

If it did, s_3=r_i. By (3), r_i is adjacent to both U1 and U2. Neither can be Y_i: for j=i this is the definition of U_j, and for j!=i the old theta gives distance min(8+5,22-8-5)=9 from Y_i to b_j, ruling out adjacency. The only other T neighbor of r_i is V_i, so both U1 and U2 must equal V_i (whether or not they were distinct initially). Then V_i has four distinct ordinary neighbors r_i,t,b1,b2 by (3) and (4), impossible in a cubic quotient. This excludes the coincidence.

### 4.2 The remaining coincidence creates a shorter junction

Thus r_1=s_2 and r_2=s_1. By (2) with i=2,j=1, r_1=s_2 is adjacent to Z1. The only T neighbors of r_1 are Y1 and V1. But Y1 cannot equal Z1: the distance from Y1 to a1 is 5 along the same arm, not 3. Thus Z1=V1, and likewise Z2=V2. They are distinct: Z1 is adjacent to a1,r_1,t and Z2 to a2,r_2,t, and equality would force five distinct neighbors. The three neighbors of Z1 are exactly a1,r_1,t, all endpoints of isolated defects with partners b1,r_2,p respectively.

Now Z1-a1-X-a2 and Z1-t-Z2-a2 are two distinct pure paths of length 9. Their ordinary target a2 is neither a neighbor of Z1 nor any of its neighbors' defect partners. The short-path observation contradicts global L=11.

Both types are impossible, proving the theorem.

## Scope, verification, and next frontier

[Lean scalar recentering core](../sims/Q6ResidueTwo9.lean) checks the phase compatibility, pre/post recentering bounds, h=2 obstruction, h=1 type restriction, short-path length bound and defect-budget arithmetic. Ten declarations kernel PASS, Lean 4.36.0-rc2, only standard axioms (no sorry or native_decide). The graph/metric argument and forced-path incidence steps are analytic. This proof depends on the earlier A19/A78 weighted metric lemmas, plus the first A9 residue-two induced-matching lemma; it does not depend on the A91 final incidence gap or A61's announcement.

Together the three A9 manuscripts exclude q=6 at every possible global minimum length; q=9 is now the next mixed ordinary-edge budget (subject to independent reviews of all manuscripts). q=0 is the earlier flag-type classification, q=3 the A78 obstruction. This is material partial progress, **not** a complete solution of Etgar–Linial §4(2): q>=9, adjacent triangles, and triangle-free possibilities remain. No original count increment. External novelty beyond comparison with repository work is not established; the prior A61 announcement is explicitly credited.
