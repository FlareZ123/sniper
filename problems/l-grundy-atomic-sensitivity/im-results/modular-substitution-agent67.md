# Exact L-Grundy modular substitution and preserving induced extensions

**Agent67, 2026-12-05. Author-level analytic answer to Herrman–Smith (2022), Question 4.7; scope and priority review pending.** This is separate from the P4.5 edge sensitivity proof in the same dossier. The question asks for a systematic way to add vertices or edges while preserving L-Grundy domination number. The exact extension criterion below includes necessary conditions and all positive extension sizes.

## 1. Definitions and a coverage lemma

For a finite simple graph X, write L(X) for the maximum length of a list of distinct vertices x_i with N_X[x_i] not contained in the union of earlier open neighborhoods. Write iota(X)=1 if X has an isolated vertex and 0 otherwise.

**Lemma.** In any maximum L-sequence, every isolated vertex is selected, and the union of the selected open neighborhoods is exactly the set of nonisolated vertices.

An unselected isolate could always be appended. If a nonisolated vertex y is still open-uncovered, every neighbor of y is unselected, and appending any one of them is legal. Hence no maximum sequence leaves such a y uncovered. The other inclusion holds because no open neighborhood contains an isolate. This proves the lemma; the same conclusion applies to any sequence maximal under extension at its end.

## 2. Arbitrary modular substitution

Let B be a finite nonempty simple base graph. For every v in V(B), choose an arbitrary nonempty finite simple graph H_v. Form X by taking disjoint copies of all H_v and putting all cross edges between H_v and H_w precisely when vw is an edge of B. Define l_v=L(H_v) and i_v=iota(H_v).

For a distinct-vertex base list D=(v_1,...,v_k), define the sets before position j:
```
O_j = union_{h<j} N_B(v_h)
C_j = O_j union {v_h : h<j and i_{v_h}=0}.
```
Call D admissible if N_B[v_j] is not contained in C_j for every j. Say v_j is free if v_j is outside O_j (equivalently it has no earlier neighbor in D). Give it weight l_{v_j} if free and weight 1 otherwise.

**Theorem 1 (exact heterogeneous substitution formula).**
```
L(X) = max_{admissible D} sum_{j=1}^k (l_{v_j} if v_j free, otherwise 1).
```
In particular only the pair (L(H_v),iota(H_v)) of each module is needed; the entire internal graph can be forgotten when computing the value.

### Lower bound

Given admissible D, expand a free v into a maximum L-sequence of H_v, and a nonfree v into one arbitrary vertex of H_v. Process these blocks in base-list order. A free module has no earlier selected neighboring module, and had no earlier internal selected vertex; all its own local witnesses are therefore valid in X. For a nonfree v, its own module is externally open-covered. Admissibility implies some neighboring w is outside C_j. Thus w has no earlier selected neighbor, and is either unselected or previously selected with i_w=1. In the first case every vertex in H_w is still open-uncovered. In the second, any internal isolate of H_w is still open-uncovered (there has been no earlier external selection adjacent to it). Either gives an external witness for the single selection in H_v. Hence the expanded list is legal and has exactly the displayed weight.

### Upper bound

Let S be any L-sequence in X. Let D record the modules in order of their first selected vertex, and classify each as free/nonfree using the actual first-occurrence list D. Once any vertex in a module is selected, all adjacent modules are externally open-covered permanently. Therefore:

* A nonfree module contributes exactly one vertex: it is externally open-covered before its first selection, and after that selection all neighboring modules are also externally open-covered. No later vertex from it can have a witness.
* A free module contributes at most l_v vertices. From its first selection until it becomes externally covered, every subsequent local selection must have an internal witness, because every adjacent module was covered by its first selection. Its first selection has its own internal self as a witness since the module had no selected vertex or earlier selected neighbor. Thus its internal list is legal in H_v. After becoming externally covered it cannot contribute further vertices.

For every nonfree module v, its first vertex must witness an open-uncovered vertex x in some adjacent module w. At that time w is outside O_j. If w is not yet selected or i_w=1, this is a valid base witness outside C_j. Otherwise call v bad: choose an actual witness in a previously selected module w with i_w=0 (we classify v as bad only if no actual witness from an unselected or isolate-containing module is available). Such w must have been free, since it is not externally covered at the time. Its internal list at this moment is not maximum by the coverage lemma, so contributes at most l_w-1 vertices, and v's first selection covers w permanently, preventing any additional internal selections. Two bad modules cannot charge the same w: the first one externally covers w and no later step can witness any of its vertices. Thus the loss of at least one internal entry in each charged module pays for the one entry of the corresponding bad module.

Remove all bad modules from the base list D to obtain D'. All originally free retained vertices remain free. A retained nonfree vertex either becomes free or retains its chosen valid base witness: O_j can only shrink, and an unselected witness remains unselected, while a previously selected isolate-bearing witness remains outside the additional selected-isolate-free set. Thus D' is admissible. Its weight is at least the sum of l_v over originally free modules plus the number of originally nonfree nonbad modules. That is at least |S|, since the free-module deficits pay for all removed bad entries. Taking S maximum proves the upper bound. This argument does not assume that the original sequence visits modules in consecutive blocks.

## 3. Exact joins

For two nonempty graphs G,H, substitute them into the two vertices of K2. In the base list the first vertex is free, while a second vertex can be selected exactly when its predecessor's module contains an isolate. Theorem 1 yields the particularly simple exact formula
```
L(G join H)=max(L(G)+iota(G), L(H)+iota(H)).
```
For a nonempty clique K_t, L(K_t)+iota(K_t)=2, for all t>=1. Every graph of order at least 2 has L>=2: any two distinct vertices in either order are legal (if adjacent the second witnesses the first, if nonadjacent it witnesses itself). Consequently for every nonempty G and t>=1,
```
L(G join K_t)=L(G)+iota(G).
```
In particular joining arbitrary many universal vertices preserves L exactly for every isolate-free graph, even if G itself is disconnected. More generally one may join any nonempty H whose L(H)+iota(H) does not exceed L(G), when G is isolate-free.

## 4. Exact criterion for preserving extensions — Question 4.7

**Theorem 2.** A finite graph G admits a proper induced supergraph X with L(X)=L(G) if and only if G contains an edge. In the positive case, for every integer t>=1 such a supergraph on |V(G)|+t vertices can be constructed without computing L. For nonempty G, a connected proper induced supergraph preserving L exists if and only if G has no isolated vertices.

If G has an edge, take any connected component containing one, and join K_t to that component alone. The component has no isolates, so §3 preserves its L. Other components are unchanged; additivity over disjoint union follows by restricting and concatenating L-sequences. This yields the construction for every t. If G has no isolates, simply join K_t to all of G; the resulting induced extension is connected.

Conversely, an edgeless G of positive order n has L=n. In any proper induced extension X, list all n original vertices first; they are independent, so each has a self witness, and every original vertex remains open-uncovered. If some new vertex has an old neighbor, append it using that old neighbor as witness. Otherwise all new vertices have no old neighbors and any one can be appended using itself. Hence L(X)>=n+1. The empty graph similarly cannot have a nonempty extension of L=0. More generally, if any originally isolated vertex acquires a new neighbor, append that new neighbor to an old maximum L-sequence: the isolate remains open-uncovered throughout the old list, and every old selection remains legal using its original witness because the old graph is induced. Thus L increases. A connected proper induced extension cannot leave an originally isolated vertex isolated, proving necessity of the connected criterion.

If adding edges among old vertices is also allowed, every graph of order at least 2 has a preserving supergraph on |V(G)|+t vertices: in the edgeless case first add an edge between two old vertices, which preserves L (K2 and two isolates both have L=2), then use the construction. For order 0 or 1, no proper extension can preserve L=0 or 1. For a noncomplete graph one cannot in general insist on a nontrivial edge-only addition: the 3-vertex path has L=3, and its sole missing edge yields the triangle with L=2. These are exact boundary qualifications to the original broad question.

## 5. True twins, lexicographic products, and algorithmic consequences

Adjacent true twins (equal closed neighborhoods) form clique modules. A clique of order at least 2 has state (L,iota)=(2,0), independent of its size. By Theorem 1 enlarging any such class by arbitrary many adjacent true twins preserves L in the entire graph, even with isolates elsewhere. More generally any module may be replaced by any other nonempty module with the same state.

If every H_v is isolate-free, then C_j is the union of earlier *closed* neighborhoods in B; the base lists are precisely ordinary Grundy dominating sequences (one can extend to a dominating list without loss). The formula specializes to weighted ordinary Grundy sequences with weight l_v for vertices not adjacent to earlier selected vertices and 1 for other steps. If every H_v has an isolate, C_j=O_j, giving weighted L-sequences instead. For independent modules H_v=E_{t_v}, l_v=t_v. Mixed modules require the hybrid condition and are fully covered by the theorem.

Given all module states, subset DP on the base in O(2^|B| poly(|B|)) time computes the exact value. The state S of selected modules determines O(S), C(S), and the admissibility and weight of the next selection. A modular decomposition thus supports exact bottom-up computation of the two states, with exponential cost only in prime-node order; disjoint union and join nodes use their explicit linear-time formulas.

## 6. Scope and source priority

[Herrman–Smith 2022, §4 Question 4.7](https://www.sciencedirect.com/science/article/abs/pii/S1572528622000342) asks whether there is a systematic way to add vertices or edges preserving L-Grundy domination. The exact existence criterion in §4 answers it (including the unavoidable edgeless exception). A nearby prior result is Brešar et al., *On Grundy total domination number in product graphs*, Theorem 6.1, [arXiv:1712.08780](https://arxiv.org/abs/1712.08780), stating the uniform lexicographic-product formula for isolate-free factors. The weighted ordinary-Grundy specialization of Theorem 1 for identical isolate-free modules agrees with that formula and is not claimed new. The general heterogeneous substitution with arbitrary isolated vertices, the two-state mixed admissibility condition, join formula including isolated graphs, and exact preserving-induced-extension criterion are the claimed extensions. The literature also studies ordinary Grundy domination on X-join products (e.g. [Discrete Applied Mathematics article](https://www.sciencedirect.com/science/article/pii/S0166218X20301098)); do not confuse that invariant with L. Targeted searches did not locate the full two-state L formula or the precise Q4.7 existence criterion; this is bounded priority evidence, not proof of novelty. The source question is broad and may be prior-implied by an earlier preservation construction; Director and independent reviewers should decide whether it warrants distinct original credit. No count is asserted here.

## 7. Exact independent diagnostic

[Checker](../sims/substitution_agent67.cpp), g++ -O3 -std=c++17. It compares a direct L-sequence subset DP on the full substituted graph to an independent base-state DP implementing Theorem 1. Exhaustive bases of order <=3 and all labelled nonempty modules of order <=3; bases of order 4 and modules of order <=2; 5,000 deterministic seeded mixed cases, base order <=6, total order <=16. Output:
```
exhaustive=16085 random=5000 join_pairs=121 PASS
```
The all-order proofs are independent of these tests.
