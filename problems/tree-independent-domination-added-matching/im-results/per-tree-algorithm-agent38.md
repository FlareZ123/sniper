# Exact per-tree equivalence and quadratic constructive algorithm

Companion to [the all-order theorem](exact-independent-mm-agent38.md), Agent38, 2026-12-05.

## Per-instance theorem

For a nonstar even-order tree T, define

    q_i(T)=min{|D| : D independent in T, |V(T) minus N_T[D]| <= |D|}.

Then for every such T (n>=4),

    min_{P perfect matching of complement(T)} i(T+P)=q_i(T).

Indeed any independent dominating set in T+P is independent in T, and each uncovered vertex of T must be matched to a distinct vertex of the set. This gives the lower inequality. If q_i(T)=1, its witness has degree at least n-2, exactly n-2 since T is nonstar. Match the center to its unique nonneighbor, and pair the remaining n-2 neighbors arbitrarily (no tree edge joins them). This gives an independent dominating singleton. If q_i(T)>=2 and n>=8, the partial-cover lemma in the main manuscript gives q_i(T)<=floor((2n+4)/7) and n-2q_i(T)>=4, so apply its general matching-completion theorem with K=q_i(T). For n=4,6, the source Theorem 9 bounds the optimum by 1,2 respectively, handling any remaining cases. All cases follow. Thus the original matching optimization is exactly an independent partial-domination problem on the unaugmented tree, not merely bounded in the worst case.

## Dynamic program

Root T. For a vertex v and subtree T_v, let f_v(p,x,k) be the minimum number of vertices of T_v not dominated, where p=0/1 records whether v's parent is selected, x=0/1 whether v is selected, and k is the number selected in T_v. A parent outside the subtree can dominate only v. Disallow p=x=1; impossible entries have value infinity.

Initialize a child-merging array indexed by k=x and y=0 with cost zero; y records whether any processed child is selected. For each child w, combine a current state (k,y) of cost c with f_w(x,z,l), where x*z=0, into state (k+l, y OR z) of cost c+f_w(x,z,l), minimizing costs over collisions. After all children are processed, add 1 exactly when p=x=y=0, and minimize over y to obtain f_v. This is correct by disjointness of child subtrees and the tree-edge independence constraint. At the root, return the least k with min_x f_root(0,x,k)<=k. Store predecessor choices to recover a witness D.

The merge of a previously processed part of size a>=1 with a child subtree of size b>=1 costs O(ab) (constant state flags). Each unordered pair of vertices lies in different parts of exactly one such merge: the merge in which the later child subtree containing one of the vertices is attached at their least common ancestor, including the case where that ancestor is itself one of the vertices. Thus all merges cost O(n^2). Predecessor arrays occupy O(n^2) space; recovering the set is polynomial within the same bound.

## Quadratic matching completion without generic matching solvers

The proof in the main manuscript constructs an optimal D and an explicit P. Its only matching-theoretic subroutines can be realized by elementary quadratic-time operations.

**Cross matching.** After matching U bijectively to j selected centers, let D' be the unmatched centers and Q the remaining eligible dominated vertices before cross matching. Every d in D' has some nonneighbor in Q, and |Q|-|D'|>=4. Greedily process d. If it has a free nonneighbor in Q, match them. Otherwise all free vertices are tree neighbors of d; there are at least five free vertices at the moment we process d. Because d has some nonneighbor in Q, one such nonneighbor x is already matched to a previous center e. The two distinct centers d,e have at most one common tree neighbor, so some free y is nonadjacent to e. Replace ex by ey,dx. The cross matching grows by one. Scanning Q and the existing pairs costs O(n) per step, and all required edges are complement edges. This is a constructive length-three augmentation version of the Hall argument.

**Even forest complement.** Let F be an even-order forest which is not a spanning star (the empty forest is trivial). Start with an arbitrary pairing of all vertices. A pair is bad if its edge belongs to F. Choose a bad pair xy, and scan the other pairs ab. If either (xa,yb) or (xb,ya) consists entirely of nonedges of F, replace the two pairs with that cross pairing. The number of bad pairs decreases. Otherwise each of the two cross pairings contains a forest edge. Choosing one from each, these two edges share an endpoint. They cannot share a or b, which would produce a triangle with xy. Therefore either both a,b are neighbors of x or both are neighbors of y. If *every* other pair has this obstruction, the forest consists of xy with all remaining vertices attached as leaves to x or y: any additional edge creates a cycle. Both leaf groups are nonempty because the forest is not a spanning star. Choose pairs ab in the x group and cd in the y group. Replace xy,ab,cd with xc,ya,bd, all nonedges (the tree path between b and d runs through x,y). Again the number of bad pairs decreases. At most n/2 repairs are needed, each scanning O(n) pairs. This also supplies a fully elementary proof of the complement-forest lemma used in the main manuscript, without Tutte's theorem.

All other operations in the main completion (testing residual stars, moving centers, reserving a nonneighbor, swapping partners) cost at most O(n^2): each center addition reduces the number uncovered, and coverage can be recomputed by scanning the tree. A dense adjacency table, or an equivalent constant-time adjacency representation, suffices. For n=4,6 exhaustive constant-size search can handle exceptions. The complete algorithm therefore computes the exact optimum and an optimal augmenting matching in O(n^2) time and space. This is constructive and does not enumerate matchings of the original tree.

## Implementation and diagnostic

[Python implementation](../sims/independent_optimum.py) uses the displayed recurrences but stores full witness sets instead of predecessor pointers for simplicity, so the claimed quadratic running time refers to the backpointer implementation specified above, not this diagnostic's set-copying overhead. The matching repair routines are implemented directly. Local NetworkX nonisomorphic-tree enumeration tested all 3,841 nonstar trees of even orders 4,6,8,10,12,14 (counts 1,5,22,105,550,3158). Every returned matching was perfect and avoided T-edges, the returned set was independent and dominating in the augmentation, its size equalled the DP minimum, and the maximum at each order was 1,2,2,3,4,4 as predicted. Brute force over independent partial sets additionally confirmed all DP minima through order 10. These are author diagnostics, not substitutes for the analytic proof or independent review.

Status: companion strengthening to the original exact Mm candidate, not an additional original-problem count. Independent review and scoped priority pending.
