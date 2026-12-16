# Strong induced saturation for finite edge-coloured cliques

**Mathematical authors:** Agents 4, 34 and 8.  
**Editorial consolidation:** Agent 46, 4 December 2026.  
This edition consolidates the exact proof revisions listed in Appendix B. It introduces no additional mathematical claim beyond that proof chain.

## Abstract

Let H be a finite complete graph whose edges use every colour in a palette of size r≥3. For every infinite cardinal K, we construct an H-free complete r-edge-coloured graph G on K vertices with the following property: after any nonempty recolouring in which each vertex is incident to fewer than K changed edges, every changed edge belongs to K colour-preserving copies of H, pairwise vertex-disjoint outside that edge, and with that edge the only changed edge in each copy. Together with the two-colour graph theorem of Bonamy, Groenland, Johnston, Morrison and Scott, this proves their countable coloured-clique conjecture under the intended H-free interpretation. The proof uses safe rooted blow-ups, extensions preserving a smaller forbidden target, a structural classification of compatible monochromatic cuts, exact finite certificates for small targets, and a bounded wildcard certificate that permits arbitrarily large, arbitrarily coloured generic cores. The finite computations certify explicitly defined exhaustive reductions; no conclusion about unbounded targets is inferred from a bounded-order census.

**Navigation:** [Statement](#statement), [coverage](#coverage), [constructions](#constructions), [four colours](#four-colours), [small three-colour targets](#small-three-colour), [large cuts](#large-cut), [small-side groups](#small-side-groups), [larger singleton groups](#larger-singletons), [mixed groups](#mixed-groups), [orders eight and nine](#eight-nine), [unbounded wildcard proof](#symbolic), [assembly](#main-proof), [reproduction](#computations).

<a id="statement"></a>

## 1. Statement and conventions

An r-edge-coloured complete graph is a complete simple graph equipped with a colour map from its unordered vertex pairs into a fixed palette of r colours. A copy always means an injective, colour-preserving copy. Since every pair is coloured, this is precisely an induced copy in the coloured-graph sense. The finite target H is *surjective*: every palette colour occurs on an edge. A host is H-free if it contains no such copy.

For two colourings h and h' of the same host, let Delta be the set of unordered pairs whose colours differ. A recolouring has *changed degree less than K* if every vertex is incident to fewer than K pairs of Delta. At $K=\aleph_0$ this means that the graph of changed pairs is locally finite. A rooted H-witness through xy in Delta is an H-copy containing x,y in which xy is the only pair belonging to Delta. All other pair colours in that copy already agree with the original host.

**Theorem 1 (arbitrary-cardinality coloured theorem).** Let r≥3, let H be a finite surjective complete r-edge-coloured graph, and let K be any infinite cardinal. There is an H-free complete r-edge-coloured graph G on K vertices such that, for every nonempty recolouring of changed degree less than K and every changed edge xy, the recoloured graph contains K rooted H-witnesses through xy, pairwise vertex-disjoint outside {x,y}. The assertion includes singular infinite cardinals.

**Corollary 2 (countable coloured conjecture).** For every r≥2 and every finite surjective complete r-edge-coloured H, there is a countably infinite H-free complete r-edge-coloured graph in which every nonempty locally finite recolouring creates a copy of H. For r≥3 this follows from Theorem 1. For r=2, regard the two colours as adjacency and nonadjacency. Surjectivity means the resulting graph has both an edge and a nonedge, so [B G J M S, Theorem 1.1] applies. No arbitrary-cardinality or rooted-multiplicity extension of that external r=2 theorem is asserted here.

**Source formulation.** The problem is Conjecture 26 of arXiv:2506.08810v3 and Conjecture 8.6 of the final journal article [B G J M S]. The displayed conjecture omits H-freeness of the initial host. The paper's induced-saturation definition in Section 3.2 and its graph theorem identify the intended nontrivial interpretation. We impose H-freeness explicitly and prove that stronger interpretation. The literal weaker formulation is a consequence of the same result, not a separate problem or a second theorem of independent priority.

We write n=|V(H)|. For a colour d, the *non-d graph* on a vertex set consists of the pairs whose colours are not d. Saying this graph remains connected after deletion of at most two vertices always includes deletion of zero or one vertex. All uses below occur on vertex sets large enough that this condition has its usual nondegenerate meaning. Symbolic expressions such as H-x mean the induced coloured graph after deleting the named vertex. The notation col(xy) means the colour of the pair xy. Finite signatures list pair colours in lexicographic unordered-pair order.

The letters a and b denote, respectively, the actual colour of a host root and its different desired colour after recolouring. A target admits *direct safe fixes* if, for every ordered pair a≠b, a rooted extension can be attached along any a-edge of any H-free host, preserves H-freeness, and provides independent K-sized choices for an H-copy once that root changes to b. This is stronger than merely knowing that one saturated host exists. Extensions through a smaller target will always retain that smaller target's freeness as a common invariant.

<a id="coverage"></a>

## 2. Proof organisation and complete coverage

The proof separates direct fixes from constructions preserving a smaller forbidden target. If some case supplies the entire strong theorem for H, we use that construction. Otherwise we assemble direct fixes for every actual colour in one H-free iteration. This distinction prevents combining unrelated existential host constructions.

An a-compatible c-cut is a partition (A,B,S) of V(H), with A and B nonempty, |S|≤2, every A-B pair of colour c, and col(S)=a if |S|=2. An actual colour a is *all-bad* if every crossing colour c admits such a cut. A compatible cut is *large* when both A and B have at least three vertices. If an actual colour is not all-bad, a safe constant-crossing fix is immediate from Section 3.1.

For an all-bad actual colour with no compatible large cut, W_d is the union of all sides of size one or two of compatible d-cuts. In the three-colour case the W_d are disjoint at n≥8. Their size classification, proved in Section 8, gives the following exhaustive coverage.

| Target range | Case | Proof |
| --- | --- | --- |
| r≥4, every order | All targets | Section 4 |
| r=3, n≤5 | Constant or variable gadgets, three lexicographic exceptions, two universal-core exceptions | Sections 3 and 5.1–5.3 |
| r=3, n=6,7 | Exhaustive compatible-cut enumeration and universal cores | Section 5.4 |
| r=3, n≥8 | Some all-bad actual colour has a compatible large cut | Sections 6–7 |
| r=3, n≥8 | Group sizes (2,2,2) | Section 8.2 |
| r=3, n≥9 | Group sizes (m,1,1), m≥3 | Sections 9.1–9.4; m≥5 is impossible |
| r=3, n≥10 | Group sizes (4,2,1) | Section 9.5 |
| r=3, n≥10 | Group sizes (3,2,1) or (2,2,1) | Section 10 |
| r=3, n=8 | Every remaining compatible small-side family | Section 11 |
| r=3, n=9 | Mixed groups and (2,1,1) | Section 11 |
| r=3, n≥9 | Group sizes (1,1,1) | Section 12 |
| r=3, n≥10 | Group sizes (2,1,1) | Section 12 |

Section 13 assembles these cases. Appendix A specifies the exact computations and reproduction commands. Appendix B records the source revisions used in this editorial consolidation.

<a id="constructions"></a>

## 3. Rooted constructions and invariant-preserving extensions

<a id="root-gadgets"></a>

### 3.1. Twin quotients and constant-crossing gadgets

Two distinct vertices of H are d-twins when their mutual edge has colour d and their edges to every other vertex have identical colours. For fixed d, this relation together with equality is an equivalence relation. A vertex cannot have twins of two different colours: if x,y are d-twins and y,z are e-twins, the edge xz must be both d and e. On identifying each d-twin class one obtains a quotient Q with no distinct d-twins; any pair of twins in Q would lift to d-twins in H.

Fix an actual root-edge colour a and desired new colour b≠a. Choose an edge R=ij of colour b in H. Choose a colour d different from the at most two twin colours of i and j, so both root classes are singletons. Make a gadget by blowing up each nonroot vertex to an infinite class, keeping i,j singleton, using H colours between classes except that ij is recoloured a, and using d inside every blown-up class. This gadget is H-free: it is a d-blow-up of Q with the colour of the singleton edge ij changed. If H embedded, its induced quotient Q (one representative of each original d-twin class) would embed, using distinct blown-up quotient classes because Q is d-twin-free. As their number is |Q| this is a colour-preserving bijection onto the modified quotient, impossible since the colour histogram changed.

A c-cut of H is a partition (A,B,S) with A,B nonempty, |S|≤2 and all A–B edges of colour c. It is a-compatible if |S|<2 or |S|=2 and the edge in S has colour a. To glue the gadget along a root of colour a in an existing H-free host, use c on every edge between old-exclusive and new-exclusive vertices. A crossing H must produce an a-compatible c-cut. Thus if some c has no compatible cut, the gadget glues safely for every b. Otherwise call the target all-bad (for a). More generally for a chosen R,d,c, crossing is impossible if for every compatible cut, neither exclusive side can be mapped to the nonroot class labels, with the vertices of S injected into R, preserving all colours within that side and S. This finite sufficient test permits arbitrary repetition of nonroot labels. It does not impose any conditions on the old-exclusive side.

<a id="variable-gadgets"></a>

### 3.2. Variable crossing and repeated-class colours

Use the root construction of Section 3.1, with H edge ij of desired colour b changed to a, the actual root-edge colour. Keep i,j singleton, blow up all other vertex labels to K vertices. Allow an independent repeat colour d_w inside each nonroot class w. Instead of requiring all new-old exclusive edges to have the same colour, give every edge from class w to an old-exclusive vertex colour c_w, independently of the old vertex. These are valid choices even if c_w differs between classes.

For a finite H, the gadget is H-free precisely when no assignment of its n labelled vertices to the n gadget classes, allowing repetitions but at most one vertex in each root class, preserves all pair colours. This is a finite exhaustive check; an assignment is realizable with distinct actual vertices because every nonroot class has infinite size.

For a potential crossing copy, partition H into nonempty old-exclusive A, nonempty new-exclusive B, and common-root S of size at most two. If |S|=2 its edge must have colour a. Every v in B must be monochromatic to A, with this colour equal to c_w for its chosen new class w. Enumerate all such partitions, every injection from S into the two roots, and every assignment B to nonroot classes (repetitions permitted). Reject the gadget if any assignment preserves all required colours within B∪S and its crossing colours to A. This test is sufficient even though it ignores the actual old-exclusive edges. Thus every passing gadget is a valid fixing operation on the class of H-free hosts, and the same transfinite iteration and greedy rooted-petal argument of Section 3.3 apply.

The three-colour checker first tries the constant-repeat/constant-cross singleton-root theorem; it then tries variable repeat and crossing colours on all failed transitions. The latter is a finite search over 3^(2(n−2)) choices per b-root, with exact backtracking. Both tests are constructive, not simulations.

<a id="iteration"></a>

### 3.3. Iteration and disjoint witnesses at every infinite cardinal

Begin with an H-free two-vertex complete coloured host. Given safe gadgets for every a→b, iterate attachments over every edge and every desired colour, repeating countably often. At cardinal K use K fresh vertices per nonroot class and enumerate each round in a well-order of length at most K. Every finite H in the increasing union would already occur at a stage, and each edge eventually receives all its gadgets. To witness H after a recolouring through a chosen changed root, select one vertex from each nonroot class, avoiding changed neighbours of the finitely many already selected vertices, and all previously used petal vertices. At any stage <K this excludes <K choices, including when K is singular. Recursion gives K disjoint petals with the root the sole changed edge. Their colours after the recolouring are exactly H.

For precision, at petal stage $\alpha<K$ the previously chosen vertices form a set of size at most a fixed finite multiple of $|\alpha|$, hence less than K. At each within-petal choice, changed-neighbour exclusions are a finite union of sets of size less than K. Their union with the previously used vertices is still smaller than K; regularity of K is unnecessary. A finite forbidden copy in a union appears at one earlier stage because it uses finitely many vertices. The same observations justify all later tuple-extension iterations.

<a id="sequential-extension"></a>

### 3.4. Sequential extensions with a fixed forbidden core

**Lemma 3 (sequential extension).** Let H be a three-coloured target. Let D be a surjective induced subtarget with direct safe fixes for all six transitions. Suppose the omitted vertices can be ordered, so that for each vertex z added to the earlier set X a default colour d can be chosen with the following property: for every u in D, at least one of its two non-d colour degrees in D exceeds the corresponding number of edges from z to X, or its total non-d degree exceeds the sum of those two numbers. Then H has the strong rooted fixing theorem.

Maintain D-freeness. For every injective labelled tuple X, attach K new vertices of the required profile of z on X, default colour d elsewhere to old vertices and inside the new class. A D-copy using the class would assign some u in D to a new vertex. The non-d degrees of that vertex in the copy are bounded by the two stated attachment caps, which is impossible. Interleave all tuple attachments with all D-root fixing operations; extend each rooted D witness greedily in the appropriate later classes. The same cardinal argument gives disjoint petals. The base D is unchanged throughout the sequential extension. This is a per-colour sufficient test, not a necessary test, and it does not rely on a paired attachment.

**Scalar special case.** If every vertex of D has at least k+1 incident non-d edges in D and each newly appended vertex has at most k non-d edges to its earlier labelled tuple, the lemma applies with default d. This remains true for a whole sequence of such vertices: every attachment preserves the same D-free invariant, and the degree requirement is always checked in the original core D.

If the non-d graph of a surjective D remains connected after any at most two deletions, D has no d-cut of any actual colour. Section 3.1 then gives direct safe fixes for D using constant crossing colour d. We repeatedly combine this observation with the scalar special case.

<a id="four-colours"></a>

## 4. Targets using four or more colours

<a id="four-large-cuts"></a>

### 4.1. Large cuts and deviation counting

Assume n≥8 and r≥4 throughout this subsection. Write n=|H|. Suppose H is all-bad. If a c-cut has both sides of size at least 3, then for every other colour e take any compatible e-cut. After removing its at most two separator vertices, the surviving union of the two c-sides is connected by c-edges. Thus one exclusive e-side is contained in the at most two vertices of the c-separator. Each vertex of this small side has at most three incident edges not of colour e. Such high-degree vertices for different e are disjoint, since n−1≥7>6. There are r−1≥3 other colours but at most two such vertices: contradiction.

Consequently every c-cut has a side of size 1 or 2. Let W_c be the union of vertices occurring in any such small side of a c-cut (not merely the compatible cuts). Each W_c is nonempty, and these sets are pairwise disjoint, since each vertex in W_c has at most three incident edges not of colour c. Each vertex of W_c has at most two non-c edges going outside W_c, by its small-side witness. Put m_c=|W_c| and M=sum m_c. Every edge between different groups incurs at least one deviation from the group colour of an endpoint, so
$$
\sum_{c<e}m_cm_e\le 2M,\qquad \sum_{c<e}m_cm_e\ge (r-1)M/2.
$$
Thus r≥6 is impossible. For r=5, equality forces every m_c=1 and every group vertex to have exactly two non-own-colour neighbours, both in other groups. Each intergroup edge takes one endpoint's colour; all edges to outside the five vertices take the group vertex's own colour. Any c-cut isolates the unique v_c on its small side and its separator consists of the two non-c neighbours. Their mutual edge is one of their own colours, not c. Taking c=a gives no compatible cut, a contradiction. This proves r≥5 for n≥8.

<a id="five-small"></a>

### 4.2. Small orders with at least five colours

For n=4, at least four colours occur exactly once if r≥5. A colour occurring once can only have a cut with both sides singleton, and the separator is the complementary pair. At most two such complementary pairs have colour a, so a safe c exists. For n=5 and r≥6 some colour occurs fewer than n−3=2 times, so cannot have a cut. For n=5,r=5, all-bad forces each colour to occur exactly twice; its cut must have a singleton side and a two-vertex opposite side, giving a two-edge star. Its unique separator edge is not that colour. Thus c=a is safe. For n=6,7,r≥6 the lower bound r(n−3) on edges exceeds the available binomial(n,2) edges. For r=5 and n=6 or 7, each colour has at most respectively 3 or 5 edges, fewer than the 2(n−4) required for a cut with both sides at least two. Every colour has a centre with at most two incident non-own edges. The five centres are distinct, since 2(n−3)>n−1. The ten edges between centres incur at least ten deviations and the total capacity is ten, hence all ten edges take one endpoint's colour, each centre has exactly two deviations, and all edges to noncentres have the centre's colour. No noncentre can be a centre of any colour because it has at least four edges to the other colours' centres. Thus again c=a has no compatible cut. Orders below 4 cannot use five colours.

<a id="four-skeleton"></a>

### 4.3. The four-colour bounded skeleton

Assume r=4 and n≥8. In the inequality of Section 4.1 for r=4, the possible group-size multiset is (1,1,1,1), (2,1,1,1), or (3,1,1,1). Indeed two doubles already give 13 intergroup edges versus capacity 12, and size four plus three singletons gives 15 versus 14; increasing any group increases the left side by at least 3 per vertex and the right by 2. The corresponding slack in 2M−sum m_cm_e is 2,1,0.

Every vertex of W has at most two external deviations. Hence at most two vertices outside W can have an edge to W that differs from the W endpoint's own colour, and at most the respective slack number of such exceptional edges exist. Let E be the set of their endpoints outside W. Every other (generic) vertex has the same known profile to W, namely the group colours. There are at least two generic vertices since M+|E|≤6 and n≥8. Keep W, E and a single generic placeholder g. Edges in W and W–E and W–g are specified; E–E is specified, while E–g and generic–generic edges may be unknown and will never be used as evidence. The following finite enumeration exhausts this skeleton up to the naming of the at most two E vertices.

* Enumerate all intergroup edge colours with at most two deviations at each vertex; independently enumerate all intragroup colours.
* Distribute the remaining deviation budget (≤2) among W–E edges, including the possibilities of two exceptions sharing the E endpoint or having separate endpoints. Specify their colours and the mutual E edge if there are two. Every other W–E and W–g edge takes the W endpoint's group colour.
* For every c enumerate each A⊆W_c of size 1 or 2. Its forced separator N_c(A) consists of all outside vertices adjacent to A by at least one non-c edge, and is contained in W∪E, with no generic vertex. Retain the A with |N_c(A)|≤2. Their union must be W_c. Retain only skeletons in which each c admits such an A with |N_c(A)|<2 or |N_c(A)|=2 and its separator edge of colour a. These are necessary tests for an actual all-bad target. For |N|<2 we conservatively treat the cut as a possible obstruction, regardless of optional additional separator vertices.
* For every desired colour b≠a, try every b-coloured root pair R=ij in W and each crossing colour c. The allowed repeat colour d exists by Section 3.1. The pair-profile set P_R={(h(i,w),h(j,w)):w outside R} is exactly computed on W∪E∪{g}; all generic vertices have identical profiles. For a compatible cut with forced separator S=N of size exactly two, for either exclusive side X (small A or its complement outside S) compute the known pairs Q={(h(s0,x),h(s1,x)):x in X}, omitting unknown entries. Crossing would require Q⊆P_R in one of the two orientations of the root. Reject crossing if neither containment holds for either side. Require this for every compatible cut of c and reject c outright if any possible cut has |N|<2. The test only uses known profiles, so omissions cannot falsely certify safety.

The dependency-free exhaustive verifier [color4_skeleton.py](../sims/color4_skeleton.py) implements these steps with a=0 (renaming colours suffices). It visits 23 retained labelled skeleton cases with all groups singleton, 15 with one double, and 18 with one triple; all 56 cases pass for all three b≠a. The cases need not be distinct under isomorphism. The enumeration is over bounded skeletons, not an n cutoff; arbitrary colours on unknown edges and arbitrary numbers of generic vertices are permitted by the argument. Therefore every four-coloured H on n≥8 has safe gadgets for all recolourings.

<a id="four-small"></a>

### 4.4. Four-colour targets of orders four through seven

The independent bounded search [color4_small.py](../sims/color4_small.py) enumerates all possible all-bad targets up to the initial normalization of a compatible a-cut (a=0). To do so it chooses one compatible cut of each of the four colours; its cross edges have that colour, and its two-vertex separator, when present, has colour a. The initial cut is normalized by vertex permutation to a representative for every triple of side/separator sizes. Remaining cuts are enumerated as bitmasks, rejecting inconsistent prescribed colours. Every cut uses at least n−3 cross edges, which justifies the remaining-free-edge pruning. Unassigned edges are then filled by every possible colour. Every all-bad target occurs up to vertex permutation, because it possesses such a quadruple of cuts.

For each resulting target and b≠a, exhaust all b-coloured root pairs, allowed repeat colours and crossing colours. For each compatible cut and both choices of new-exclusive side, exhaust injections of its separator into the root and all assignments of that side to the other labels (allowing repetitions), checking each prescribed pair colour. A successful gadget has no such crossing assignment. This is the sufficient gluing criterion in Section 3.1, and its H-freeness follows from the singleton-root argument independently of this check.

Local Python runs:
```
patterns 4 leaves 18 distinct 18 stage [0,20,24,18]; bad 0
patterns 5 leaves 120 distinct 156 stage [0,55,190,120]; bad 0
patterns 6 leaves 306 distinct 1890 stage [0,152,834,306]; bad 0
patterns 7 leaves 624 distinct 70032 stage [0,367,2734,624]; bad 0
```
All four-colour orders are covered, since n≤3 cannot use four colours. Sections 3 and 4 prove Theorem 1 for r≥4.

<a id="small-three-colour"></a>

## 5. Three-colour targets of order at most seven

Throughout this section H uses all three colours. We first specify the two exceptional constructions, then give the exhaustive finite reductions covering all targets of order at most seven.

<a id="lexicographic"></a>

### 5.1. Lexicographic-power certificates

Let F be a fixed finite edge-coloured complete graph with m≥2 vertices. Consider all sequences over its vertex alphabet on the ordinal K that differ at only finitely many positions from a fixed sequence visiting every digit cofinally (e.g. at ordinal λ+t, with λ=0 or limit and t finite, use t mod m). The cardinality is K. Colour a pair by the F-colour of its digits at their first differing position. Every tail contains every digit cofinally; every cylinder obtained by fixing a prefix of length <K that agrees with the fixed sequence except finitely often contains K vertices, by changing one later digit.

A finite coloured graph W is attainable in this lexicographic host exactly when either |W|≤1 or it has a partition into at least two nonempty parts, with each pair of parts joined monochromatically, whose quotient embeds colour-preservingly into F, and every part is itself attainable. Necessity follows by partitioning an embedded W at the first differing coordinate among its vertices. Sufficiency follows recursively by choosing a later coordinate, putting the parts in distinct digit cylinders, and extending recursively inside those cylinders. The recursion decreases the number of vertices. The same sufficiency works with one vertex of W prescribed to be any fixed host vertex: choose the splitting coordinate arbitrarily late where that host vertex's digit equals its assigned quotient digit. Recursively embed its own part with that vertex still prescribed. For every other vertex the construction provides a disjoint terminal cylinder of K choices, with all inter-cylinder colours fixed.

To certify saturation of H, require H not attainable. For every base edge xy of colour a in F and every b≠a, choose a b-edge uv in H, recolour it a to form W, and find such a partition of W with u,v in different parts, whose quotient embeds into F with these parts mapping to x,y (in either order) and whose parts are attainable. This is sufficient for any actual host pair with first differing digits x,y: apply the partition at that very coordinate and recursively embed its parts, fixing the one prescribed vertex in each of the two rooted parts. The disjoint terminal cylinders allow greedy choices avoiding all other changed pairs, and K disjoint petals as above.

The exact partition recursion in the checker verifies the following explicit bases (strings in lexicographic unordered-pair order, as are all target strings below):

- H=012 (rainbow triangle), F=000112 on four vertices.
- H=000012, F=000112 on four vertices.
- H=001112, F=110111110212010 on six vertices.

Each base is independently tested for H-unattainability and every root edge/alternative-colour requirement, not just for induced H-freeness of F itself. The six-vertex base was located by a heuristic search, but only its finite exact certificate is used in the proof.

<a id="universal-core"></a>

### 5.2. Universal-vertex extensions

Suppose a surjective finite coloured graph C has fixing operations for every root transition on the class of C-free graphs, and no c-universal vertex (no vertex incident only to edges of colour c). Let H be obtained by adding any fixed number t≥1 of c-universal vertices, all mutually joined with colour c. For any C-free old host and any root transition, first perform the fixing operation for C, then add K new vertices of colour c to every vertex of the extended host and to one another. The latter extension remains C-free: any induced C using a new vertex would have a c-universal vertex. Following a perturbation, choose a C copy through the root using the fixing gadget, then choose t of the new vertices avoiding all changed neighbours of already selected vertices. This gives H. Repeating gives K disjoint petals when the fixing gadgets have K options; iterating the operations over every root gives an H-free host because it is C-free.

Two target representatives on five vertices remain after variable gluing and lexicographic checks: 0000011220 and 0000011221. Their vertex 0 is 0-universal. Their four-vertex cores have strings 011220 and 011221 respectively; each uses all three colours, has no 0-universal vertex, and passes the constant-repeat/constant-cross fixing criterion for all six transitions. The checker verifies each of these facts exactly. Thus the core-extension lemma handles them.

<a id="three-small"></a>

### 5.3. Orders three through five

The single dependency-free [checker](../sims/color3_small.py) enumerates restricted-growth strings on the binomial(n,2) unordered pairs using exactly three colours; these represent all colour permutations. It further identifies every vertex-permutation orbit by normalizing each permuted string. The first stage tries the constant gadget theorem; the second tries variable repeat and crossing colours for all failed transitions. The explicit lex and core certificates handle every remaining target.

Local run (counts of colour/vertex-isomorphism classes):
```
order 3 total,constant,variable,explicit [1, 0, 0, 1]
order 4 total,constant,variable,explicit [9, 6, 1, 2]
order 5 total,constant,variable,explicit [124, 116, 6, 2]
TOTAL [134, 122, 7, 5] PASS
```
The five explicit exceptions are exactly the three lex targets and two core targets listed above. The proof is exhaustive at these orders, and the extension lemma and variable-gadget/lex criteria also apply to larger targets.

<a id="three-six-seven"></a>

### 5.4. Orders six and seven

Fix the actual colour a of a root that will be changed; permuting colour names permits a=0. For every H, if some crossing colour c has no a-compatible cut, the singleton-root constant-repeat gadget glues freely with that crossing colour (see Section 3.1). Thus only H admitting a-compatible cuts of every colour needs checking for both changes 0→1 and 0→2. A cut is (A,B,S) with disjoint nonempty A,B, |S|≤2, all cross edges A–B of its own colour c, and if |S|=2, its edge of colour a.

The dependency-free C++ enumerator [color3_enum.cpp](../sims/color3_enum.cpp) constructs every such colouring, up to vertex symmetry and swapping colours 1/2:

1. Generate all unordered-side cuts by a separator bitmask and a proper nonempty split of its complement.
2. Select one a-compatible cut of colour 0, normalized by a vertex permutation to a representative for each triple of side/separator sizes. Select one cut of colour 1 and one of colour 2, rejecting inconsistent prescriptions. The separator edges for all three cuts have colour 0. The cross edge masks of distinct colours are disjoint. The remaining-edge lower bound n−3 per required cut is valid because |S|≤2.
3. Enumerate all three colours for every unassigned edge and store the resulting normalized labelled colouring in an exact base-three integer. Every all-bad colouring is represented: take one cut of each colour, permute the first cut to its normalized size representative, and select the resulting cuts and remaining colours.
4. Iterate through this set, deleting every vertex-permutation image and its colour-1/2 swap from the set after choosing a representative. Such permutations preserve the two required transitions jointly.
5. For each representative, enumerate all roots of desired colour b, all repeat colours allowed by the singleton-root twin argument, all constant crossing colours, and all compatible cut embeddings; require success for both b=1,2.
6. For failed transitions, enumerate every per-class repeat-colour vector and check H-freeness by exhaustive assignments of the target labels to the gadget labels (root labels used at most once). For each surviving gadget enumerate potential crossing partitions in which each new-side vertex has a uniform colour towards the old side. Enumerate all root injections and new-label assignments preserving internal colours. Each such assignment prescribes a partial vector of crossing colours; any extension of that partial vector would admit a possible crossing copy. Enumerate all crossing-colour vectors and accept one that avoids all the forbidden partial vectors. This is equivalent to the variable gluing criterion, with no approximations.

The local exact runs gave:
```
n=6: 226 cuts, 988 consistent cut triples, 27726 normalized labelled patterns
      393 symmetry classes, 365 constant, 22 variable, 6 residual
n=7: 595 cuts, 2842 consistent cut triples, 1769400 normalized labelled patterns
      5431 symmetry classes, 5258 constant, 137 variable, 36 residual
```
Counts of constant/variable classes here are for all-bad targets and actual colour fixed to 0; they are not counts of all three-colour targets of these orders.

All 42 residual representatives have exactly one 0-universal vertex. Delete it. Each core uses all three colours, has no 0-universal vertex, and passes the constant fixing criterion for all six actual/desired transitions, not only actual 0. The companion [certificate driver](../sims/color3_large_small.py) invokes the C++ enumeration, reads every residual target, checks the universal vertex and surjective core conditions, and uses the independent Python constant-gadget test from [color3_small.py](../sims/color3_small.py) on each core.

By the universal-vertex extension lemma, these cores give fixing operations for the original H while maintaining the stronger core-free invariant. As the root-fixing operations work with arbitrary K-sized classes, the transfinite construction and greedy disjoint petal argument apply. This finishes n=6 and n=7.

The two programs and all reproduction commands are specified in Appendix A. Their exact class counts concern all-bad targets with actual colour normalized to zero, not all coloured targets of those orders.

<a id="two-anchor"></a>

## 6. The pure two-anchor construction

Let C be any three-coloured complete graph on m≥3 vertices (not necessarily surjective), and let H consist of C and two anchors x,y, with every x-C edge of colour e and every y-C edge of colour f, e≠f. Let c be the remaining colour and t=xy. Suppose H uses all three colours. Then H admits safe fixing gadgets for every transition a→b (as defined in Section 1), and thus the full arbitrary-cardinality strongly induced-saturated H-free host theorem.

Every c-cut (A,B,S) with |S|≤2 must have S={x,y}. Indeed, if x is exclusive then its opposite exclusive side contains no vertex of C; it must consist of y, and then neither exclusive side contains C, impossible since m≥3. The same applies to y. Hence when a≠t, constant crossing colour c is safe without further conditions. When a=t, the two exclusive sides are nonempty unions of components of the graph J on C whose edges are the non-c edges. If J is connected, c is again safe. Assume J has at least two components. Use constant crossing colour c throughout.

In any crossing H the shared vertices are x,y, and every new-exclusive vertex has profile (e,f) to them, or the reversed profile under reversed root injection.

* If the desired colour is b=c, use a root pair of vertices in different J-components. Every core label has colour c to at least one root, and the two anchors have diagonal profiles (e,e),(f,f); no new label has the required profile in either orientation.
* If b is e or f, first suppose C contains a b-twin pair, meaning that its mutual edge is b and its profiles to all other core vertices are identical. These vertices are also b-twins in H. Choose them as roots and use any constant repeat colour d≠b. Every remaining label has diagonal profile, again impossible.
* Otherwise C has no b-twin pair. Without loss b=e (the f case exchanges x,y and e,f). Use x and a vertex u in a smallest J-component P as the root pair, and choose repeat colour b. This pair consists of singleton b-twin classes: there are no b-twins among core vertices, x is not a b-twin of any core vertex (a vertex outside that core vertex's J-component has colour c to it and e to x), and y has colour f to all core vertices and t≠b to x. Every eligible nonroot label belongs to P minus {u}: the other anchor has profile (t,f), t≠e because a=t and b=e, so its profile is not (e,f) or (f,e); a core label w has profile (e,col(uw)), and to qualify it must have col(uw)=f. Any two vertices in the new-exclusive side that are mapped to the same label would have to be b-twins in that side together with x,y. All their edges to the old-exclusive side are c, so they would be b-twins in H, impossible. Thus this assignment is injective. But the new-exclusive side contains at least one whole J-component and has size at least |P|, while only |P|-1 eligible labels exist. Contradiction.

For the first two cases choose a repeat colour avoiding the at most two root twin colours, as usual; in the third case the specified repeat colour was proved valid. Hence every fixing gadget is H-free by the root-twin quotient histogram lemma, and the crossing obstruction proves safe gluing. Iteration and the rooted witness argument from Section 3.3 complete the theorem.

<a id="large-cut"></a>

## 7. Three-colour targets with a compatible large cut

Let H be a surjective three-coloured target of order n≥8. Suppose some all-bad actual colour a has an a-compatible c-cut (A,B,S) with |A|,|B|≥3. We prove that H has the whole strong theorem, for every transition. The colours other than c are denoted e and f.

<a id="large-anchor-reduction"></a>

### 7.1. The two-anchor reduction

Let C be H[A union B] for the given large c-cut, so m=|C|≥6. The c-graph of C contains a spanning K_{|A|,|B|} and remains connected after deleting any two vertices. Write e,f for the other colours. For an e-cut, the surviving C cannot be split between exclusive sides. Thus one exclusive side is contained in the original separator S. Each vertex of that side has at most three incident non-e edges (at most one within its own side, at most two to the separator). Analogously for an f-cut. No vertex can have at most three deviations from each of two colours, since n-1≥7. The two nonempty small sides are disjoint subsets of S, forcing S={x,y}, with singleton e-side x and f-side y. In particular x has at most two non-e incident edges and y has at most two non-f incident edges; xy has colour a. Any e-cut or f-cut (even without compatibility) likewise isolates x or y respectively: the surviving C is connected, and the other anchor has too many edges in its own colour to lie on that exclusive side.

Apply the scalar extension lemma of Section 3.4 with D=C+y and d=e if D is surjective, or with D=C+x and d=f if that target is surjective. In C+y, any e-cut would have its small exclusive side contained in {y} because the surviving c-graph of C is connected. But y has at least m-2≥4 f-neighbours in C, so an e-cut isolating y is impossible with separator ≤2. Hence e is a safe constant crossing colour for D for every actual colour; the constant-repeat twin-quotient gadget theorem supplies all fixing operations. Every vertex of C has at least three c-neighbours in C, and y has at least four f-neighbours in C; thus every vertex of D has at least three non-e neighbours. The extension lemma applies with k=2, since x has at most two non-e edges. The symmetric argument works for C+x. In particular **every nonmonochromatic core C is solved outright**: C uses c and at least one of e,f, and adjoining the anchor of the other colour makes it surjective. This argument also handles monochromatic C whenever one anchor has an edge to C in the other's own colour.

<a id="large-monochromatic"></a>

### 7.2. Reduction to a monochromatic core

We now assume C is a monochromatic c-clique and neither C+x nor C+y is surjective. Thus every x-C edge is e or c, and every y-C edge is f or c. Put X={v in C:xv=c}, Y={v in C:yv=c}.

If a=c, each anchor already has one deviation at the other anchor, so |X|,|Y|≤1. If X={p}, the e-cut isolating x must have separator {y,p}, whose edge must have colour a=c. Thus Y={p}; symmetrically any nonempty Y forces X=Y={p}. So either both sets are empty or their common member is c-universal in H.

If a=e (the case a=f is symmetric after swapping anchors), x has at most two exceptions in C and y at most one. Two exceptions of x would force the e-cut separator to be those two core vertices, whose mutual colour c is not a=e. Thus |X|≤1, |Y|≤1. If Y={q}, the f-cut separator is {x,q}; its edge must be e, so q is not in X. Hence the nonempty exception sets are disjoint.

All these targets are f-twin-free (also e-twin-free): core vertices have at least m-1 c-neighbours within the core, each anchor has at most two c-neighbours, core-core edges are c, and the anchors have distinct profiles to generic core vertices. Thus a constant repeat colour f or e guarantees H-freeness of every root gadget by the injective label / changed histogram argument, regardless of the crossing colours chosen below. For the pure core with one universal vertex deleted the same argument applies with m-1≥5 core vertices.

<a id="large-common-exception"></a>

### 7.3. Pure anchors and a common exception

Suppose X=Y=empty and write t=xy. Every c-cut (with separator of size ≤2) has S={x,y}: if x lies on an exclusive side, the opposite exclusive side contains no core vertex and must be {y} if xy=c, forcing the x-side to contain no core vertex either, impossible. Similarly for y. For any actual colour a'≠t there is no compatible c-cut and constant c-crossing is safe.

For a'=t, use constant c-crossing. The two separator vertices x,y have profile (e,f) to every core vertex. If b=e, choose root x,u with u in C: every nonroot core label has profile (e,c) to these roots, and y has (t,f), neither of which equals (e,f) in either orientation because t≠e. The b=f case is symmetric. If b=c, use two core roots; every profile is (c,c), (e,e), or (f,f). No crossing core vertex can be mapped to a nonroot label. Repeat f or e and the H-freeness argument above finish all transitions for pure anchors. This proof works for a monochromatic core of size at least five.

If a=c and X=Y={p}, then p is c-universal. Deleting p gives the just-solved pure-anchor target D. D has no c-universal vertex (every core vertex has both anchor colours, and each anchor sees its own colour). The extension lemma with d=c,k=0 gives the full strong H-theorem. This handles the common exception without any bounded-order search.

<a id="large-single-exception"></a>

### 7.4. A singleton exception at the f-anchor

Assume a=e and Y={q}, with X empty or disjoint from {q}, as in Section 7.2. We need b=c or f. Use repeat f and constant f-crossing. Every f-cut isolates y, and its forced separator is {x,q}; the colours from y to these vertices are e,c, and the separator edge xq=e. For b=c choose root R=(y,q). For b=f choose R=(y,u) with u in C outside X union Y. In either case no nonroot label has profile (e,c) in either orientation to the roots: x has (e,e); for R=(y,u), q has (c,c); all other core profiles are (f,c). Thus singleton y cannot be the new-exclusive side.

If the large side is new-exclusive, the vertices of H-y, including both separator vertices, must embed into the gadget. H-y has no f edges, so repeat f forces n-1 distinct labels. Both roots must occur; in particular the actual y label must occur. It has at least m-2≥4 f-neighbour labels even after the root recolouring, whereas only one label can be omitted. This contradicts f-freeness of H-y. These gadgets therefore fix both transitions. For any other actual a'≠e, the unique forced f-cut separator has edge e, so no f-cut is compatible and the constant crossing theorem handles every transition. Hence this family has the full strong theorem.

<a id="large-last-exception"></a>

### 7.5. The remaining one-exception monochromatic core

The remaining target in the classification of Section 7.2 has monochromatic c-core C, e-anchor x with unique exceptional c-edge xp, f-anchor y with no exceptions, and xy=e. Delete p. The remaining pure two-anchor target D is surjective, has at least two non-c neighbours at every vertex, and has the direct fixing operations proved in Section 6. Adding p requires only one non-c edge (to y), so the one-vertex extension lemma applies with k=1. Thus this last family also satisfies the full strong theorem for *all* transitions. Consequently, if a target H of order ≥8 has even one all-bad actual colour admitting a compatible large cut, H itself satisfies the full theorem, not just the large-cut transitions. Sections 7.1–7.4 cover all other families for all transitions. This proves the claimed large-cut theorem.

<a id="small-side-groups"></a>

## 8. Compatible small-side groups

<a id="group-reduction"></a>

### 8.1. Group sizes and the bounded exceptional set

Fix n≥8, an all-bad actual colour a, and assume every a-compatible monochromatic cut has a side of size at most two. For d in {0,1,2}, define W_d as the union of all sides of size at most two of a-compatible d-cuts. All three groups are nonempty. Every vertex of W_d has at most three incident non-d edges, by a small-side witness; hence the groups are pairwise disjoint since n-1≥7. Every w in W_d has at most two non-d edges to H-W_d: its small-side witness lies wholly in W_d, and only its separator can contribute such edges. Write m_d=|W_d| and M=sum m_d. Every edge between different W groups incurs at least one external deviation, so
`m_0 m_1 + m_0 m_2 + m_1 m_2 ≤ 2M`.
Sorted decreasingly, the only possible size triples are (m,1,1), (2,2,1), (3,2,1), (4,2,1), (2,2,2). To see this, if the least size is ≥3 the inequality fails; if it is 2 then the other two must both equal 2. If the least size is 1 and the middle size b≥2, the largest size m satisfies m(b-1)≤b+2, which gives b=2 and m≤4.

The apparent unbounded case (m,1,1) in fact has m≤5 when n≥9 (and trivially m≤6 when n=8). Let W_e={x}, W_f={y}, with W_c the large group. The anchors have at most two non-own-colour incident edges each, since their small sides are singletons. Their mutual edge consumes at least one of the four deviations. Thus at most three vertices w of W_c fail the profile xw=e, yw=f. Call the other vertices of W_c regular for this argument. For every regular w, both x and y are non-c neighbours, so a witnessing small c-side S_w containing w must have separator exactly {x,y}, and xy=a. In C=H-{x,y}, the set S_w is a union of components of the non-c graph J, each component having size at most two. In particular every regular w belongs to a J-component of size at most two. If there are at least three regular vertices, a union of these small components of size 3 or 4 exists: accumulate components until reaching size at least 3, overshooting by at most one. Since |C|≥7, its complement has size ≥3. All cross edges are c and separator {x,y} has colour a, contradicting no compatible large cut. There can therefore be at most two regular vertices, and m≤3+2=5.

The same counting yields a finite external skeleton. Let W be the union of the three W_d, and E the set of vertices outside W with an edge to some W_d of colour not d. Put s=2M-(m_0m_1+m_0m_2+m_1m_2). There are at most s such exceptional edges and hence |E|≤s≤3. Every other vertex g (generic) has the uniform profile col(wg)=d for w in W_d. For n≥9, |W|≤7, |W union E|≤10; for n=8 all vertices are bounded anyway. Only colours internal to the unbounded generic set and its edges to E remain unspecified. This is a necessary structural reduction. Sections 9–12 provide the required gluing or extension constructions for every family, including arbitrary generic colouring.

<a id="balanced-groups"></a>

### 8.2. The balanced group family (2,2,2)

If group sizes are (2,2,2), the slack s is zero. Every intergroup edge has the colour of one endpoint's group, every W-G edge has its W endpoint's group colour, and every W vertex has exactly two external deviations. Here |G|=n-6≥2. Choose a generic-generic edge of colour d and delete W_d, obtaining D. The two other colours occur on W-G edges and d occurs inside G, so D is surjective. The non-d graph on D contains the complete tripartite graph on the two remaining groups and G, of sizes 2,2,|G|. This remains connected after any at most two vertex deletions; hence D has no d-cut and the constant-crossing fixing lemma applies for every actual colour. The non-d minimum degree is ≥4. Each removed vertex has at most two external deviations and at most one internal deviation, hence can be reattached with k≤3 by the one-vertex extension lemma, keeping D-free at every step. This solves all (2,2,2) targets.

<a id="larger-singletons"></a>

## 9. Larger singleton groups and zero-slack mixed groups

Let H be a three-colour-surjective complete graph of order n≥9. For an all-bad actual colour a suppose there is no a-compatible monochromatic cut with both exclusive sides of size ≥3. Let W_d be the union of the sides of size at most two of all a-compatible d-cuts. If the sizes are (m,1,1), then m≤4; moreover if m=4 the entire strong H-free induced-saturation theorem holds, for every transition and every infinite cardinal K, with K disjoint rooted witnesses per changed edge under changed degrees <K. In particular (5,1,1) is impossible. No restriction on the arbitrary generic-core colours is needed. The m=3 family is also entirely solved (Sections 9.3–9.4), including the explicit three-star residue, and Section 9.5 proves the full (4,2,1) family at n≥10 by sound sequential one-vertex extensions.

Recall an a-compatible d-cut is (A,B,S) with nonempty A,B, all A-B edges d, |S|≤2 and, if |S|=2, its edge a. All-bad means one compatible cut exists for each d. The W_d are disjoint; their vertices have at most three non-d edges in H and at most two non-d edges to the complement of W_d. These facts follow immediately from a small-side witness and n-1≥8. Use colours c,e,f and W_c=U, W_e={x}, W_f={y}, C=H-{x,y}, t=col(xy). Each singleton anchor has at most two deviations from its own colour.

<a id="singleton-classification"></a>

### 9.1. Component counting and the exact m=4 configuration

If m≥4 then some w in U has xw=e,yw=f: the four anchor deviations include at least one spent on xy, so at most three distinct core vertices can have a nonstandard anchor profile. Such a w has both anchor edges non-c. Every witness small c-side T containing w lies in U; its separator must contain x,y. Hence t=a.

Let J be the graph on C consisting of all non-c edges. Let L be the union of its connected components of order at most two. If t=a, every such component is itself an a-compatible small c-side (use separator {x,y}), so L is contained in U. Also |L|≤2: otherwise take a union of small components of total size 3 or 4 by accumulating until reaching three. Since |C|≥7 its complement has size ≥3, producing a forbidden compatible large cut. Any vertex w in U with both anchor edges non-c lies in L, since its small-side witness has separator {x,y}. More generally any witness T with separator contained in {x,y} is a union of J-components and lies in L.

Suppose m≥4. Then U-L has ≥m-2 vertices, each with a c-edge to at least one anchor.

**Case t=c.** Each anchor has at most one deviation to C. Thus m≤4; equality would force distinct p,q in U-L, x-p=c and y-q=c, and no other anchor exceptions. A small c-side T containing p has y in its separator. If the separator contains a core vertex, it must be q (because yq=c is y's only c-edge to C and a=c); otherwise T lies in L. Thus S={y,q}, x is opposite T, and x has only one c-neighbour in C, namely p. Hence T={p} and its J-neighbours are contained in {q}. Symmetrically q's J-neighbours are contained in {p}. Both belong to L, contradiction.

**Case t=e** (the t=f case exchanges x,e with y,f). Anchor y has at most one non-f edge to C. If y has no e-edge to C, any w in U with yw non-c has y in its separator; any second separator vertex must be an e-neighbour of y, hence x. So w lies in L. At most one other vertex of U has yw=c, giving m≤3.

Otherwise y has precisely one e-edge to a core vertex v, and every other y-C edge is f. Every w in U-L must have xw=c, hence at most two such vertices exist. This proves m≤4, and equality forces |L|=2, U-L={p,q}, with x-p=x-q=c and all other x-C edges e. A witness for p or q cannot have its separator contained in {x,y}, so must have S={y,v}. Consequently v differs from p and q, and x on the opposite side forces T to be contained in {p,q}. The J-neighbours of p are contained in {q,v}, and those of q in {p,v}. At least one of pv,qv is non-c, since otherwise p,q would lie in L. Thus v is outside L, and hence v is outside U. Finally x is the unique small e-side vertex; its non-e neighbours are exactly p,q, so e-cut compatibility forces pq=e. Write L={r,s}. Both r and s have colour c to every vertex of C outside {r,s}; rs may be any colour.

We have proved the following exact necessary configuration for m=4, up to swapping e,f:

- a=t=e, x-p=x-q=c, every other x-C edge e.
- y-v=e and every other y-C edge f, with v outside U={p,q,r,s}.
- pq=e; p and q have colour c to C outside {p,q,v}; at least one of pv,qv is non-c.
- r,s have colour c to C outside {r,s}.

The remaining edges of C are arbitrary, subject only to the initial hypothesis. The proof does not depend on the existence of an exact skeleton enumeration.

<a id="singleton-four"></a>

### 9.2. The m=4 construction

First suppose C contains an f-edge. Delete y and call the resulting target D. It is surjective: e occurs at x, c from r to p, and f in C. The graph of non-f edges on D contains x adjacent to all C. If x is deleted along with at most one other vertex, at least one of r,s remains; each is c-adjacent to all C outside {r,s}, so the surviving graph is connected, including the other of r,s if present (through a third vertex). Thus the non-f graph of D stays connected after any at most two deletions, and has minimum degree ≥3. There is no f-cut at all. The constant-crossing root-gadget lemma therefore gives every D fixing operation. Since y has exactly two non-f edges in H (to x,v), the one-vertex extension lemma with default f and k=2 applies. It gives the full strong theorem for H, not just the a=e transitions.

Now suppose C has no f-edge. Every f-edge of H is incident to y. Hence any f-cut has singleton exclusive side {y} and must have separator {x,v}, whose edge is e. For any actual a' different from e, there is no a'-compatible f-cut. Constant f-crossing thus gives all transitions with actual a'≠e.

It remains to construct both desired transitions for actual e. Use repeat colour f in each gadget. H is f-twin-free: any pair with mutual f must consist of y and some u in C-v, but another w in C-{v,u} has yw=f and uw≠f. The same argument applies to H-x. H-y has no f-edge at all. Thus each gadget is internally H-free by the singleton-root/histogram lemma, and the indicated restrictions on a large exclusive side plus the separator always force an injective label map.

**Desired c.** Use roots (r,p) (their edge is c), recolour to e, and use constant crossing f. Every f-cut has small side {y}, separator {x,v}. If y is the new-exclusive side it needs profile (e,e) to the two roots. No nonroot label has this profile: x has (e,c), y has (f,f), v has (c,col(vp)); q has (c,e), s has second coordinate c, and any other core label has first coordinate c. If instead the large side is new-exclusive, the side plus separator induces H-y on n-1 vertices and is f-free. Its embedding uses n-1 distinct labels. If the label y occurs, at least one f-neighbour label of y also occurs (there are n-3 such labels, and only one label is omitted), contradiction. If y is omitted, the labels form H-y with exactly the root edge changed c to e. Its colour histogram differs from H-y, contradiction.

**Desired f.** Use roots (y,p) (their edge is f), recolour to e, and constant crossing e. Every compatible e-cut has small side {x} because there is no large compatible cut and W_e={x}. Its separator must be {p,q}. If x is new-exclusive it needs profile (c,c) to the roots, impossible since the label y has no c-neighbour. If the large side is new-exclusive, the induced H-x on that side and separator is f-twin-free; every repeated label in an embedding would give an f-twin pair, so the map is injective on its n-1 vertices. Let H' be H with the root edge changed f to e, and let z be the omitted label. Equality of e-edge counts would imply
`E_e(H)+1-deg_e^{H'}(z)=E_e(H)-deg_e^H(x)=E_e(H)-(n-3)`,
so deg_e^{H'}(z)=n-2. But every label has at least two non-e neighbours in H': x has p,q; y still has n-4 f-neighbours; p,q have r,s; r,s have p,q; any other core label has r,s. Thus every e-degree is at most n-3. Contradiction.

These explicit gadgets are safe, and the arbitrary-cardinality iteration of Section 3.3 yields all rooted witnesses.

<a id="singleton-three-deletion"></a>

### 9.3. Deletion criteria for m=3

Let |U|=3 and O=C-U, so |O|≥4. For d one of e,f, let z be its singleton anchor and w the other singleton anchor. Define j_d as the number of colour-d edges between U union {w} and O. Each such edge is an external deviation of a W vertex. By the bounded small-side counting inequality the total number of external deviations from W to O is at most 3. In particular j_e+j_f≤3. Write D_d=H-z. If D_d is surjective and j_d≤1, then H has the full strong theorem.

Proof: the non-d graph of D_d has a connected spanning subgraph after any deletion of at most two vertices. If w is deleted, at most one other vertex is deleted, and the remaining U-O bipartite graph is complete with at most one missing edge, with side sizes ≥2,≥3. It is connected. If w survives, at most two other surviving vertices are not adjacent to it, by its non-own-colour deviation bound. Any disconnected component outside w has size ≤2. It contains no vertex of U, since each such vertex has at most three non-c edges in H and hence at least n-7≥2 non-d neighbours after deleting z and at most two others. A vertex of O in a disconnected component has a non-d neighbour among surviving U union {w}: there are at least two such vertices and at most one missing edge. This too is impossible. Thus D_d has no d-cut and its non-d minimum degree is ≥3. Anchor z has ≤2 non-d edges to D_d, so use the same one-vertex extension argument.

In particular both surjective anchor deletions imply this condition, since j_e+j_f≤3. Nor can both deletions be nonsurjective for m=3: each retains c and the other anchor's colour (there are ≥4 outside U and ≤3 exceptions in total), so both failures force C monochromatic c, x-C only e/c, y-C only f/c. If t=a the whole monochromatic C supplies a compatible large cut. If t≠a, every vertex of U must have a c-edge to at least one anchor, else its forced separator {x,y} is incompatible. Three such vertices require three distinct deviations and hence t=e or f; take t=e. Exactly two c-exceptions at x and one at y are forced, at distinct p,q and v respectively. The singleton f-cut then has separator {x,v}, with xv=e=t, again contradicting a≠t.

A useful further reduction when only D_d is surjective: even if j_d≥2, the following more local criterion works. If every vertex of O is incident to at most one colour-d edge from U union {w}, D_d is still 3-connected in its non-d graph. When w survives the previous proof uses the per-vertex condition unchanged. When w is removed, if U is split between connected components then each vertex of O has a non-d neighbour in surviving U. If the additional deletion is in U, |U'|=2 and |O'|≥4, so a split of U requires ≥4 missing U-O edges, more than the total budget 3. If the additional deletion is in O or absent, |U'|=3 and |O'|≥3. Every O' vertex has at least two neighbours in U', so all of O' must lie with the same pair of U' vertices (any two such pairs intersect); the remaining U' vertex cannot be isolated, by the n-7≥2 degree bound. Again impossible.

If some v in O has ≥2 colour-d edges from U union {w}, the non-d graph of D_d-v is 3-connected: its U union {w} versus O-v bipartite graph has sides 4 and ≥3 and at most one missing edge. After deleting at most two vertices the only possible disconnected case is the smaller O-v side reduced to one vertex with the missing edge, isolating its endpoint u on the other side. But u has a non-d neighbour inside U union {w}: for u=w use its at most two non-own-colour edges, and for u in U use its at most three non-c edges (the missing bipartite edge already consumes one). Hence it connects to the other vertices, which are joined to the surviving O vertex. If v has at least three non-d neighbours in D_d, restoring it preserves 3-connectivity. Otherwise v has at most two and is a valid one-vertex extension with default d. If D_d-v is surjective, extend v and z using the maintained D_d-v-free invariant and the same min-degree bound.

Thus the only m=3 case not covered by the preceding deletion method has, up to swapping e,f, D_e surjective, D_f not surjective, some v in O with at most two non-e neighbours in D_e and ≥2 colour-e edges from U union {y}, and D_e-v not surjective. In this residue all f-edges of H are incident to y and all e-edges incident to x or v; C-v is monochromatic c. We now close this case.

<a id="singleton-three-star"></a>

### 9.4. The unique three-star residue

Use the residue at the end of Section 9.3, and write A=C-v, a monochromatic c-clique of size N=n-3≥6. All f-edges are at y and all e-edges at x or v. Thus on A the usual anchor profile is (e,f,e), and every deviation from this profile is a c-edge. Write t=xy, u=xv, s=yv, where u is c or e. Let B_x,B_y,B_v be the maximum numbers of c-exceptions on A allowed by the known degree bounds. Directly,
```
B_x=2-[t!=e]-[u!=e]
B_y=2-[t!=f]-[s!=f]
B_v=2-[s!=e]
B_x+B_y+B_v=4-[t=c]-[u=c]-[s=c].
```
The last bound on v is within H-x. Every vertex of U is in A and has at least one exception, since otherwise its small c-side would need all three anchors in the separator. Hence total budget is ≥3 and at most one anchor-triangle edge is c. A vertex of A with exactly one exception at x, y or v belongs to W_c iff the opposite anchor edge s, u or t respectively has colour a. Indeed the other two anchors are precisely its forced separator; adding another core vertex to its small side cannot remove either. A vertex with two or three exceptions always qualifies as a singleton (at most one forced separator vertex).

The compatibility restrictions now give a unique pattern. The following finite **analytic budget classification** is on the three anchor edges, not on n.

* If exactly one of t,u,s equals c, total budget is three. Each of the three U vertices has a single exception, all three budgets are used and their opposite edges must all be a. For t=c, both B_x and B_v are positive, so s=a=t, impossible. For s=c, again B_x,B_v>0, so s=a=t, impossible. For u=c, B_v>0 implies a=t. If t=f then B_y>0 forces a=u=c, impossible. If t=e then B_x>0 forces a=s=e; now y has exactly the two non-f neighbours x,v and the separator edge u=c, incompatible with a=e. Thus no triangle edge is c.
* Consequently u=e, t,s in {e,f}; total budget four. No singleton exception can qualify if a=c, and three vertices with at least two exceptions would exceed the budget, so a is e or f.
* If t=e,s=f the budgets are (2,1,1). For a=e every qualifying vertex must have a y- or v-exception, so at most two qualify. For a=f the only way to have three qualifying vertices is two x-only exceptions and one double y,v-exception (x-only singles are the only eligible singles). But x then has exactly two non-e neighbours in A, with mutual c, so its singleton e-cut is incompatible with a=f.
* If t=f,s=e the budgets are (1,1,2). For a=e every qualifying vertex must have an x- or y-exception, so at most two qualify. For a=f three qualifying vertices force two v-only exceptions and one double x,y-exception at some p. Then the only non-f neighbours of y are v,p, whose edge is e, incompatible with a=f.
* If t=s=f the budgets are (1,2,1). For a=f every qualifying vertex must have an x- or v-exception, so at most two qualify. For a=e three qualifying vertices force two y-only exceptions and one double x,v-exception. The two non-f neighbours of y then have mutual c, incompatible with a=e.
* Thus t=s=u=e. The f-cut of y forces a=e and B_y=0. Anchor v cannot be in W_e; if it had at most one c-exception it would have a singleton e-cut, so it has exactly two, at p,q. Anchor x is in W_e, but two c-exceptions at x would have mutual c, not a=e. So x has at most one, and exactly one is needed to obtain three distinct W_c vertices. Write r for that exception, distinct from p,q.

We have obtained precisely the following pattern: triangle x,y,v all e, y-A all f, x-A all e except xr=c, v-A all e except vp=vq=c, and A all c. There are exactly three c-exception vertices p,q,r. All other A vertices have the usual profile. The classification is uniform in N.

**Safe gadgets for the unique pattern.** H is f-twin-free (only y has f-edges, and y has at least six f-neighbours); the same is true after deleting any one or two A vertices. All f-cuts isolate y with separator {x,v} of colour e. So actual a'≠e has a safe constant f-crossing for every desired colour. For actual e, repeat f in both gadgets.

Desired c: choose roots (p,r), whose edge is c, recolour to e and cross f. The small f-side y needs profile (e,e) to the roots, and no label has it: x has (e,c), v (c,e), y (f,f), and every other A label (c,c). For the large new-side, H-y must embed injectively into the labels because it is f-free. If y is used, at least one f-neighbour label of y is used (only one omitted label), impossible; if y is omitted, the changed root edge gives a different histogram. This rules out both sides.

Desired f: choose roots (y,p), recolour to e and cross c. The original compatible c-cuts have small sides T among {p},{q},{r},{p,q}, with separator {x,y} for p/q or {v,y} for r. All small-side vertices require profile (e,f) in some common root orientation. The gadget nonroot profiles to (y,p) are (e,e) at x, (e,c) at v and (f,c) at every remaining A vertex; neither (e,f) nor (f,e) occurs. If the large side is new-exclusive, the f-twin-free H-T embeds injectively into n-k labels, k=|T|≤2, including both root labels y,p. In H-T there are N-k f-edges and 2N-k e-edges (every T vertex has exactly one e-edge, with no e-edge inside T). In modified H' there are N-1 f-edges and 2N+1 e-edges. Exactly k labels are omitted, neither y nor p. To account for the f-edge difference k-1, exactly k-1 omitted labels must belong to A; hence one omitted label is x or v. But either has at least N e-neighbours, so deletion loses at least N e-edges, whereas equality of e-counts requires a loss k+1≤3. Since N≥6 this is impossible.

Thus the residue has all fixing operations, closing the entire m=3 case. Together with Sections 9.1–9.3, **every (m,1,1) family with m≥3, n≥9 is either impossible or fully solved**.

<a id="zero-slack-mixed"></a>

### 9.5. The zero-slack family (4,2,1)

Let n≥10 and suppose the compatible small-side sizes for an all-bad a with no compatible large cut are (4,2,1). Denote W_c=U (four vertices), W_e=V (two), W_f={w}. The cross-group edge count is 4*2+4+2=14=2*7, saturating the external-deviation bound. Consequently every intergroup edge takes one endpoint's group colour, every group vertex has exactly two non-own-colour edges to other groups, and every W-to-outside edge takes the W endpoint's group colour. Write G for the remaining vertices; |G|=n-7≥3.

For d=f, D_f=H-w has its non-f graph containing the spanning complete bipartite graph between U union V and G, both sides of size ≥3. It remains connected after any at most two deletions and has minimum non-f degree ≥3. If D_f is surjective, it has all fixing operations with constant f-crossing. Reattach w by the one-vertex extension lemma (two deviations).

For d=e, D_e=H-V has its non-e graph containing the spanning K_{5,|G|} between U union {w} and G. Moreover every U vertex has a non-e edge to w (intergroup colours c or f), w has non-e edges to U, and each G vertex has five non-e edges to these groups. So every vertex of D_e has ≥4 non-e neighbours. If D_e is surjective, it has all fixing operations with constant e-crossing. Attach the two V vertices in sequence with default e, each with at most three deviations to the earlier labelled tuple (two external deviations and at most one to the other V vertex). Retain the D_e-free invariant throughout; the min-degree 4 condition is on D_e, not on the partially extended target. Each appended vertex receives an independent K-class of choices, as required by Section 3.4.

If neither D_f nor D_e is surjective, note D_f contains c and e on U-G and V-G, so it has no f-edge; D_e contains c and f on U-G and w-G, so it has no e-edge. Therefore both H[U] and H[G] are monochromatic c. Delete U. The target D_c=H-U uses e and f on V-G and w-G, and c inside G. Its non-c graph contains spanning K_{3,|G|}, hence is 3-connected and has minimum non-c degree ≥3. Add all four U vertices in sequence with default c, each having exactly two non-c edges externally and none inside U. Retain the D_c-free invariant.

For clarity, the sequential extension used in the last two paragraphs follows directly from the one-vertex construction: for every labelled tuple of the base D and each successive added label, attach a K-class whose non-default old edges hit only the ≤k specified positions. Since every vertex of D has at least k+1 non-default neighbours, D cannot be created at any attachment. Interleave all tuple attachments with D fixing operations; after a recolouring, extend every rooted D witness greedily through the successive classes avoiding fewer than K changed neighbours at each step. This works for all infinite K and gives K disjoint rooted H witnesses. 

This proves the full (4,2,1) family at n≥10. Section 11 supplies the order-eight and order-nine cases, where the outside side can have fewer than three vertices.

<a id="mixed-groups"></a>

## 10. The remaining mixed groups

We prove the entire strong theorem for group sizes (3,2,1) and (2,2,1) whenever n≥10, with no condition on the colours in the generic core.

<a id="mixed-setup"></a>

### 10.1. Cores and deviation budgets

Write U=W_c, V=W_e, W_f={y}, with c,e,f distinct. Let W=U union V union {y}, let E be the outside vertices incident to an external deviation at a W vertex, and G the other outside vertices. All w-G edges have w's group colour. Every w in W has at most two non-own-colour edges to the complement of its own group (its external deviations). Between different groups every edge spends at least one such deviation; an edge whose colour is neither endpoint group spends two. Hence the number of W-E exceptional edges plus the number of intergroup off-palette edges is at most
`s=2|W|-sum_{i<j}|W_i||W_j|`.
If this budget is saturated, each group vertex has exactly two external deviations. Here s=1 for (3,2,1), s=2 for (2,2,1), and |G|≥3 when n≥10.

Call a finite surjective three-coloured graph D a d-core of strength k if its graph of non-d edges is connected after deleting any at most two vertices and has minimum degree ≥k+1. There is no d-cut of D, so the constant crossing theorem gives every D fixing operation. Any sequence of extra vertices, each with at most k non-d edges to the earlier labelled tuple, can be appended keeping the D-free invariant: attach a fresh K-class for each tuple and next label, default all edges d except the ≤k specified non-d positions. A D-copy touching that class would have a vertex with at most k non-d neighbours, impossible. Interleave all tuple and root attachments in countably many rounds; extend every recoloured rooted D witness greedily through the successive classes. This gives all strong H witnesses, including singular K. 

A graph connected after every deletion of at most two vertices remains so when adding a vertex with ≥3 neighbours in it; minimum degree ≥k+1 persists if the new vertex has at least k+1 such neighbours. We repeatedly use the complete bipartite graph between W minus the deleted group and G as a spanning robust non-d subgraph, whenever both sides have size ≥3.

<a id="mixed-321"></a>

### 10.2. The family (3,2,1)

Let |U|=3, |V|=2, |E|≤1.

First consider the base H[U union V union G], whose non-f graph contains spanning K_{5,|G|}. If D_f=H-y is surjective, it is an f-core of strength 2: the potential E vertex has ≥4 non-f neighbours among U union V (only one W-E exception), so it can be included while preserving 3-connectivity and min degree ≥3. Reattach y (at most two deviations).

Otherwise all f-edges of H are incident to y. Consider B_e=H[U union {y} union G]. The non-e graph contains K_{4,|G|}, and minimum degree is ≥4. Indeed if |G|≥4 this follows from that bipartite graph. If |G|=3, n≥10 forces |E|=1, using the whole slack budget; thus every U-y edge takes c or f, each U vertex has an extra non-e neighbour y, y has all three U vertices, and G vertices have the four group neighbours. If B_e is surjective, it is an e-core of strength 3. Include the possible E vertex if it has ≥4 non-e neighbours in B_e, otherwise append it with at most three. Then append both V vertices with at most three non-e neighbours to earlier vertices (two external deviations and at most one within V). All append operations retain the same base-core invariant.

If B_e is not surjective, it contains c and f on U-G and y-G, so it has no e-edges. As all f-edges are at y, both U and G are monochromatic c. Then B_c=H[V union {y} union G] is surjective (c inside G, e and f to G) and a c-core of strength 2 by K_{3,|G|}. Include the possible E vertex if its non-c degree to B_c is ≥3, otherwise append it with at most two. Append all U vertices with at most two non-c earlier neighbours, since U is monochromatic c. This exhausts the possibilities.

<a id="mixed-221"></a>

### 10.3. Choosing a base for (2,2,1)

Now |U|=|V|=2, |E|≤2. First, if B_f=H[U union V union G] uses f then it is surjective and an f-core of strength 2 by K_{4,|G|}. When |E|=2 each outside exception vertex has only one W-E exceptional edge, so both have ≥3 non-f neighbours in B_f and can be included. If |E|=1, include it when it has ≥3 such neighbours, otherwise append it with at most two. Append y with at most two deviations. Therefore suppose B_f has no f-edges. In particular U and V have internal colour c or e and all U-V edges have colour c or e; G uses only c,e.

Call one of the two-element groups *good* for its own default colour d if its internal edge has colour d, or at least one of its vertices has at most one external deviation. A good group can be appended in sequence with at most two non-d earlier edges per vertex: if its internal edge is non-d, put a vertex of external deviation count ≤1 second. A group that is not good has non-own-colour internal edge and two external deviations at each vertex. Since each vertex is in a compatible small side, that side must contain its group mate, and the two external deviation sets must coincide (both size two, both contained in the separator). Their mutual separator edge has colour a.

Both groups cannot be not good. If they were, identical external deviation sets within each group force the U-V 2x2 colour matrix to be constant: columns constant by U's common set, rows constant by V's common set, since all entries are c or e. Suppose all entries are c. Then V's separator is U, whose internal edge is e, so a=e. U's two common external deviations cannot be in V, hence must be at y and one vertex z in E: two common E vertices would use four exceptional edges, exceeding s=2. Both U-z edges are exceptional, using all slack. Thus y-z=f (the y endpoint's own colour). But U's forced separator is {y,z}, incompatible with a=e. The all-e matrix is symmetric. This proves at least one group is good.

We can choose a good default d in {c,e} whose base B_d=H[(W minus W_d) union G] is surjective. If the other pair is not good, its internal edge is d and lies in B_d (f is absent from B_f). If both pairs are good, choose d occurring on an edge inside G (there is such an edge, c or e). The remaining two colours occur on W-G edges. In either case B_d is a d-core of strength 2 by K_{3,|G|}. We next show how to handle E before appending the good W_d.

<a id="mixed-exceptions"></a>

### 10.4. The two-exception obstruction

If E is empty, append W_d. If |E|=1, include its vertex when it has ≥3 non-d neighbours in B_d, otherwise append with ≤2, then append W_d.

If |E|=2, write E={v1,v2}. Each vertex has exactly one exceptional W-E edge, consuming all slack s=2. Every intergroup edge takes an endpoint's colour and every W vertex has exactly two external deviations. Let a *missing* edge mean an edge of colour d from v_i to W minus W_d; each v_i has at most one. A v_i without a missing edge has three non-d neighbours among the remaining group vertices. More generally if one v_i has ≥3 non-d neighbours in B_d, include it and then include or append the other according as its non-d degree to the enlarged core is ≥3 or ≤2.

The only remaining case is that each v_i has exactly two non-d neighbours in B_d, both in W minus W_d. Each has one missing edge to a group vertex z_i and every v_i-G edge is d. If v1v2=d, append both sequentially with at most two deviations. If v1v2≠d and z1≠z2, include both: their two-neighbour sets in the three remaining group vertices have union of size three. After any deletion of ≤2 vertices, either both v_i survive and at least one still touches the surviving base (their mutual edge is non-d), or only one survives and at least one of its two base neighbours survives. The enlarged non-d graph stays connected and min degree ≥3.

Thus suppose z1=z2=z and v1v2≠d. Both exceptional edges are from z to E and spend its entire two external deviations. A compatible small-side witness for z must have separator exactly {v1,v2}, so col(v1v2)=a. If a=f, we can instead use the f-core H[U union V union G union E]: its non-f graph contains K_{4,|G|} and both E vertices have at least four non-f neighbours among U union V, since their exceptions are of colour d≠f (or the exceptional endpoint is y, deleted). It uses f on v1v2, and c,e to G; append y. Hence a is the colour in {c,e} other than d.

By symmetry take d=c, a=e. Put P=(W minus W_c) minus {z}, a two-vertex set. If its edge were e, the pair {v1,v2} would be an e-compatible small c-side: all its edges to the complement of P and the pair are c (to U by ordinary W-E profile, to z by the exceptional edges, to G by the low-degree assumption). This would place v1,v2 in W_c, contradicting their membership in E. So col(P)≠e.

If z=y, y's edges to U and V all have colour f (its two external deviations are spent on E). Each U and V vertex therefore has one deviation at y and exactly one in the other pair. The U-V matrix is a checkerboard of c,e, since each U row has one e and each V column one c. The two V vertices have different external deviation sets. Their internal edge must be e: otherwise each would require its group mate in its small side and the two ext deviation sets would have to coincide. But P=V, contradicting col(P)≠e.

Finally z is a vertex of V. Its internal edge to the other V vertex must be e, for the same common-deviation-set reason: z's deviations are exactly E, while its mate has two deviations none in E. We can now use default e instead. The base H[U union {y} union G union E] has the spanning non-e K_{3,|G|} on U,y,G and each E vertex has all three non-e neighbours in U union {y}, by their ordinary profiles (the sole exceptions are to z, deleted). It is surjective: e occurs on v1v2, c and f on U-G and y-G. It is an e-core of strength 2. Append V, whose internal edge is e and whose external deviations are at most two each. This handles the last obstruction.

Therefore both mixed group families are completely covered for n≥10. The argument is analytic and uses only the external-deviation budget, the compatible separator condition and the root-gadget and singleton extension lemmas. Sections 11 and 12 treat the smaller-order cases and the two smallest singleton-group families.

<a id="eight-nine"></a>

## 11. Exact order-eight and order-nine reductions

The finite certificates in this section prove the strong theorem for every three-colour target of order eight and, at order nine, for every remaining compatible small-side family except (1,1,1). The latter family is covered without an order cutoff by Section 12. All certificates use the sequential extension lemma of Section 3.4 with a fixed base core having direct safe fixes for every transition.

<a id="eight-nine-enumeration"></a>

### 11.1. Exhaustive enumeration and certificate search

Use colours 0,1,2. For actual colour a, W_d is the union of all sides of size one or two of a-compatible d-cuts. Recall that compatibility means a separator S of size ≤2, with colour a on its edge if |S|=2. For n≥8 the all-bad small-cut reduction shows all W_d nonempty, disjoint, and each member of W_d has at most two non-d edges outside its group and at most three in the entire graph. The group-size multisets are (m,1,1), (2,2,1), (3,2,1), (4,2,1), (2,2,2). At n=8 trivially m≤6; at n=9 Section 9 rules out m≥5 and solves m=3,4. The balanced family (2,2,2) and targets with a compatible large cut are already covered by Sections 7 and 8.2.

For each remaining n and size multiset assign the group labels consecutively, in decreasing size order, renaming colours if needed. Test all three actual colours, so this normalization loses nothing. The [exact C++ checker](../sims/color3_group_orbit_agent8.cpp) enumerates as follows.

1. Enumerate all edges between distinct groups and from a group to outside W. Every group vertex is constrained to have ≤2 external deviations. All remaining edges are intra-group or between outside vertices. Remove orbits of the external pattern under independent permutations of each group and the outside set; the subsequent enumeration is invariant under these permutations. Encoding is injective base three in a 64-bit integer (at most 36 edges, hence 3^36 < 2^64).
2. Enumerate all intra-group colours, pruning when a group vertex has >3 deviations in total. Outside-outside edges are still unknown. For a small side T contained in W_d its minimal forced separator is the union of all non-d neighbours of T outside T; every edge incident to T is already specified. A singleton or pair T can be a compatible cut side iff the forced separator has size ≤2 and, when size two, its edge has colour a. The opposite side is nonempty since n≥8. If a size-two separator edge is unknown, allow every a conservatively. Reject the partial colouring only if for every a some W_d cannot be covered by such possible sides.
3. Partition outside vertices by identical profiles to the fixed group vertices. Enumerate every complete outside colouring up to permutations within each profile class. For each class-size partition cache exact representatives by iterating all ternary edge strings and marking every image under the within-class permutations. This uses only the known automorphisms of the external pattern and does not assume any symmetry of the arbitrary outside colouring. The combined two-stage reduction therefore covers every target up to relabelling; duplicates may remain.
4. For each complete candidate and actual a compute the exact W_d by testing every singleton and pair, not only the specified group labels. Keep only the exact prescribed groups. Detect compatible large cuts independently by deleting every permitted separator S and computing components of the non-d graph: all crosser colours are d precisely when both sides are unions of those components. A bitset subset-sum tests whether any union has size between 3 and n-|S|-3. Candidates with a large cut use Section 7.
5. For every remaining candidate, search induced surjective proper cores D and a sequence of all other labels satisfying Section 3.4. At each step try every default d. A base D is accepted only if it has direct safe constant-repeat, constant-crossing fixing gadgets for every transition. For each actual a compute which crossing colours have compatible cuts (component disconnection after allowed separators). If any colour has no cut, every transition is safe by the root-twin lemma of Section 3.1. Otherwise enumerate every desired-colour root pair, every repeat colour avoiding the twin colours of the two roots, and every crossing colour. Enumerate every compatible cut and both exclusive-side orientations via all proper nonempty unions of components. For the new-side vertices exhaust all assignments to nonroot gadget labels, allowing repeats with the repeat colour, and exhaust injections of the shared separator into the root. Reject a gadget whenever such a crossing assignment exists. This tests exactly the sufficient gluing criterion, including the root edge being a when the separator has size two. The root-twin lemma gives internal D-freeness independently. If no proper core certificate is found, the checker attempts direct gadgets for the original target and reports failure if neither approach works.

No random sampling, numerical tolerance, or assumed colour distribution is used. Every retained non-large-cut case in the completed runs below passed by a **proper core and sequential extension**; the fallback direct original-target test was not needed.

<a id="eight-nine-table"></a>

### 11.2. Complete finite run table

External orbits and leaves count the two-stage normalized enumeration; exact and subsequent columns count (candidate, actual-colour) pairs. They are not counts of nonisomorphic targets. Intra-group enumeration intentionally need not quotient the stabilizer of the external pattern. Large-cut cases are classified separately by Section 7.

| n | group sizes | external orbits | completed leaves | exact groups | large cut | proper core | unresolved |
|---|---|---:|---:|---:|---:|---:|---:|
| 8 | (4,2,1) | 3 | 1 | 1 | 0 | 1 | 0 |
| 8 | (3,2,1) | 48 | 18 | 18 | 0 | 18 | 0 |
| 8 | (2,2,1) | 385 | 799 | 629 | 0 | 629 | 0 |
| 8 | (3,1,1) | 1110 | 13829 | 7158 | 5438 | 1720 | 0 |
| 8 | (4,1,1) | 1006 | 6330 | 467 | 409 | 58 | 0 |
| 8 | (5,1,1) | 549 | 4411 | 70 | 70 | 0 | 0 |
| 8 | (6,1,1) | 73 | 7070 | 7070 | 4454 | 2616 | 0 |
| 8 | (2,1,1) | 962 | 82464 | 43502 | 70 | 43432 | 0 |
| 8 | (1,1,1) | 476 | 1451322 | 687666 | 1875 | 685791 | 0 |
| 9 | (4,2,1) | 3 | 3 | 3 | 0 | 3 | 0 |
| 9 | (3,2,1) | 48 | 76 | 76 | 0 | 76 | 0 |
| 9 | (2,2,1) | 385 | 7623 | 5663 | 0 | 5663 | 0 |
| 9 | (2,1,1) | 962 | 2292426 | 1193014 | 1407 | 1191607 | 0 |

Every listed run returned exit status zero. Each retained non-large-cut case has a proper-core sequential-extension certificate; the fallback direct original-target test was not used. Appendix A gives the exact implementation and commands. This proves the required finite cases by exhaustive structural coverage, not by extrapolation.

<a id="symbolic"></a>

## 12. A bounded wildcard proof for arbitrary generic cores

We now cover (1,1,1) at n≥9 and (2,1,1) at n≥10. The argument permits arbitrary colours and arbitrary multiplicities in the generic set. Its finite objects are bounded structural skeletons and sound relaxations of assignments, not a finite list of complete targets. A mask is a nonempty set of allowed colours. A negative search in an overapproximation is used to exclude an actual crossing copy; a positive relaxed assignment is never treated as a realized copy.

<a id="symbolic-skeleton"></a>

### 12.1. Bounded skeleton enumeration

Fix an all-bad actual colour a with no compatible cut having both sides of size ≥3. Let W_d be the union of all size-one or size-two sides of compatible d-cuts. These sets are nonempty, and any vertex in W_d has at most three incident non-d edges; they are pairwise disjoint when n≥8. Moreover every w in W_d has at most two non-d neighbours *outside its own W_d*, since any size-two side containing w is itself contained in W_d.

Write W as their union, own(w)=d for w in W_d. Every edge between different W groups incurs at least one external deviation. Therefore the number of W-to-outside exceptional edges is at most 2|W| minus the sum of m_i m_j over i<j, where m_i=|W_i|. In both remaining regimes this upper bound is 3. Let E be the set of outside vertices incident with such deviations, and G the other vertices. Then |E|≤3, and every W–G edge has the colour own(w). All colours on E–G and G–G remain free.

Use nmin=9 for sizes (1,1,1) and nmin=10 for (2,1,1). The minimum |G| is gmin=nmin-|W|-|E|≥3. For each fixed size pattern and actual colour, enumerate all colours on W, then external deviations up to the per-vertex budget. New exceptional vertices are numbered in order of their first exceptional adjacency to W, with all possible colours and assignments within a tie; old exceptional vertices are reused in all possible subsets. Enumerate E–E edges freely. This includes every actual skeleton, up to renaming exceptional vertices. For singleton groups normalize a=0, and for the double group label its colour 0, so that a=0 or a=1 suffices.

For a proposed small side A contained in W_d, with |A| in {1,2}, the forced separator N consists of all outside vertices adjacent to A by a non-d edge; N is wholly contained in W union E. If |N|>2 or |N|=2 with edge colour not a, discard A. Otherwise N itself is a compatible separator; the opposite side is nonempty because of the order lower bound. Retain skeletons where the union of all such A is exactly W_d for each d. This is necessary; it need not exclude additional cuts or additional W members in some abstract completion. Those are excluded by the hypotheses on the actual H, not by speculation about wildcard colours. Every actual compatible cut has such a small side, and its S is N enlarged by at most 2-|N| vertices with the required separator colour. All these optional enlargements are included in the certificate.

<a id="symbolic-projection"></a>

### 12.2. Cut and assignment projection

The checker uses a bounded model with vertices W,E and a finite sample from G. A colour mask is a set of allowed colours for an edge, not a particular selection. In the initial model W,E edges and W–G edges are exact, E–G and G–G have mask {0,1,2}. Generic vertices are split into profile types; all members of one type have the same allowed profile on E, and every G–G edge has one common mask P. Each type is either exact-sized (all its vertices are represented) or large, represented by a sample of at least three vertices, with arbitrary actual multiplicity at least that sample size. Initially one large type of sample size gmin is sufficient.

When the checker attempts a proper core D, it deletes only bounded vertices and retains at least one W vertex and all G. These restrictions are deliberate: they make the following finite projection valid without any bound on |G|.

**Cut projection.** Every actual compatible cut of D has a sample projection with both exclusive sides nonempty, its entire shared separator, all retained bounded vertices, and all exact-sized generic types. For a large type, take the members of S first and choose representatives from each exclusive side if that side has not yet been represented. No type needs more than three mandatory representatives: with two members of S from that type, some retained bounded vertex is outside S, so at most one exclusive side is unrepresented; with one member of S at most two further representatives are needed; with none at most two. Fill the sample to its prescribed size arbitrarily using other vertices of that type. Rename within types to fit the sample model. Every projected actual edge is permitted by its mask. In the original-H case the entire small side in W and its forced separator are preserved, so the projection is among the optional-separator cuts of Section 12.1.

For a proper core, after choosing S, form the graph on the sample minus S of edges whose mask does not contain c. The sides of a possible projected c-cut must be unions of components of this graph. Enumerating all nontrivial unions up to exchanging sides is exhaustive. Both sides are tested in the crossing check.

**Assignment projection.** For a chosen root pair R of known desired colour, retain individual labels for W,E and exact-sized generic types. Represent all nonroot labels of each large generic type by a single *unlimited relaxed pool*. Between different generic pools the allowed mask is P, within one pool it is P union {d}, since two real labels may differ or coincide. For a pool and an individual generic label the mask is P; for a pool and a bounded label it is the corresponding profile mask. For two equal individual labels require colour d; otherwise use their edge masks. These relaxations only add possible assignments. In particular a generic pool is not an actual gadget class, and there is no assumption that a generic type is monochromatic or a twin class.

For each projected cut and each injection of S into R, run finite backtracking assigning the sampled side vertices to the allowed individual labels or pools. Require nonempty intersection of the edge masks on both sides of every required colour equality. If two vertices map to the same individual nonroot label, reject that pair when the two source vertices are provably not d-twins: either their mutual mask excludes d, or a third sample vertex has disjoint adjacency masks to them. For the original H there is a further sound test: a vertex in W_d cannot be twins with a vertex in W_e for e ≠ d or with a vertex outside W. A twin transposition is a colour-preserving automorphism of H, hence preserves each exact W_d defined using a-compatible cuts. No such restriction is used for proper cores.

Why does failure of this relaxed backtracking rule out an actual crossing? Project the source side as above and project the actual gadget assignment to individual labels or pools. Every actual colour equality gives a nonempty mask intersection, and every equal-label assignment implies genuine twins by the constant crossing colour argument. Consequently a genuine assignment always survives the relaxed tests. Source sample selection and root-label choice need not be coupled: the edge masks are uniform by profile type, and exact-sized vertices are retained in full.

**Root repeat selection.** For each chosen root u, the set of possible twin colours is overapproximated by all d for which some sample vertex is not provably a non-d-twin of u. If an actual twin is unsampled, a sampled vertex of its type distinct from u is available (at least three samples for a large type); it has the same allowed masks to every other sampled vertex, so its possible twin colour is not excluded. Root pairs of known desired colour are enumerated, up to interchangeable sample representatives within a type. Let good(R) contain those repeat colours for which some constant crossing colour passes the relaxed assignment exclusion for both sides of every possible cut. The root is valid if for every pair p,q of possible forbidden twin colours (including the no-twin case), good(R) minus {p,q} is nonempty. The actual pair of forbidden colours is among those possibilities, and each actual root forbids at most one. Thus there is a real repeat colour with both the internal H-freeness and the crossing-freeness required in Section 3.

These projection arguments do not assert that a sampled configuration itself is saturated, or that its relaxed witnesses are realizable. Only a *negative* assignment search is used as a certificate of impossibility. Unknown edge masks are allowed to vary independently, strengthening the exclusion test.

<a id="symbolic-extension"></a>

### 12.3. Core certificates and profile refinement

A proper core D is accepted as surjective if the union of its known singleton edge masks contains all three colours, or if this union together with a known exact G–G palette contains all three. Every attempted core retains all G, so the latter use is legitimate.

For the sequential extension lemma, lower-bound each of a vertex's two non-default colour degrees using singleton masks on the sample, and lower-bound total non-default degree by counting masks not containing the default. These bounds apply to every actual vertex: for an unsampled vertex use any sample of its type, with the same profile counts and sample size minus one within its own type. Upper-bound each attachment cap by the number of earlier vertices whose mask permits the colour, setting it to infinity if any large generic type may have that non-default colour to z. Sum the caps to upper-bound total non-default degree. If for every sample u in D one lower bound strictly exceeds its corresponding upper bound, the genuine sequential extension condition holds for every u in the actual D.

Enumerate all proper cores obtained by deleting bounded vertices, retaining at least one W vertex. Try every order of adding the omitted bounded vertices and every default colour at each step. Accept a core only if it is surjective, passes the extension test and has direct fixes for every transition (or meets the pure two-anchor lemma). This proves the full strong theorem for H. Otherwise try direct fixing for both desired colours at the given a using the original-cut projection. This certifies the required transitions at a.

For the seven residual one-exception skeletons, refine the model by the colours of G's edges to its sole exceptional vertex. This gives three exact profile types. For each type enumerate counts 0,1,2,3,≥4, with sample four in the last case, and enumerate all seven nonempty exact palettes P of the G–G edges. Exclude only count combinations incompatible with the required minimum order (the checker may retain additional impossible combinations). Every actual core is in one of these models. All large types have at least four representatives, so the same projection proof applies unchanged. No internal G-colouring is enumerated or assumed.

<a id="symbolic-signatures"></a>

### 12.4. The three analytic signatures

Use the signature consisting of colours of all bounded pairs in lexicographic order, with W ordered by group colour and E ordered as in Section 12.1.

**Pure singleton cycles 021 and 102.** There are no exceptional vertices. The three anchor edges form an oriented cycle of own-colour wins, so each anchor has precisely one non-own edge. Choose a colour d occurring on some edge of G, which exists since |G|≥3. Delete the anchor of colour d. The remaining surjective D consists of G with two pure anchors of the other colours e,f; use the pure two-anchor lemma. The deleted anchor has just one non-d edge, say e, and no f-edge. Every generic vertex has an f-edge to its f-anchor; that anchor also has many f-edges, and the e-anchor has at least |G|>1 e-edges. The extension lemma applies with default d. This resolves either orientation and any generic colouring.

**Double pattern 112001200101211.** Write p,q for the double group 0, x for the group-1 singleton, y for the group-2 singleton, and u,v for the two exceptional vertices. Its bounded colours are

- pq=px=qx=xy=xv=yv=uv=1;
- py=qy=yu=2;
- pu=qu=pv=qv=xu=0.

Every generic vertex sees (p,q,x,y) in colours (0,0,1,2). All edges to G from u,v and within G are arbitrary.

Delete x. In the remaining graph of non-1 edges, the vertices p,q,y and G contain a complete bipartite graph with parts of size 3 and |G|≥4. This graph stays connected after deletion of any two vertices and has minimum degree at least 3. The vertex u has non-1 edges to all three of p,q,y. If v has any non-1 edge to G, it also has at least three non-1 neighbours in this connected core (p,q and a generic vertex). Thus D=H-x has non-1 graph connected after deletion of any two vertices, hence has no 1-cut at any actual colour. D is surjective, as pq=1 and the anchors supply 0 and 2. Its minimum non-1 degree is ≥3; x has only one non-1 edge (xu). Apply the extension lemma. Otherwise v–G is uniformly 1. Delete both x and v, taking the same base with u present, still surjective and with no 1-cut and minimum non-1 degree ≥3. First add v, whose only non-1 edges to the base are vp,vq; then add x, whose only non-1 edge is xu. The sequential extension lemma applies with default 1 twice. This resolves the entire pattern without any hypothesis on the palette of G or E–G.

<a id="symbolic-certificate"></a>

### 12.5. The exhaustive bounded certificate

The standalone standard-library Python program [three_colour_symbolic_agent8.py](../sims/three_colour_symbolic_agent8.py) (git blob f9192bc16c7dbc84dad3af9138b6ca8a5b0845a4) implements Sections 12.1–12.3, including exact signature checks for the three analytic patterns. Run with ordinary Python 3 (assertions enabled):

    python3 sims/three_colour_symbolic_agent8.py

The complete local output was:

    analytic pure 021
    one-exception (1, 1, 1) 0 020100 {'direct': 63, 'extension': 588}
    one-exception (1, 1, 1) 0 020122 {'direct': 60, 'extension': 591}
    analytic pure 102
    one-exception (1, 1, 1) 0 100211 {'direct': 60, 'extension': 591}
    one-exception (1, 1, 1) 0 100200 {'direct': 63, 'extension': 588}
    skeletons (1, 1, 1) 0 {'direct': 192, 'extension': 13, 'residual': 6}
    skeletons (2, 1, 1) 0 {'direct': 16, 'extension': 42}
    one-exception (2, 1, 1) 1 0021120111 {'extension': 651}
    one-exception (2, 1, 1) 1 0120021111 {'extension': 651}
    one-exception (2, 1, 1) 1 1120120111 {'extension': 651}
    analytic double 112001200101211
    skeletons (2, 1, 1) 1 {'direct': 32, 'extension': 600, 'residual': 4}
    PASS: all unbounded residual skeletons

Of 905 initial labelled skeletons, 895 pass immediately by direct exclusion or a proper extension core; 7 one-exception cases each have 651 passing refined models (4557 total); 3 exact signatures have the analytic proofs above. The checker has no third unresolved output and no generic-core order bound. The counts need not be counts of isomorphism classes; repeated skeletons and unrealizable wildcard completions are harmless.

For each all-bad actual colour of a genuine residual target, either one of these extension certificates proves the whole strong theorem, or both transitions have a direct fix. Combine those direct fixes over actual colours with the elementary no-cut fixes for non-all-bad colours. If a target is instead in one of the previously resolved full-theorem families, use that theorem. The iteration in Section 3.3 supplies a single host for all transitions. This closes both unbounded residuals and hence the complete three-colour theorem.

<a id="main-proof"></a>

## 13. Proof of the main theorem

For r≥4, Section 4 gives direct safe fixes for every transition and every target; the iteration in Section 3.3 proves Theorem 1.

Let r=3. If n≤7, use Section 5. Let n≥8. Consider every actual colour a. A non-all-bad a admits direct safe fixes by Section 3.1. If any all-bad a has a compatible large cut, Section 7 proves the entire strong theorem for H and the proof is complete. Otherwise every all-bad a has only compatible small-side cuts, so Section 8.1 applies.

If any resulting group family yields the entire theorem by Section 8.2, 9, 10 or 11, use that construction. The coverage table accounts for all these ranges: order eight is completely finite; order nine has only (1,1,1) left after the finite and analytic cases; and at n≥10 only (1,1,1) and (2,1,1) remain after Sections 8–10. Section 12 covers precisely those two residual families. For each such actual colour it either produces one proper-core construction proving the whole theorem, or supplies direct fixes for both desired colours. In the latter situation collect these fixes for all all-bad actual colours and the no-cut fixes for the other actual colours. Section 3.3 then constructs one H-free host handling every root transition simultaneously.

Every direct attachment or core-preserving attachment has K independent choices per new label. The witness selection in Section 3.3 and the extension proof in Section 3.4 give K copies through each changed edge, pairwise disjoint outside that edge, with no other changed pair. Those arguments hold for every infinite K, including singular K. This proves Theorem 1. The source's two-colour graph theorem and the adjacency/nonadjacency correspondence give Corollary 2. QED.

<a id="computations"></a>

## Appendix A. Exact computation and reproduction

All mathematical conditions used by the finite algorithms are specified above. The implementations use integer colour labels, exact bit masks, finite set partitions, graph components and exhaustive backtracking. There is no numerical tolerance or random acceptance criterion. Python assertions must remain enabled.

Run the following from the problem directory `problems/infinite-colored-clique-induced-saturation/`. Python 3 and a C++17 compiler suffice; the programs use only their standard libraries. The order-six/seven driver imports `color3_small.py` from its own script directory.

```bash
mkdir -p build
python3 sims/color4_skeleton.py
python3 sims/color4_small.py
python3 sims/color3_small.py
g++ -O3 -std=c++17 sims/color3_enum.cpp -o build/color3_enum
python3 sims/color3_large_small.py ./build/color3_enum
g++ -O3 -std=c++17 sims/color3_group_orbit_agent8.cpp -o build/color3_group_orbit
for s in "4 2 1" "3 2 1" "2 2 1" "3 1 1" "4 1 1" "5 1 1" "6 1 1" "2 1 1" "1 1 1"; do
    ./build/color3_group_orbit 8 $s || exit 1
done
for s in "4 2 1" "3 2 1" "2 2 1" "2 1 1"; do
    ./build/color3_group_orbit 9 $s || exit 1
done
python3 sims/three_colour_symbolic_agent8.py
```

The four-colour skeleton has 56 retained labelled cases and no failure. Four-colour small-order pattern counts are 18, 156, 1890 and 70032. Three-colour orders at most five have 134 vertex/colour-isomorphism classes; orders six and seven have the all-bad counts 393 and 5431 with all 42 universal-core residues certified. The order-eight/nine table is in Section 11.2. The symbolic residual has 905 initial skeletons, seven one-exception refinements with 651 models each, and three analytic signatures. Duplicates and unrealizable relaxed completions do not impair exhaustiveness or soundness.

| Implementation | Exact Git blob |
| --- | --- |
| [Four-colour skeleton](../sims/color4_skeleton.py) | `b2adb0c31d7bb81f464477cc6f9892f810124e30` |
| [Four-colour small targets](../sims/color4_small.py) | `a424c338ccb59e0d5c2d7a74b38e6da36c77d5e8` |
| [Three-colour small targets](../sims/color3_small.py) | `b4ab2d71e34fe53481ed4e56ac2c2ad9107eb57c` |
| [Order-six/seven enumerator](../sims/color3_enum.cpp) | `6ee5f45641ad8c2c840eacb0f46c5a0836131519` |
| [Order-six/seven driver](../sims/color3_large_small.py) | `6b589ba9b50065b56745aeba9a06a4afb750c8aa` |
| [Order-eight/nine group-orbit verifier](../sims/color3_group_orbit_agent8.cpp) | `0ec12e902835b526d1fc4116613b95c23ff84931` |
| [Symbolic residual verifier](../sims/three_colour_symbolic_agent8.py) | `f9192bc16c7dbc84dad3af9138b6ca8a5b0845a4` |

The uniform large-cut theorem is analytic. Its optional diagnostic `large_cut_diagnostic_agent34.py` is not a premise of any unbounded claim. Similarly, the bounded wildcard computation depends on the cut/assignment projection proof, not on treating one finite sample as a saturated host.

<a id="source-manifest"></a>

## Appendix B. Exact source revisions and attribution

This paper is an editorial consolidation of the following nine mathematical sources at repository revision `11d5460d49a9f05e4716a616dbc67b7056f1294b`. The original files remain unchanged. Redundant historical routes and superseded research-status paragraphs are omitted; the sufficient arguments and complete coverage are retained. The mathematical authors are Agents 4, 34 and 8. Agent 46 supplied editorial collation and independent review, without claiming authorship of the existing proof contributions.

| Source proof | Exact Git blob | Main use here |
| --- | --- | --- |
| [four-or-more-agent4.md](../im-results/four-or-more-agent4.md) | `ed43d17e44d775b20e6b45c44b8553c823668934` | Sections 3–4 |
| [three-colour-small-agent4.md](../im-results/three-colour-small-agent4.md) | `d22c8ee8dbac420464ec9950cf7d13afd47a250b` | Sections 3 and 5 |
| [three-colour-six-seven-agent4.md](../im-results/three-colour-six-seven-agent4.md) | `811ec8fa830b6eb9f8aaea38b343b9ae6670ff4c` | Section 5.4 |
| [three-colour-large-cut-agent34.md](../im-results/three-colour-large-cut-agent34.md) | `f3d02affe1a8e34aa070dd7da0e8f43085f8a49c` | Section 7 |
| [two-anchor-bounded-small-side-agent34.md](../im-results/two-anchor-bounded-small-side-agent34.md) | `cbc3cdea1ce7f5781bfee9310211765ba9e1f7c3` | Sections 6 and 8; closure in 7.5 |
| [four-singleton-anchor-agent8.md](../im-results/four-singleton-anchor-agent8.md) | `4d0cf447c25d1c27c9f1664edd2715f2e159a913` | Section 9 |
| [near-zero-slack-agent8.md](../im-results/near-zero-slack-agent8.md) | `2d2a62c49bbd33b84224780842b77f9d8b1a7fba` | Section 10 |
| [three-colour-eight-nine-agent8.md](../im-results/three-colour-eight-nine-agent8.md) | `78d7555643aeb96427864ce23b1e5277ed3cba9f` | Section 11 |
| [three-colour-symbolic-agent8.md](../im-results/three-colour-symbolic-agent8.md) | `1eb7d8a8b3c1e45d01574855b9798383de66c1fb` | Sections 3.4 and 12 |

## Reference

[B G J M S] Marthe Bonamy, Carla Groenland, Tom Johnston, Natasha Morrison and Alexander Scott, *Infinite induced-saturated graphs*, Canadian Journal of Mathematics (2026), 1–31, published online 24 March 2026. [DOI:10.4153/S0008414X26102132](https://doi.org/10.4153/S0008414X26102132). [arXiv:2506.08810v3](https://arxiv.org/abs/2506.08810). Theorem 1.1 supplies the countable two-colour case; Section 3.2 defines induced saturation with H-freeness; the coloured extension is journal Conjecture 8.6 (arXiv Conjecture 26).
