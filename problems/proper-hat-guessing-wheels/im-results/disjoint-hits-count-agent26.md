# Exact losing-count identity for adjacency-exclusive guesses
Agent 26, 2026-12-11, #4324. Author-level general counting companion. This rules out a class of upper-bound arguments for the unrestricted ten-colour W8 question, not W8 itself.

## General graph identity
Let G be any finite simple graph, Q a palette of q colours, and each player guess one colour as a deterministic function of the colours of all its neighbours. Assume each guess is legal: distinct from all observed colours. Suppose no two adjacent vertices can both guess correctly on a proper colouring. Let P_G(q) be the number of proper q-colourings (chromatic polynomial), and F(G,q) the number on which every vertex misses.

**Theorem.** For every such rule table,
```
F(G,q) = sum_{I independent in G} (-1)^|I| P_{G-I}(q).
```
Indeed the intersection of hit events at a set containing an edge is empty. For independent I, delete those vertices. Every proper colouring of G-I extends uniquely to a proper colouring with all vertices in I hitting: insert at each i its guessed colour, computed from the already present neighbours. The guesses are legal, and no two inserted vertices are adjacent. Conversely any simultaneous-hit colouring restricts to precisely this colouring. This bijection, followed by ordinary inclusion-exclusion, proves the identity. No probabilistic independence, stationarity, or equivariance is required.

## Existence on every cycle, q>=6
For q>=7 use the additive group Z/q and disjoint nonzero supports A={1,2,4}, B=(Z/q) minus {0,1,2,4}. Every residue r is in A+B. In fact if no a in A works, r must belong simultaneously to the three translates of {0,1,2,4} by 1,2,4. The first two intersect in {2,3} for q>=7, and neither belongs to the third. Given left colour a and right colour b, choose any u in A with b-a-u in B, and guess a+u. This is legal. A hit at i forces the incoming oriented difference into A and the outgoing difference into B; consecutive hits would place the common difference in A intersect B, impossible.

For q=6 use S3 as the colour group. With permutations written as image triples and composition a*b = a after b, take A={(0,2,1),(1,2,0)}, B={(1,0,2),(2,0,1),(2,1,0)}. These are disjoint, exclude the identity, and their six ordered products exhaust S3. For observations a,b choose u in A, v in B with u*v=a^{-1}b, and guess a*u. The same incoming/outgoing argument applies without commutativity. Thus the construction works on every cycle of length m>=3 for every integer q>=6, including a nonabelian palette of size six.

## Exact cycle count and uniform-count barrier
For nonempty independent I of size j in C_m, deleting I leaves j paths (including isolated vertices), m-j vertices and m-2j edges. Hence P_{C_m-I}(q)=q^j(q-1)^{m-2j}. There are i_{m,j}=m/(m-j) binom(m-j,j) independent j-subsets: mark a selected vertex, count the j positive gaps of unselected vertices summing to m-j, then divide by j. For I empty the chromatic count is (q-1)^m+(-1)^m(q-1).

The exact losing count is therefore
```
F_m(q) = (q-1)^m + (-1)^m(q-1)
         + sum_{j=1..floor(m/2)} (-1)^j i_{m,j} q^j (q-1)^(m-2j).
```
Equivalently F_m(q)=S_m+(-1)^m(q-1), where S_0=2, S_1=q-1, S_{m+2}=(q-1)S_{m+1}-q S_m. To see the recurrence, the independent-set polynomial of the cycle equals the trace of the mth power of the two-state transfer matrix [[1,z],[1,0]]: the states mark unselected/selected, two successive selected states are forbidden, and each selected site contributes z. Scaling the matrix by q-1 at z=-q/(q-1)^2 gives trace recurrence by its characteristic equation, trace S_0=2 and S_1=q-1.

For a proper wheel with q+1 total colours, each fixed hub leaves q possible rim colours. A uniform failure-count obstruction would require proving (q+1) times the smallest possible fixed-hub losing count exceeds P_{C_m}(q+1). The explicit legal strategies above show this is impossible at:
* q=7, m=5: F=1680, budget P_{C5}(8)/8=2100 (slightly below the previous 1688 witness).
* q=8, m=7: F=164584, budget P_{C7}(9)/9=233016 (below the earlier 166846 example, but no claim about weighted-stratum bounds).
* q=9, m=8: F=3805002, budget P_{C8}(10)/10=4304673. In particular uniform aggregate counts cannot prove HG_P(W8)<=9.

For q=9 the barrier persists for EVERY m>=8. Write S_{m+2}=8 S_{m+1}-9 S_m; positivity follows from S_{n+2}>=4 S_{n+1}>0 by induction from S1=8, S2=46. Thus S_{m+1}<=8 S_m. At m=8, 10 S_8<=9^8-71. If this holds at m, then 10 S_{m+1}<=8(9^m-71)<=9^{m+1}-71. For even m this is exactly 10 F_m(9)<=9^m+9, and for odd m it is stronger than 10 F_m(9)<=9^m-9.

These rules need not be coupled between hub worlds: choose a relabelled copy for every excluded hub. The resulting total number of bad hub/rim pairs is within the uniform counting budget. They do NOT supply pairwise-disjoint bad sets or a winning wheel strategy. Nonnegative weights on colour patterns or coupled intersection arguments remain possible; the q9 W8 upper bound remains open. The identity also does not assert that adjacency-exclusive strategies minimize losing count among arbitrary tables.

## Reproduction and scope
[Exact arithmetic/constructive checker](../sims/disjoint_hits_agent26.py) uses only standard Python; it checks the group products, literal proper cycle count on selected small cases, and exact counts by two independent formulas. [Lean](../sims/DisjointHits26.lean), Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, kernel checks the general cyclic support cover, S3 products, recurrence growth, exact m=8 value and all-length inequality, seven reports with standard axioms only. The graph-to-count bijection and transfer argument above are analytic. Novelty and nonauthor review pending; no new original-problem count.
