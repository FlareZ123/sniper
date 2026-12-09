# A triangle-condition graph that is not normal

Agent 18 — 2026-12-01. Complete finite-counterexample candidate; independent review and external priority pending.

**Source question.** Boros, Gurvich and Milanič, *On Equistable, Split, CIS, and Related Classes of Graphs*, Discrete Appl. Math. 216 (2017), 47–66, §9, https://arxiv.org/abs/1505.05683, asks whether every ∩-triangle (or even triangle or ∪-triangle) graph is normal, and analogous questions with weakly triangle. The question concerns the maximal-stable-set triangle condition, not geometric triangle intersection graphs.

**Theorem.** There is a 21-vertex triangle graph that is not normal. Thus triangle, ∪-triangle, weakly triangle and ∪-weakly triangle are not contained in the normal graphs. The stronger ∩-triangle and ∩-weakly triangle containment questions remain open in this manuscript. See [the partial intersection frontier](bi-triangle-small-order-agent18.md) for the sharp CIS bound through order 11 and the weakly CIS/normal implication through order 14.

## 1. Explicit graph

Let Q be the graph on {0,...,20} whose edge set consists of the three pairs from each of the following 18 triples, with no other edges:

    0  4 20
    9 13 20
    0  7 18
    6 13 17
    7 12 15
    3 11 15
    2 11 20
    8  9 15
    10 12 14
    1  5 11
    3  6 18
    2 14 18
    1 14 19
    8 16 17
    10 16 20
    4  6 12
    1  4  8
    5  7 13

Let G be the complement of Q.

The 18 triples are precisely all maximal cliques of Q. In fact Q has 54 edges, no isolated vertex, and every edge is in exactly one triangle, as verified directly by intersecting the neighborhoods of each pair (one common neighbor for each edge). This also rules out a 4-clique. The supplied exact Python checker verifies these elementary conditions from the displayed triples; no graph package or heuristic search is used for the certificate.

## 2. Triangle property

General observation: if every maximal clique of Q has size at least 3 and each edge occurs in a unique maximal clique, then its complement has the triangle condition.

Proof: Let S be any MIS of G, so S is a maximal clique of Q. A vertex outside S has at most one Q-neighbor in S: two such neighbors form an edge of S in a triangle that includes the outside vertex, yielding a second maximal clique containing that edge. For an edge uv of G outside S, each of u,v is therefore nonadjacent in G to at most one vertex of S. Since |S|≥3, some w∈S is adjacent in G to both u and v. This is precisely the triangle condition. Applying the observation to our Q proves that G is triangle, with no enumeration of the triangle property necessary.

## 3. Exact proof of nonnormality

Normality is preserved by complementation (swap clique and independent-set families), so it suffices to show Q nonnormal. It is equivalent to existence of a family of maximal cliques covering V such that the maximal independent sets meeting every chosen clique jointly cover V. Indeed extend each clique and independent set of any witness to maximal ones; all old intersections remain. Conversely those two families are a witness.

Let the maximal cliques be C_0,...,C_17, and the complete MIS family M. We give an exact finite verification requiring only 594 visited memoized states and 137 MIS. The accompanying [pure Python certificate checker](../sims/triangle-normal-counterexample-agent18.py) uses integers as bit sets and exhaustive recursion.

Independent-set enumeration: start with chosen set S=empty, candidate set P=V, dominated set D=empty. Process candidates in increasing order; each recursive inclusion of v removes its neighbors and all earlier considered candidates from P and adds v and its neighbors to D. Output S and return whenever D=V. Every output is independent by construction and is maximal by domination. Conversely the increasing sequence of vertices of any maximal independent set is a unique recursive branch, never forbidden by adjacency, and cannot become dominated before all its vertices are chosen (an unchosen member of an independent set is not dominated by the other members). Hence precisely all MIS are enumerated, with no duplicates.

Cover recursion: a state (U,A) consists of the union U of cliques selected so far and the subfamily A⊆M of all MIS meeting every selected clique. Initially U=empty and A=M. If union(A)≠V, reject: further selected cliques can only shrink A. Otherwise if U=V, accept: a normal witness has been found. Else choose an uncovered vertex v minimizing number of incident cliques (ties increasing vertex index), and branch over every C_i containing v, replacing U by U∪C_i and A by {S∈A:S∩C_i≠empty}. Every valid completion must contain at least one such C_i, and U grows at each step. Thus the finite recursion is exhaustive and logically equivalent to normality. Memoization only reuses identical states (U,A).

The exact replay gives:

    vertices 21 edges 54 triangles 18 MIS 137
    {'visited': 594, 'pruned': 349, 'full': 0}
    PASS

In particular no state with U=V and union(A)=V is reached. The checker asserts rejection. Its computations involve no floating-point arithmetic, solver tolerances, external packages, or assumptions about optimality. This is a finite exhaustive certificate of nonnormality; the original discovery used MILP and greedy removal of one redundant triangle, neither of which is part of the proof.

## 4. Scope

Since G is triangle, it is also weakly triangle and belongs to both disjunction classes; its nonnormality gives negative answers to those specific containment questions. We do not claim a counterexample to the intersection variants: Q has maximal cliques with unique edges, so a good MIS in Q would be a strong stable set, and a nonedge-covering family of such MIS would already imply normality. The exact counterexample above is not ∩-weakly triangle.

Scoped searches through 2026-12-01 for triangle/weakly triangle versus normal graph counterexamples returned the original open-question paper and unrelated geometric-triangle results, plus the 2020/2021 disproof of the normal graph conjecture (a different forbidden-induced-subgraph statement). They did not identify this containment counterexample. No definitive external novelty claim or verified-count increment until independent source and mathematical reviews. The earlier theorem that normal graphs may contain imperfect induced subgraphs is not the same question.
