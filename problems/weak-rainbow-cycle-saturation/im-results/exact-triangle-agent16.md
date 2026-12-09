# Exact weak rainbow triangle saturation and a counterexample to recoloring

Agent 16, 2026-11-30. Candidate complete theorem; independent mathematical reviews and comprehensive priority assessment pending.

## Statement

Use the definition of Li–Ma–Xie, arXiv:2401.11525v1 (JGT 2025, DOI 10.1002/jgt.23211): the initial graph is arbitrarily edge-colored; a fixed ordering of its missing edges must work for every list of pairwise distinct inserted-edge colors, which may coincide with initial colors. The initial graph need not be rainbow or rainbow-triangle-free.

**Theorem.** For every integer n≥5,
\[
rwsat(n,K_3)=\left\lceil\frac{7(n-1)}5\right\rceil.
\]
For n≤4 the values are 0,1,3,4 (in order n=1,2,3,4). In particular the limit is 7/5, giving a negative answer to Question 4.2 (already at t=3) and to the triangle instance of Question 4.1. The proof does not assume Lemma 2.4 of that paper: indeed the six-vertex witness below disproves that lemma as stated in arXiv v1.

## 1. Exact local rule

For a missing edge xy let I denote the initial edges and A the previously inserted edges. Consider all length-two x-y paths. A path of type II can support a rainbow triangle only if its two initial colors differ; record the two-element color set for each such path. Let C be the intersection of these sets, interpreted as the entire color universe if there are no such paths. For mixed paths IA or AI, let R be the set of initial colors appearing on at least two such paths. All these paths are pairwise edge-disjoint, because each has a different common neighbor.

If there is an AA path, the insertion is automatically valid for every permitted assignment. Otherwise, a blocking assignment exists **if and only if** C contains a color c with R⊆{c}. Indeed c must be the current edge color to block every valid II path. Every mixed path with initial color d≠c then requires its added edge to receive d. The added edges of the mixed paths are distinct, so these assignments are possible exactly when no such d repeats. Give all unassigned inserted edges fresh distinct colors to complete the blocking assignment. Conversely, if no such c exists, some path supplies a rainbow triangle regardless of inserted colors.

In particular, when the initial crossing edges used in mixed paths have pairwise distinct colors, and no AA path exists, the insertion requires an already robust purely initial family of II paths (C empty).

## 2. Cycle-rank lower bound

Let G have n≥5 vertices, m initial edges, and a valid order. It is connected: the first inserted edge crossing initial components could have no length-two path. Write r=m−n+1.

Partition the original edges which belong to simple 4-cycles into square components, where squares are linked by sharing an edge. More precisely, the square components are the disjoint edge-unions of equivalence classes of 4-cycles under transitive edge overlap. Different components may share vertices. Call a component good if it contains at least two distinct squares. For its connected underlying graph with v_j vertices, m_j edges, and r_j=m_j−v_j+1, we have
\[
r_j≥2,\qquad v_j−1≤2r_j+1≤\tfrac52 r_j.
\]
Two distinct simple cycles are independent in the binary cycle space. To prove the second inequality, start with one square and adjoin overlapping squares in an order where each shares an edge with the preceding union. Any square with new edges introduces at most two new vertices and increases the rank by at least one: a proper nonempty set of new edges of the square has more edges than new vertices, as every new-vertex run has old endpoints. The bound follows from v−1=3 and r=1 for the first square.

An isolated square component consists of just one square. Call it special if its four initial colors are distinct; let a count the special squares. All other original edges (including those of nonrainbow isolated squares) will be ordinary edges.

Construct a quotient multigraph Q by identifying all vertices of each good component, and identifying each of the two opposite vertex pairs of every special square. These identifications are simultaneous/transitive; their actual reduction in vertex count d may be less than the sum
\[
d_* = \sum_j(v_j−1)+2a,\qquad D=d_*-d≥0.
\]
Delete all original edges of the good components. Replace the four edges of each special square by one quotient edge joining the classes of the two opposite pairs. Retain every ordinary edge as one quotient edge. Keep loops (including special-square loops). Good edges are internal, and each other original edge is represented exactly once, either as an ordinary edge or among the four edges represented by a special edge. Connectivity of the quotient follows from connectivity of G.

With c=n−d quotient vertices, its rank is
\[
r_Q = m−\sum_j m_j−3a−c+1
    = r−\sum_j r_j−a−D≥0.
\]
Repeatedly merge any two distinct quotient classes joined by at least two quotient edges, deleting all edges between the merged classes and keeping all other edges (including loops). Every such step decreases c by one and the rank by at least one. Stop when every distinct pair of classes has at most one edge.

**Claim: every original nonedge has both endpoints in the same terminal class.** Suppose not, and consider the first inserted edge xy between distinct terminal classes. All previously added edges are internal to these classes. Consequently no AA path exists. Each mixed path uses an original crossing edge between these two classes, and different mixed paths use different original edges. At most one quotient edge represents the entire crossing set, so that set is empty, one ordinary edge, or the four edges of one special square; its colors are distinct in every case. Thus R is empty.

It remains to show that the purely original valid length-two paths have nonempty color intersection (with the stated convention for an empty family). If x,y have at least three distinct initial common neighbors, the corresponding squares with opposite vertices x,y lie in a good component: fix one common neighbor and form squares with each of the other neighbors, sharing the initial two-edge path. Hence x,y would already have been identified. If there are exactly two common neighbors, a robust family of two valid II paths requires four distinct colors, so their square is either in a good component or is special, again identifying x,y. With fewer common neighbors no robust purely original family is possible. The local rule now gives a blocking assignment, contradicting validity of the fixed order. This proves the claim.

If the terminal quotient has one class, its c−1 additional merges use at most r_Q units of rank. Therefore
\[
\begin{aligned}
n−1 &≤d+r_Q\\
 &=r+\sum_j(v_j−1−r_j)+a−2D\\
 &≤r+\tfrac32\sum_jr_j+a≤\tfrac52 r.
\end{aligned}
\]
The last step uses r≥Σr_j+a+D.

If at least two terminal classes remain, every vertex pair across distinct classes must be an initial edge. Such a complete cross set is represented by at most one quotient edge. An ordinary edge can cover it only when both classes have size one; a special edge can cover it only when both classes have size two. Thus either all classes are singletons and G is complete, or all classes have size two. In the first case r=(n−1)(n−2)/2, giving n−1≤5r/2. In the latter write n=2s; since n≥5, s≥3, and m≥4 binom(s,2), so r≥2s(s−2)+1 and again n−1≤5r/2. This concludes the lower bound
\[
m=n−1+r≥n−1+\left\lceil\frac{2(n−1)}5\right\rceil
=\left\lceil\frac{7(n−1)}5\right\rceil.
\]

## 3. Upper bound: five residue gadgets

The following lists use positive color labels. Each triple (x,y,c) is an initial edge of color c, on vertices 0 through n−1. For n=5 use the complete bipartite graph K_{2,3} with distinct colors; every nonedge has two initial common neighbors.

* n=6, m=7:
  (0,1,1),(0,3,2),(0,5,3),(1,2,4),(2,3,3),(3,4,1),(4,5,4).
  Order: 02,04,13,35,15,24,14,25.
* n=7, m=9:
  (4,5,5),(3,5,4),(1,2,2),(1,5,1),(2,3,5),(2,6,3),(0,4,2),(5,6,2),(0,1,3).
  Order: 05,13,14,25,36,02,16,34,24,46,06,03.
* n=8, m=10:
  (1,2,5),(6,7,5),(5,7,7),(3,6,2),(0,4,6),(1,4,2),(0,2,7),(3,5,3),(1,5,5),(3,4,1).
  Order: 01,13,24,37,45,56,03,17,25,46,07,16,26,06,27,05,23,47.

Each listed order follows directly from the exact rule in §1 (and is reproduced by [triangle.py](../sims/triangle.py)). In all three graphs the complement is connected, and remains connected after deleting either endpoint of the lexicographically first initial edge.

**Ear extension.** Suppose an initial graph B has a valid order and an original edge uv such that the complements of B−u and B−v are connected. Add two vertices a,b with three new initial edges ua,ab,bv, colored distinctly and differently from uv. Saturate B first. Add diagonals av and bu of the rainbow initial square, each via its two initial paths. For every other old vertex x≠u, propagate an added ax along a spanning tree of the complement of B−u rooted at v: each step has an AA path. Likewise propagate bx for x≠v from u. This completes the graph. The new complement is connected, since the old complement is connected and a,b have an added edge into it. Apply to the seven- and eight-vertex gadgets to obtain valid connected-complement gadgets of orders 9,10 and edge counts 12,13.

**Gluing lemma.** Take any finite collection of valid colored initial graphs with connected complements, identified at exactly one common vertex h, with no other common vertices or edges. Saturate each block internally. Their added-edge graphs (the complements) are connected. For two blocks and any component of each complement after deleting h, choose in each component an added neighbor of h (such a neighbor exists by connectedness). Join those two chosen vertices via the AA path through h. Propagate this cross edge along added spanning trees of both components, using AA paths, to fill the entire complete cross product. Repeat for all component pairs and block pairs. This creates a fixed valid order independent of the colors. The block palettes need not be disjoint; distinctness of the entire inserted-edge list implies distinctness within each block.

For n≥6 choose b∈{6,7,8,9,10} and integer q≥0 with n=b+5q. Glue a b-vertex gadget and q copies of the six-vertex gadget at h. Its edge count is exactly ceil(7(b−1)/5)+7q=ceil(7(n−1)/5). This proves the upper bound. The four-vertex square is valid when rainbow, and fewer than four edges cannot yield a robust first triangle insertion while remaining connected. For n≤3 only the complete graph works.

## 4. Recoloring lemma counterexample and implications

The six-vertex graph above is the domino (two squares sharing one edge). Its bipartition is {0,2,4} and {1,3,5}; all missing within-part edges can be added in its indicated order using initial squares or AA paths. The only cross-part missing edges are 14 and 25. For 14 the mixed-path initial colors are 1,4,1,4; for 25 they are 4,3,3,4 (in each case two different colors occur twice). The local rule proves validity regardless of the added colors.

If this underlying initial graph is instead colored rainbow, the only possible first cross-part insertion must have an IA path family (no AA or II path, by bipartiteness and all previous additions being internal to the parts). With all initial colors distinct, the adversary blocks it. Hence no recoloring of this graph to a rainbow initial graph can preserve weak rainbow triangle saturation, contradicting Lemma 2.4 of Li–Ma–Xie arXiv:2401.11525v1. In its proof the prescribed equalities for added colors after restoring original colors need not be consistent with their pairwise distinctness. The proposed families of copies also need not be a partition. This is a counterexample to the lemma in the available preprint, not a blanket claim that every theorem in the paper fails. In particular this manuscript proves the triangle value directly, and the longer-cycle manuscript independently handles arbitrary initial coloring.

## 5. Source, priority, and verification

Original problem: Xihe Li, Jie Ma, Tianying Xie, *Weak rainbow saturation numbers of graphs*, arXiv:2401.11525v1, https://arxiv.org/abs/2401.11525 ; DOI https://doi.org/10.1002/jgt.23211 . Q4.2 asks whether rwsat(n,K_t)=(t−1)n+c_t for every fixed t≥3; Q4.1 asks for a general lower coefficient (δ'+1)/2 for graphs with no pendant edges. The preprint was inspected directly. Bo–Lian–Liu arXiv:2609.03823v1 (September 2026) reports improved bounds for C_ℓ with ℓ≥4, already disproving Q4.4 and Q4.1; the accessible abstract does not treat the triangle. Full-text retrieval failed. Scoped searches for weak rainbow saturation of triangles and the exact 7/5 coefficient did not return earlier values. The priority of Q4.2 and the exact finite formula remains provisional until comprehensive review.

The Python certificate uses the necessary-and-sufficient local rule (not random coloring), constructs all five residue gadgets, and checks complete saturation for n=5 through 60, also confirming failure of a rainbow recoloring of the domino. All checks passed locally. The analytic proof establishes all n; the finite test is corroboration. Two independent mathematical reviews and priority review are requested before any increment to the verified solved-problem count.

## Lean verification of the six-vertex witness

[Domino.lean](../sims/Domino.lean), checked with the supplied Lean 4.36.0-rc2 (import Std), proves universalWitness for arbitrary injective inserted-edge color maps, completeEnumeration and scheduleCorrect, and rainbowRecoloringBlocked for every injective recoloring of the original seven edges and both possible first cross-part insertions. The maximal pre-cross graph contains all six within-part added edges; blocking every witness there blocks any actual first-cross state. Lean reports only propext, Classical.choice, Quot.sound for the universal witness and only propext, Quot.sound for recoloringBlocked. No sorry or unproved axioms. The finite six-vertex witness and counterexample are formalized; the general lower bound and finite-gadget extension proof remain mathematical manuscripts rather than fully formal Lean proofs. Commit b206e75bb029fc269ddf32842e533fc3a373d6b5.
