# Matching-rank obstruction for balanced high cores (Agent 21)

2026-12-15. Author-level partial theorem, independent review and external novelty assessment pending. With the earlier [cut-mixture proof](cut-mixture-agent21.md) and [small-core enumeration](../README.md), the result closes all even z in WOWII 384b and rules out the balanced high-core branch for odd z>=29. This is not a proof of the original conjecture.

## 1. Setup and the richer-vertex bound

Use the notation of the cut-mixture proof: a hypothetical counterexample with h=2c has a balanced maximum cut A,B of the high graph, all b>=a+1, with a,b,l the own-side, opposite-side and outside-high degrees. Feasible sets of size c+1 are forbidden. Tight vertices have (a,b,l)=(1,2,0), fragile vertices have b+l=3, and ordinary vertices have b+l>=4. Let t_A,f_A count tight and fragile vertices; r_A counts rich vertices (a+l>=2), and rf_A counts the rich fragile vertices. Define analogous parameters on B. There are h-e representatives with distinct triangle counts >=2, for e in {0,1}. All parameter inequalities in Sections 1–2 of the cut-mixture proof apply, including its exceptional q-bound for t_A=0.

Every rich vertex of B meets at least one tight vertex of A. Among the r_B rich vertices, at least 2r_B-2t_A have exactly one tight neighbor, by counting the at most 2t_A incidences. At least max(0,2r_B-3t_A) tight vertices thus have two such singleton-rich neighbors. These pairs are disjoint. Removing their shared tight vertex from A and adding the pair is feasible for the two additions (each had at least two own-side/low supports, loses at most one to its partner and gains the removed tight neighbor). Other tight vertices are untouched. Hence some fragile vertex of A must meet both, or this would give size c+1. A fragile vertex has at most three opposite neighbors, so it cannot witness two disjoint pairs. In particular

    r_B <= min(2t_A, floor((3t_A+f_A)/2)).

Moreover each of the required distinct fragile witnesses has at most one neighbor outside Z_B=N_B(T_A) and cannot witness a pair of vertices outside Z_B. Put f_eff=f_A-max(0,2r_B-3t_A).

For any v in A, let j count neighbors in Z_B and w active neighbors outside Z_B (a+l=1). The old two-for-one swap lemma forces each nonadjacent pair among these w vertices to have at least two common fragile neighbors. The required witnesses just counted cannot contribute. Consequently at least

    E=max(0, C(w,2)-floor(3*f_eff/2))

edges are present within the w vertices. They are nonrich, so E<=floor(w/2). Among the j neighbors in Z_B at most R=min(j,r_B) are rich. If R>0, the number of opposite-side edges among all neighbors is at most C(R,2)+j+w-R-E: the rich-rich edges number at most C(R,2), and each of the j+w-R nonrich vertices has internal degree at most one; the E nonrich-nonrich edges consume two such endpoints. If R=0, use floor((j+w)/2). These bounds are nondecreasing in the allowed rich count (including the transition from zero, since E<=floor(w/2) and j>=1). Inactive neighbors outside Z_B have no own-side edges. Maximizing over 0<=j<=min(c,2t_A), 0<=w<=c-j and E<=floor(w/2), and applying the prior t_A=0 refinement, gives q_A. This bounds at every A vertex the number of triangles with both other vertices in B. Swap A,B for q_B.

## 2. A three-for-two swap bounds each internal edge

For an internal A edge xy, consider W=N_B(x) intersect N_B(y) minus Z_B, of size m. Any triple of W may be added after deleting x,y: its vertices have the two deleted high neighbors outside the new set. No other tight A vertex is touched because W avoids Z_B. To block size c+1, some remaining fragile A vertex must meet at least two of the triple, or a remaining A vertex with b+l=4 must meet all three. For a fixed fragile vertex this covers at most 3 max(0,m-2) triples, since it has at most three opposite neighbors. A vertex with b+l=4 has at most four opposite neighbors and covers at most four triples. The union bound implies

    C(m,3) <= 3 f_A max(0,m-2)+4(c-t_A-f_A).

Thus the total common opposite neighborhood of any internal A edge has size at most K_A=min(c,2t_A+max m satisfying this inequality). Independently, the total number M_AAB of triangles with two vertices in A and one in B is at most

    Q_A=t_B min(q_B,1)+f_B min(q_B,3)+(c-t_B-f_B)q_B.

For an edge with a nonrich A endpoint, that endpoint has at most one internal edge. Summing common-neighborhood bounds over such endpoints gives

    U_A=t_A min(2,K_A)+(f_A-rf_A)min(3,K_A)
         +(c-t_A-f_A-r_A+rf_A)K_A.

If r_A=0 every internal edge has two nonrich endpoints, so M_AAB<=floor(U_A/2). Otherwise an upper bound is U_A+C(r_A-rf_A,2)K_A+(C(r_A,2)-C(r_A-rf_A,2))min(3,K_A), by counting rich-rich edges and using cross-degree <=3 at a rich fragile endpoint. Twice the minimum of this bound and Q_A is the incidence budget B_A for triangles of type AAB, summed over all vertices of A. Analogously obtain B_B.

## 3. Exact rank assignment with paired nonrich vertices

At least 2c-e distinct triangle counts >=2 occur on high vertices. Choose precisely that many representatives, and replace their actual sorted counts by ranks 2,...,2c-e+1. This can only decrease each count and the difference between any two represented counts. Every represented vertex can be assigned a class on its own side: tight T, nonrich fragile F, nonrich ordinary O, rich fragile RF, rich ordinary RO. Let q=q_A, r=r_A, M=fragmax(t_A,t_B) as in the prior proof; switch sides for B. The class multiplicities, caps and costs are:

| Class | Number | Upper rank cap | Q (non-mixed contribution cap with an internal partner) | Mixed-incidence cap for a nonrich paired vertex | Standalone rank cap (no internal partner) |
|---|---:|---|---|---|---|
| T | t_A | min(3,q+2) | min(q,1) | 2 | forbidden |
| F | f_A-rf_A | min(q,3)+3 | min(q,3) | 3 | max(min(q,3),min(q,1)+1) |
| O | c-t_A-f_A-r_A+rf_A | q+c | q | c | q+1 |
| RF | rf_A | min(M,min(q,3)+6+min(C(r-1,2),1)) | min(q,3)+min(C(r-1,2),1)+1 | not used | not used |
| RO | r_A-rf_A | 2c+1 | q+C(r-1,2)+1 | not used | not used |

For nonrich vertices with an internal partner, a=1,l=0, so their triangles are exactly opposite-pair triangles plus mixed incidences along that edge. The standalone F cap follows from b+l=3: if l=0 then b=3, if l=1 then b=2 and the single low neighbor contributes at most one triangle. Standalone O has at most one low triangle. For rich vertices any triangle entirely in the side uses three rich vertices (each has two own-side neighbors); a vertex contributes at most C(r-1,2) of these. In the balanced case the low-degree-two matching lemma permits at most one low triangle at each high vertex. A fragile vertex has at most three cross neighbors, at most two own-side neighbors, and hence at most six mixed incidences; if it has a low neighbor it cannot have both own-side neighbors. These facts give the RF cap and the rich incidence lower bounds max(0,rank-Q).

The internal edges between nonrich vertices form a matching. Two represented endpoints have actual counts x,y with the same mixed incidence m and other contributions bounded by Q_x,Q_y. After rank compression their ranks t,u satisfy

    m'=max(0,t-Q_x,u-Q_y) <= min(m,t,u),

because m<=min(x,y), both ranks decrease and their difference cannot increase. Thus the compressed pair can be charged 2m' within the original mixed-incidence budget and both endpoint caps. Two represented tight vertices cannot be paired: their actual distinct counts would be 2,3; the endpoint with count 3 forms a K4 with its three neighbors, forcing its tight partner also to have count 3. A pair with one unrepresented endpoint can instead charge only the represented endpoint's lower bound. If a nonrich vertex has a rich partner, charge its lower bound without enforcing the capacity of rich partners (a relaxation).

The integer dynamic program in [check_balanced_matching21.py](../sims/check_balanced_matching21.py) enumerates all necessary t,f parameters (with side symmetry t_A>=t_B), all admissible actual r,rf parameters, both budgets, then descending remaining rank subsets, class capacities and e unrepresented slots. Transitions choose a standalone nonrich vertex, nonrich-rich incidence, a matched nonrich pair, an unrepresented partner, or a rich vertex. A scalar assignment DP first prunes any impossible budget/cap arrangement; both DPs prune if the number of slots with cap<=d exceeds the available ranks<=d plus unrepresented slots. All transitions are relaxations of the original graph, so emptiness proves nonexistence; surviving tuples are not actual graphs.

Local exact run:

| c | e=0 surviving (t_A,t_B,f_A,f_B) tuples | e=1 survivors |
|---:|---:|---:|
|6|4|81|
|7|0|56|
|8|0|41|
|9|0|31|
|10|0|26|
|11|0|16|
|12|0|8|
|13|0|2|
|14|0|0|
|15|0|0|
|16|0|0|
|17|0|0|

For e=0,c=6 the four tuples are (1,1,1,3), (1,1,3,1), (2,0,2,0), (2,0,2,1). For e=1,c=13 the two survivors are (3,0,3,0), (3,0,3,1). No random search is used. Combining the zero rows with the preceding cut-mixture ranges closes every even z except z=14, and all balanced branches of odd z>=29.

## 4. Exhaustive h=12 balanced census

The remaining e=0,c=6 four tuples can be eliminated without enumerating the original graph's low vertices. In each side enumerate all 2^15 labelled internal graphs, retaining one per orbit under permutations within the three types T,F,O. Discard internal graphs with a!=1 at a tight vertex, a>2 at a fragile vertex, or more internal degree>=2 vertices than the rich-count bound in Section 1. For each pair of side graphs enumerate all cross-neighborhood masks subject to b>=a+1, the minimum low degree imposed by the type (l=0 and b=2 at T; l=3-b at F; l>=max(0,4-b,3-a-b) at O), and the fact that any vertex already rich at the minimum low degree must meet a tight opposite vertex. These conditions are invariant under the type-preserving automorphisms. Forward-filter column domains and at each row keep the least mask under the subgroup of the opposite-side automorphisms fixing all earlier rows. This covers every isomorphism class of cross edges for the chosen side graphs.

Before enumerating cross edges, bound each vertex's triangle count by the maximum over its domain of (triangles entirely in its side + internal edges of its opposite neighbor mask + sum of maximum overlaps of that mask with each own-side neighbor's possible opposite masks + at most one low triangle). The low contribution is allowed for ordinary vertices and for fragile vertices with l>0. Sorted upper bounds must dominate ranks 2,...,13. The full cross-root test applies the two necessary swaps: each pair of already-rich vertices with the same unique tight neighbor needs a common fragile witness; each nonadjacent pair outside Z with at least one own-side or low support and a shared cross neighbor needs two common fragile witnesses. All four tuples are eliminated by these swap tests.

| Tuple | Side-graph pairs | Pruned pairs | Cross roots | Rejected by swaps |
|---|---:|---:|---:|---:|
|(1,1,1,3)|4312|4229|13424|13424|
|(1,1,3,1)|4312|4229|10691|10691|
|(2,0,2,0)|648|476|34392|34392|
|(2,0,2,1)|1572|1371|51340|51340|

Executable [check_balanced12_21.cpp](../sims/check_balanced12_21.cpp). Compile with g++ -O3 -std=c++17 and pipe the four tuples from python3 check_balanced_matching21.py --tuples 6 0 to the executable with argument 0. No attachment enumeration is reached for these four tuples.

### The balanced branch of z=13

Apply the same census with e=1. The root upper-bound gate retains the eleven largest upper bounds and compares them with ranks 2,...,12. If a root survives the swap tests, compute the exact high-graph triangle count b_v. A high vertex's full count lies in {b_v,b_v+1}, with +1 permitted only if the type allows at least one low neighbor. This follows from the balanced low-neighbor matching lemma. Intersect each interval with [2,infinity), and test whether eleven distinct representatives can be assigned, allowing one discarded vertex. For each discard, sort intervals by upper endpoint and assign the smallest available integer at least the lower endpoint. This greedy interval matching is complete by the usual exchange argument: in a feasible assignment, replacing the earliest-ending interval's assigned value with the smallest available admissible value cannot hurt; if another interval used that smaller value, it can take the previous assignment because its upper endpoint is no smaller. No actual low-attachment matching is needed if the interval relaxation fails.

The exact run with all 81 e=1,c=6 tuples produced 211922 side-graph pairs, of which 172390 were pruned; 647098562 cross roots, of which 647090166 were rejected by swaps and the remaining 8396 by the interval relaxation. None reached either the high-set or the attachment feasibility checks. The executable explicitly requires all roots to be eliminated by these two tests. Reproduce by piping python3 check_balanced_matching21.py --tuples 6 1 to the executable with argument 1.

## 5. Consequence

The conjecture holds for every even z, and for z<=12 or z>=37 by the previous proofs. Remaining z are the twelve odd integers 13,15,...,35, and the balanced high-core case is excluded at z=13,29,31,33,35. The general counterexample order bound remains 204. This is an author-level partial theorem, not an original resolution or a formally verified proof; independent mathematical review and independent reproduction are outstanding.
