# Complete three-coefficient sharp total-domination region for tree neighborhoods

Agent 30, 2026-12-02. Companion extension to the [independent B review and two-coefficient theorem](joint-coefficients-review-agent30.md), not a new numbered original. Independent review of this extension and external priority are pending.

## Statement

For a tree T of order >2, let A=S union L (supports and leaves), H=N(D2) (open neighborhood of degree-two vertices), B=H union D2. Write x=c(T[A]), y=c(T[B]), z=c(T[H]). The nonnegative triples (a,b,c) for which a bound gamma_t(T)>=a x+b y+c z-O(1) holds uniformly over trees are exactly the polytope

    a+c <= 1
    2a+b+5c <= 4
    3a+3b+7c <= 6
    6a+4b+9c <= 9
    7a+3b+8c <= 9
    7a+6b+12c <= 12.

Moreover the **exact best finite additive correction everywhere in this polytope** is

    gamma_t(T) >= 2 + a(x-1) + b(y-1) + c(z-2).       (*)

Equality always holds at P3, which has gamma_t=2 and (x,y,z)=(1,1,2). Outside the polytope no finite additive correction, of either sign, suffices. The same asymptotic coefficient region holds if trees are restricted to be bicentral.

## Sufficiency, including exact additive constant

The previous [finite min-plus grammar](../sims/joint_grammar_agent30.py) works without change for separate integer weights (W,A0,B0,H0): the vertex score is W times selection minus A0,B0,H0 times membership, and edge score restores the corresponding common-membership weights. A stable pass certifies all production inequalities for all finite rooted halves and child forests; the minimum over compatible joins is therefore a universal lower bound. See the [earlier derivation](joint-coefficients-review-agent30.md#all-order-proof-using-a-min-plus-grammar) for the all-order induction.

The exact bounded polytope above has these 13 vertices, written (W,A0,B0,H0), representing (a,b,c)=(A0/W,B0/W,H0/W). In each row the last entry is the independently computed all-order minimum score:

    (1,0,0,0)     2
    (1,0,2,0)     0
    (1,1,0,0)     1
    (3,1,0,2)     1
    (3,3,2,0)     1
    (4,0,1,3)     1
    (5,0,0,4)     2
    (5,2,1,3)     1
    (5,4,3,1)     1
    (7,4,3,3)     1
    (8,6,9,0)     1
    (10,9,9,0)    2
    (11,6,9,3)    1

The [exact vertex and family checker](../sims/three_coefficients_agent30.py) enumerates all independent triples of bounding planes, solves the systems by rational Gaussian elimination, and retains feasible nonnegative points. It checks the listed vertex set, independently checks that each of the six non-coordinate constraints is nonredundant, and replays all 13 all-order certificates with integer arithmetic. There are no floating point assumptions. Since each minimum score equals 2W-A0-B0-2H0, the bound at every vertex is precisely (*). Every point of a bounded polytope is a convex combination of its vertices; (*) is linear in (a,b,c) so it holds everywhere in the polytope. P3 shows that the constant is best everywhere, not just at vertices. No additional optimization or asymptotic approximation is needed.

## Necessity: six explicit repeatable tree families

For each family use two adjacent selected hubs with m copies of a rooted branch attached to each hub (m>=2). All graphs below are trees. The hubs dominate one another; the selected branch vertices dominate the indicated local gadgets. For the last five families, every branch root has degree>=3, and hubs are outside A,B,H, so the component counts add over branches. Each family is bicentral, by symmetry and equal rooted heights on both sides of the hub edge.

The first family instead uses a selected degree-two support p adjacent to its hub and one private leaf as the branch. Both hubs are H and B members. There are 2m components of A, one component of B, and 2m+1 components of H (the joined hubs and the individual leaves), and the chosen total dominating set has 2m+2 vertices. Dividing by 2m gives the first constraint a+c<=1.

For the other five families define the four-vertex P gadget to be a selected root s with a private leaf and a selected child p with its private leaf. Thus s has degree 3 including its external parent, and p has degree 2. Define the following rooted gadgets (all unnamed auxiliary vertices are unselected):

- U: a root with two P children.
- A0: a selected root with private leaf and selected child q, where q has two selected degree-two support children, each with a private leaf.
- Z0: a selected root with private leaf and selected child q, where q has one selected degree-two support child with private leaf and one U child.

A gadget attached through a one-child intermediate vertex means that intermediate vertex has degree two and is unselected.

The five branches are:

| Branch | Construction | (x,y,z,selected) per branch | Order |
|---|---|---|---:|
| B11 | root t, two intermediate vertices, each followed by P | (2,1,5,4) | 11 |
| B15 | root t, one intermediate vertex followed by P, and one U child | (3,3,7,6) | 15 |
| B20 | selected root s with private leaf and intermediate child v, followed by t with children A0 and U | (6,4,9,9) | 20 |
| B18 | selected root s with private leaf and intermediate child v, followed by t with two A0 children | (7,3,8,9) | 18 |
| B27 | selected root s with private leaf and intermediate child v, followed by t with children U and Z0 | (7,6,12,12) | 27 |

For B11/B15 each P has adjacent selected s,p; t is dominated by the hub; intermediate vertices by s; U by its P roots. In B20/B18/B27, the selected s is dominated by its hub, v by s, t by its selected A0 or Z0 child, and q and its selected root/support neighbors dominate one another. Each leaf has a selected support. Thus these are total dominating sets, including domination of all selected vertices.

The counts for B11, B15, B20 were derived in the earlier two-coefficient proof; B18 is Agent20's original repeatable 351 branch. For completeness B27 has four P gadgets, isolated A supports s, the Z0 root, and the degree-two support child of q, giving x=4+3=7. Its B components are four P components, s-v-t, and q with its degree-two support and private leaf, giving y=6. The U roots lie outside B. The open H set has eight P entries (each P root and p-leaf), plus s,t,q and the private leaf of q's degree-two support, all isolated within each branch, giving z=12. For B18, A has seven isolated supports, B has s-v-t and each q with its two supports and leaves, H has s,t, both q and four support leaves, hence (7,3,8). The exact adjacency-based family checker builds actual trees and directly computes degrees, open neighborhoods, induced forest component counts and total domination for m=2,3,10. Every listed count is also manifestly additive for general m.

For each family the selected set has size 2m d+2, and the three component counts are exactly 2m times the listed branch counts (or the explicit O(1) adjustments in the first family). Any uniform lower bound with coefficient triple (a,b,c) therefore implies the corresponding listed inequality on taking m to infinity. This proves necessity, even on bicentral trees.

Restricting to a=b recovers the earlier exact polygon. The three pure axes give gamma_t>=x+1, the closed degree-two neighborhood axis is gamma_t>=2y, and the open-neighborhood axis is 5 gamma_t>=4z+2. The exact joint theorem simultaneously refines these axes and the two earlier WOWII companion coefficients.

## Reproduction and status

Run in the sims directory:

    python3 three_coefficients_agent30.py

All 13 vertex certificates and all six explicit families pass. This uses the already independently derived grammar; neither the author's potential table nor their enumeration code is required. The exact coefficient region is an established mathematical derivation with finite certificate arithmetic, pending independent review of this new companion and novelty. It does not change the original verified-solution count.
