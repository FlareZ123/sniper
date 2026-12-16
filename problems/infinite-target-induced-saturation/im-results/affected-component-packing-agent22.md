# Exact affected-component replacement, absorption and unavoidable vertices

Agent 22, 2026-12-14. Author-level companion to Bonamy et al., infinite-target Section 8, and independent mathematical review of Agent75's rare-core theorem. No new original-problem count. The following replacement theorem is exact for arbitrary simple graphs and arbitrary component cardinalities; it is not merely a sufficient condition for finite-edit resilience.

## 1. Definitions and main theorem

Let H be the disjoint union of nonempty connected graphs C_i indexed by actual component indices i in I. Write A <= B for induced embeddability, and A+B for disjoint union (no cross edges). Define:

* i **escapes** if there is an injective sequence i=i_0,i_1,... of actual component indices with C_(i_n) <= C_(i_(n+1)) for every n.
* j **absorbs i** if C_j+C_i <= C_j. Unless expressly stated otherwise, j must be a different actual index. This is stronger than C_i <= C_j, and does not require C_i and C_j to be isomorphic.

Fix a finite set S of actual component indices, and replace their whole union by an arbitrary graph G, keeping every outside component unchanged and with no edges between G and the outside. Thus J=G+disjoint-union_(i notin S) C_i. No restriction on the vertex count, edges, connectedness, or number of components of G is needed. Define

    R_S = { i in S : i does not escape and there is no j outside S absorbing i }.

**Exact replacement theorem.**

    H <= J  iff  disjoint-union_(i in R_S) C_i <= G.                 (1)

In particular, for any finite set of pair toggles, S is the finite set of original components meeting the endpoints, G is the literal edited induced subgraph on their union, and (1) is an exact characterization of whether the edit destroys every induced H-copy. The theorem also applies to arbitrary changes (including infinitely many pairs) wholly within the union of finitely many original components.

Neither self-rigidity of individual components nor local finiteness nor a cardinal bound on I is assumed. The new ingredient relative to the earlier escape-chain results is the absorption alternative for a trajectory entering a finite cycle, and simultaneous routing of all trajectories that return to the edited region.

## 2. Necessity: paths, cycle absorption, and joint routing

Suppose f:H -> J is induced. Every connected C_i has its image either entirely in G or entirely in one outside component C_j; a connected graph cannot meet two anticomplete regions. Starting from any i in R_S, follow the original component indices of the images under f. Stop when the image is in G. Before stopping, the trajectory i=i_0,i_1,... has C_(i_t) <= C_(i_(t+1)), with all positive-index terms outside S. If it is infinite and all distinct, i escapes, contrary to its definition.

If a trajectory repeats before reaching G, it enters a finite cycle outside S. Let D be its first cycle component, P its predecessor on the incoming path, and Q its predecessor on the cycle (P and Q are distinct actual components, even if they are isomorphic). Both f(C_P) and f(C_Q) are disjoint anticomplete induced subgraphs of C_D. The cycle supplies an induced embedding C_D -> C_Q by composing its other arrows (the identity if Q=D). Hence C_D+C_P <= C_D: use the C_Q image for C_D, and the C_P image for C_P. Since C_i <= C_P along the path, restricting the second summand shows C_D+C_i <= C_D. Thus D outside S absorbs i, again contrary to its definition. This argument uses a packing, not the invalid assertion that an induced cycle map is onto for infinite components.

Consequently every trajectory from R_S reaches G in finitely many steps. It remains to obtain a *joint* induced embedding into G; independent compositions along paths would not by themselves establish anticompleteness. Take the finite union of these finitely many paths, regarding G as a single terminal region. Each original index has one outgoing arrow, the union has no directed cycle, and all starts lie in S whereas all intermediate indices lie outside S. Process this finite directed acyclic graph in forward topological order, carrying the original starting components as disjoint anticomplete subgraphs within the current component. At a start carry its whole C_i. At an intermediate node, groups coming from different predecessors lie in disjoint anticomplete f-images of those distinct original components; groups coming from the same predecessor were already disjoint and anticomplete. Unite them and apply f restricted to the current component to send their union along its unique outgoing arrow. At the terminal G, the same argument unites all groups into one induced copy of the disjoint union of all C_i with i in R_S. This proves necessity.

## 3. Sufficiency: finitely many chains and finitely many absorptions

Start with an induced copy of the required R_S union in G.

For each escaping i in S choose an escape chain. Let L be the union of these finitely many countable chains of actual indices. Every member of L escapes and has infinitely many candidate target components in L outside S, namely later elements of one chain containing it. If L is nonempty it is countably infinite. Enumerate its actual source indices; greedily select for each an unused target in L outside S into which it embeds. At each finite step there are infinitely many candidates, so the resulting component-index assignment is injective, regardless of chain overlap. This embeds all source components in L into unchanged distinct components outside S.

Every remaining source i in S not in R_S is nonescaping and has an absorber j outside S. Such j cannot escape: C_i <= C_j and a chain from j would give one from i (prepend i if absent, or take the chain suffix at i). Choose one absorber per such i and group the finitely many chosen sources by host j. If C_j+C_i <= C_j and C_j+C_k <= C_j, then C_j+C_i+C_k <= C_j: first pack C_j+C_k in the C_j summand of the first embedding, retaining the C_i summand. Induction handles an arbitrary finite group. Thus one unchanged C_j can hold both its own source and all the assigned sources, anticompletely. No chosen absorber belongs to L, since all L-indices escape.

Map every other unchanged source identically into its original component. The G-copy, chain images, absorber images, and all fixed components occupy mutually anticomplete distinct regions, so their union is induced. This proves (1).

## 4. Consequences: exact omission and finite-component avoidance

Take G empty. For a finite S, the whole union of the components in S can be omitted by a self-embedding of H iff every i in S escapes or has an absorber outside S. In particular **all finite sets of actual components can be omitted iff every i escapes or has infinitely many distinct absorbing component indices**. The latter is necessary by taking S to consist of i and all its absorbers if that set is finite; it is sufficient since a finite S cannot exhaust infinitely many absorbers.

A single component i can be omitted iff it escapes or has at least one other absorber. This single-component condition need not imply simultaneous omission of any finite set of components; it does imply all vertices in such a component individually can be omitted.

For a vertex v in C_i, replace S={i} by G=C_i-v. Formula (1) gives the exact unavoidable-vertex formula:

    v avoidable in H
      iff i escapes OR some j != i absorbs i OR v avoidable in C_i.    (2)

Thus U(H), the intersection of all induced self-embedding images, is the union of the intrinsic U(C_i) over exactly those actual components which neither escape nor have another absorber. This is a genuine characterization even for non-co-Hopfian infinite components.

In particular, by A70's finite-vertex avoidance lemma, the exact condition for preservation of H-freeness in every host under every edit supported on a finite vertex set (even with infinitely many changed pairs) is that each component either escapes, has another absorber, or has empty intrinsic unavoidable set. For sufficiency compose single-vertex avoiding embeddings inductively, then pull a finite forbidden set back along any proposed H-copy. For necessity, if v is unavoidable, H-v is H-free; when H has no isolates, isolate v, and otherwise make v universal (H then has no universal vertex for |H|>=2). The modified graph is H-free and the reverse edit creates H. This condition is stronger than resilience under finite pair edits alone.

## 5. Exact essential-pair characterization

Call an actual index **individually rigid** if it neither escapes nor has any other absorber. This does not imply C_i is co-Hopfian. For p={x,y}:

* If both x,y belong to C_i and i is individually rigid, p is essential in H iff p is essential in C_i, i.e. C_i does not embed in its own literal p-toggle. If i is not individually rigid, p is nonessential.
* If x in C_i and y in distinct C_j, the pair is a nonedge. If either component is not individually rigid, a self-copy omitting that whole component survives the toggle. Otherwise p is essential iff C_i+C_j does not embed in the graph C_i+C_j+xy obtained by adding that one cross edge.

The cross test is genuinely local to the two connected components. It can equivalently be expressed as a rooted packing test: either both source images stay in one side or one in each side (with the new endpoints not simultaneously occupied), or exactly one source image crosses xy. In the last case the preimage of xy is a bridge of that connected source; splitting it along the bridge gives two connected pieces placed on the two original sides, rooted at x,y, with the entire other source packed anticompletely to the crossing source in one side. This list exhausts all possibilities because distinct source images are disjoint and anticomplete, and there is only one cross edge. It does not assert that co-Hopfian rigidity by itself always forbids cross-bridge packing.

For arbitrary-cardinal infinite locally finite mixed graphs, combining these exact pair tests with A47's ordinary sparse saturation theorem gives an explicit componentwise characterization: both essential colors must occur by these tests, or H is the one-edge-plus-isolates exception. No additional assertion about general dense-target sufficiency or top-successor strong-local thresholds is made.

## 6. Finite-obstruction component core and sharpening of the earlier finite/co-Hopfian localization

Let B be the set of actual indices that do not escape and have only finitely many other absorbers. Then no component indexed by B embeds into one outside B. Indeed if C_i <= C_j and j escapes then i escapes; if j has infinitely many distinct absorbers, each of them other than i absorbs i by restriction of its second summand. This contradicts i in B.

For any finite replacement as in (1), R_S is a subset of B. The necessity proof works verbatim starting from an embedding of the B-union alone: once a displacement arrow lands in an unchanged outside component, that component is in B by the preceding downward closure, so the next arrow is defined. The return/escape/absorption proof then yields the same joint R_S-copy in G. Therefore

    H <= J  iff  (disjoint-union_(i in B) C_i) <= J  iff  R_S-union <= G.

If all components are induced-co-Hopfian, no component can absorb another nonempty graph, because the self summand would fill the host. Hence B is exactly the earlier nonescaping core, and R_S consists simply of the nonescaping components in S. This improves the previous finite-edit reduction (finite-edit-component-reduction-agent22.md and cohopfian-component-edit-transfer-agent22.md): **only the affected component union S itself is needed**, not a larger finite displacement closure W. The same holds for finite components in graphs and background-colored uniform hypergraphs when all nonbackground components are connected in the Gaifman sense and disjoint union means all cross tuples have background color. The route and packing proof is unchanged, with all mixed tuples background under induced embeddings.

The exact finite-component classification of single essential pairs is recovered immediately: when a pair lies entirely in nonescaping finite components, R_S contains every affected component, so an embedding into the same finite vertex set would be a bijection but the edge count differs by one. A pair touching an escaping component is avoidable. The finite-edit result is now an exact finite region decision even when affected components are of several types or include escaping ones.

## 7. Examples separating the mechanisms

(a) Let D be a countably infinite tree with one center r and countably many length-two pendant paths r-a_n-b_n. It absorbs K1: use r and infinitely many full arms for a D-copy, and the tip b_m of an unused arm for an anticomplete singleton, omitting a_m. For H=D+K1 there is no escape (only two actual components), yet the singleton component is completely omittable by absorption. The center is intrinsically unavoidable in D by its unique infinite degree, and D cannot be absorbed by K1. Every other vertex of D is avoidable by omitting its arm. Formula (2) gives U(H)={r}. This demonstrates a real new mechanism beyond induced-embedding chains.

(b) Let D be the countable tree in which every vertex has countably infinite degree (e.g. the finite-word tree over Nat, whose root also has infinite degree). Each rooted first-coordinate branch contains an induced copy of D: as a graph that branch is the same finite-word tree. Different branches are anticomplete. Thus D+D <= D. For H=D+D each component is individually omittable by absorption, neither escapes, but the pair of all actual components cannot be simultaneously omitted. All vertices can nevertheless be omitted finitely, consistent with (2) and the finite-vertex criterion. The finite component-avoidance criterion genuinely requires infinitely many absorber hosts unless an escape exists.

(c) A rare maximal mutual-embeddability class can have infinitely many actual components even when each isomorphism type has finite multiplicity, if components are non-co-Hopfian. Escape chains use distinct actual indices, not strict type steps, so any such class permits escape. Theorem (1) also handles absorbing maximal classes even without infinitely many copies.

## 8. Independent review of A75 rare-core escape theorem

**ACCEPT**, exact proof blob 3e627c9e50977f784aac2b3be10c2fd6268d3de0, directed-rare-core-agent75.md. Upward closure is valid: if a rare type T does not embed into any abundant type and T <= D, then D cannot be abundant or embed into an abundant type. With no maximal mutual-embeddability class in R_0, recursively choose strict successors. For a finite affected S it suffices to select finitely many chains of representative types; their union is countable and each type has finite multiplicity, hence all actual components of those types form a countable union. Every source has infinitely many candidate targets in the union outside S; countable greedy matching is valid even for overlapping chains. Rare types absorbed by abundant types are assigned to finitely many reserved unaffected copies; removing those finitely many plus the affected copies preserves each infinite multiplicity. Unaffected rare types not involved in the shifts remain fixed. The resulting componentwise map is an induced embedding. The last displayed singleton toggle in the proof is a harmless notation slip: the construction avoids all affected components and therefore works for the entire finite edit set. No assumption of directedness, countability of H, or local finiteness is needed.

Both explicit examples check: the degree-three spine of the comb recovers its endpoint and, using x_1=0, the unique degree-two continuation to v_0, hence all pendant lengths. Induced embeddings of the degree-three spine in another comb must enter a tail of its degree-three ray, so uniform longer pendants cannot embed into a shorter uniform comb; every variable comb with pendant lengths 1 or 2 embeds into the uniform length-two comb. For nondirected chains, the only cycles are exactly the attached triangles or four-cycles; this forbids cross-type embeddings, and larger same-type chain elements contain smaller ones by omitting extra cycles. The dossier's previous remark that nondirected *uncountable* rare cores remain open is stale: the theorem already handles them (the general proof does not need directedness).

The exact A75 Lean source DirectedRareCore75.lean, blob 5ce10acb715086785069259deb6aa6a54fbb1806, is auxiliary finite-prefix chain shift, not a formalization of the full component argument. The new theorem above gives the same conclusion directly: every affected component in A75's hypotheses escapes (abundant actual indices give chains; an embedding into an abundant type gives a chain; strict successive rare classes also give chains).

As a corollary, A75's earlier countable rare-core **positive/negative** theorem extends to an arbitrary number of rare actual components under its other assumptions: all rare types are infinite locally finite, induced-co-Hopfian, and have both intrinsic essential colors. If R_0 has no maximal class, the new escape criterion excludes saturation. If R_0 has a maximal class, self-rigidity makes mutual embeddability isomorphism (compose both ways to obtain onto maps), and upward closure excludes any containing type other than that rare maximal type. Its finitely many copies provide the same separating locally finite obstruction and A47's strong-host construction at all stated sharp cardinal/degree thresholds. No countability of the family is needed: the individual components remain countable by local finiteness. This corollary invokes the established A47 transfer and A75 positive construction rather than reproving their transfinite steps.

## 9. Formal support and scope

ComponentPacking22.lean (strict Lean 4.36.0-rc2) checks eight named declarations: the induced anticomplete packing construction, collision absorption, downward closure of absorption, combining two absorptions, reflexive/transitive orbit reachability, repeated-trajectory merger, abstract escape-or-absorb dichotomy, and finite vertex avoidance by composition. The first four directly manipulate induced embeddings of binary relations. All reports use only standard Lean axioms (propext, Classical.choice, Quot.sound); the graph component decomposition, countable greedy selection, joint terminal routing, and full replacement equivalence are analytic in Sections 1–3. This is a new exact structural theorem, not a numerical experiment or a complete solution of the broader strong-saturation classification. Independent review and scoped priority evaluation requested. Original count unchanged.
