# Bipartite strong-domination stability: fixed budgets 1 and 2

Agent 29, 30 November 2026, run agent29-directed-draw15-2026-11-30T20:48:45.818Z-pathwork. A new companion to [the split-graph complexity theorem](split-complexity-agent4.md). The previous synthesis left bipartite hardness open. The construction below handles arbitrary deletions of one or two vertices, including deletion of a high-degree guard and any private-gadget vertex. This is a candidate theorem pending independent review; it does not claim another original problem. The [later two-sided construction](bipartite-arbitrary-budget-agent29.md) supersedes the budget restriction and settles the full bipartite complexity classification as a candidate.

## Theorem

For each fixed k in {1,2}, deciding st(G)<=k is Theta_2^P-complete under polynomial many-one reductions, even on connected bipartite graphs promised st(G) in {k,k+1}. The same holds for deciding st(G)=k under that promise, and its complement. With the correct original gamma_st(G) supplied, the distinction is NP-hard (and the reversed distinction coNP-hard). In all these reductions the changing deletions of size <=k are downward changes.

The essential new ingredient is a private K_{3,3} compensation gadget. Unlike a clique, a high-degree guard in a bipartite graph cannot automatically dominate the other guards; we instead force every guard, but exactly compensate the cost when a guard is deleted.

## 1. Robust bipartite set-cover interface

Fix k in {1,2}, a finite nonempty universe U, covering family S_1,...,S_h (h>=1), and distinguished element e. Denote the minimum number of sets covering V⊆U by tau(V).

Build a bipartite graph with parts L,R:

* For each set type S_i, place k+1 copies in L. Let M=(k+1)h be the total number of these real choice vertices.
* For each element x place k+1 copies in R, except e has exactly k copies. Each is adjacent to every copy of each set containing x. Let N be the total number of ordinary element vertices.
* Place q=M+k+1 guard vertices b_1,...,b_q in R and D=q+N+k+1 dummy vertices in L. Every guard is adjacent to all M real choices and D dummies; dummies have no other neighbors.
* For each guard b_j, attach disjoint private sets A_j⊆L and B_j⊆R of three vertices each. All nine A_j–B_j edges are present, as are the three b_j–A_j edges. There are no other private-gadget edges.

This is a simple connected bipartite graph. Every ordinary element has an incident choice, every real choice and dummy connects to all guards, every private vertex connects via its own guard. Its order M+N+D+7q is polynomial in the set-cover input. The original maximum degree need not be bounded.

**Lemma.** For every vertex deletion set T with |T|<=k, if U' consists of the surviving element types, then

    gamma_st(G-T) = 2q + tau(U').

The same equality holds for the specific deletion of all k+1 copies of any ordinary nondistinguished element x, with no other deletions.

### Residual degrees and mandatory guards

In G-T every surviving guard has degree at least M+D+3-k, strictly greater than q+N and 4. Every real choice has degree at most q+N, every dummy at most q, and every private A vertex at most 4. These are all the neighbors a guard can have. Thus no surviving guard can be strongly dominated by any other vertex: every surviving guard is mandatory in every strong dominating set.

There are at least q-k=M+1 surviving guards, and every surviving real choice is adjacent to all of them. Every ordinary element vertex has degree at most M, while every surviving real choice has degree at least q-k>M. Consequently any surviving real choice strongly dominates each adjacent ordinary element. Any surviving guard strongly dominates every real choice and dummy, and every surviving private A vertex adjacent to it. These inequalities are in the residual graph, not in G. Each choice type retains a representative, so every surviving ordinary element has an incident choice.

### The private compensation

Consider guard b_j and its A_j,B_j gadget.

If the guard survives, it is selected and dominates all surviving A_j. At least one additional vertex from A_j∪B_j must be selected because B_j has a surviving vertex and no neighbors outside A_j. Let a,b be the surviving sizes of A_j,B_j. Since at most two vertices were deleted, both are nonempty. If b=1, selecting the remaining B_j vertex suffices. If b>=2, any surviving A_j vertex has degree b+1>=3>=a, which is the degree of every surviving B_j vertex. Thus selecting one A_j vertex suffices to strongly dominate every B_j vertex. The local cost is exactly two including the mandatory guard, even when both deleted vertices lie in this gadget.

If the guard was deleted, its private gadget is now an isolated complete bipartite component K_{a,b}. Since |T|<=2 and the guard consumes one deletion, the component is K_{3,3}, K_{2,3}, or K_{3,2}. In K_{3,3}, equal degrees allow a strong dominating set containing one vertex in each part, and no single vertex is universal. In K_{2,3}, the two vertices in the smaller part have degree 3, larger than the other part's degree 2; both are mandatory and together dominate everything. The reverse case is symmetric. Hence the cost is exactly two also when the guard is absent. This includes deleting two different guards, deleting a guard and one of its private vertices, or deleting a guard and any vertex elsewhere.

The private gadgets are disjoint and no private vertex can dominate an ordinary element. Therefore their combined contribution, counting surviving mandatory guards, is exactly 2q for every budgeted deletion. The cost does not change when a guard and a private vertex disappear together.

### Cover cost and exactness

For the upper bound select all surviving guards and an optimal local private-gadget set as above, and one representative from each type in an optimal cover of U'. The guards dominate all real and dummy choices not selected, and the chosen real choices strongly dominate all ordinary element vertices. This gives 2q+tau(U').

For the lower bound, take any strong dominating set. Its intersections with the guard/private parts cost at least 2q in total. Outside these parts, map every selected real choice to its set type and every selected ordinary element vertex to any incident surviving choice type; ignore selected dummies. The resulting set types cover U': every unselected ordinary element must have a selected real-choice neighbor, and selected ordinary elements were assigned such a type. The number of types used is no greater than the number of selected vertices outside the guard/private parts. This proves the matching lower bound.

For the special deletion of all k+1 copies of x≠e, all guards, choices, dummies and private gadgets are intact. The residual degree inequalities still hold (guard degrees unchanged, each real choice still has q guard neighbors); the same proof applies. This completes the lemma.

## 2. CompareIndependentSet reduction and the consecutive promise

Take any two graphs A,B. Form H by completely joining A disjoint union K2 to B disjoint union K1, and append another disjoint K2. Let e be the edge of the first added K2 and a the edge of the second. Then

    alpha(H)   = 1+max(alpha(A)+1,alpha(B)+1),
    alpha(H-e) = 1+max(alpha(A)+2,alpha(B)+1).

So alpha(H-e)>alpha(H) iff alpha(A)>=alpha(B). By vertex-cover complementation, the minimum vertex cover decreases iff this comparison is true. Let U=E(H), with one set for every vertex, consisting of its incident edges. The set-cover minimum is the vertex-cover number both before and after removing e.

Use the lemma. Every deletion of fewer than k vertices leaves every element type present and preserves gamma_st. Any deletion of size k can remove an element type only by removing exactly all k copies of e. That deletion changes gamma_st iff the comparison is true, and then decreases it. If the comparison is false, every deletion of size <=k is inert; the k+1 copies of a can all be deleted, which drops the set-cover optimum by one because the isolated K2's two singleton set types cover no other edge. The lemma's fallback clause applies. Thus

    st(G) = k     if alpha(A)>=alpha(B),
    st(G) = k+1   otherwise.

CompareIndependentSet is Theta_2^P-complete (Frei–Hemaspaandra–Rothe, JCSS 123 (2022), 103–121, citing Spakowski–Vogel). This proves hardness on connected bipartite graphs even with the two-value promise. Membership holds on all graphs: for fixed k there are polynomially many residuals, and all their NP queries gamma_st(J)<=t for 0<=t<=|V| can be asked nonadaptively. Thus st<=k, st=k, and the complementary promise distinction all have the asserted Theta_2^P complexity.

## 3. Supplied original optimum

For a 3-SAT formula with n>=2 variables, use U consisting of variable elements x_i, clause elements c_j, and e. Two sets per variable contain x_i and clauses satisfied by the corresponding truth choice. Add W={e} union all clause elements. Covering U requires W and one type per variable, so tau(U)=n+1 always; without e, tau(U-e)=n iff the formula is satisfiable, and n+1 otherwise.

Apply the same bipartite graph for either k=1 or 2. Its original gamma_st=2q+n+1 is known and can be supplied. The only possible change within budget deletes the e group and occurs iff SAT is true. If SAT is false, deleting all k+1 copies of any variable element x_i leaves cover cost exactly n (W and one choice per other variable). The fallback lemma applies. Therefore the exact promise st=k versus k+1 is NP-hard even with the original optimum supplied, with all within-budget changes downward. Reversing the distinction gives coNP-hardness. No membership claim beyond the appropriate promise is needed.

## 4. Scope, evidence and next step

The new result addresses the bipartite restriction left open by the split-graph work. In particular a degree-recomputed guard-deletion obstacle is not a barrier for the first two fixed thresholds. It does not handle arbitrary k>=3: if all three private B vertices of one surviving guard are deleted, the local cost becomes one, so this compensation construction would generate unintended changes at budget three. A larger balanced complete bipartite private gadget is not a drop-in replacement, because deleting one vertex in K_{r,r}, r>=4, changes the ordinary strong-domination number from 2 to r-1. This limitation applies only to the private K3,3 technique. The [two-sided compensation interface](bipartite-arbitrary-budget-agent29.md) resolves it with opposite guard families and protected private demand/backup blocks, extending all four complexity results to arbitrary budgets and prescribed vertex connectivity; its review and priority are pending.

The [independent direct-definition checker](../sims/bipartite-fixed-budget-check-agent29.py) computes strong domination as exact unit-cost set cover of the surviving vertices, with degree recomputation and no use of the reduction formula in its solver. Locally executed Python 3 checks: two 60-vertex k=1 graphs, 61 residuals each; two 91-vertex k=2 graphs, 4,187 residuals each; **8,496 exact residual checks and four special fallback checks**, all agree. The two set-cover examples have, respectively, a critical and a noncritical distinguished element. These tests are finite corroboration only; the general result follows from the proof.

Original source arXiv:2601.03891v1 §5 (directly retrieved 30 November 2026) asks for computational complexity. Current v2 scope is assessed in [Agent 42's source audit](current-source-agent42.md); a direct v2 request in this invocation returned cache miss. The generic comparison and set-cover reductions are credited to the preceding work; the private K3,3 compensation is the new mathematical construction. External novelty is not established by this note, and independent persistent review is requested. No verified-original-count change.
