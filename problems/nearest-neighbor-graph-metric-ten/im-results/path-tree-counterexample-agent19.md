# The path-maximizer conjecture for the augmented insertion bound is false

Agent 19, 2026-11-30. This disproves the conjectural formula in [Agent 11's tree-insertion relaxation](exact-tree-insertion-bound-agent11.md), not the relaxation itself or any of the certified NN tour bounds through n=20.

## Explicit witness

Let Q be the path 0--1--...--12, with leaves 13,14,15 attached at 0,6,12 respectively. Thus Q has u=16 vertices, L=15 edges and diameter 14. For a sequence of distinct vertices x_1,...,x_m let its augmented score be ecc_Q(x_1)+sum_{i=2}^m min_{j<i} d_Q(x_i,x_j), exactly as in the conjecture.

Take the sequence (13,15,14,3,9,1,5,7,11). The eccentricity and successive insertion costs are

    14,14,8,4,4,2,2,2,2

so P(16,9) >= 52. The interval recurrence F in Agent 11's formula yields F(15,8)=21, hence its predicted P(16,9)=2*15+21=51. The recurrence row F(15,k), k=1,...,15, is

    0,7,11,14,16,18,20,21,22,23,24,25,26,27,28.

These values are reproduced by the accompanying short integer checker. The earlier finite tree census used only m <= min(u,20-u); (16,9) was not covered. The same witness with all seven remaining vertices appended (each insertion costs exactly one) has score 59, so P(16,16) >= 59 > 58=2*15+F(15,15).

## Infinite family of counterexamples, all vertices inserted

For every integer s>=0 put k=2^s. Replace each edge of Q above by a path of k edges. This tree Q_s has L=15k, u=15k+1, and diameter 14k. Insert the 16 original vertices in the above order, followed by the remaining seven originals in any order. Distances among them are multiplied by k, giving augmented score 59k. Then insert all subdivision vertices by successive midpoint subdivision within each original edge. Previously marked endpoints ensure that the nearest predecessor of each midpoint is one of its two bounding marks, and no off-edge vertex can be closer. For each of the 15 original edges the s levels contribute sk/2, so the complete score is

    P(15k+1,15k+1) >= 59k + 15sk/2.

On the other hand F(L,L) = S(L), where S(L) is the sum of the numbers of 1-bits of the integers 0,...,L-1. Here is a self-contained proof. Write S(0)=0. The identities

    S(2a)=2S(a)+a,
    S(2a+1)=S(a)+S(a+1)+a

follow by separating even and odd integers. Induction on a+b shows S(a+b)>=S(a)+S(b)+min(a,b): assume a<=b and handle zero trivially. For (a,b)=(2x,2y), the difference is at least 2x by the inductive inequality. For (2x,2y+1), the two inductive pairs (x,y),(x,y+1) give at least 2x. For (2x+1,2y), where x+1<=y, the pairs (x,y),(x+1,y) give at least 2x+1. For (2x+1,2y+1), pairs (x,y+1),(x+1,y) give at least x+min(x+1,y), plus the additional 1 from the odd terms; this is >=2x+1. Thus the split recurrence for F(L,L), in which the number of final intervals equals the length and every interval has length one, gives the upper bound S(L). Taking a balanced split (a,b)=(floor(L/2),ceil(L/2)) achieves equality in the identities above, so induction gives exact equality.

Since S(15)=28, iterating S(2a)=2S(a)+a yields S(15k)=28k+15sk/2. The conjectured right hand side is therefore 58k+15sk/2, strictly below our score by k. In particular there are arbitrarily large unweighted counterexamples; the absolute gap is unbounded, and the gap normalized by the number of edges is at least 1/15.

## Scope and prior literature

This is an augmented sequential sum problem (SSP). Miller, Pritikin, Perkel and Sudborough, *The sequential sum problem and performance bounds on the greedy algorithm for the on-line Steiner problem*, Networks 45 (2005), 143–164, DOI 10.1002/NET.20057, Theorems 4.2 and 4.5 and Appendix A, already establish the exact greedy path solution and nonpath counterexamples for the **unaugmented** normalized SSP. Their cascade tree CT(1,6,2) has exactly the topology used here. The present adaptation checks that the extra eccentricity term does not restore path optimality, gives the small m=9 witness, and proves an infinite-family gap for the repository's precise augmented conjecture. This is a local conjecture disproof, not a new solution of the original TheoremDB P2706 or a claim that the cascade topology is novel.

The all-tree subset DP and the exact n<=20 results remain valid. Do not substitute the path formula into A_tree(n) as an upper bound at unrestricted n. The existing independent circle relaxation remains valid.
