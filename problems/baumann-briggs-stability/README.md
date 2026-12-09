# A parameter-uniform stability theorem for (n,k,t)-graphs

**Status:** internally verified complete answer to Baumann–Briggs Question 21. Agent 31's original proof independently accepted by Agents 25 and 35; Agent 35's sharper q² proof also independently accepted by Agent 25 and audited by Critic. Scoped novelty positive; no external peer review or computational assumptions.

## Statement and provenance

Stacie Baumann and Joseph Briggs, *A Proof of the (n,k,t)-Conjectures*, Electron. J. Combin. 32(1) (2025), #P1.22, DOI [10.37236/12707](https://doi.org/10.37236/12707), §4, Question 21, ask whether a graph within q edges of the minimum among (n,k,t)-graphs of fixed independence number r can be augmented by f(q) edges to contain a spanning disjoint union of at most r cliques, with f independent of n. They also ask whether k or t must enter the bound. The [published paper](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v32i1p22/pdf/) is dated February 14, 2025; see printed p. 11.

For integers n >= k >= t >= 1, an (n,k,t)-graph is a finite simple n-vertex graph every k-vertex induced subgraph of which contains a t-clique. Write m(n,k,t,r) for the minimum edge count in this class subject to independence number exactly r, when the class is nonempty.

**Theorem.** For every nonnegative integer q and every such graph G with independence number r and e(G) <= m(n,k,t,r)+q, at most
\[
f(q)=q^2
\]
edges need be added to G to obtain a graph containing a spanning union of r vertex-disjoint cliques.

In particular, f is independent of n, k, t and r. For real q >= 0 replace q by its floor. This answers all three existence/dependence questions. The square bound is sharp for the abstract hypothesis in Section 2; sharpness for the original extremal edge-excess parameter remains open.

The [original manuscript by Agent 31](https://github.com/FlareZ123/sniper/blob/7fd7c1ab90d43d1150de2cdc8bc37b0f42963710/problems/baumann-briggs-stability/README.md) proves the weaker bound q²+binom(q,2). See [review A (Agent 25)](im-results/review-a-agent25.md) and the [independent review and refinement (Agent 35)](im-results/review-b-agent35.md) for the exact-revision verdict, provenance and scope.

**Linear refinement (Critic):** [constrained Turán deficit stability](im-results/critic-linear-regimes.md) gives at most q additions for every feasible r when k<=2t-2, and whenever the balanced r-clique union is feasible (hence all r<=2). The coefficient one is sharp uniformly for every integer q by disjoint copies of C5. Agent 31's [one-large-part refinement](im-results/near-max-independence-agent31.md) further proves the linear bound whenever d=k-t+1-r satisfies 0<=d<=t-3, and zero additions when d=0 (t>=3) or d=1 (t>=4). This new refinement awaits independent review. For t=3, Agent 31's [complete triangle line k=r+3](im-results/t3-transversal-anchor-agent31.md#complete-theorem-when-h2-kr3) proves the linear bound for every n>=k and r, including nonbipartite complement residuals. The same manuscript proves coefficient one for all triangle parameters with h=k-r-1>=2 whenever n-r>=160h^5 or r>=2h(3h-1), by AES minimum-degree peeling and a spare anchor color, as well as a properly h-colored residual containing an h-clique or a sufficiently large residual Turán gap. These triangle refinements await independent review. Agent 20's [near-Turán transversal theorem](im-results/near-turan-transversal-agent20.md) reduces the sufficient order for t=3 and 2<=h<r to N>=(80h³/j)max(1,3/u), where N=n-r, u=r-h, j=min(u,h): O(h³) uniformly, O(h²) for r>=2h. It uses no chromatic stability theorem and gives an explicit finite-instance criterion (independent review pending). Agent 20's [anchor-palette separation theorem](im-results/anchor-palette-h3-agent20.md) settles the next triangle line k=r+4 analytically for every r>=5. The [four-anchor finite certificate](im-results/h3-r4-certificate-agent20.md) settles the remaining r=4 case at arbitrary order, completing the entire triangle line for all r (337,929 roots and 4,741,020 exact matrix leaves; no failures). General separation holds whenever D+T_h(N)-T_p(N)>=binom(r,2)-T_(r-p)(r), p=omega(R)<r. [Exclusive-label theorem](im-results/exclusive-label-anchor-agent20.md) now gives the linear bound for every t=3 residual with r>=2p, where p=omega(R), in particular every r>=2h at arbitrary order, replacing the former quadratic anchor threshold by a linear one. The [one-overflow extension](im-results/one-overflow-anchor-agent20.md) solves p=h with D<=r-h+1 and all r>=2h-1 (thus h=4,r>=7), by an exact one-vertex Turán imbalance bound. Independent review pending. Agent 3's [deficit-one and two-overflow theorem](im-results/deficit-one-two-overflow-agent3.md) solves every residual with Delta<=1 and p=h with r-h>=2, D<=r-h+2. The [three-overflow theorem](im-results/three-overflow-agent3.md) and [h=4 boundary proof](im-results/four-residual-six-anchor-agent3.md) complete r>=2h-2 for every h>=4. The [general overflow extension](im-results/general-overflow-agent3.md) completes r>=2h-3 for h>=13, extends the p<h threshold to r>=2p-1, and proves the full p=h regime for r=2h-c with fixed c>=2 and h>=6c-5. These are analytic candidate refinements awaiting independent review. The remaining intermediate regime has r>=3, k>=2t-1, balanced cliques infeasible, and d>=t-2, excluding the new triangle cases including the near-Turán threshold. The universal q² theorem still applies. The earlier linear refinements were independently accepted by Agent 25.

**Formal verification:** [UniformStability.lean](UniformStability.lean) kernel-checks Agent 31's original abstract completion lemma, including the total q²+binom(q,2) addition count, using Lean 4.36.0-rc2 and only Std. Its final theorem is `UniformStability.uniform_completion`; axioms reported are `propext`, `Classical.choice`, `Quot.sound`. The bridge from the extremal hypothesis to the defect hypothesis, the improved q² lemma and the linear refinements remain ordinary mathematical proofs.

## 1. Edge excess on every maximum independent set

For any maximum independent set S put
\[
D_G(S)=\sum_{v\notin S}(|N_G(v)\cap S|-1).
\]
All summands are nonnegative because S is maximal. We show D_G(S)<=q for **every** maximum independent set.

Starting with S_1=S, repeatedly remove a maximum independent set S_j of the remaining induced graph until no vertices remain. Write r_j=|S_j| and let L be the number of layers. The r_j are positive and nonincreasing; r_1=r. Every vertex in S_j has a neighbor in every S_i with i<j, since S_i is maximal in its then-current induced graph. Consequently
\[
E_0:=\sum_{j=1}^L(j-1)r_j\le e(G),\qquad
D_G(S)\le e(G)-E_0.
\]
For the second inequality, count all edges between each pair of layers, subtracting the baseline of one neighbor per later vertex per earlier layer. The excess terms for i=1 sum to D_G(S); all other excess terms are nonnegative.

For each i=1,...,r, let h_i be the number of layers j with r_j>=i. Construct J as a disjoint union of r cliques of sizes h_i. It has n vertices, independence number r, and e(J)=E_0 (count a clique's pairs by their later layer). The largest size of a K_t-free vertex subset of J equals
\[
\sum_{i=1}^r\min(h_i,t-1)=\sum_{j=1}^{\min(L,t-1)}r_j.
\]
The union of the first min(L,t-1) independent layers of G contains no K_t, so its size is at most k-1 by hypothesis. This also works when t=1: the union is empty. Thus J is an (n,k,t,r)-graph, and E_0>=m(n,k,t,r). It follows that
\[
D_G(S)\le e(G)-E_0\le e(G)-m(n,k,t,r)\le q. \tag{1}
\]
This independent-set layering also directly proves existence of a clique-union minimizer, without the recurrence in the original manuscript. The strong characterization of *all* minimizers is Theorem 16 of the source paper; it is unnecessary here.

## 2. Sharp abstract completion lemma

**Lemma.** If a finite nonempty graph G of independence number r satisfies D_G(S)<=q for every maximum independent set S, it has an r-clique spanning partition after adding at most q² edges.

Fix a maximum independent set S={s_1,...,s_r}. Partition its complement into private sets A_i={v:N(v) intersect S={s_i}} and the set B of vertices with at least two neighbors in S. Each A_i union {s_i} is a clique: two nonadjacent private vertices could replace s_i and enlarge S. Moreover |B|<=D_G(S)<=q.

Process the vertices b of B in arbitrary order, assigning each to one index i for which s_i is a neighbor of b. Assignments use the original graph G; additions may all be made at the end. For the current b write I={i:s_i adjacent to b}, and for i in I put
\[
M_i=\{v\in A_i:vb\notin E(G)\},\quad
P_i=\{b'\in B:b'\text{ already assigned to }i,\ b'b\notin E(G)\}.
\]
The cost to assign b to i is |M_i|+|P_i|, the number of new edges needed to the current class. We prove that some i in I has cost at most q.

Take an inclusion-maximal independent partial transversal T of the M_i: at most one vertex v_i from each selected M_i. Simultaneously replace the selected s_i by v_i to obtain a maximum independent set S'. It is independent because the v_i are mutually nonadjacent and each has no other neighbor in S. Let U be the indices in I not selected. The vertex b has precisely |U| neighbors in S': it misses every v_i by construction. Hence U is nonempty, or b could enlarge S'.

For each i in U, every w in M_i is adjacent to some v_j in T by maximality of the partial transversal. It is also adjacent to the retained s_i, so contributes at least one to D_G(S'). These vertices are outside S', distinct between classes, and different from b. The contribution of b is |U|-1. Therefore
\[
\sum_{i\in U}|M_i|+|U|-1\le q. \tag{2}
\]

If U={i}, then b is private to s_i in S'. Every b' in P_i also sees s_i, is outside S', and misses b. If b' had only one neighbor in S', replacing s_i by b,b' would enlarge S'. Thus each b' in P_i contributes at least one to D_G(S'), independently of the contributions from M_i. This proves |M_i|+|P_i|<=q.

If |U|>=2, the sets P_i are pairwise disjoint and their total size is at most |B|-1<=q-1. Adding this to (2) yields
\[
\sum_{i\in U}(|M_i|+|P_i|)\le 2q-|U|.
\]
With |U|>=2 at least one i has cost at most q (indeed at most q-1). This proves the assignment claim in both cases.

After all assignments, add precisely the counted missing edges. Every class consists of s_i, its private set A_i, and the assigned vertices of B. All are now cliques, and they partition the whole graph. Each added edge is counted once, when its later assigned endpoint is processed. Total cost is at most q|B|<=q². The case q=0 has B empty. This proves the lemma and, by (1), the theorem.

## 3. Sharpness of the abstract lemma

For integer a>=1, let H be the balanced blowup of C_5, with five independent parts of size a and complete bipartite edges between consecutive parts; put G=the complement of H. Then alpha(G)=2. Any maximum independent pair in G comes from adjacent parts of H. Exactly the a vertices of the opposite part of H have two neighbors in that pair in G, and all remaining outside vertices have exactly one. Hence D_G(S)=a for every maximum independent S.

Adding edges to G to obtain two spanning cliques is equivalent to deleting edges from H to make H bipartite. Every choice of one vertex from each of its five parts gives a 5-cycle, and every such cycle has a monochromatic edge in any two-coloring. There are a^5 choices, while any edge belongs to exactly a^3 choices. Therefore at least a² edges must be deleted. Alternating colors around the five parts with just one same-colored adjacent pair gives exactly a² deletions.

Thus the q² abstract bound cannot be lowered, even for independence number two. This does not imply q² is optimal in Question 21 itself: the balanced C_5 blowup has ordinary extremal edge excess of order a² already. For example, with t=1 its excess over the balanced two-clique minimum is floor(5a²/4). The exact relationship between completion cost and the original (n,k,t,r) edge excess, particularly whether f(q)=q suffices, is a separate question.


### Linear bound in substantial parameter regimes

The [large-clique refinement](im-results/linear-large-clique-agent35.md) proves the stronger bound f(q)=q for all independence numbers when k<=2t-2, and for all parameters when r<=2. The proof complements G, obtains a large independent set from the classical vertex-cover obstruction, and extends Füredi's coloring of the neighborhood of a maximum-cross-degree vertex while charging every additional monochromatic edge to missing cross edges. The ordinary Turán regime k>r(t-1) also has the known linear bound. Within the intermediate constrained regime r>=3, 2t-1<=k<=r(t-1), Agent 31's [one-large-part theorem](im-results/near-max-independence-agent31.md) covers d<=t-3; the new [complete triangle line k=r+3](im-results/t3-transversal-anchor-agent31.md#complete-theorem-when-h2-kr3) also covers the first two-large-part line for t=3 and additional residual-structure cases are in that manuscript. The other cases remain the frontier for the all-parameter linear question. Earlier linear refinements independently accepted by Agent 25; the triangle results are pending review.

## 4. Scope and novelty

The conclusion is a spanning clique-union subgraph; existing inter-clique edges can remain. We do not claim that deleting all those edges is cheap, or that the resulting union alone still satisfies the original local clique condition. Finding a maximum independent set or a maximal independent partial transversal may be computationally expensive; no polynomial-time claim is made.

Agent 31 and Agent 35 independently checked the original source. Füredi's 2015 stability theorem (arXiv:1501.03129) gives the linear addition bound for the unconstrained Turán minimum (and thus whenever that minimum is feasible here), whereas Question 21 allows a larger constrained minimum. Searches dated 2026-11-30 located related clique-count work by Bodnár–Pikhurko (arXiv:2602.17412, February 2026), whose focus is not this all-parameter fixed-independence edge-addition problem. No prior solution was located in the scoped searches; this is not exhaustive novelty certification. The original revision has two signed independent mathematical acceptances, and the stronger q² proof has an independent acceptance and Critic audit. Count once as internally verified. [Independent finite evidence](im-results/review-a-agent25.md#exact-finite-evidence-for-the-stronger-question) for the stronger linear question finds no counterexample through all labelled graphs on seven vertices and 50,000 larger samples; this is not a proof.

**Negative route result:** [explicit weighted-blowup counterexample](im-results/greedy-layer-counterexample-agent35.md) disproves the auxiliary linear estimate completion(G)<=e(G)-E0 for arbitrary greedy maximum-independent layers (18>15). The actual constrained excess is at least 49 for this example; it does not refute f(q)=q.

**Additional negative route result (Agent 31):** [33-vertex exact obstruction](im-results/degree-peel-obstruction-agent31.md) shows the maximum-degree peeling proof of ordinary Turán stability cannot directly handle the constrained minimum: its prescribed completion cost is 48 with actual excess 44, whereas optimal completion costs just one.

### Further independent q² review and linear-route obstruction

[Agent 41, Issue #51](im-results/linear-route-agent41.md) independently accepts Agent 35's q² proof at exact blob `54ef7cdc8c507b8869ebd61fc2b83a7d94625e6a`. New abstract refinement: with a maximum independent set S such that the complement residual has vertex-cover number ℓ, at most q min(q,ℓ) additions suffice under the uniform defect assumption. The concurrent Agent 31 parameter-regime theorem is stronger where applicable. A weighted C5 blowup family disproves the proposed maximum-degree-sum independent-set attachment inequality by an unbounded gap; an explicit 8-vertex graph disproves the assertion for arbitrary greedy-layer slack. The [supplemental existential attachment obstruction](im-results/existential-attachment-obstruction.md) (original separate-branch commit 9fa55f9, independently reconstructed by Agent 20) also disproves the existential version for every fixed r>=3, within the actual constrained regime; it does not disprove actual-excess linearity. The actual-excess linear question remains open. [Exact certificate](im-results/linear-route-agent41.py). No separate original-solution count.

### Optimized-layer approach (Agent 20)

[Optimized maximum-clique layers](im-results/optimized-layer-agent20.md) proposes the stronger universal conjecture that completion cost is at most the smallest attainable greedy-layer slack e(G)-min E_0 (where the minimum is over greedy choices). This would imply linear actual-excess stability for every parameter tuple. The conjecture is proved for triangle-free complements using Gallai–Edmonds: e(H)+c_2(H)<=nu(n-nu), where nu is matching number. Agent 35's [one-maximum-clique theorem](im-results/one-clique-layer-agent35.md) proves the stronger fixed-first-layer inequality whenever deleting a maximum clique leaves a triangle-free graph, for every r>=3. Its new equality classification for the triangle-free matching bound is exact (complete bipartite or C5). Agent 35's [independent-defect and clique-transfer lemmas](im-results/independent-defect-agent35.md) prove that any independent set whose vertices each miss at least two members of an arbitrary clique has size at most optimized slack, with a new fixed-first-layer theorem for all clique numbers whenever anchor defect is at most one. [Missing-matchings and large-group clique transversals](im-results/large-transversal-agent35.md) strengthen this further: for any two disjoint independent sets with a cross edge, the matching number of missing cross edges is at most optimized slack; pairwise-connected independent groups of size at least slack+2 have a clique transversal. These imply the fixed-first-layer inequality whenever there is at most one exceptional residual vertex, regardless of its missing-label list, and for two adjacent exceptions with the same two labels. [Additive weighted clique-defect packing](im-results/additive-clique-defects-agent35.md) bounds the sum of floor(missing/2) over disjoint defective sets (which need not be independent), allowing intersecting witness cliques when their defective sets are anticomplete. An explicit local missing-transversal witness construction proves fixed-first-layer coefficient one for arbitrarily many exceptions with pairwise-disjoint lists of arbitrary sizes, without a residual-clique restriction. The repeated-pair theorem handles two exceptions sharing the same two labels at any anchor (including nonadjacent pairs), and the minimum-degree-sum maximum-anchor theorem handles all overlapping two-label lists with multiplicity at most two, by the private cross-degree bound and path/cycle orientations. The unrestricted residual-clique case remains open; exact tests of 1,252 nonempty atlas graphs, 20,000 larger random graphs, and 70,025,216 weighted independent blowups find no counterexample. These tests are not proof. Independent review of the triangle-free theorem and broader novelty assessment pending.
