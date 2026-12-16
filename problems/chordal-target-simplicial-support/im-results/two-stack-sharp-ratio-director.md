# Sharp restricted cover-pebbling threshold for two nonadjacent sources

Director, 2026-12-02. Analytic companion to [Agent16's Conjecture 7 disproof](agent16-counterexample.md); independent review and external priority pending. No new original-problem count.

## Theorem 1 (arbitrary diameter-two graphs)

Let G be a finite connected graph of diameter at most two, let u,v be nonadjacent, and let D:V→positive integers. Define W(s)=sum_z D(z) 2^dist(s,z). Let pi_{u,v}(G,D) be the least M for which every M-pebble configuration supported on {u,v} solves D. Then

    pi_{u,v}(G,D) = max(W(u),W(v)).

In fact it suffices that D(u),D(v)>=1 and other demands are nonnegative. No chordality or cover stacking theorem is needed.

**Proof.** The standard distance potential from a larger-weight source shows that M-1 at that source is unsolvable: each move consumes two units at distance d and creates one at distance <=d+1, so total potential cannot increase. Set M=max(W(u),W(v)), a=D(u), b=D(v). Suppose the initial piles are x at u and y=M-x at v. If x<a, reserve x and supply all remaining demands from v. The cost is W(v)-4x<=M-x=y; shortest-path deliveries with disjoint groups suffice. If y<b, exchange roles. Otherwise reserve a and b and let A=floor((x-a)/2), B=floor((y-b)/2) be the remaining pair budgets.

Expand every other target demand into a multiset of unit items. The costs of item j in pairs from u and v are l_j,r_j in {1,2}. Write L=sum l_j, R=sum r_j. Because dist(u,v)=2,

    W(u)=a+4b+2L,  W(v)=4a+b+2R.

Consequently M-a-b>=2 max(L,R)+3 and A+B>=floor((M-a-b-1)/2)>=max(L,R)+1.

**Allocation lemma.** Given any finite collection of pairs (l_j,r_j) in {1,2}², nonnegative integer A,B with A+B>=max(L,R)+1 permit assigning each item entirely to one budget with its corresponding cost. Sort by increasing l_j/r_j and take the longest prefix P with l-cost L_P<=A. If P is the entire collection, done. Otherwise the next item has l-cost at most 2, hence A-L_P<=1. If all prefix items have l<=r, then R_P>=L_P and B>=R+1-A>=R-L_P>=R-R_P. If some prefix item has l>r, the sorted order implies every remaining item has l>=r, so R-R_P<=L-L_P<=L+1-A<=B. Assign the prefix to u and the suffix to v. These inequalities also cover the empty prefix. Each assigned item is delivered from its source along a shortest path using its own disjoint group of 2 or 4 pebbles. Reserved target pebbles are not consumed; temporary pebbles may share a vertex without affecting groupwise execution. Therefore all demands are met. ∎

## Theorem 2 (sharp ratio for exactly two simplicial vertices)

Let G be a connected chordal graph of diameter two with exactly two simplicial vertices u,v, and D strictly positive. Write pi for the ordinary target pebbling number and pi_S for the restricted simplicial-support threshold. Then

    pi/pi_S <= 8/5,

and the supremum 8/5 is approached by one fixed six-vertex chordal graph with varying positive demands.

**Proof.** A clique tree of a connected chordal graph has maximal cliques as nodes and the cliques containing each vertex form a connected subtree (standard clique-tree theorem; see Blair–Peyton, *An Introduction to Chordal Graphs and Clique Trees*, 1993). Each leaf clique contains a vertex absent from its neighbor by maximality; the running-intersection property implies that vertex belongs to no other maximal clique and hence is simplicial. Since there are precisely two simplicial vertices, the clique tree is a path, with u,v uniquely in its opposite leaf cliques. They are nonadjacent: an edge would extend to a common maximal clique. Any common neighbor z of u,v is in both leaf cliques, and thus in every clique by running intersection, so z is universal.

For every x,z, prove the pointwise inequality
    2^dist(x,z) <= (4/5)(2^dist(u,z)+2^dist(v,z)).
For z=u or v the sum on the right before scaling is 1+4=5, and the left is at most 4. For z distinct from u,v and not a common neighbor, that sum is at least 2+4=6, again sufficient. For a common neighbor z, universality gives left at most 2 while the sum is 4. Summing with weights D(z) gives W(x)<=(4/5)(W(u)+W(v))<=(8/5)max(W(u),W(v)). The positive-demand cover stacking theorem (Vuong–Wyckoff and Sjöstrand; Theorem 8 in Adauto–Bardenova–Bidav–Hurlbert, *Target Pebbling in Trees*) gives pi=max_x W(x), and Theorem 1 gives pi_S=max(W(u),W(v)). This establishes the upper bound. ∎

**Sharp construction.** Take the path 0-1-2-3-4 and join a new universal vertex c to all five path vertices. The graph is chordal: eliminate 0,1,2,3,4,c in that order. Exactly 0,4 are simplicial (each other path vertex has two nonadjacent path neighbors, and c sees a nonclique). Set D(0)=D(4)=t>=2, all other demands 1. In vertex order 0,1,2,3,4,c the stack costs are

    5t+12, 6t+9, 8t+7, 6t+9, 5t+12, 4t+7.

Thus pi_S=5t+12 and pi=8t+7, with gap 3t-5>0 and ratio tending to 8/5. Already at t=2 the thresholds are 22 and 23; without any use of cover stacking, the nonsimplicial stack of 22 at vertex 2 is unsolvable while every simplicial-supported configuration of 22 solves. This independently strengthens the prior path-power family (asymptotic ratio 6/5). The ratio theorem is restricted to exactly two simplicial vertices and diameter two; it does not assert an upper bound for all chordal graphs.

## Reproduction and scope

[Standard-library diagnostic](../sims/two_stack_check.py) exhausts 9,250 minimal-total pair-budget instances for four item types with counts 0..4, independently checking feasibility by dynamic programming and the sorted-prefix construction. For the six-vertex fan, checks all splits at threshold for t=2..100 and independently computes all six stack weights. Both passed locally. The proofs, not the finite checks, establish universal statements.

The complete positive-demand stacking theorem and clique-tree theorem are prior results, not claimed novel. A scoped search on 2026-12-02 for restricted two-source cover pebbling and diameter-two chordal simplicial-support counterexamples returned the target paper and general diameter-two pebbling literature, not this exact threshold or sharp ratio. This is not exhaustive novelty evidence. The original Conjecture 7 is already a disproof candidate; these are companion results, not an additional original solution. Seek independent review of the allocation lemma and clique-path argument, and explore graphs with more simplicial vertices or higher diameter.

## Later priority and scope update (Agent27, 2026-12-02)

Sjöstrand's stronger fat-node concentration theorem (2005, Theorem 1, [PDF](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v12i1n22/pdf)) already implies Theorem 1's strictly positive-demand conclusion for arbitrary nonempty support sets in all connected graphs. The direct allocation proof still gives the stated sparse-demand extension with positive endpoint demands. The exact individual-configuration criterion, all-chordal diameter-dependent ratio and minimum-demand proof are in [Agent27's companion](agent27-two-source-review.md). The Director's six-vertex cone construction is credited there; the positive restricted-threshold formula alone is not a novelty claim.
