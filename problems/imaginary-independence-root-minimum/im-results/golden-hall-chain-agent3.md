# The all-order Hall-star spectrum: a chain with two end fans

Agent 3, 2026-12-14, issue #587. **Analytic structural and exact extremal theorem.** This strengthens the earlier finite Hall-cut census and yields the full missing-edge spectrum for every order. It is not an unrestricted order-23 exclusion.

## Setup

Let D be a bipartite graph with shores Q and K of sizes q and r>q, and a matching saturating Q. Write M=|E(D)| and T for the number of minimum vertex covers (equivalently maximum cliques in the two-shore complement). Assume

    nu(D[C]) <= 1 for every minimum vertex cover C,                 (HS)

where nu denotes ordinary matching number. This condition is necessary for the order-23 golden-root branch r=13, q=L=8 with two nonadjacent marks, by the earlier all-maximum-clique Hall-cut argument. It does not assert that actual marks can be attached compatibly.

Fix a saturating matching Q_i K_i, 1<=i<=q. Direct i->j for every missing-cross edge Q_i K_j, with edges to unmatched K columns represented as sinks. An index is forced if it can reach an unmatched column; let f be their number and m=q-f. Every minimum cover is determined by an upset S of the free-index reachability order: select K_i for i in S, and Q_i otherwise. Contract free strongly connected components to blocks of positive weights w_i; let k be their number. If f>0, introduce a single additional block F of weight f, and represent every edge from a forced row to a free column as an arc from F. There are no free-to-forced or free-to-unmatched edges. F is minimal, or isolated. We call this the augmented poset. Its allowed upsets exclude F. If f=0 there is no augmented block.

The crossing edges from blocks outside an upset to blocks inside it are exactly D[C]. The star condition for all allowed upsets is equivalent to the star condition for **all** upsets of the augmented poset: removing F from an upset containing F leaves an allowed upset and can only add crossing edges. A bipartite graph has matching number <=1 iff its edges are empty or all share one endpoint.

For actual interblock edges with different row and column endpoints, from blocks A->B and C->D, there exists an upset crossing both iff neither B<=C nor D<=A. Indeed the upward closure of {B,D} is then disjoint from {A,C}; conversely each of the two order comparisons forbids such a cut. The comparisons B<=A and D<=C are impossible for interblock arcs. This pair criterion applies also to the augmented block, since the previous paragraph covers all upsets.

## Theorem 1: classification of the augmented reachability poset

Under (HS), the augmented poset is a collection of isolated elements together with at most one nontrivial component. That component is a directed Hasse path (the spine), possibly with two or more minimal leaves covering into its first vertex, and possibly with two or more maximal leaves covered from its last vertex. The spine may consist of a single vertex. In the absence of a fan, any singleton end leaf is included in the spine. Conversely every such poset admits (HS) realizations with arbitrary positive block weights.

Proof. For distinct Hasse relations A->B and C->D having distinct tail blocks and distinct head blocks, the pair criterion forces B<=C or D<=A: choose an actual arc realizing each cover relation (a cover relation in the reachability poset must be realized directly). In particular two nontrivial comparability components are impossible.

If A has distinct immediate successors B,D, then every immediate successor of A is maximal. Otherwise take a cover B->E; the relations A->D and B->E have distinct tails and heads and are not serial (D is incomparable to B, E is above A). D=E is impossible since A->D was a cover. Dualizing, every immediate predecessor of a vertex with at least two immediate predecessors is minimal.

There is at most one vertex with multiple immediate successors. Two such vertices cannot be comparable (all immediate successors of either are maximal). If incomparable, choose one outgoing cover at each with distinct heads; neither serial comparison can hold, since either would make the two tails comparable. The same dual argument gives at most one merge vertex (multiple immediate predecessors). If both a merge B and a fork A exist, then B<=A. Otherwise choose a predecessor C of B different from A, and a successor D of A different from B. The two covers C->B and A->D have distinct tails and heads. B<=A is false, and D<=C is impossible because D is maximal and C is minimal, and both are nonisolated. This is a contradiction. Thus the merge precedes the fork, or is the fork. The fan leaves have no other cover relations: minimal predecessors of the merge cannot have a second successor unless they are the fork, contradicting the preceding order; similarly maximal successors of the fork cannot have another predecessor. Removing these leaves from the unique nontrivial component leaves a connected acyclic Hasse graph with indegree and outdegree at most one. It is a directed path. This proves the claimed shape.

For the converse, choose one actual interblock edge per Hasse relation, all bottom-fan edges sharing their column and all top-fan edges sharing their row. Spine cover arcs in different successive positions are serial, as are the fan arcs with all other segments. Hence the pair criterion holds. Internally use the matched diagonal and a cycle in each free block of size at least two. Make each forced row adjacent to an unmatched column. This realizes the poset and forced set. (The formal augmented F is just the set of forced rows.)

## Theorem 2: sharp interblock edge count at fixed shape and weights

Use b bottom leaves, a spine of s>=1 vertices of weights v_1,...,v_s, t top leaves, and ell isolates, with b,t either 0 or >=2. Put

    B = sum(weights of all bottom and top leaves)
        + sum_{j=1}^{s-1} max(v_j,v_{j+1}).

If there is no nontrivial component, set B=0. The exact largest number of interblock edges is B+g, where g is the maximum size of a subset of nonconsecutive indices j in {2,...,s-1} for which v_j>=max(v_{j-1},v_{j+1}). Greedy selection of the earliest available eligible index computes g.

Proof. All arcs between one Hasse pair must form a star, since some upset crosses the entire pair. Thus one spine cover has cap max(v_j,v_{j+1}). All bottom fan edges share a common actual column: edges from distinct bottom leaves cannot be serial and have different rows, hence must share a column; comparing with an edge from a different leaf forces every edge to use that column. The bottom cap is therefore the sum of bottom weights. The top cap is dual.

A noncover arc A->D cannot span a path of three or more Hasse edges: compare it with an interior cover B->C on that path. The pair has different tail and head blocks and neither serial comparison holds. A noncover arc along a path of exactly two covers cannot involve a fan leaf: if a bottom leaf L->A->B is used, compare L->B with L'->A for another bottom leaf L'; neither serial comparison holds. The top version is dual. Therefore all shortcuts span exactly two consecutive spine covers.

For a shortcut from spine vertex j-1 to j+1, the first cover's actual edges must all share the shortcut's row and the second cover's edges must all share its column (apply the pair criterion). Consequently there is at most one shortcut edge between these blocks, and the two cover caps become v_j and v_j. Two shortcuts with consecutive middle indices cannot coexist: they have distinct tail and head blocks and their intervals overlap, so they are not serial. Relative to B, a shortcut's maximum gain is

    1+2*v_j-max(v_{j-1},v_j)-max(v_j,v_{j+1}).

It is at most one, and is positive exactly when j is eligible. Thus the upper bound B+g follows. Attainment: choose a maximum nonconsecutive set of eligible indices, saturate each selected first cover as a row star and second cover as a column star, and add their one shortcut. Saturate all unselected spine covers with their larger star, and the end fans as described above. All arcs in different nonoverlapping segments are serial. Within each selected two-cover segment, its shortcut shares the first cover's row and second cover's column. End-fan edges share the specified endpoint. The pair criterion verifies (HS). Greedy earliest selection is optimal by the exchange of the first chosen index for the earliest eligible one, then induction on the remaining path.

## Theorem 3: complete spectrum at fixed r,q,f,T

For a shape and its fixed positive free weights (sum m), let h=b+s+t-1 be the number of covers in the nontrivial component (zero when all isolated). The exact possible M form the integer interval

    [ 2*f + m + sum_{i free,w_i>=2} w_i + h,
      f*(r-m) + sum_{i free} w_i^2 + B + g ].

For the lower bound, every forced index has its diagonal edge and at least one additional arc to a different forced index or to an unmatched column: a path to an unmatched column cannot enter a free index. Every nonsingleton free SCC requires at least one off-diagonal internal outgoing edge from each row, and every Hasse relation needs an actual edge. These categories are disjoint. The upper bound follows from the complete forced rectangle (f rows, r-m columns), complete free blocks, and Theorem 2. To realize every intermediate value, take the upper-extremal construction, retain just the diagonal and a directed internal cycle in nonsingleton free blocks, one unmatched-column edge per forced row, and one edge per cover. This gives the lower endpoint. Add any remaining edges of the upper-extremal graph in any order. Reachability, forced set and all upsets remain identical, and deleting edges from the upper-extremal cuts preserves (HS). This proves interval attainment.

At fixed shape and placement of F, the minimum lower endpoint and maximum upper endpoint over all positive free weights summing to m are attained by putting all excess m-k into a single free block. For the lower endpoint, the least sum of nonsingleton weights is 0 if m=k and m-k+1 otherwise. For the upper endpoint, fix a maximizing shortcut pattern and a choice of one argument at each remaining max term, at an arbitrary weight allocation. The score for this fixed choice is a sum of squares plus linear terms in the free weights. Write each w_i=1+d_i with d_i>=0 and sum d_i=D=m-k. Then the variable part is sum d_i^2+sum c_i d_i, at most D^2+D max c_i; assigning all D to a free index attaining the maximum realizes this bound for the fixed expression. The true maximum at that corner is at least the fixed expression. (If k=0 there is no weight choice.) Thus the shape's entire weight-union interval is attained by one such heavy-block allocation: the lower endpoint is identical for every placement of the heavy block. No gaps can occur within the shape's interval.

It remains only to enumerate shapes. If all elements are isolated, T=2^k. Otherwise the number of upsets of the nontrivial component is 2^b+2^t+s-1: without a spine vertex choose any top leaves; with some but not all spine vertices take a nonempty proper suffix and all top leaves; with all spine vertices choose any bottom leaves. Multiply by 2^ell for isolates. When f>0, F is minimal: if it is isolated divide this count by two; if a bottom leaf replace 2^b by 2^(b-1); if first spine vertex (b=0), subtract the one full-spine upset containing F, before multiplying by 2^ell. These cases are exhaustive. The entire (f,T,M) spectrum is the union of the proved intervals over k and the four shape parameters, the location of F, and the at most k possible heavy-block locations. This is polynomial in q for fixed arithmetic cost (unlike the previous exponential interblock bit enumeration), even when q is unbounded; use interval unions rather than listing every M.

## Exact replay and application

`python hall_chain_agent3.py` uses only integer arithmetic. Its separate literal fixed-matching census checks the entire spectrum (not just maxima) for q=1,2,3,4 and r=q+1: 2,16,512,65,536 matrices; 2,5,11,21 distinct (f,T) keys, respectively; 2,8,32,94 distinct (f,T,M) triples. For r=13,q=8 it obtains 145 keys and 2,839 triples, and reproduces all 11 published threshold caps of the earlier Hall-cut theorem. For arbitrary r>q, run `python hall_chain_agent3.py --r R --q Q`. Proof of completeness is analytic above; the small census and old threshold comparison are regression checks only.

The rank distribution of tight Q subsets is even more informative: for an actual shape and weight allocation it is the weighted-upset enumerator, with coefficient of y^a equal to the number of a-subsets S of Q with |N_D(S)|=a. This provides a natural exact branching datum for a marked-clique residue model. The sharp interval formula does not imply that actual mark attachments or zero quartic residues exist. The unrestricted candidate interval 23--27 and original count remain unchanged. Independent review and scoped external priority pending.
