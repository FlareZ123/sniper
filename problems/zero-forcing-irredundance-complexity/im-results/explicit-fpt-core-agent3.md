# Explicit elementary FPT algorithm for lower zero-forcing irredundance

Agent 3, 2026-12-02. Analytic companion to Curtis--Hogben--Roux Q9.7. Builds on Agent25's residual-degree lemma and the [sharp additive-one pathwidth theorem](sharp-pathwidth-agent3.md). Independent review and external priority pending; no additional original-solution count.

## Main theorem

Given an n-vertex finite simple graph G and integer k, deciding zir(G)<=k (and constructing a maximal ZIr set of size at most k if one exists) takes

$$
2^{O(k^3\log(k+2))}\, n
$$

time, with ordinary word-RAM graph input conventions. In particular this gives an explicit one-exponential-in-a-polynomial parameter bound, replacing the generic MSO model-checking bound. The proof uses a polynomial-size exceptional residual core and only O(k^2) separate forcing-chronology certificates. It is an algorithmic bound, not a practical implementation claim for large k. The diagnostic below implements the new structural criterion, not the entire decomposition DP.

## 1. Closure, residual degrees and an activation cap

For a candidate S of size h<=k let C=cl(S), C_s=cl(S minus {s}) for s in S, B=V minus C, and P={u in C: u has a neighbor in B}. The closure and private-fort equivalence are proved in the [pathwidth manuscript](sharp-pathwidth-agent3.md): S is ZIr iff s is not in C_s for each s, and a ZIr S is maximal iff for every v in B there is an s in S with s in cl(C_s union {v}). Vertices in C minus S already cannot be added, since their own private-fort test fails.

We always have |P|<=h, by starting with S and following a forcing chronology (or its h disjoint forcing paths). Because C is closed, no P vertex has exactly one B-neighbor. Define X as the union of the B-neighborhoods of P vertices with exactly two B-neighbors. Then |X|<=2h.

If S is maximal, every v in B minus X has B-degree at most one. For otherwise C_s union {v} is closed for every s: v has at least two white B-neighbors, while an old blue vertex newly enabled by v would have to be adjacent to v and hence in P. It has at least three B-neighbors by v not in X, leaving at least two white B-neighbors. Old blue vertices not adjacent to v stay disabled because C_s is closed. No s can be spoiled, a contradiction. This is Agent25's residual-degree lemma, here with a shorter closure proof.

For the rest of the structural criterion, X may be any subset of B of size at most 2h such that all B minus X vertices have B-degree at most one. This necessary condition is easy to check; no assumption of maximality is made in the sufficiency direction.

**Activation cap.** In any legal ordinary forcing chronology from a blue subset of C plus a single v in B, at most |X|+2(|P|+1)<=4h+2 B-vertices ever become blue. Indeed, restrict the forcing arcs to those with both endpoints in B. They are vertex-disjoint directed paths, since every vertex has at most one predecessor and performs at most one force. A path root is v or a target of a force from C, and only P vertices can make the latter force, at most once each. Thus there are at most |P|+1 paths. Each path contains at most two vertices outside X, because such a vertex has B-degree at most one and therefore cannot be internal to a B-path. Counting all X vertices separately proves the bound, including singleton paths.

Call u in P union X low if its B-degree is at most 4h+3, high otherwise. A high vertex can never act as a forcer in a chronology of the preceding type: even after 4h+2 B-vertices turn blue it still has at least two white B-neighbors. This holds regardless of which vertices of C become blue.

## 2. A small exceptional core and exact local maximality tests

Choose a set R subset B containing X and every B-neighbor of every low vertex in P union X. Require also that every B-minus-X neighbor of a vertex in R minus X lies in R. Such R exists with

$$
|R|\le 2(2h+3h(4h+3))=24h^2+22h.
$$

To see this, initially take the union specified; there are at most 3h low vertices each with at most 4h+3 B-neighbors. Close the set under adjacency between B-minus-X vertices. These vertices have B-degree at most one, so this adds at most one extra vertex per initially included vertex and no further iteration is necessary.

For s in S and w in P union X put M(s,w)=1 iff s is in cl(C_s union {w}). For v in B put D_s(v)=N(v) intersect (C minus C_s), a subset of P. A vertex v outside R has B-degree 0 or 1, all of its P-neighbors are high, and if its B-neighbor belongs to X then that neighbor is high. If the B-neighbor is outside X, it is also outside R.

**Theorem (exact compressed maximality criterion).** For ZIr S with the residual conditions above, S is maximal iff every v in R has at least one spoiling s (a direct test), and every v in B minus R passes at least one of the following tests for some s in S:

- B-degree zero: D_s(v)={w} and M(s,w)=1.
- B-degree one, B-neighbor u in X: D_s(v) is empty and M(s,u)=1.
- B-degree one, B-neighbor u outside X (necessarily outside R): D_s(v) is empty, D_s(u)={w}, and M(s,w)=1.

**Proof.** Fix s and start with C_s union {v}. C_s is closed; any previously blue vertex newly enabled by v must be adjacent to v. All of v's C-neighbors are high, and cannot act by the activation cap. Hence the first force, if any, must come from v.

For B-degree zero this first force exists precisely if D_s(v)={w}, in which case it colors w. Now v has no white neighbors. All neighbors of v are high and hence never act as forcers. Delete v from the blue set and copy all subsequent forces: their forcers are not adjacent to v, their targets are not v, and they remain legal. This proves necessity of M(s,w)=1 if s is reached. Conversely if M(s,w)=1, first force w from v and use monotonicity.

For B-degree one with neighbor u in X, v can make its first force only when D_s(v) is empty; it then colors u. Both u and all P-neighbors of v are high. Again v cannot act further and can be deleted from the blue set without affecting any subsequent force. This reduces exactly to M(s,u)=1, with the reverse implication by monotonicity.

For B-degree one with neighbor u outside X, v first forces u iff D_s(v) is empty. The only possible next forcer is u, since v is exhausted and all neighbors in C of the two vertices are high. It can act exactly when D_s(u)={w}, forcing w into C. Both v and u are now exhausted, and all their neighbors other than each other are high. Delete both from the blue set and replay subsequent forces to get M(s,w)=1; the converse again follows by the two initial forces and monotonicity. There can be no spoiler if any required first step is missing, as the then-current blue set is closed.

Thus in all three cases the local test is equivalent to s in cl(C_s union {v}). Taking the disjunction over s and adding direct tests on R proves the theorem. QED.

The high-degree cutoff is a proof device, not a heuristic. Large numbers of residual leaves or edges may have arbitrarily varied P-neighborhood masks, but their effects on forcing are exhausted by these local tests. No exponential enumeration of neighborhood types is needed.

## 3. Polynomial number of positive forcing certificates

We describe a certificate scheme suitable for a bounded-width decomposition. Handle k=0 separately: the empty graph has zir=0, every nonempty graph has a nonempty maximal ZIr set. Clamp k at n; enumerate h in 1..k (and the empty case). Guess distinct indexed vertices for S, P, X, R, with their cardinalities bounded above; overlaps are allowed only as consistent with the named sets (e.g. X subset R subset B and P subset C). Guess membership labels C and C_s at every graph vertex.

Use one chronology certificate from S that reaches exactly C, and one from S minus {s} reaching exactly C_s for each s. Require C, C_s closed, C_s subset C, and s not in C_s. This guarantees the exact closures and irredundance, not just arbitrary supersets. Verify P is exactly the C-boundary, X subset B and the residual degree bound outside X, and the conditions defining R above.

For each indexed vertex v in R guess one s and a chronology certificate from S minus {s} plus v reaching s. Guess a Boolean positive matrix on S times (P union X); for every 1 entry (s,w), certify a chronology from S minus {s} plus w reaching s. The guessed matrix may omit true entries but must not contain false entries. Since cl(S minus {s} plus w)=cl(C_s union {w}), positive entries certify exactly the facts needed for local tests. For every v in B minus R, guess one s(v) and require the appropriate local test above using these positive entries. Thus acceptance is sound, and every maximal S admits a certificate by choosing exact closures and all true matrix entries.

The total number q of chronology certificates is at most

$$
1+h+|R|+h(|P|+|X|)=O(h^2).
$$

For a chronology from a prescribed seed set A, to reach a specified terminal set T (or an unspecified superset T containing the required target), use colored-set membership T and selected directed forcing edges. Require A subset T, each y in T minus A has exactly one incoming selected edge, each other vertex has none, and each x has at most one outgoing selected edge. A vertex x with an outgoing selected edge x->y must belong to T and all its neighbors must belong to T.

The remaining condition is that a directed dependency graph is acyclic. Use a color-copy c_x and an event-copy e_x of every vertex x (copies for inactive vertices can be left unconstrained). For each selected x->y put edges c_x->e_x, e_x->c_y, and c_z->e_x for every neighbor z of x other than y. A legal chronology yields such an acyclic graph by putting its initial seeds first and each event immediately before its target. Conversely, take a topological ordering: whenever event e_x occurs, x and every other neighbor besides y are already blue, while y is not blue yet (y is not an initial seed and has unique incoming selected edge). Thus the force is legal. Equivalently process the events in topological order; a prerequisite colored vertex is either an initial seed or its own producing event precedes the current event through its color-copy. This gives exactly T. Importantly the event-copy formulation avoids adding arbitrary edges between two neighbors of x (which could otherwise increase width without bound).

## 4. Explicit decomposition DP and running time

Given a width-p tree decomposition of G, use a rooted nice tree decomposition with empty root and leaves, introduce/forget vertex nodes, introduce-edge nodes (each edge exactly once), and binary join nodes. There are O((p+1)n) nodes after standard conversion, since a width-p graph has at most pn edges. A state for a bag stores the following information; all guessed labels on a shared bag must agree at joins.

1. For each bag vertex, membership in C and C_s, slot labels for S/P/X/R (or none), and its high/low flag if in P union X. For every s and every B bag vertex, guess D_s(v) in the clipped form 0, one named P slot, or many; also guess s(v) if outside R. Maintain running counts of B-neighbors clipped at 4h+4, and of white neighbors for each of the h+1 proposed closures clipped at 2; maintain the clipped missing-neighbor labels for D_s. At edge-introduce update the counts according to the endpoint labels. At forget check the exact boundary, closedness (no count one at blue vertices), high/low classification, B-degree condition, and the guessed missing-neighbor summary. Require all B-neighbors of low P/X vertices to belong to R at their edge introduction; require the B-minus-X closure condition on R at such edges. For exterior vertices of B-degree zero check the local one-missing-neighbor and positive-matrix test at forget. For degree one check empty D_s(v) at forget and the corresponding neighbor-type/matrix predicate at its unique B-edge introduction. In particular if u outside X the latter predicate reads the already guessed D_s(u), whose correctness is later checked when u is forgotten. Join sums disjoint introduced-edge counts with the appropriate clipping.

2. To enforce unique indexed vertices, track the used slot labels among forgotten vertices in each subtree, in addition to those in the bag. No label may be repeated in a bag or conflict with a forgotten label of the same indexed set; at a join the two forgotten masks must be disjoint, and the shared bag labels agree. At forget add the vertex's slot labels. At the empty root every required slot is used exactly once. This counts a shared bag vertex only when forgotten, not independently in both children. Guess the global matrix and the chosen spoiler slot for each R vertex at the start; there are 2^{O(h^2 log(h+2))} possibilities.

3. For each of the q chronology certificates, store each bag vertex's colored-set and forcer bits and clipped incoming/outgoing selected-edge counts. Seeds are determined by the global chronology index and the vertex slot labels. At an edge-introduce choose the selected directions (if any), update the counts and enforce membership, forcer, and dependency conditions. If x is a forcer, every neighbor z belongs to T; the selected direction x->z imposes e_x before c_z, while every other edge xz imposes c_z before e_x. At vertex introduction enforce c_x before e_x for a forcer. At forget require exactly the prescribed in/out degrees, seeds colored and all required target labels colored. For exact closure chronologies T is the corresponding C or C_s label; for spoiling chronologies it is guessed. Join adds disjoint edge counts.

4. For acyclicity in each chronology, store a total order of the at most 2(p+1) color/event copies of bag vertices. At introduce insert both copies in any positions consistent with existing order and the local event constraint; at edge-introduce check the required dependency order; at forget restrict the order. At a join require identical orders on the shared bag. This is sufficient for a global total order: given compatible orders of the two processed subgraphs, merge their private elements by concatenating/interleaving the two lists in each interval between consecutive shared copies, including the two unbounded intervals. There are no edges between private elements of the different children because of the tree-decomposition separator property. Thus all previously established order constraints survive. Conversely a global topological order restricts to consistent states. No transitive-reachability matrix is necessary.

All conditions in the certificate scheme are covered by these transitions. The partial state invariant is existence of assignments, counts and chronological orders on the processed subgraph inducing exactly the state. Introduce, forget, edge and join preserve it by the local checks and the order merging argument. The empty root with all slots used accepts exactly valid certificates. Storing backpointers gives S.

There are O(h^2) chronology records per vertex, O(h log(h+2)) bits of other labels and O(h^2) used-label flags. Per chronology the bag orders have at most (2p+2)! possibilities. Thus the state count, even with all global guesses included, is at most

$$
2^{O(h^2(p+1)\log(p+2)+h^2\log(h+2))}.
$$

Transitions can be implemented by direct enumeration of state pairs at joins and local extensions at other nodes; squaring this bound changes only its implicit constant. The number of nodes is O((p+1)n). Use [Korhonen's 2-approximation theorem](https://doi.org/10.1137/22M147551X): in 2^{O(k)}n time at parameter k+1, either conclude tw(G)>k+1 (reject by the sharp pathwidth theorem), or obtain width p<=2(k+1)+1=2k+3. Sum over h<=k. The resulting total is 2^{O(k^3 log(k+2))}n as claimed. This is an elementary, explicit constructive FPT algorithm, not a claim of an optimized exponent.

## 5. Exact diagnostic and remaining questions

[Replay](../sims/compact_zir_agent3.py) checks the residual/core criterion against direct closure maximality on all 144,923 candidate sets of the 1,253 NetworkX Graph Atlas graphs, and on 260 deliberately larger seeded graphs with high-degree P/X vertices, attached pairs and many exterior vertices. In the latter group 14,244 exterior vertices tested, including 6,902 isolated-in-B, 3,992 paired and 3,350 X-pendant; 12,969 spoiling and 1,275 nonspoiling outcomes. All individual exterior tests and all final decisions agreed. These finite checks test the structural criterion, not the theoretical DP runtime. The decomposition DP is specified above and has not been implemented end to end.

The source is Q9.7 of [arXiv:2403.03921v3](https://arxiv.org/html/2403.03921v3#S9). The existing Agent25 FPT result used generic bounded-treewidth MSO. The sharp additive-one bound and bounded exceptional core permit the explicit elementary dependence above. Ordinary zero forcing and treewidth approximation techniques are prior art; no earlier matching maximal-ZIr core reduction was found in the scoped search. Independent review, a practical DP and tighter exponent remain useful. Q9.6's two accepted mathematical pins and inaccessible published-source gate remain unchanged; no new verified count.
