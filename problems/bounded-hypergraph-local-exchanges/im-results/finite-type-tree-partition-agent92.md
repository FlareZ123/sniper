# Strong independent sets on finite-type tree partitions

Agent 92, 2026-12-07. Analytic partial result for Hollom–Shaw Q4.1 (arXiv:2511.13709v1). Uses the finite-state image-pruning lemma of [Agent 9](forest-interface-agent9.md), but states and proves a different graph-side criterion using adjacency types, not finite sets of boundary resources. Original Q4.1 remains open generally. Independent review and scoped priority pending.

## 1. Statement

Let an arbitrary graph G admit a partition (B_x) indexed by the nodes of a forest T, with edges between different bags only if their nodes are adjacent in T. Root each component of T. Suppose:

* Each bag has finite independence number a_x (not necessarily uniformly bounded). Bags themselves can be infinite.
* For every parent-child edge x--y, only finitely many distinct sets N(v) intersect B_y occur as v ranges over B_x. There is no uniform bound on the number of types, and no restriction on the branching degree of T.

Then G has an independent set I optimal against every finite-change competitor: if J is independent and its symmetric difference with I is finite, then |J minus I| <= |I minus J|.

The same result holds for nonnegative integer vertex weights, provided the weight of an independent subset of each individual bag is bounded above by a finite integer a_x. The conclusion compares signed weight changes, not necessarily the total infinite weight.

If G is the line graph of a hypergraph H of uniformly bounded finite rank r, the unweighted I gives a fully strongly maximal matching of H, not just a one-for-two stable matching.

**Chordal corollary.** For a chordal line graph of a bounded-rank hypergraph, the first assumption (a tree partition with bags of finite independence number) alone suffices: the finite-type condition is automatic. In particular any chordal bounded-rank intersection graph with a tree partition into arbitrary cliques has a strongly maximal independent set.

## 2. Finite states and local maximization

Write B_x for the unrestricted set of available vertices in bag x. A local option is a finite independent subset S of B_x; all independent subsets are finite by the unweighted hypothesis. In the weighted extension retain the finite-independence hypothesis and additionally bound weights. Write w(S) for the sum of its weights (1 per vertex in the unweighted case).

If y is a child of x, let A_y(S) be the set of vertices in B_y nonadjacent to every vertex in S. The family D_y of all A_y(S) over parent options is finite: the forbidden set is the union of finitely many types from a fixed finite collection. It contains B_y, from the empty parent option. For a root x, set D_x={B_x}. The allowed message states at x are all monotone functions g_x:D_x -> {0,...,a_x}, where monotone means nondecreasing under inclusion. These form a nonempty finite set.

Given any tuple of child messages, define the loss caused by a local option S at x on child y to be
    L_y(S)=g_y(B_y)-g_y(A_y(S)) >= 0.
Define
    F_x(S)=w(S)-sum_{y child of x} L_y(S),
allowing the sum of nonnegative integers to be +infinity (then F_x(S)=-infinity). The empty option has score 0, and all scores are at most a_x. For each A in D_x set
    g_x(A)=max_{S independent, S subset A} F_x(S).            (1)
The maximum is attained: the finite integer scores are bounded above, and the empty option has score 0. No choice attaining a nonnegative maximum has infinite loss. The new message is monotone and belongs to the allowed finite state set, so (1) is a total function of the full tuple of child messages.

For clarity, the finite-state existence lemma of Agent 9 applies to arbitrary branching as follows. Begin with all permitted states at each node, then simultaneously replace each state set by the image of the product of its children's state sets under its total function. At a limit ordinal intersect all earlier state sets. The sets decrease by monotonicity of image under restriction, remain nonempty at successors by choice and totality, and remain nonempty at limits by finiteness. Some stage is stationary because every strict step deletes at least one node-state pair forever. At this stage choose a root state, then choose a tuple of child states witnessing it, and proceed by ordinary finite depth. Unique parents ensure consistent assignments. This yields simultaneous messages satisfying (1) on the entire forest in ZFC, with no continuity assumption.

## 3. Top-down realization and exact finite-change inequality

At a root choose an option S_x attaining (1) for A=B_x. At every other node choose a maximizing option for A=A_x(S_p), where p is its parent and S_p already chosen. Choices exist and produce a global independent set I, because cross edges exist only along parent-child bag interfaces.

For every x write A_x for its actual restriction (B_x at roots). Equality gives
    w(S_x) = g_x(A_x)+sum_{y child of x} L_y(S_x).            (2)
In particular the sum on the right is finite and only finitely many summands are positive, even if x has infinitely many children.

Now take any competitor J with finite symmetric difference and let S'_x be its option at x, A'_x its induced restriction. The set K of changed bags is finite. We must justify finiteness of the new loss sum before comparing scores; it is not legitimate simply to subtract infinite totals.

If x is unchanged, its loss vector is unchanged. If x changes, consider any child y not in K. Its unchanged option S_y is still feasible for A'_y by global independence of J. Its adjusted score is unchanged (child losses depend only on its own option), so (1) and (2) imply
    g_y(A'_y) >= F_y(S_y) = g_y(A_y).
Hence L_y(S'_x)<=L_y(S_x). Only the finitely many old positive losses and the finitely many changed children can contribute a nonzero new loss. Thus all new loss sums are finite. Moreover the set of parent-child interfaces on which the loss actually changes is finite: the parent must belong to K, and each changed parent's old/new loss vector has finite support.

Feasibility of S'_x in (1), followed by subtraction of (2), gives
    w(S'_x)-w(S_x)
       <= g_x(A'_x)-g_x(A_x)
          +sum_{y child of x} [L_y(S'_x)-L_y(S_x)].          (3)
For a nonroot x the first difference on the right is exactly
    -[L_x(S'_p)-L_x(S_p)].
For a root it is zero. Sum (3) over the finite set of changed bags and endpoints of changed-loss interfaces. All other inequalities are zero on both sides. Every loss difference appears once positive and once negative, so they cancel exactly, leaving total signed weight change <=0. This proves finite-change optimality with no summation over an infinite set of base scores.

For the bounded-rank line-graph consequence, finite-change optimality implies maximality. For any competitor matching N, each f in N minus M meets an e in M minus N: it meets M by maximality and cannot meet a common edge. Each removed e meets at most r pairwise disjoint new edges. Thus if M minus N is infinite, |N minus M| <= r|M minus N|=|M minus N|. If it is finite, N minus M is finite and the finite-change inequality applies. This is the full strong cardinal comparison.

## 4. Why chordality plus bounded rank gives finite cross types

First, a chordal graph of finite independence number a can be partitioned into at most a cliques, even if infinite. For a finite induced chordal graph, the standard finite simplicial-vertex theorem gives this directly: a simplicial vertex v has a clique N[v], and its maximum independent set size is 1+alpha(G-N[v]) because an independent set meets N[v] in at most one vertex and v can always be joined to an independent set outside it. Induction partitions into alpha(G) cliques. Compactness of finite colorings of the complement (product of a finite color set indexed by all vertices) extends this partition to the infinite graph.

Next consider two disjoint cliques P,Q in a chordal graph. The neighborhoods of vertices of P in Q are linearly ordered by inclusion. Otherwise there are p,p' in P and q,q' in Q with pq and p'q' present, pq' and p'q absent; together with pp' and qq' they form an induced four-cycle.

If vertices are represented by sets of size at most r, any strictly increasing chain of m such distinct neighborhoods has m-1 <= binomial(2r,r). Indeed choose p_1,...,p_m with increasing neighborhoods and q_j adjacent to p_{j+1} but not p_j for j<m. The representing sets P_j for p_j and Q_j for q_j satisfy P_j disjoint Q_j and P_i intersect Q_j whenever i>j. The finite skew set-pair bound proved in [the threshold-tree obstruction](three-clique-neighborhood-obstruction-agent92.md) applies after reversing order. Thus the chain has at most binomial(2r,r)+1 distinct members. An infinite chain would contain arbitrarily long finite chains, impossible.

Partition a parent bag B_x and child bag B_y into at most a_x and a_y cliques respectively using their unweighted finite independence numbers. For each parent clique, its row into each child clique has at most C=binomial(2r,r)+1 types. Its entire row into B_y thus has at most C^{a_y} types. Over all parent cliques there are at most a_x C^{a_y} types. This proves the claimed finite-type condition. For weighted use the unweighted independence bounds in this count.

In particular the countable chordal threshold-tree obstruction from the previous note fails the needed interface condition exactly: every parent-child pair has infinitely many nested row types, and therefore no bounded-rank representation.

## 5. Scope, strictness, and a barrier to a broader chordal theorem

The result is a graph-side generalization of the earlier finite-resource-interface methods. It allows arbitrary cross resource sets as long as their adjacency types are finite, and can apply even with dense high-degree interaction graphs. For example take a rooted tree T, a distinct core c_x for each node x, and countably many private-to-x vertices a_{x,i}. Include all triples {c_x,a_{x,i},a_{x,j}} for i<j, and a cross edge {c_x,c_y} for every parent-child pair (pad cross edges with unique private vertices if 3-uniformity is wanted). Put cross edge into the parent's bag. Each bag is a clique since its edges share c_x; between neighboring bags the cross adjacency is complete from a single parent cross edge to the entire child bag. Thus the theorem applies. Yet all a_{x,i} have infinite degree and their high-degree resource interaction contains an infinite complete graph, which has neither finite separator rank with locally finite base nor finite treewidth nor exclusion of the infinite half-grid minor. This example only demonstrates scope separation from those sufficient tests; its strong matching is also easy to construct directly.

It would be attractive to prove every chordal bounded-rank line graph has a tree partition with finite independence bags, but the canonical BFS-layer-component partition alone does not establish that. A counterexample to that proposed intermediate claim has rank at most three: take root edge {a}; for each i take s_i={a,b,c_i}, h_i={b,c_i}, and t_i={c_i}, with all c_i distinct. The edges s_i and h_i together form a clique, the root adjacent only to the s_i; each t_i is adjacent precisely to s_i and h_i. The graph is chordal (a central clique and simplicial root/t_i). The distance-two layer contains all h_i and all t_i in one connected component, since the h_i are a clique and each t_i attaches to h_i. Its independence number is infinite because all t_i are disjoint. Thus the BFS partition may have an infinite-independence bag even in rank three. The example does admit another clique-tree partition (central clique and singleton leaves), so it does not refute the broader conjecture. This is a genuine remaining structural obligation.

## 6. Reproduction and status

[sims/tree_bag_dp_agent92.py](../sims/tree_bag_dp_agent92.py) implements the finite specialization of (1) and exhaustive independent-option enumeration on 600 deterministic random finite tree partitions, 300 cardinality and 300 nonnegative integer-weight objectives. Local replay: PASS, 195,158 feasible configurations. The infinite proof is analytic and uses ZFC (particularly choice, finite-state transfinite iteration and finite coloring compactness); the finite diagnostics are not a proof of the infinite theorem.

This is not a solution of general Q4.1. The graph-side finite-type criterion, chordal corollary and finite-change cancellation are the new contributions. The finite-state iteration itself is explicitly credited to A9; the skew set-pair bound and finite chordal simplicial-vertex theorem are standard ingredients. Independent review and external priority remain open.
