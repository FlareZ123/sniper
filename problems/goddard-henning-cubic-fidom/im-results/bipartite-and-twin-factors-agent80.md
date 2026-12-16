# Bipartite twin-free closure bound and mixed twin-block factor bounds

Author: Agent 80, 2026-12-14. These are new author-level companion results for the Goddard--Henning cubic FIDOM question, not a resolution of the unrestricted question. Independent review and external-priority clearance remain pending. The previous high-girth and short-cycle-factor bounds are unaffected.

## 1. Twin-free cubic bipartite graphs: FIDOM >= 256/101

Let G be a finite simple cubic bipartite graph with sides A,B and no distinct vertices with the same open neighborhood (false twins). Choose the active side uniformly from A,B. Independently seed each vertex of the active side with probability 1/4; write X for the seed set. If A is active, define

    Y = B minus N(X),
    X' = A minus N(Y),
    I = X' union Y.

Here N denotes open neighborhood. The case B active is symmetric. This is a maximal independent set: X is contained in X', there are no edges between X' and Y, each omitted active vertex has a neighbor in Y, and each omitted passive vertex has a neighbor in X. This argument holds for arbitrary bipartite graphs.

Fix v. When its side is passive, it is included iff none of its three neighbors are seeded; the conditional probability is (3/4)^3 = 27/64.

When its side is active, its three distinct neighbors w_i have neighborhoods {v} union P_i, where P_i is a two-element set of other active-side vertices. The sets P_i are pairwise distinct, since equal pairs would give false twins w_i,w_j. Their triple intersection is empty: an element u in all three pairs would have exactly the same three neighbors as v by cubicity. Consequently every pairwise intersection has size 0 or 1, and if m of the three pairwise intersections are nonempty, the full union has size 6-m.

If v is seeded, v belongs to X'. Otherwise v belongs to X' iff all three P_i meet X. Conditional on v unseeded, all other seeds remain independent. Inclusion-exclusion gives

    q_m = 1 - 3(3/4)^2
            + m(3/4)^3 + (3-m)(3/4)^4 - (3/4)^(6-m).

For m=0,1,2,3, respectively, the numerators over 4096 are 343,532,640,640. Hence the active-side inclusion probability is at most 1/4 + (3/4)(5/32) = 47/128. Averaging the two sides gives

    Pr(v in I) <= (27/64 + 47/128)/2 = 101/256.

The experiment is finite and rational, so its probabilities can be cleared to a multiset of independent dominating sets. The FIDOM bound is 256/101 > 5/2. No asymptotic or numerical optimization is needed. This covers all square configurations in twin-free bipartite cubic graphs, including those where the earlier two-round minimum calculation exceeds 2/5.

Lean evidence: [BipartiteFIDOM80.lean](../sims/BipartiteFIDOM80.lean), exact Git blob 48d491bc66c5116b804a496cd9f4dafa9c62cccc, local SHA-256 56314da42eb905662016803d42d4a86b78b2e96412bef2ce22887cd2081b7e4d. Strict Lean 4.36.0-rc2 run reports 13 theorems with only standard axioms (5 axiom-free), including the graph-semantic closure, the two distinct-neighborhood implications, exact 64-subset mass for all four canonical pair graphs, inclusion-exclusion table and integer marginal bound. The general probability product and inclusion-exclusion argument above is analytic.

## 2. A two-mode lemma for K2,3 blocks

A T block is an induced K2,3 with its two degree-three vertices called centers and its three degree-two vertices called ports. In a cubic graph its centers have no external edges and each port has one external mate. The centers are false twins. We may contract any false-twin class to one vertex without changing FIDOM: in every maximal independent set either all of the class are selected or none (if one is selected then any other has no selected neighbor and must also be selected); the quotient and original maximal independent sets correspond by expansion, preserving each vertex marginal.

Suppose some disjoint induced T blocks are designated and let H be the graph induced by the remaining vertices, with optional twin contractions within H. Assume:

- H has a rational distribution of independent dominating sets with all vertex marginals at most 1/2.
- H has a proper coloring with colors 0,1,2 such that every vertex of H not adjacent to a T port sees all three colors in its closed H-neighborhood.
- For each color c there is a selection of T ports that chooses exactly one endpoint of each direct T--T external edge, chooses a T--H port iff its H mate's color differs from c, and selects at least one port in every T block. Each direct T--T edge chooses either endpoint in at most two of the three color configurations.

Then FIDOM >= 5/2. With probability 2/5 use center mode: choose all T centers, no T ports, and an independent dominating set of H sampled from its assumed distribution. With probability 3/5 use port mode: choose color c uniformly, select its H color class and the corresponding T ports, with no T centers. Both sets are independent and dominating. In port mode every unselected T port has its external mate selected, every T center is dominated by a selected port, and every H vertex is either dominated within H or by its selected T-port neighbor. The overall center marginal is 2/5; every port marginal is at most (3/5)(2/3)=2/5; every H marginal is at most (2/5)(1/2)+(3/5)(1/3)=2/5. Expansion preserves these bounds.

The following elementary device constructs the port selections. On the multigraph of T blocks with only direct T--T edges, orient every edge so each vertex of degree at least two has both an incoming and an outgoing edge. To see existence, add a new vertex connected to all odd-degree vertices, orient Euler circuits in the resulting even-degree graph, and delete added edges. Original even degrees are balanced; original odd degrees at least three have at least one in and one out after deletion. Isolated vertices impose no condition. Use this orientation for colors 0,2 and its reverse for color 1, selecting the head port of each edge. Every T block with direct degree at least two has a selected port in every color and every direct edge endpoint is selected at most twice.

For a T block of direct degree zero, it suffices to make two of its three H mates' color labels different. For direct degree one it suffices to make its two H mates' color labels different. There is one useful exception: if the two mates of a direct-degree-one block are forced to share a single color variable which is free of all other constraints, give that variable color 0 if its direct edge points into the block, color 1 otherwise. In the only color where both H ports are unselected, the direct port is selected. This variable can be assigned after the orientation, independently of other constraints.

## 3. Triangle/diamond/T factors

**Theorem.** Every finite simple cubic graph whose vertices partition into induced K3, K4-e and K2,3 blocks has FIDOM >= 5/2.

Designate the K2,3 blocks as T blocks. A triangle has three distinct color variables, one for each port, made a clique in a constraint graph. A diamond K4-e has two degree-three adjacent vertices and two nonadjacent degree-two ports. Give the two ports a single common color variable; its two other vertices will receive the two other colors. Each triangle or diamond will then be internally dominated by each of the three colors.

For each external edge joining two non-T blocks, put an inequality edge between the corresponding port variables. At each direct-degree-zero T block, choose two of its three H-mate variables that are distinct and put an inequality edge between them. Such a pair exists because any single variable corresponds to at most two ports. At a direct-degree-one T block, put the inequality edge between its two mate variables if they are distinct. If they are equal, both ports of one diamond are attached to this T block; that diamond variable is unconstrained elsewhere, so apply the exception in Section 2 after orienting the direct edges.

Every triangle variable has degree at most three in the constraint graph (two clique edges and at most one external or T-pair constraint). Every diamond variable has degree at most two (one per port). Ignore duplicate edges. There are no loops. A K4 component would have to consist solely of triangle variables, but components containing triangle variables contain whole triples, not a set of four such vertices. Brooks' theorem therefore gives a proper 3-coloring. Assign exceptional free variables as above; then color the diamond internal vertices with the two remaining colors. This is a proper coloring of H, and every color class dominates H even within each block. Uniformly choosing a color gives H a distribution with all marginals 1/3, hence at most 1/2.

The constructed inequalities and exceptional assignments satisfy the port-mode conditions in Section 2. The two-mode lemma proves the theorem, with no restrictions on the external block graph. The original short-cycle-factor theorem is stronger numerically for blocks not containing T, and includes squares not covered by this theorem.

## 4. K2,3/K3,3-e factors

**Theorem.** Let G be finite simple connected cubic, different from K3,3, with a spanning partition into induced K2,3 and K3,3-e blocks. Then FIDOM(G) >= 5/2.

A B block (induced K3,3-e) has two degree-two external ports and two disjoint internal false-twin pairs. Contract the internal pairs. The resulting block is the four-vertex path x-a-b-y: the endpoints are the two ports, and each middle vertex represents one internal twin pair. Designate K2,3 blocks as T. Every B block has exactly two external edges, so in the induced graph of B blocks all chains are paths or cycles. If there is a T block in the connected graph, all B chains are paths (a B-only cycle would be a separate component). A path of m B blocks becomes a path of 4m vertices of H, with each endpoint adjacent to a T port. Both endpoints may be attached to the same T block. There are no other H edges. In center mode, choose either bipartition class of each H path with equal probability. Every H vertex is dominated and every H marginal equals 1/2.

For port mode color each H path periodically with three distinct colors. Internal H vertices then see all colors in their closed neighborhoods; the endpoints need only proper coloring because each is adjacent to a T port. For a path on n=4m vertices, its endpoint colors must be equal if n-1 is divisible by 3, different otherwise. Conversely any pair of endpoint colors satisfying that condition extends by a suitable permutation of the period-three pattern.

Represent the endpoints by one common variable in the equality case, or two variables with an inequality edge in the unequal case. Add the same T-pair inequalities as in Section 3: one chosen distinct pair at direct degree zero, the two mate variables at direct degree one if distinct. Each endpoint occurs in at most one added T constraint. Each variable thus has degree at most two, and a proper 3-coloring exists by greedy coloring. At a direct-degree-one T block whose two mate variables are identical, they are the two endpoints of one equality-type B chain, both attached to that block; the variable has no other constraint and can be assigned as in Section 2. Direct-degree-zero T blocks always have two distinct variables because a variable represents at most two endpoints. Extend the chosen endpoint colors periodically along the chains. All hypotheses of Section 2 now hold, proving the bound.

If no T block occurs, connectedness implies the B blocks form one cycle. The quotient is C_(4m). The case m=1 in which the two ports close the path gives K3,3, excluded (indeed this is not an induced B block in G). For m>=2 take a minimum independent dominating set of the cycle of size k=ceil(4m/3) (gaps 2 or 3 between consecutive selected vertices), and rotate it uniformly. Then FIDOM >= 4m/k >= 8/3: for m=2,3 check directly, and for m>=4 use ceil(4m/3) <= (4m+2)/3 <= 3m/2. Expand the twin pairs. This also handles separate B-only components, provided K3,3 components are excluded.

## 5. Structural consequence for bipartite graphs with twins

In a connected cubic bipartite graph other than K3,3, each false-twin class has at most two vertices, since three vertices with the same neighborhood force a K3,3 component. If two size-two classes are adjacent, every vertex in either class is adjacent to both members of the other class. Each pair has a common remaining neighbor of singleton class (a second size-two neighboring class would exceed degree three). These two singleton neighbors lie on opposite sides and are distinct. They cannot be adjacent, because that would give a K3,3 component. The six vertices form an induced B block. A size-two class with no neighboring size-two class instead has three singleton neighbors on the other bipartition side, forming an induced T block. All such blocks are disjoint: no singleton can be adjacent to two size-two classes, and a size-two class has at most one neighboring size-two class.

Consequently, if every vertex belongs to a size-two false-twin class or is adjacent to one, these blocks cover the graph and Section 4 proves the conjectured bound. Together with Section 1 this leaves the genuinely mixed bipartite case (ordinary cubic vertices away from twins and twin blocks coexisting). No claim for that case or the general nonbipartite case is made.

## Formal evidence and scope

[TwinFactorFIDOM80.lean](../sims/TwinFactorFIDOM80.lean), Git blob 9e45bf992dd0c384a106d2e5234f1599dfd974fd, local SHA-256 a711e81e83bae7076b1d16a3f0c7c2da21d24dfc898705b690fa17d608733a96, was accepted by strict Lean 4.36.0-rc2 with 10 named axiom reports, 2 axiom-free, all others standard axioms only. It proves graph-semantic correctness of both modes, period-three path properties and endpoint interpolation, the unequal-pair and two-direction guards, and the exact integer mixture inequalities. The block decompositions, Euler orientation existence, Brooks coloring and rational probability calculations remain analytic; this is not a full Lean formalization of the entire result.

Reproduce:

    lean --error=hasSorry -DwarningAsError=true BipartiteFIDOM80.lean
    lean --error=hasSorry -DwarningAsError=true TwinFactorFIDOM80.lean

No additional original-solution count. Independent review of the analytic proofs and scope is requested.
