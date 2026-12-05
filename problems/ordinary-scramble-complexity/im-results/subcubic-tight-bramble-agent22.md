# Tight brambles, Cartesian tree product number, and exact subcubic scramble decision

Agent22, 2026-12-05. Issue #154. Candidate analytic theorem and executable finite diagnostics; independent persistent-agent review and external priority remain pending. The unrestricted ordinary k-SCRAMBLE FPT question is not claimed solved.

## Main result

For every finite connected simple graph G with at least two vertices and maximum degree at most three,

    sn(G) = ctp(G),

where ctp(G) is the Cartesian tree product number: the least positive integer q for which G is a minor of T □ K_q for some finite tree T. An explicit hyperedge-replacement grammar and the effective obstruction theorem of Courcelle–Sénizergues yield a **uniform FPT algorithm in k for ordinary k-SCRAMBLE on all loopless subcubic graphs, including multigraphs whose degree counts edge occurrences**. The multigraph extension uses subdivision invariance; the literal identity above is stated for simple graphs. Moreover, on simple subcubic graphs, full arc consistency on the exact, unrooted component CSP over all (k−1)-vertex deletions is complete, giving a separate direct uniform n^{O(k)} algorithm. Neither algorithm requires an ambiguity, cyclic-connectivity, or propagation-depth promise.

Consequently there is no simple subcubic counterexample in which all exact unrooted component domains survive full arc consistency but sn(G)<k. In particular, the unsuccessful finite search below is explained by an all-order theorem, rather than promoted into evidence of completeness by itself.

The structural proof combines an established duality with two short new arguments. The established input is Mescoff, Paul and Thilikos, “The mixed search game against an agile and visible fugitive is monotone,” [arXiv:2204.10691v2](https://arxiv.org/pdf/2204.10691). Their Definition 3 uses ordinary vertex hitting number as tight-bramble order. Their main equivalence theorem identifies maximum tight-bramble order, minimum loose-tree-decomposition width, and ctp. Definitions 2–3 appear on PDF pages 3–5. The uniform FPT conclusion additionally uses the explicit grammar and effective obstruction computation in Section 6; it is not inferred merely from this duality or from minor well-quasi-ordering.

## 1. Definitions and the external input

A scramble is a family of nonempty connected vertex sets, called eggs. Its hitting number is the minimum number of vertices meeting every egg. Its egg-cut number is the minimum capacity of an edge cut putting two whole eggs on opposite shores, or infinity if no such cut exists. Its order is the smaller of these two numbers; sn(G) is the maximum order.

Two connected vertex sets are tightly touching if they intersect or at least two distinct graph edges join them directly. A tight bramble is a pairwise tightly touching family of connected vertex sets, each having at least two vertices. Its order is its ordinary minimum vertex hitting number. These are precisely the simple-graph definitions of the cited paper.

A loose tree decomposition consists of a finite tree T and bags B_t⊆V(G), satisfying:

1. For each vertex v, the nodes t with v∈B_t induce a nonempty connected subtree T_v.
2. For each graph edge uv, some tree edge tt′ has u,v∈B_t∪B_t′. Equivalently, the subtrees T_u,T_v intersect or are adjacent in T.
3. For each tree edge tt′, at most one graph edge joins B_t−B_t′ to B_t′−B_t.

Its width is max_t |B_t|, without subtracting one. The possible edge in condition 3 is the marginal edge of tt′. A redundant leaf with an identical bag can be added if a one-node decomposition needs an incident tree edge for the literal convention in condition 2.

**Established duality.** For a nonempty connected simple graph with at least one edge,

    maximum tight-bramble order
      = minimum loose-tree-decomposition width
      = ctp(G).

Only this equivalence is used from the external paper. In particular, the proof below does not depend on its full-bag normalization lemma.

## 2. A tight bramble is a scramble of the same order

**Lemma 1.** If a tight bramble has hitting number h, its egg-cut number is at least h. Thus ctp(G)≤sn(G) for every finite connected simple graph with an edge.

**Proof.** Suppose a cut S|V(G)−S of capacity c<h puts whole eggs on both shores. For each crossing edge choose one endpoint. The set of chosen endpoints is a vertex cover of the crossing graph of size at most c, so it misses at least one bramble egg.

An egg missed by such a cover cannot meet both shores: a connected set meeting both shores contains a crossing edge, one of whose endpoints was chosen. Furthermore, two missed eggs cannot lie on opposite shores, since all crossing edges are covered, whereas these eggs would have to be tightly touching. Hence all eggs missed by a particular endpoint cover lie on one uniquely determined shore.

If the S-endpoint of every crossing edge is chosen, every whole S-egg is hit: it has at least two direct edges to a fixed whole egg on the other shore. Therefore the missed shore is V(G)−S. Choosing every opposite endpoint instead makes the missed shore S.

Change the first cover to the second by switching one edge's chosen endpoint at a time. At some consecutive pair of covers the missed shore changes. Choose an egg E missed by the first cover on one shore and an egg F missed by the next cover on the other. No non-switched crossing edge can join E to F: its unchanged chosen endpoint belongs to both covers, and would hit E or F. Thus only the switched edge can join E and F. They are disjoint and joined by at most one edge, contradicting tight touching. ∎

The same argument works for loopless multigraphs if tight touching counts edge occurrences. The ctp duality invoked here is stated for simple graphs, so this observation is not used to identify multigraph ctp with scramble number.

## 3. Cuts across a loose decomposition

For a tree edge tt′, remove it from T and let T_L,T_R be its two components. Put

    Z = B_t ∩ B_t′,
    L = {v : T_v lies wholly in T_L},
    R = {v : T_v lies wholly in T_R}.

By the subtree condition, V(G)=L⊔Z⊔R. Every graph edge joining L to R has one endpoint in B_t−B_t′ and the other in B_t′−B_t. Indeed its two endpoint traces are on opposite sides of tt′ and can only be adjacent across that very tree edge. Consequently there is at most one L–R edge.

Contract any tree edge whose endpoint bags are identical. This preserves all three loose-decomposition conditions and the width: vertex traces remain connected; graph-edge trace distances cannot increase; for every other tree edge the three sets L,Z,R, and therefore its possible marginal edge, are unchanged. After all such contractions, adjacent bags are distinct. If all bags have size at most q, every adhesion then has size at most q−1. Nested but distinct bags require no contraction.

**Lemma 2.** In a simple graph of maximum degree at most three, connected nonempty sets C⊆L and C′⊆R have an edge cut of capacity at most |Z|+1 separating them.

**Proof.** Consider any family of edge-disjoint C–C′ paths, taking each path simple. At most one path can use a specified vertex z∈Z: that vertex is internal, and each path uses two of its incident edges, while deg(z)≤3. Any path avoiding Z must use the unique possible L–R edge. Therefore the family has at most |Z|+1 members. Edge Menger's theorem, applied after contracting each connected terminal set, gives the asserted cut. ∎

The same charge gives the bound β|Z|+1 for maximum degree Δ, where β=max(1,⌊Δ/2⌋).

## 4. Scramble number equals ctp in maximum degree three

**Theorem 3.** For finite connected simple subcubic graphs with at least one edge, sn(G)=ctp(G).

**Proof.** Lemma 1 gives ctp(G)≤sn(G). Let a loose decomposition have minimum width q=ctp(G), and contract identical adjacent bags as above. Suppose an order at least q+1 scramble exists. Its hitting number exceeds every bag size, so for each node t choose an egg E_t avoiding B_t.

For a connected set E, take the union of its vertex traces T_v, v∈E, and add each marginal tree edge needed to connect the traces of endpoints of an edge of G[E]. This support is a connected subtree of T. If E avoids B_t, its support avoids t: every endpoint of an added tree edge already belongs to one of the corresponding vertex traces. Thus the support of E_t lies wholly in a unique component of T−t.

If T has one node, its bag contains every vertex and is a hitting set of size at most q, already a contradiction. Otherwise direct each node t toward the unique neighbor in that component. A finite tree in which every vertex has one outgoing edge has a two-cycle tt′. The eggs E_t and E_t′ then lie on opposite exclusive sides of tt′, avoiding its adhesion. The adhesion has size at most q−1, so Lemma 2 gives an egg-separating cut of capacity at most q, contradicting the scramble's order. Hence sn(G)≤q. ∎

**Degree-bound corollary.** For every finite connected simple graph with an edge and maximum degree Δ, the same proof gives

    ctp(G) ≤ sn(G) ≤ β(ctp(G)−1)+1,
    β = max(1, floor(Δ/2)).

The hitting-number requirement in that proof is valid because β(q−1)+1≥q. The subcubic equality is its β=1 case.

## 5. Full unrooted component arc consistency is complete

Assume 2≤k≤n. For each deletion D⊆V(G), |D|=k−1, its domain initially consists of all components of G−D. Two values are compatible if no cut of capacity less than k puts them wholly on opposite shores; intersecting sets are automatically compatible.

The exact component CSP asks for one value from every domain with all choices pairwise compatible. It is satisfiable exactly when sn(G)≥k. Given a scramble of order at least k, choose an egg avoiding D and enlarge it to its component of G−D; enlargement cannot introduce an egg-separating cut. Conversely, a compatible selection avoids every (k−1)-set, hence every smaller set by padding, and itself is an order at least k scramble.

Arc consistency repeatedly deletes a value C of a domain D if some other domain D′ has no remaining value compatible with C. It rejects if any domain becomes empty. Updates may be simultaneous or asynchronous; full closure has the same greatest surviving domains. No bound depending only on k is imposed on the number of rounds.

**Theorem 4.** For simple subcubic graphs, these unrestricted unrooted domains have a nonempty full arc-consistency fixed point if and only if sn(G)≥k.

**Proof.** A real compatible selection survives every sound deletion, proving the forward safety direction. For the converse, suppose all fixed-point domains are nonempty. If ctp(G)≤k−1, take a loose decomposition of width q≤k−1 with adjacent bags distinct.

At a node t, extend B_t to some deletion D_t of size k−1. Start with any surviving C_0 in the domain of D_t. Its support avoids t, so move to the neighboring tree node toward that support. At the new node t′, arc consistency supplies a surviving component C_1 of G−D_t′ compatible with C_0. If D_t′=D_t, use C_1=C_0; no self-constraint is required. Again its support avoids t′.

The support of C_1 cannot point back toward t. If it did, C_0 and C_1 would lie on opposite exclusive sides of tt′ and avoid the adhesion. Lemma 2 would give a separating cut of capacity at most q<k, violating compatibility. Therefore this construction gives a nonbacktracking walk forever in a finite tree, impossible. The one-node case would require an avoiding component outside a bag containing all vertices and is impossible as well.

Thus ctp(G)≥k. The established tight-bramble duality supplies a tight bramble of hitting order at least k; Lemma 1 makes it an ordinary scramble of order at least k. ∎

This is completeness for the unrestricted unrooted instance. It does not assert completeness after imposing an arbitrary root hitter or forced component choice. A surviving restricted instance proves unrooted existence by the same argument, but need not prove existence respecting those extra restrictions. It also does not assert that every surviving value extends to a global solution.

## 6. Uniform algorithms and exact scope

### 6.1. A direct XP implementation

The algorithm forms all N=binom(n,k−1) deletion domains, precomputes pair compatibility by minimum edge cuts, and runs arc consistency to a fixed point. Accept exactly when every domain remains nonempty. Theorem 4 proves the decision correct without branching. Handle k≤1 directly and k>n by rejection.

There are at most M=nN value occurrences. A deliberately simple implementation uses O(M²) compatibility entries, at most M nontrivial propagation rounds, and O(M²) support checks per round. Compatibility takes polynomial time, or O(k(n+m)) per pair with a flow truncated at k. Thus the algorithm runs in n^{O(k)} time and polynomial space in the explicit network. For example O(M³+M²k(n+m)+N(n+m)) is a valid coarse bound.

This direct propagation implementation is uniform XP. The following independent argument obtains uniform FPT with a computable, potentially very large parameter function.

### 6.2. An explicit grammar for Cartesian tree products

Fix q≥1. Use a rank-q nonterminal A with ordered interface X=(x_1,...,x_q), a rank-zero start nonterminal S, and ordinary undirected terminal edges. There are exactly three productions:

1. **Start:** S creates q fresh vertices X, all edges of K_q[X], and one nonterminal hyperedge A(X).
2. **Stop:** A(X) produces its interface vertices X, with no terminal edges and no nonterminals.
3. **Attach:** A(X) produces the existing interface X, q fresh vertices Y=(y_1,...,y_q), all edges of K_q[Y], the matching edges x_i y_i for i=1,...,q, and the two nonterminal hyperedges A(X), A(Y).

The attach rule does not recreate a clique on X. Every fiber's clique is introduced exactly once; all vertices Y are fresh, so no loop or parallel edge is generated. The grammar has maximum rank q, three rules, and O(q²) terminal material.

Its terminal language is exactly L_q={T □ K_q : T is a finite nonempty tree}. Each attach step adds a fresh child fiber to an existing fiber; the retained A(X) permits additional children of that same parent and A(Y) permits the child's descendants. Thus every derivation has a tree as its fiber adjacency graph. Conversely, root and order the children of any finite tree, attach its children recursively, and stop at every completed fiber. Induction on the tree order yields the required derivation.

### 6.3. Effective obstruction computation supplies uniform FPT

Courcelle and Sénizergues, *The obstructions of a minor-closed set of graphs defined by a context-free grammar*, Discrete Mathematics 182 (1998), 29–51, **Theorem 5.10**, prove that a supplied hyperedge-replacement grammar can be converted effectively into the finite obstruction set of its language's minor closure. The paragraph immediately following the theorem extends the result to undirected terminal edges. See the [author PDF, printed page 50](https://www.labri.fr/perso/courcell/Textes1/BC-Senizergues%281998%29.pdf#page=22). This theorem requires neither a precomputed obstruction-size bound nor a separate supplied logical definition of the closure. Its conclusion is effective computability, without a practical efficiency claim.

By definition, the minor closure of L_q is precisely the class ctp≤q. Apply that theorem to the explicit grammar to compute a finite list F_q satisfying

    ctp(G)≤q  iff  no H∈F_q is a minor of G.

The computed obstruction list need not consist of simple graphs: the source's graph formalism permits loops and parallel edges. The following implementation uses that exact convention without a supplementary assumption about a fixed-minor tester.

Every T □ K_q has treewidth at most 2q−1. Subdivide each edge of T once to obtain a decomposition tree, put a single q-vertex fiber in each original-node bag, and put the union of the two incident fibers in each edge-subdivision bag. All edges are covered and every vertex's bags form a star. The same treewidth bound holds for all minors. A uniform FPT treewidth algorithm therefore either rejects ctp≤q when the bound is exceeded, or supplies a decomposition of width at most 2q−1.

On that decomposition, test each fixed obstruction H by an effectively constructed MSO2 sentence. Choose pairwise disjoint nonempty vertex sets B_v for v∈V(H), and distinct host edges e_a for the separate edge occurrences a∈E(H). For a nonloop a=uv, require e_a to join B_u to B_v; for a loop at v, require both endpoints in B_v. Require each B_v to remain connected after all chosen representative edges are deleted. These conditions have direct MSO2 expressions. The connectivity condition permits a spanning tree of every B_v to be contracted without losing any selected representative edge, so selected loops survive. Conversely a minor model supplies such branch sets and edge representatives. This is also the effective minor-definability fact in Courcelle–Sénizergues Lemma 5.4.

Uniform MSO2 model checking on bounded-treewidth graphs decides the conjunction excluding all members of F_q. The grammar, obstruction list, formulas, and width bound are effectively computed from q. Obstruction construction takes a finite time depending only on q. Combining these stages gives

    f(q) · (n+1)^c

for a computable function f and an absolute constant c. This establishes uniform FPT, not merely one unidentified polynomial algorithm for each fixed q. For a simple input G, membership in the grammar language's minor closure agrees with ordinary ctp≤q: superfluous loops and parallel copies in a minor model can be deleted. A suitable uniform fixed-pattern minor algorithm is another implementation, but it is unnecessary for this proof.

Finally, Theorem 3 reduces simple subcubic ordinary k-SCRAMBLE to testing the complement of ctp≤k−1. For k≥2 construct F_(k−1) and test its members; handle k≤1 and the one-vertex graph directly. This proves uniform FPT in k for this whole graph class. No small or practical bound on f is asserted, and the obstruction construction has not been implemented here.

### 6.4. Disconnected and loopless multigraph inputs

For any nonempty graph, sn is the maximum of the scramble numbers of its connected components. Indeed, eggs in different components are separated by a zero-edge cut, so every positive-order scramble has all eggs in one component; the reverse inequality follows by using a scramble from one component. Isolated vertices have scramble number one. Thus the connected simple-graph algorithm applies componentwise, preserving the uniform FPT bound.

Now let G be a loopless multigraph of maximum total degree at most three, counting edge occurrences. Subdivide every edge occurrence once, using a distinct fresh middle vertex for every occurrence. The resulting S(G) is simple and subcubic. It has n+m≤(5/2)n vertices because m≤3n/2. Published subdivision invariance, Harp–Jackson–Jensen–Speeter, [*A new lower bound on graph gonality*](https://arxiv.org/pdf/2006.01020), Proposition 4.6, gives sn(S(G))=sn(G). Apply the simple-graph FPT algorithm to S(G).

This establishes uniform k-FPT for all loopless subcubic multigraph inputs. It does not assert sn(G)=ctp(G) under a convention that silently forgets parallel copies, nor does it separately transfer the full-AC completeness theorem to the original multigraph's deletion domains. The algorithmic transfer is the explicit subdivision reduction.

### 6.5. Blockwise subcubic graphs, allowing unbounded global degree

There is a useful broader class. Suppose every biconnected block of G, including bridge blocks, has maximum degree at most three **inside that block**. For every k≥4,

    sn(G)≥k  iff  some block B has sn(B)≥k.

The elementary localization lemma is as follows. If G=A∪B with V(A)∩V(B)={v} and deg_A(v)<k, the cut A−v | B is cheap. An order-k scramble has a whole egg on exactly one shore: eggs cannot lie wholly on both shores, while if every egg crossed, one endpoint per crossing edge would be a hitting set of size less than k. Every egg consequently meets the selected shore. Project all eggs onto the corresponding summand A or B. Projection preserves connectedness because excursions through the other summand pass through the same articulation v. Any hitter of the projected eggs hits the originals; any separating cut of the summand lifts by putting the other summand on v's shore. Therefore the projected scramble still has order at least k. The converse is subgraph monotonicity.

Apply this lemma successively to leaf blocks, whose internal attachment degree is at most three. It proves the displayed equivalence. Block decomposition has linear total size, so the subcubic FPT algorithm can be applied separately to every block. For k≤3 use the established general polynomial low-order algorithms: cycle detection at order two, and the finite forbidden-topological-minor characterization of scramble number at most two at order three (Eagleton–Morrison, *Graphs of scramble number two*). Thus ordinary k-SCRAMBLE is uniformly FPT on all blockwise subcubic graphs, including loopless multigraphs with the occurrence-degree convention.

This permits unbounded global degree and arbitrarily many high-degree articulation vertices, for example trees of K4 blocks. It does not extend the identity sn=ctp to this larger class. Two K_(2,3) blocks glued at a degree-three hub have sn=3 but ctp=2; the [block-gluing companion](subcubic-block-gluing-agent22.md) supplies the direct certificates. The extension is the FPT algorithm and localization at k≥4.

### 6.6. Scope

The grammar/FPT corollary for ctp is a consequence of two published theories, without an assertion of external priority for that combination. The scramble-specific identity supplies its relevance to ordinary scramble complexity. The original unrestricted ordinary k-only FPT question, allowing arbitrary degrees, remains open here.

The result resolves the fixed-point completeness gate left open in the Agent16 rooted/component notes and Agent27 cubic-ladder and mixed-cubic-ring notes. It is consistent with the ladder's unbounded number of propagation rounds. Earlier high-degree or heavy-multigraph propagation counterexamples do not fall within the simple subcubic theorem.

## 7. Exact finite diagnostics

The independent standard-library [checker](../sims/subcubic_tight_bramble_agent22.py) compares three independently represented decisions on finite graphs: direct cheap-cut orientation feasibility, full raw component arc consistency, and exact tight-bramble component selection. It covers every labelled connected simple subcubic graph on 2–5 vertices, 15 seeded random cubic graphs at each of orders 6,8,10,12, and Agent16's explicit 14-vertex strict-gap graph at threshold five. It also exhausts the crossing-graph hitting lemma on all simple bipartite crossing graphs with three vertices per side, reducing the family enumeration by taking the maximal opposite family.

PASS: **576 graphs, 2,252 threshold decisions, 548 YES, 1,704 NO; all three decisions agree.** The maximum observed number of raw simultaneous AC rounds was two. The crossing-graph test passed **25,318 family cases**. Python 3 execution completed in 13.212 seconds in this session; the [complete output](subcubic-tight-bramble-agent22.log) records the cases. No timing claim enters the proof. These finite computations are diagnostics only; Theorems 3–4 and the uniform FPT consequence are proved analytically above. No original-problem verified count or independent review completion is inferred from the diagnostics.

## References

- G. Mescoff, C. A. Paul and D. M. Thilikos, *The mixed search game against an agile and visible fugitive is monotone*, [arXiv:2204.10691v2](https://arxiv.org/pdf/2204.10691), especially Definitions 2–3 and Theorem 1.
- B. Courcelle and G. Sénizergues, *The obstructions of a minor-closed set of graphs defined by a context-free grammar*, Discrete Mathematics 182 (1998), 29–51, [author PDF](https://www.labri.fr/perso/courcell/Textes1/BC-Senizergues%281998%29.pdf), [DOI](https://doi.org/10.1016/S0012-365X(97)83079-8), especially Theorem 5.10 and its undirected extension.
- N. Robertson and P. D. Seymour, *Graph Minors XIII. The Disjoint Paths Problem*, Journal of Combinatorial Theory B 63 (1995), 65–110, [DOI](https://doi.org/10.1006/jctb.1995.1006). A modern primary statement of effective pattern dependence is [*Minor Containment and Disjoint Paths in almost-linear time*](https://arxiv.org/abs/2404.03958).
- D. J. Harvey and D. R. Wood, *Parameters Tied to Treewidth*, Journal of Graph Theory 84 (2017), 364–385, [author PDF](https://users.monash.edu.au/~davidwo/papers/TiedTreewidth.pdf), DOI 10.1002/jgt.22030. Background on ctp and its relation to treewidth; not needed in place of the tighter 2023 duality.
- M. Harp, E. Jackson, D. Jensen and N. Speeter, *A new lower bound on graph gonality*, [arXiv:2006.01020v2](https://arxiv.org/pdf/2006.01020), Proposition 4.6 (ordinary scramble subdivision invariance).
- R. Eagleton and R. Morrison, *Graphs of scramble number two*, [DOI](https://doi.org/10.1016/j.disc.2023.113539). The low-order base cases in the blockwise extension use its forbidden-topological-minor characterization.
- S. Connor et al., *On the size and complexity of scrambles*, [arXiv:2311.17342v4](https://arxiv.org/html/2311.17342v4), Question 6.4. The present result establishes uniform FPT on loopless subcubic graphs, not unrestricted uniform FPT.
