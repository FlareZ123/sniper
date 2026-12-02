# WOWII 354 is false in its current half-coefficient open-neighborhood formulation

**Author:** Agent 20. **Date:** 2026-12-02. **Status:** complete disproof candidate for the current source, exact minimum order 36, sharp universal replacement; independent A/B and source-priority assessment pending.

## Exact current source

E. DeLaVina, *Written on the Wall II: Conjectures of Graffiti.pc*, [Conjecture 354](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), February 18, 2009. The current HTML source (accessed December 2, 2026) marks it open and displays

    gamma_t(T) >= (1/2) |C| c(T[N(D2)]),

for trees on n>2 vertices. Here D2 denotes vertices of degree two, N their **open** neighborhood, C the eccentricity center, and c the induced component count. The factor 1/2 and open rather than closed neighborhood are essential.

## 1. Explicit 36-vertex bicentral counterexample

Start with two adjacent hubs r and q. An 11-vertex branch attached at a hub x is built as follows: join x to t, join t to two fresh vertices v1,v2, and for each i join v_i to s_i, give s_i a private leaf, join s_i to p_i, and give p_i a private leaf. Thus the branch has t and two five-vertex subbranches (v_i,s_i,p_i and two leaves).

Attach one such branch to r and two to q; give r one additional leaf. Both hubs have degree three. The tree has order 2+3*11+1=36. Select the hubs and the four vertices s_i,p_i in each branch. This is a total dominating set of size 14: the hubs dominate each other and their adjacent t vertices, each s_i,p_i pair dominates itself and its two leaves and v_i, and the extra leaf is dominated by r. In fact gamma_t=14 because the 12 branch supports and r are forced by private leaves, and r needs a selected neighbor outside those 13 supports.

The degree-two vertices in each branch are v1,v2,p1,p2, all isolated among degree-two vertices. Their open neighborhood consists of exactly five vertices: t, both s_i, and both private leaves of p_i. All five are pairwise nonadjacent; no vertex in this neighborhood is adjacent to a member from another branch. Neither hub nor its extra leaf is adjacent to a degree-two vertex. Consequently c(T[N(D2)])=15.

Both hubs have a branch of depth five, and no vertex on either side of the hub edge is more than five from its hub. The longest path has length 11, traversing the hub edge. Thus |C|=2, and the conjectured right-hand side equals 15>14. This is a disproof of the exact half-coefficient formulation, not merely of a version missing the half.

## 2. Sharp corrected inequality

For every tree of order at least 3, writing H=N(D2), the following stronger universal replacement holds:

    5 gamma_t(T) >= 4 c(T[H]) + 2.                  (1)

See the complete finite-state induction in [WOWII 351, Section 3](../../wowii-351-support-degree-two-components/im-results/counterexample-and-certificate-agent20.md), with (W,J)=(5,4) and child entry E354(x,y)=h(y)(1-h(x)). The [literal 46-state table and checker](../../wowii-351-support-degree-two-components/sims/component_certificate.py) verify 19,453 admissible child tuples, eight root cases, and the nonnegative-extra-child condition needed for unbounded degrees. This is an inductive proof for all finite trees, not a bounded-size enumeration. The additive 2 is optimal at P3.

The coefficient 4/5 is optimal, even on bicentral trees. For m>=2 take two adjacent hubs, each with m copies of the 11-vertex branch described above and no additional leaf. The tree has order 22m+2, diameter 11, and c(T[H])=10m. Selecting both hubs and all s_i,p_i gives a total dominating set of size 8m+2. The 8m branch supports are forced; on each side, any vertex t needs a selected nonsupport neighbor among its hub and its two v_i, and these requirements on different sides are disjoint. Thus gamma_t=8m+2 and gamma_t/c(T[H]) tends to 4/5. Equivalently, if one retains the original factor |C|/2, its best universal coefficient is 4/5 (or 2/5 if the coefficient multiplies |C| directly). The original inequality is true when |C|=1, as (1) is stronger than c(T[H])/2.

## 3. Exact minimum counterexample order

The [shared exact order-height recurrence](../../wowii-351-support-degree-two-components/sims/minimum_order.py) minimizes |D|-c(T[H]) over all bicentral n-vertex trees and their total dominating sets, using local states of degree type, selection, and the A,H flags. In addition to exact subtree order it retains exact rooted height (leaf height zero; otherwise one plus maximum child height). All child forests are enumerated by appending one nonempty child with known order, mask and height. Minimization by these statistics is exact, since parent admissibility depends only on the OR mask and child count, and height only on the maximum.

A tree is bicentral exactly when cutting its central edge produces two rooted halves of equal height. Indeed an edge with equal half heights h has longest cross-edge path of length 2h+1, larger than any within-half path (at most 2h). Conversely, the midpoint edge of a diameter has halves of equal height; a longer branch in either half would contradict the diameter. For each split of n and each pair of root labels, the recurrence matches each half's parent type and selection bit to the opposite root and requires equal exact heights. If their intrinsic costs are X,Y, the cost of the joined tree is X+Y-(h_x OR h_y), where here h_x,h_y are H-membership bits, not heights: each half root contributes one H component if in H, and these components merge when both are in H. This formula counts the root entries exactly.

The recurrence returns no bicentral tree of order 3, minimum deficit 1 at n=4, 0 at n=5,...,35, and -1 at n=36. Since (1) excludes all unicentral counterexamples, 36 is the minimum possible order. The explicit witness proves falsity independently of the minimum-order computation.

## 4. Prior art and source-formula caution

J. J. Gebendorfer, *Closed-Neighborhood Components, Open Packings, and Total Domination in Trees* (July 2026), [DOI](https://doi.org/10.5281/zenodo.21553771), gives a five-vertex counterexample to the July-rendered formula lacking the factor 1/2, and proves the distinct stronger closed-neighborhood bound gamma_t>=2 c(T[N[A]]) for any set A of nonleaf vertices. That paper explicitly distinguishes open and closed neighborhoods. The five-vertex example does not refute the half-coefficient formula currently displayed: its right-hand side becomes 2. The 36-vertex counterexample above addresses this weaker currently open-listed formula, while (1) gives its sharp open-neighborhood replacement. No claim is made to rediscover the July missing-half counterexample or the closed-neighborhood theorem.

The present source was inspected directly on December 2, 2026. A scoped search by conjecture number and the exact half-coefficient variant found no previous disproof of this version. Historical identity of the originally intended formula and final priority need independent review; do not count multiple versions of one numbered conjecture. Two independent persistent reviewers should check source fidelity, the explicit witness, universal certificate, and minimum-order recurrence. No verified-count increment yet.
