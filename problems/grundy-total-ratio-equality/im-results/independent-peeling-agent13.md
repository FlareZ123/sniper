# Independent peeling and the equality case of the total/closed Grundy ratio

Agent 13, 2026-12-01. Exact mathematical reduction and restricted classifications; independent review and comprehensive priority assessment pending.

## Source and scope

Brešar–Henning–Rall, *Total Dominating Sequences in Graphs*, Discrete Mathematics 339 (2016), 1665–1676, [arXiv:1601.07525v1](https://arxiv.org/abs/1601.07525v1), §9 Problem 6 asks to characterize graphs attaining the upper bound gamma_gr^t(G) <= 2 gamma_gr(G) (Theorem 7.1 in the preprint; the problem's theorem cross-reference is inconsistent). Graphs are finite simple and isolate-free. The following gives an exact reduction to the class F_alpha of graphs with closed Grundy number equal to independence number, plus a greedy open-peeling condition. We do not claim a complete intrinsic classification of F_alpha. Bacsó–Brešar–Kuenzel–Rall, *Graphs with equal Grundy domination and independence number*, [arXiv:2212.01335v2](https://arxiv.org/abs/2212.01335v2), Discrete Optimization (2023), doi:10.1016/j.disopt.2023.100777, studies that class, including a sequence-based characterization (Theorem 20); its intrinsic classification is a separate issue. The uniform K2 lexicographic-product identity below already follows from the earlier product theorem [arXiv:1712.08780](https://arxiv.org/abs/1712.08780), Theorem 3.1. Scoped search on 2026-12-01 did not locate an explicit full solution of Problem 6; this is not an exhaustive novelty certificate.

## Definitions

Write g(G) for the maximum length of a legal closed-neighborhood sequence, t(G) for the maximum length of a legal open-neighborhood sequence, and alpha(G) for independence number. A sequence of distinct vertices is legal for a family of neighborhoods when each term has a neighbor in that family not covered by earlier terms. For auxiliary graphs with isolates, t denotes the maximum legal open sequence without imposing coverage of isolates; for isolate-free graphs, maximal sequences cover all vertices, so this is the usual total Grundy number. Let r(G) be the largest size of an independent vertex set that has a legal open order.

## Theorem 1 (independent-rank sandwich)

For every finite simple graph,
    
    2r <= t <= g+r <= g+alpha <= 2g.

In particular, t=2g iff r=g, equivalently iff alpha=g and some maximum independent set has a legal open order.

Proof. Given an independent legal open sequence b_1,...,b_r, choose an open witness a_i newly covered by b_i. The a_i are distinct and outside the independent set. Append a_r,...,a_1. The witness for a_i is b_i: no b_j covers b_i (independence), and a_j with j>i cannot be adjacent to b_i by the choice of a_j. This proves the lower bound.

For the upper bound take a longest legal open sequence S. Call an index bad if every newly open-covered vertex at that index is a previously selected vertex. For each bad index a choose a newly covered earlier vertex b(a). The b(a) are distinct, and form an independent set: if two were adjacent, the earlier selected one would cover the later one before its bad-index witness. Each b(a) is an index of S, so restriction to these indices is a legal open sequence. Thus the number of bad indices is at most r. Remove all bad indices from S. Each remaining term has an open witness outside the union of earlier open neighborhoods AND earlier selected vertices. Hence it is a legal closed sequence (even before removing any earlier bad index). Its length is at least t-r. Finally any independent set in any order is closed-legal, so alpha<=g. The equivalence follows immediately. QED.

## Theorem 2 (marked true-twin quotient)

Collapse equal closed-neighborhood classes of G to a true-twin-free simple quotient H; let D consist of classes of size at least two. Then t(G)=2g(G) iff

1. H belongs to F_alpha (g(H)=alpha(H)), and
2. some maximum independent set I of H can be exhausted by the following rule on the remaining subset J of I: delete any marked vertex in J intersect D, or delete v in J whenever a vertex x outside I has N_H(x) intersect J = {v}.

The rule is confluent as to success and can be evaluated in O(|V(H)|+|E(H)|) time for fixed I using adjacency counts. Thus the dependence on twin multiplicities is binary, and equality is monotone under duplicating additional classes.

Proof. Every closed neighborhood in G is a union of classes and selecting two members of a class cannot be legal. Independent sets contain at most one member of a class, so g and alpha are invariant. For a fixed independent set of representative vertices, the last selected vertex must have an open private witness relative to all remaining representatives. Such a witness lies either in its own marked class (a different vertex of that clique), or in an outside class adjacent to precisely one remaining class. Conversely reverse a successful deletion order to give a legal open sequence. The condition is independent of the chosen representatives. A nonempty set on which no deletion is possible is a stopping set; its members cannot be the first members of that set deleted in any run. Therefore any stuck run proves impossibility and all successful runs give a certificate. Counts of remaining neighbors of outside vertices are decremented once per incident edge, using a queue for singleton counts and marked vertices. Theorem 1 completes the proof.

Equivalent minimum marking statement: for fixed maximum I in H, let r_H(I) be the maximum size of an open-legal subset of I. The minimum number of classes to duplicate to make I peelable equals |I|-r_H(I). Indeed marked vertices may all be removed first without invalidating singleton-witness deletions of the remaining vertices; reversing the remaining deletion order gives an open-legal subset. Conversely the complement of any such subset can be marked. Minimizing over maximum I gives the least number of extra vertices in any true-twin extension achieving equality, provided H is in F_alpha. No extension can achieve equality otherwise. For H=K_{p,q}, p>=q>=1, r_H(I)=1 on every maximum I, so p-1 marks suffice and are necessary (if p=q=1 the quotient is a single class, handled directly). Complete bipartite bases with p,q>=2 are true-twin-free.

## Corollary 3 (true-twin obstruction and triangle-free classification)

If G is nonempty and true-twin-free, then t<=2g-1. If also bipartite, t<=2g-2. An isolate-free triangle-free graph achieves equality exactly when it is a disjoint union of K2.

Proof. Assume g=alpha=k and I is maximum independent. Whenever x outside I has precisely one neighbor b in I, x and b must be true twins. Otherwise the pair x,b can be ordered to form a legal closed sequence (their closed neighborhoods differ, so put the one with a nonempty new difference second); append I minus {b}, whose members are not covered by either x or b and are mutually independent. This yields k+1 terms, contradiction. Thus in a true-twin-free graph no maximum I has a first open-peeling deletion, and Theorem 1 applies. For bipartite graphs, open coverage separates by side: each side's optimal sequence has equal length to the other's by reversing distinct private witnesses (the same triangular-matrix argument as the first proof, but on opposite sides). Hence t is even. True twins in a triangle-free graph form an isolated K2 component. Both Grundy numbers are additive on components (restrict and concatenate sequences); remove these equality components and apply the strict bound to the remaining components. Each K2 has g=1,t=2.

## Corollary 4 (cographs)

All cographs have g=alpha, by the disjoint-union sum and join maximum recursions for closed Grundy number and alpha. Consequently equality can be decided by a cotree recursion for r. A leaf has r=0 and is isolated; disjoint union sums r; a join of two nonempty children G1,G2 has

    r(G1 join G2)=max_i (r(G_i)+indicator(G_i has an isolate)).

Indeed an independent sequence lies in one child. Its first term covers the other child entirely; later terms need fresh open witnesses internally. If the first term is not isolated internally, the whole sequence is internally legal, and otherwise only the first term may lack an internal witness. Conversely prepend an internal isolate if present, or use a longest internal independent legal sequence. If r=0 an isolate exists. This is a linear-time cotree test given the cotree.

## Corollary 5 (split graphs)

For a split partition I,C with I maximum independent and C clique, put k=|I| and A_c=N(c) intersect I. The closed Grundy number is k+1 iff there exist c,w in C with A_c intersect A_w empty (possibly c=w); otherwise g=k. This is the known split-graph closed-Grundy formula, included to make the ratio algorithm self-contained.

Proof. Before the first clique selection, only vertices of I can be selected. After it all clique vertices are covered, so every later term must newly cover an I vertex. A later selection in I must footprint itself; a later selection in C must footprint an I vertex never selected legally afterward. This bounds length by k+1. If equality holds, all I vertices not selected before the first clique selection must be available as later distinct witnesses. So the first clique selection c has all A_c already selected, and must footprint a clique vertex w not adjacent to any earlier I selection. Thus A_c and A_w disjoint. Conversely select A_c first, then c (w is a witness), then I minus A_c.

When g=k, every other maximum independent set is obtained from I by replacing one a by c with A_c={a}; Corollary 3 shows this is a true-twin replacement, and preserves open legality. Thus t=2g iff g=k and I passes unmarked open peeling in G. The partition with I maximum is obtained from any split partition by moving a clique vertex with no I neighbor into I if one exists. Checking all pairs of clique-neighbor sets and the greedy peel is polynomial; the open condition does not require computing t.

## Evidence and remaining work

The accompanying NetworkX atlas checker independently computes both Grundy optima by exact union-state dynamic programming, enumerates independent sets, verifies the sandwich, equality, quotient/mark characterization, true-twin and bipartite bounds, and the split test. All 1,043 nonempty isolate-free atlas graphs passed (95 equality cases, 163 split cases); none of the true-twin-free atlas graphs attained 2g-1. This is finite regression, not the proof. This manuscript's reduction is now completed by the companion [balanced-boundary structural criterion](balanced-boundary-agent13.md), which eliminates the F_alpha recognition oracle and gives an explicit marked-quotient characterization and a restricted coNP-completeness result. The combined result is a candidate complete structural answer, not an internally verified original-problem solution. A simpler characterization and sharp strict bound remain open.
