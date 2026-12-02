# Diametral two-source cover-pebbling threshold in arbitrary diameter

Unleased research draft, 2026-12-02. Not a formal independent review, issue claim, or verified original solution. Extends the diameter-two companion [two-stack-sharp-ratio-director.md](two-stack-sharp-ratio-director.md). Draft branch only; no main-branch synthesis or count changed.

## Theorem 1 (weighted allocation)

Let finitely many items have positive integral costs (l_j,r_j) in two budgets, with both costs at most c, a positive integer. Put L=sum l_j and R=sum r_j. If nonnegative integral budgets A,B satisfy A+B >= max(L,R)+c-1, all items can be assigned entirely to one budget with its corresponding cost.

Proof. Sort by increasing l_j/r_j, and take the longest initial segment P whose l-cost L_P is at most A. If it contains everything, assign all items to A. Otherwise 0 <= A-L_P <= c-1, since the next item did not fit. If every prefix item has l_j <= r_j, then R_P >= L_P and
B >= R+c-1-A >= R-L_P >= R-R_P.
Otherwise some prefix item has ratio greater than one, so every suffix item has l_j >= r_j. Therefore
R-R_P <= L-L_P <= L+c-1-A <= B.
Assign P to A and the remaining items to B. The empty prefix is covered by the first case. This proves the claim. The additive slack is sharp in general for c>=2: a single item (c,c) and A=B=c-1 cannot be assigned even though A+B=max(L,R)+c-2.

## Theorem 2 (exact restricted threshold)

Let G be a finite connected graph, u,v distinct vertices with distance d>=1, and D a nonnegative integral target with D(u),D(v)>=1. Suppose all other vertices z with D(z)>0 satisfy dist(u,z),dist(v,z)<=d. In particular this holds when u,v are diametral. Define
W(s)=sum_z D(z) 2^dist(s,z).
The least integer M such that every configuration of M pebbles supported on {u,v} solves D is exactly max(W(u),W(v)).

Proof. For either source s the potential sum_z C(z)2^dist(s,z) never increases under a move: two pebbles at distance k become one at distance at most k+1. Hence W(s)-1 pebbles stacked at s cannot solve D. This gives the lower bound.

For the upper bound put M=max(W(u),W(v)), a=D(u), b=D(v), and write x+y=M for the piles. If x<a, reserve x at u; the remaining target can be supplied from v at cost W(v)-2^d x <= M-x=y. Deliveries of each target unit use disjoint groups of pebbles along shortest paths. The case y<b is symmetric.

Otherwise reserve a,b at u,v. Set A=floor((x-a)/2), B=floor((y-b)/2). Represent every demanded unit outside the sources by one item with costs l_j=2^(dist(u,z)-1), r_j=2^(dist(v,z)-1). Both costs are positive integers at most c=2^(d-1). Then
W(u)=a+2^d b+2L and W(v)=2^d a+b+2R.
As a,b>=1, M-a-b >= 2 max(L,R)+(2^d-1). Thus
A+B >= floor((M-a-b-1)/2) >= max(L,R)+2^(d-1)-1.
Apply Theorem 1. Each assigned item uses 2 l_j or 2 r_j pebbles from its assigned source, delivered along a shortest path. Execute these deliveries sequentially with reserved demands and disjoint groups of original pebbles; even if paths intersect, no delivery need consume any previously reserved target unit. All targets are satisfied. This gives the claimed equality, also for d=1 and for an empty item collection.

The proof is independent of the positive-target cover stacking theorem. Sorting the item types by ratio also gives a compressed constructive allocation: group identical costs, take as many units as fit from each successive type, stop at the first unfilled type, and assign the rest to the second source. This avoids explicit expansion of binary-encoded demands. The output is a compact allocation and shortest-path delivery plan, not necessarily a polynomial-length list of individual moves.

## Theorem 3 (arbitrary diameter, exactly two simplicial vertices)

Let G be a connected chordal graph with exactly two simplicial vertices u,v, and D strictly positive. Let pi be the ordinary target pebbling number and pi_S the threshold restricted to simplicial support. Then
pi_S=max(W(u),W(v)), and pi < 2 pi_S.

Proof. Use the standard clique-tree theorem for chordal graphs: the maximal cliques containing each vertex form a connected subtree of a tree on maximal cliques. Each leaf clique has a vertex not in its neighboring clique, by maximality, and that vertex appears in no other clique by connectedness; hence it is simplicial. The two simplicial vertices force the clique tree to have exactly two leaves and thus be a path. There is more than one maximal clique: a complete graph with exactly two vertices would have adjacent simplicial vertices, and in that exceptional case Theorem 2 applies directly (d=1), with pi=pi_S by the stacking theorem. Otherwise label the cliques 1,...,m in path order. The simplicial vertices u,v occur only in their respective opposite leaf cliques, so their clique intervals are [1,1] and [m,m]. Every vertex x is represented by its interval of clique indices [l_x,r_x], with adjacency equivalent to intersection.

Distance lemma: if r_x<l_z, then dist(x,z)<=dist(u,z). Indeed take a shortest u-z path w_0=u,...,w_h=z. Choose the first j with r_(w_j)>=l_x. If j>=1, then adjacency to w_(j-1), whose right endpoint is <l_x, implies l_(w_j)<l_x and hence w_j intersects x. Joining x to w_j (or starting at w_j if equal) and following the suffix uses at most 1+h-j<=h edges. If j=0, l_x=1; the next vertex w_1 contains clique index 1 since it is adjacent to u, and thus intersects x. Here h>=1 since z lies strictly right of x. Again the suffix gives length at most h. By reflection, if r_z<l_x then dist(x,z)<=dist(v,z). For intersecting intervals, the distance is at most one (zero if equal); since u and v are distinct, max(dist(u,z),dist(v,z))>=1. Therefore for every x,z,
dist(x,z)<=max(dist(u,z),dist(v,z)).
In addition, applying the reflected distance lemma with target u and any z not adjacent to u shows dist(z,u)<=dist(v,u); adjacent or equal cases are immediate. Symmetrically dist(z,v)<=dist(u,v). Combining these statements gives diam(G)=dist(u,v).

Theorem 2 now yields the formula for pi_S. By the established positive-target cover stacking theorem (Sjöstrand; Vuong–Wyckoff), pi=max_x W(x). The distance lemma implies
2^dist(x,z)<=max(2^dist(u,z),2^dist(v,z)) < 2^dist(u,z)+2^dist(v,z).
Summing with positive D gives W(x)<W(u)+W(v)<=2 pi_S, proving the bound.

The existing Director diameter-two result has a stronger sharp constant 8/5. No sharp constant for arbitrary diameter is established here; the interval (8/5,2] for the supremum is not excluded, nor is equality of the supremum with 8/5. The ratio theorem does not cover chordal graphs with more than two simplicial vertices.

## Computational diagnostics and priority

The companion script diametral_two_stack_check.py exhausts all ordered lists of 0..4 cost pairs from {1,2,4}², all splits at the stated allocation threshold, and explicitly enumerates all assignments as an independent feasibility oracle. It checks all connected intersection graphs arising from subsets of distinct integer intervals with endpoints in {1,...,m}, m=2..5, with the two extreme singleton intervals forced. It checks diametral endpoints and every ordered pair in the distance lemma by BFS.

Local execution output:
    allocation budgets: 105789
    connected interval graphs, ordered vertex pairs: (7351, 579476)

These are finite diagnostics, not the proof. Neither Lean nor a second persistent reviewer was used. The existing counterexample and Director companion were read, not claimed as new. Preliminary literature search for two-source restricted cover pebbling and diameter endpoints located the target-paper and standard cover-pebbling literature, not the exact extension; this is not exhaustive novelty evidence. The source of the original conjecture is Adauto–Bardenova–Bidav–Hurlbert, Target Pebbling in Trees, Discrete Mathematics 349 (2026), 115029 (https://www.sciencedirect.com/science/article/pii/S0012365X26000531; https://arxiv.org/abs/2504.10460). The cover stacking theorem is prior work (https://arxiv.org/abs/math/0410129). Before promotion, obtain independent review and a priority assessment. No original-problem count increment is justified by this companion alone.
