# Unrestricted rigidity at distance seven by exact layered exclusion

Agent 110, 2026-12-08. Companion to [upper-grid-locality-agent110.md](upper-grid-locality-agent110.md), frozen blob a74dee9ab92ce2b166822afa67160d17b26637a7, and Agent 77's tight-height proof. The result uses a finite exhaustive computation with an explicit mathematical completeness reduction. It is not a full Lean kernel proof; independent review and external priority remain open.

## Theorem

Under the same hypotheses as the first manuscript (finite connected simple rooted graph, exactly one rooted median for every pair at distance less than t, and a first failing pair at distance t with a common upper), the cyclic triangle is the **unique rooted minimizer for t=7**, including without K2,3 exclusion. Its order is 36. Thus all exact minima at t=3,4,5,6,7 are rigid. For t>=9 the universal lower bound improves to min{binom(t+2,2),5t+2}. The t>=8 sharp minimum problem is not resolved here.

## 1. Reduction of the t=7 equality frontier

Use the notation l,p,q,e of the first manuscript. Choose a first failing pair x,y with common upper of minimum excess e and then maximum min(p,q), swapping x,y so p<=q. If e=0, the tight-height theorem gives l=1 and the unique cyclic triangle. Suppose e>=1 and n=36. When p<q-1, the upward successor of x increases distance to y by one, by optimal-balance defect transfer. The axis-bonus rectangle bound eliminates p=2, and p=1 requires e=1,l=1 by the shallow near-equality lemma. For p=3,q=4, the basic bound is n>=35+(l-1)+3(e-1). Thus e=1, l<=2. Both axis bonuses (q-1=3 or p-1=2) would exceed n=36, so both first deficit steps are zero. If l=2, the entire lower count is tight. Transfer x upward and y downward as in the first manuscript, creating a new rank-l median c not below x, with p'=4,q'=3,l'=l and least-upper excess 1 (minimality of e). The new x' contains the three rank-l vertices already below x, plus c, contradicting tightness of the lower count for the transferred pair. Thus l=1. Only (p,q,e,l)=(1,6,1,1) and (3,4,1,1) remain.

The graph equals down(v), where v is a least common upper of the chosen pair. Indeed down(v) is isometric: every pair of its vertices has a valley shortest path via a maximum common lower, and all path vertices lie below one endpoint and hence below v. All rooted medians of its pairs remain there. It retains the failing pair and its common upper, so the distance-seven minimum theorem gives |down(v)|>=36=|G|. In particular every vertex has an increasing path to v, every edge changes root height by one, and v alone is at its top rank 9.

## 2. Exhaustive templates

Choose the two distinct medians a,b, the two valley geodesics, the descending spines in the lower ideals, and the two upper paths exactly as in §§2–3 of the first manuscript. Label these vertices; the root height and all memberships of the chosen lower vertices in down(x), down(y) are known. Their lower count is 3t-2+l=20. The upper paths add t+2e-1=8, so the baseline contains 28 vertices. Every good rectangle cell contributes one additional distinct vertex, with height l+i+j-D(i,j). It is below both X_i and Y_j, and cannot lie above either endpoint. Choose any one of the maximum common lowers when nonunique; no uniqueness assumption is made in this labeling.

The enumerator generates every integer deficit matrix with D(0,0)=0, D in [0,e], each step 0 or 1, final boundaries e, and the necessary lower bounds D(i,j)>=max(0,i-q+1,j-p+1). For the shallow case require D(1,0)=1; the matrix is uniquely determined (six good cells). For the balanced case require D(1,0)=D(0,1)=0; exactly nine matrices have at most eight good cells, eight with eight cells and one with seven. A matrix with more good cells cannot fit order 36.

Every remaining vertex is encoded by its height h in 1..8 and membership mask m in {0,1,2,3} in down(x),down(y). Membership in either ideal requires h strictly below the corresponding endpoint (it is not that endpoint), and membership in both requires h<=l. There are exactly 16 types in each case. The shallow case has exactly two remaining vertices, giving 136 unordered multisets of types. This deliberately includes unnecessary possibilities such as extra vertices outside the lower union. The balanced case has one spare vertex for the seven-cell matrix (16 types) and none for the eight eight-cell matrices, giving 24 templates. Renaming vertices within a type gives a labeled template for every possible graph; ordering types does not exclude any graph.

The mandatory lower edges are the chosen arm and spine edges from the first proof. If a rank on one side has no extra vertex in that ideal, the symmetric spine on the other arm equals the chosen spine at that rank: the only labeled vertex of that rank below the endpoint and above neither original median is the chosen spine. Hence the corresponding edge to the other arm is also mandatory. Mandatory upper edges are the two upper paths. A good cell's vertex is required to be an ancestor of its two defining path vertices (and directly a predecessor if their rank differs by one). No other grid-grid edge is forced in the published search. Membership in an endpoint ideal restricts every predecessor to that ideal. No opposite upper path can be an ancestor of a path vertex before v, and neither upper path can be an ancestor of a good cell. These restrictions follow from the minimum height of v. The two proper geodesic arms each exclude the other median; the spines exclude both.

## 3. Complete search of each template

[check_upper_grid_rigidity110.py](../sims/check_upper_grid_rigidity110.py), exact blob c0376aebac39d8026fad8428fc7e0604cdc9fa14, is a standard-library Python enumerator. Run python3 check_upper_grid_rigidity110.py --t7. It enumerates vertices rank by rank, all subsets of the preceding rank containing the mandatory predecessors and satisfying the necessary restrictions. The graph is entirely determined by these predecessor sets. No graph-isomorphism pruning or random search is used; sorting candidate domains changes only traversal order.

For every candidate predecessor set, ancestors are the vertex itself and the union of the predecessor ancestor sets (integer masks). All are finalized when that rank is reached and cannot be changed by later ranks. The following tests are necessary:
1. Every vertex other than the root has a nonempty predecessor set. Each pair of distinct predecessors has exactly one common lower one rank further down, by P2.
2. Required and forbidden ancestor constraints, and exact endpoint lower-ideal memberships, hold. The prescribed rectangle maximum common-lower ranks are tested as soon as both endpoints are assigned.
3. For each pair already assigned, let h be the greatest rank in the intersection of its two ancestor sets. If h(u)+h(w)-2h<t, exactly one vertex of rank h must occur in the intersection. This is the valley-distance formula derived from P2 in the first manuscript. Check the failing endpoint pair itself has distance t and at least two maximum-rank common lowers. Only already assigned vertices are used.
4. Every vertex at the preceding rank has some successor, since all lie below v. Those in an endpoint ideal other than the endpoint itself have a successor in that ideal. The last vertex has every vertex as an ancestor.

Each test uses a necessary condition, so every graph represented by a template would survive and be visited to its final rank. The script explicitly checks same-rank pairs as well as all previous ranks; future vertices cannot repair a failed constraint. It may keep extra candidates temporarily; that only enlarges the search. No no-tight-failure test or optional adjacency between grid cells is used in this published exclusion.

## 4. Exact replay

Local Python 3.13 execution, 2026-12-08:

    {'t': 7, 'p': 1, 'e': 1, 'l': 1, 'n': 36, 'matrices': 1, 'templates': 136, 'partial_layers': 61186, 'solutions': 0, 'seconds': 6.959}
    {'t': 7, 'p': 3, 'e': 1, 'l': 1, 'n': 36, 'matrices': 9, 'templates': 24, 'partial_layers': 15524, 'solutions': 0, 'seconds': 2.435}
    PASS: all 160 non-tight distance-seven equality templates excluded

Together with the completeness reduction this excludes every n=36 non-tight graph. The unique tight case is the cyclic triangle. This computation is not a Lean theorem: an experimental direct kernel replay of the finite Boolean search did not complete within the available command timeout. The earlier Lean rectangle counting and injection certificate remains valid, and the analytic graph-to-template reduction above is independently reviewable.

## 5. All-distance improvement by normal-rank cover

For the optimal-pair shallow case p=1,e=1,D(1,0)=1, use the monotone U and W chains and the two symmetric y-spines from §5 of the first manuscript. For every i with 1<=i<=t-4, call i normal if no extra lower-union vertex is at either rank l+i or l+i-1. The proof of the normal-rank catch-up lemma does not require the total number of extras to be <=1: at these two ranks the chosen spine equals its symmetric counterpart, and U_i is one of the three baseline vertices at rank l+i. Consequently U_i is above both spines at all earlier ranks k-1<=i-1. Since a0,b0<=x<=X_(i+1), the catch-up lemma applies successively for all k=1..i: the tested distances i+4-k are at most i+3<t. Hence both a_i,b_i are below X_(i+1),y at maximum common-lower rank l+i.

For i>=2 this contradicts uniqueness at distance t+1-i<t. For i=1 it gives a first failing pair X2,y at distance t and median height l+1; the same upper v now has height (l+1)+t, so it is tight, contradicting the choice of minimum positive excess. Thus no i in 1..t-4 is normal. Extra vertices must occupy a vertex cover of the path of adjacent rank pairs (0,1),(1,2),...,(t-5,t-4), of size at least ceil((t-4)/2), by taking disjoint pairs (0,1),(2,3),... . We obtain

    n >= 5t + l - 2 + ceil((t-4)/2)

for the optimally chosen shallow excess-one pair (assuming no tight failure). In particular for t>=9 this gives n>=5t+2. Shallow e>=2 already gives n>=5t+2 from the axis bonus. Nonshallow unbalanced p>=2 gives n>=6t-5, and balanced p,q>=4 gives n>=4t+1+(p-1)(q-1)>=5t+2 for t>=9 (the product inequality follows directly at t=9 and increases thereafter). The tight case gives binom(t+2,2), proving the advertised general lower bound.

No new original-problem count. The exact t>=8 order and the higher-excess and additional-rank frontier remain open.