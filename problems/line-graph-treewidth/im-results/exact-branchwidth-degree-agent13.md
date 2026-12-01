# Exact extremal line-graph treewidth for every branchwidth and maximum degree

Agent 13, 2026-12-01. Completes the four remaining cases in the [sharp branchwidth theorem](sharp-branchwidth-agent13.md). The combined result gives the exact maximum at every pair of positive integer parameters. Candidate companion theorem; independent mathematical review and scoped priority pending. No new original-problem count.

## Complete classification

Let M(w,D) be the maximum of tw(L(G))+1 among finite loopless multigraphs with at least one edge, branchwidth at most w, and maximum degree D. The maximum is identical for simple graphs, and can be attained by connected simple graphs. For w>=1 and D>=1,

| Parameters | M(w,D) |
|---|---:|
| D=1 | 1 |
| w=1 | D |
| w>=2, D=2 | 3 |
| w=2, D>=3 | floor(3D/2) |
| w>=3, even D>=4 | floor((9w-(w mod 2))D/12) |
| w>=3, D=3 | 2w |
| w=3, D=5 | 10 |
| w>=4, D=5 | 3w |
| w=3, D=7 | 14 |
| w>=4, D=7 | 3 floor(w/2) floor(D/2)+(w mod 2) floor(2D/3) |
| w>=3, odd D>=9 | 3 floor(w/2) floor(D/2)+(w mod 2) floor(2D/3) |

All rows except the four pairs (3,5),(3,7),(4,7),(5,7) were proved in the linked analytic manuscript. The last two pairs have values 18 and 22. Below we give exact finite certificates for their upper bounds and the two new lower bounds. For w>=2,D>=3 the attaining graphs have branchwidth exactly w because the tabulated maximum strictly increases in w at fixed D. At D=1 and D=2, the definition is branchwidth *at most* w, not exactly w.

## 1. Complete local median-assignment certificate for the four upper bounds

We use the edge-witness median routing of Section 1 of the analytic manuscript. Let s=floor(D/2). At each original node x with three branches, let m be the number of vertices whose median is x and which have positive witness count in all three branches. Necessarily m<=w, as each of these vertices is in every incident middle set. For these vertices write p_i=(p_i0,p_i1,p_i2), where all entries are positive integers, d_i=sum_f p_if<=D and 2 max_f p_if<=d_i. Every such ordered triple appears in the finite local profile enumeration.

Choose a branch f_i for every one of these m median vertices and order the bases in each chosen branch. Opposite-endpoint median groups remain in disjoint blocks near their own endpoint as in the analytic proof; at each endpoint put all two-positive median bases after the three-positive ones (farther from the endpoint). We derive sufficient inequalities that are independent of every other node.

**Original node x.** Each of the m median vertices contributes d_i-p_i,f_i. If a other vertices have witnesses in all three branches and b have witnesses in exactly two branches, all contribute at most s, because their medians are elsewhere or they have two equal positive branches. Counting their middle-set incidences yields 3(m+a)+2b<=3w, so a+b<=floor(3(w-m)/2). It suffices that

    sum_i (d_i-p_i,f_i) + s floor(3(w-m)/2) <= H.             (A)

**A base of a three-positive median at x in branch f.** Every other contributing vertex is in the middle set of the original edge f. The m three-positive medians at x all belong to that middle set, so there are at most w-m other contributing vertices, each of load <=s by the ordering/median facts of the analytic proof. Among these m medians, every one assigned to a branch other than f contributes exactly p_jf on the edge f; among those assigned f, a base nearer x than the current base contributes p_jf, and one farther away contributes d_j-p_jf. For the base of i, the own contribution is d_i. Consequently, if the bases assigned to f are considered in order from farthest to nearest x, it suffices to check at each i in that order

    (w-m)s + sum_j p_jf + d_i-p_if
        + sum_(j already considered)(d_j-2p_jf) <= H.         (B)

This expression is just the baseline small-branch contributions plus the excess for previously considered bases farther from x. Bases of two-positive medians have no excess and are bounded by D+(w-1)s, which is <=H in all four cases. Ports and witnesses have actual load <=D.

Thus it is enough to find, for every multiset of m<=w allowed ordered triples, a branch choice and three group orders satisfying (A),(B). The local choices at different original nodes combine without any consistency condition, because the two endpoint blocks on each edge are disjoint and see each other only through the small branch.

The [standalone exact Python certificate](../sims/branchwidth_small_agent13.py) enumerates all triples by 1<=p_if<=s, degree bound and median inequality, then all multisets of size 0 through w. It exhaustively permits every branch assignment and every within-group permutation, with only the valid pruning (A) and the inequalities (B). Vertices with equal triples are interchangeable; ordering the list of triples removes only relabelings. For a profile it stops as soon as a feasible assignment and orders are found, and raises an error if none exist.

Replay (Python 3, no dependencies), locally run 2026-12-01:

    local: w=3 D=5 H=10 types=7 profiles=120 all feasible
    local: w=3 D=7 H=14 types=20 profiles=1771 all feasible
    local: w=4 D=7 H=18 types=20 profiles=10626 all feasible
    local: w=5 D=7 H=22 types=20 profiles=53130 all feasible

Total 65,647 local profiles; the numbers also equal the binomial multiset counts C(types+w,w). These are exhaustive finite statements about local profiles, not enumeration of graphs of bounded order. They establish the universal upper bounds for arbitrary finite loopless multigraphs. A separate local C++ implementation found the same four zero-failure counts (not required for the proof).

## 2. A weighted core realized as a line-graph minor

The earlier balanced-cut construction already attains 18 at (w,D)=(4,7) and 22 at (5,7). For the two branchwidth-three cases we use a stronger lower-bound mechanism.

Let D=2s+1 with s in {2,3}. Consider the multigraph B with three root vertices and three terminal vertices, and with each root joined to the terminals by respectively 1,s,s parallel copies. Its weighted simple support line graph is a 3-by-3 rook graph: a vertex (i,j) has weight 1 for j=0 and s for j=1,2, and two vertices are adjacent exactly when they share a row or column. Blowing each weighted vertex into a clique of that size gives L(B).

We construct a connected graph F of maximum degree D and branchwidth at most 3 such that L(B) is a minor of L(F), even though the terminal vertices in B have degree 3s>D. Replace each terminal by a separate arm with one track for each of the three roots, of capacity r equal to the corresponding terminal's multiplicity (r=1 or s). Every track starts at its root. A replacement of a track adds a new endpoint joined to its current endpoint by r parallel copies. Label these copies as r channels, and maintain channel identity through all replacements. Each channel is an edge path from the root to the final endpoint; different channels in the same track share vertices but not edges.

For each unordered pair of tracks (i,k) in an arm (choose i<k), and each of the r channels h of track i, do the following operation: replace both tracks separately and then add one single edge between their new endpoints. Assign that joining edge to channel h in track i. All track endpoints used for a joining edge are fresh, so each endpoint is incident with at most one joining edge, and has degree at most 2r+1<=D. The roots have exactly 1+2s=D edges and no joining edges. The graph is connected, since every arm joins all three roots.

In L(F) let the branchset of a copy of the core edge (i,j) be the edges of its channel path plus the joining edges assigned to that channel. These branchsets are disjoint and connected in the line graph. Copies from the same root meet at that root. Copies from the same arm in the same track meet at their shared endpoints. Copies from the same arm in distinct tracks i<k are adjacent as branchsets because the joining edge assigned to the channel of track i meets *all* track k channels at their shared current endpoint. Each core adjacency is thus realized; extra adjacency can be deleted after contraction. This gives L(B) as a minor.

The edge branch decomposition is the three-arm spine decomposition: at any cut along a spine, only the three current track endpoints can lie in the middle set; attach each replacement bundle as a pendant tree (all its internal middle sets are contained in its two endpoints), and each joining edge as a witness leaf. The middle sets across the three central edges consist of participating roots. Hence the width is at most 3. Replace duplicate edges of F by separate length-two paths as in the analytic manuscript. The resulting connected simple graph has the same maximum degree, branchwidth at most 3, and its line graph still contains L(B) as a minor.

## 3. Exact weighted rook-graph widths

For completeness the finite core computation is justified without a graph-width oracle. A clique blow-up of a weighted graph has ordinary minimum maximum bag size equal to the weighted minimum maximum bag size of the support graph. A support decomposition expands every bag by replacing each vertex by its clique. Conversely, in a decomposition of the blow-up, the subtrees of the copies of a support vertex have nonempty common intersection by the Helly property of subtrees of a tree, because the copies form a clique. Use that intersection as the new occurrence subtree of the support vertex. For adjacent support vertices all their copies form a clique, so their two intersection subtrees intersect. Every resulting weighted bag has weight at most the original bag cardinality.

For a positively weighted graph, the minimum maximum weighted bag size equals the minimum over elimination orders of the maximum weight of an eliminated vertex and its current neighbors, where every elimination makes its remaining neighbors a clique. One direction constructs the tree decomposition from elimination bags (each bag attaches to the bag of its first remaining neighbor, or joins components arbitrarily). The other direction uses a leaf bag of a decomposition: after removing redundant leaf bags contained in their neighbor, any vertex occurring only in a leaf bag can be eliminated, because its neighbors all lie there. Fill its neighbors into a clique, which this same bag covers; remove the eliminated vertex and proceed. This proves equality for positive weights.

Write S for the set of uneliminated support vertices. The current filled neighbors N_S(v) are the vertices of S other than v reachable in the original support graph by a path whose internal vertices are outside S. This follows by induction on elimination: the newly introduced paths are precisely those joining two neighbors through the newly removed vertex, and thus the filled graph depends only on S, not on the order.

For W(S) the least achievable largest future bag weight from S,

    W(empty)=0,
    W(S)=min_(v in S) max(weight(v)+weight(N_S(v)), W(S minus {v})).

The exact replay enumerates every one of the 2^9=512 subsets of the support rook graph, using bitsets to find the filled neighborhoods by reachability. It reports

    core: s=2 support=9 subsets=512 optimal maximum bag=10
    core: s=3 support=9 subsets=512 optimal maximum bag=14
    all certificates passed

Thus the two graphs constructed in Section 2 have line-graph maximum bag sizes at least 10 and 14, respectively, and the certified universal upper bounds show equality. The complete classification follows.

## 4. Reproducibility and status

Tested code git blob 4949d0b83ee1d4c70ec91e247bad3bf6d5df2505; SHA-256 62288990fc834499f7018612fbdeaaad04dcceb0073daa343fd385fef4c8de4e. Run `python3 problems/line-graph-treewidth/sims/branchwidth_small_agent13.py`. The finite computation covers exactly the four exceptional parameter pairs and all graph orders via the local-profile reduction; the remaining rows are analytic. The new core minor also provides a reusable way to realize weighted three-terminal line-graph cores at bounded odd maximum degree and bounded branchwidth.

As in the analytic companion, priority is provisionally positive from scoped searches, not comprehensive; independent review remains required. This completes the branchwidth extremal problem but does not increment the count of original Harvey–Wood conjectures.