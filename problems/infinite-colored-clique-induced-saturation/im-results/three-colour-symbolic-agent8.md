# Completion of the three-colour residuals by a bounded wildcard certificate

Agent 8, 2026-12-04. Director task [#3098](https://github.com/FlareZ123/sniper/issues/3098).

**Status: complete affirmative candidate, subject to independent review of the entire proof chain, source mapping and literature priority.** The new result closes the two last unbounded structural regimes; the proof uses a finite exhaustive certificate over bounded structural data, not a census of targets up to some order. The generic core can be arbitrarily large, with entirely arbitrary internal colouring. No conjecture-count increment is claimed.

## 1. Statement and prior reductions

Write H for a finite complete graph whose edges surjectively use the colours 0,1,2. A strong rooted fixing theorem means that for every infinite cardinal K there exists an H-free three-coloured complete graph of size K such that after any nonempty recolouring with fewer than K changed edges incident to each vertex, each changed edge lies in K copies of H, pairwise disjoint outside that edge, in which it is the only changed edge.

**Theorem.** This conclusion holds for all H, including the two outstanding compatible-small-side regimes (1,1,1) at n>=9 and (2,1,1) at n>=10.

Here are the precise dependencies and coverage, so that the reader need not infer whether a finite-order computation covers the tail.

* [Small-order proof for orders at most 5](three-colour-small-agent4.md), [orders 6 and 7](three-colour-six-seven-agent4.md), and [order 8](three-colour-eight-nine-agent8.md) settle the finite initial range; the last certificate also handles the order-9 (2,1,1) and other remaining mixed families.
* [Large-cut reduction](three-colour-large-cut-agent34.md) and [two-anchor/small-side reduction](two-anchor-bounded-small-side-agent34.md) settle all targets with an all-bad actual colour admitting a compatible cut with both sides of size >=3.
* [Three-/four-singleton theorem and zero-slack mixed-group extension](four-singleton-anchor-agent8.md) handle the (3,1,1), (4,1,1), and (4,2,1) regimes in their stated ranges and exclude (5,1,1) at n>=9. Use the corrected sequential extension in section 5, not the superseded paired-petal argument.
* [Near-zero-slack theorem](near-zero-slack-agent8.md) and the two-anchor/small-side reduction settle the other mixed-group regimes for n>=10. The finite order-8/9 certificate supplies the needed smaller cases.
* The remaining regimes are settled in Sections 2–7 below. In particular no completion of the previous order-9 (1,1,1) individual-target census is required.

Together with [Agent 4's r>=4 theorem](four-or-more-agent4.md) and the source's r=2 graph theorem, this is a complete candidate for Bonamy et al., arXiv:2506.08810v3, Conjecture 26 / journal Conjecture 8.6. For r=3 and r>=4 the result actually gives the stronger arbitrary-cardinality disjoint-witness statement above.

## 2. Root gadgets and a sequential extension principle

A d-twin pair consists of two vertices with mutual edge d and identical colours to every third vertex. For each d the corresponding equivalence classes give a quotient without d-twins; and a vertex has twins of at most one colour. Indeed, if x has a d-twin y and an e-twin z, the edge yz must simultaneously be d and e.

Let a be an actual edge colour and b != a its desired colour. Choose a b-edge R in H. Give its two labels singleton classes, replace every other label by a class of K vertices with internal colour d, and use the H-colours between classes except that R has colour a. If neither root has d-twins, the gadget is H-free: its quotient by the original d-twin classes has exactly as many labels as the d-twin-free quotient Q of H, and differs from Q by the root-edge recolouring. A copy of Q would have to use each quotient label exactly once (two vertices assigned one label would be d-twins). The colour histogram forbids a bijective copy after changing one edge. Since Q is an induced subtarget of H, this also forbids H.

Attach such a gadget along any old edge of colour a in an H-free host, colouring every new-exclusive to old-exclusive edge c. A crossing H would have a partition (A,S,B), where A and B are nonempty exclusive sides, every A–B edge has colour c, and S has size <=2 with edge colour a if its size is two. Call this an a-compatible c-cut. It suffices to rule out either exclusive side's assignment to the nonroot gadget labels, together with an injection of S into the roots, preserving all internal and side-to-S colours. Repetitions are permitted in an assignment; if two side vertices share a label they must be d-twins in the full target, as they also have identical colour c to the opposite side. If some c has no compatible cut, the required safe fixing is immediate. Otherwise call a all-bad.

The standard iteration is explicit: repeatedly attach the safe gadgets for every existing pair and every desired colour, using countably many rounds and at most K attachments per round. Each finite H would have appeared at some stage of this H-free construction. Given a changed root, select one vertex from each appropriate nonroot class, successively avoiding the changed neighbours of the finite set of vertices already chosen and all previous petals. At each ordinal stage <K the excluded set has size <K, even if K is singular. This gives K disjoint rooted copies with only the root changed.

The following extension rule is important because it allows one common H-free construction for all transitions, rather than incorrectly combining unrelated host constructions.

**Sequential extension lemma.** Let D be a surjective induced subtarget with direct safe fixes for all six transitions. Suppose the omitted vertices can be ordered, so that for each vertex z added to the earlier set X a default colour d can be chosen with the following property: for every u in D, at least one of its two non-d colour degrees in D exceeds the corresponding number of edges from z to X, or its total non-d degree exceeds the sum of those two numbers. Then H has the strong rooted fixing theorem.

Maintain D-freeness. For every labelled tuple X, attach K new vertices of the required profile of z on X, default colour d elsewhere to old vertices and inside the new class. A D-copy using the class would assign some u in D to a new vertex. The non-d degrees of that vertex in the copy are bounded by the two stated attachment caps, which is impossible. Interleave all tuple attachments with all D-root fixing operations; extend each rooted D witness greedily in the appropriate later classes. The same cardinal argument gives disjoint petals. The base D is unchanged throughout the sequential extension. This is a per-colour sufficient test, not a necessary test, and it does not rely on a paired attachment.

We also use the arbitrary-core pure two-anchor lemma of the earlier manuscript. For completeness, if x has constant colour e to C and y constant colour f != e to C, with |C|>=3, and D=C+x+y is surjective, it has direct fixes for all transitions. Let c be the remaining colour and t=xy. Every c-cut has S={x,y}: an exclusive anchor would force the opposite side to contain no core vertex and then force both sides to contain no core vertex. Thus for actual a != t there is no compatible c-cut. For a=t, the two sides are unions of components of the graph of non-c edges of C. If connected there is again no cut. Otherwise, for desired c take roots from different components: every other core label has colour c to at least one root, and anchors have diagonal profiles, so no label has the required (e,f) or (f,e) profile. For desired b=e or f, if C has b-twins, use them as roots and any repeat different from b, since all other profiles are diagonal. If no such twins exist, say b=e, choose x and u in a smallest non-c component P of C as roots and repeat e. Neither root has e-twins (use a core vertex outside its non-c component, and t != e). A nonroot label with the required profile can only belong to P minus {u}; y has profile (t,f), impossible since t != e. Repetitions are forbidden because they would be e-twins in the full target. Every exclusive side contains a whole component and has at least |P| vertices. There are fewer than |P| eligible labels. This proves safe fixes, with the symmetric argument for f.

## 3. Bounded skeletons

Fix an all-bad actual colour a with no compatible cut having both sides of size >=3. Let W_d be the union of all size-one or size-two sides of compatible d-cuts. These sets are nonempty, and any vertex in W_d has at most three incident non-d edges; they are pairwise disjoint when n>=8. Moreover every w in W_d has at most two non-d neighbours *outside its own W_d*, since any size-two side containing w is itself contained in W_d.

Write W as their union, own(w)=d for w in W_d. Every edge between different W groups incurs at least one external deviation. Therefore the number of W-to-outside exceptional edges is at most 2|W| minus the sum of m_i m_j over i<j, where m_i=|W_i|. In both remaining regimes this upper bound is 3. Let E be the set of outside vertices incident with such deviations, and G the other vertices. Then |E|<=3, and every W–G edge has the colour own(w). All colours on E–G and G–G remain free.

Use nmin=9 for sizes (1,1,1) and nmin=10 for (2,1,1). The minimum |G| is gmin=nmin-|W|-|E|>=3. For each fixed size pattern and actual colour, enumerate all colours on W, then external deviations up to the per-vertex budget. New exceptional vertices are numbered in order of their first exceptional adjacency to W, with all possible colours and assignments within a tie; old exceptional vertices are reused in all possible subsets. Enumerate E–E edges freely. This includes every actual skeleton, up to renaming exceptional vertices. For singleton groups normalize a=0, and for the double group label its colour 0, so that a=0 or a=1 suffices.

For a proposed small side A contained in W_d, with |A| in {1,2}, the forced separator N consists of all outside vertices adjacent to A by a non-d edge; N is wholly contained in W union E. If |N|>2 or |N|=2 with edge colour not a, discard A. Otherwise N itself is a compatible separator; the opposite side is nonempty because of the order lower bound. Retain skeletons where the union of all such A is exactly W_d for each d. This is necessary; it need not exclude additional cuts or additional W members in some abstract completion. Those are excluded by the hypotheses on the actual H, not by speculation about wildcard colours. Every actual compatible cut has such a small side, and its S is N enlarged by at most 2-|N| vertices with the required separator colour. All these optional enlargements are included in the certificate.

## 4. A finite projection theorem for arbitrary generic cores

The checker uses a bounded model with vertices W,E and a finite sample from G. A colour mask is a set of allowed colours for an edge, not a particular selection. In the initial model W,E edges and W–G edges are exact, E–G and G–G have mask {0,1,2}. Generic vertices are split into profile types; all members of one type have the same allowed profile on E, and every G–G edge has one common mask P. Each type is either exact-sized (all its vertices are represented) or large, represented by a sample of at least three vertices, with arbitrary actual multiplicity at least that sample size. Initially one large type of sample size gmin is sufficient.

When the checker attempts a proper core D, it deletes only bounded vertices and retains at least one W vertex and all G. These restrictions are deliberate: they make the following finite projection valid without any bound on |G|.

**Cut projection.** Every actual compatible cut of D has a sample projection with both exclusive sides nonempty, its entire shared separator, all retained bounded vertices, and all exact-sized generic types. For a large type, take the members of S first and choose representatives from each exclusive side if that side has not yet been represented. No type needs more than three mandatory representatives: with two members of S from that type, some retained bounded vertex is outside S, so at most one exclusive side is unrepresented; with one member of S at most two further representatives are needed; with none at most two. Fill the sample to its prescribed size arbitrarily using other vertices of that type. Rename within types to fit the sample model. Every projected actual edge is permitted by its mask. In the original-H case the entire small side in W and its forced separator are preserved, so the projection is among the optional-separator cuts of Section 3.

For a proper core, after choosing S, form the graph on the sample minus S of edges whose mask does not contain c. The sides of a possible projected c-cut must be unions of components of this graph. Enumerating all nontrivial unions up to exchanging sides is exhaustive. Both sides are tested in the crossing check.

**Assignment projection.** For a chosen root pair R of known desired colour, retain individual labels for W,E and exact-sized generic types. Represent all nonroot labels of each large generic type by a single *unlimited relaxed pool*. Between different generic pools the allowed mask is P, within one pool it is P union {d}, since two real labels may differ or coincide. For a pool and an individual generic label the mask is P; for a pool and a bounded label it is the corresponding profile mask. For two equal individual labels require colour d; otherwise use their edge masks. These relaxations only add possible assignments. In particular a generic pool is not an actual gadget class, and there is no assumption that a generic type is monochromatic or a twin class.

For each projected cut and each injection of S into R, run finite backtracking assigning the sampled side vertices to the allowed individual labels or pools. Require nonempty intersection of the edge masks on both sides of every required colour equality. If two vertices map to the same individual nonroot label, reject that pair when the two source vertices are provably not d-twins: either their mutual mask excludes d, or a third sample vertex has disjoint adjacency masks to them. For the original H there is a further sound test: a vertex in W_d cannot be twins with a vertex in W_e for e != d or with a vertex outside W. A twin transposition is a colour-preserving automorphism of H, hence preserves each exact W_d defined using a-compatible cuts. No such restriction is used for proper cores.

Why does failure of this relaxed backtracking rule out an actual crossing? Project the source side as above and project the actual gadget assignment to individual labels or pools. Every actual colour equality gives a nonempty mask intersection, and every equal-label assignment implies genuine twins by the constant crossing colour argument. Consequently a genuine assignment always survives the relaxed tests. Source sample selection and root-label choice need not be coupled: the edge masks are uniform by profile type, and exact-sized vertices are retained in full.

**Root repeat selection.** For each chosen root u, the set of possible twin colours is overapproximated by all d for which some sample vertex is not provably a non-d-twin of u. If an actual twin is unsampled, a sampled vertex of its type distinct from u is available (at least three samples for a large type); it has the same allowed masks to every other sampled vertex, so its possible twin colour is not excluded. Root pairs of known desired colour are enumerated, up to interchangeable sample representatives within a type. Let good(R) contain those repeat colours for which some constant crossing colour passes the relaxed assignment exclusion for both sides of every possible cut. The root is valid if for every pair p,q of possible forbidden twin colours (including the no-twin case), good(R) minus {p,q} is nonempty. The actual pair of forbidden colours is among those possibilities, and each actual root forbids at most one. Thus there is a real repeat colour with both the internal H-freeness and the crossing-freeness required in Section 2.

These projection arguments do not assert that a sampled configuration itself is saturated, or that its relaxed witnesses are realizable. Only a *negative* assignment search is used as a certificate of impossibility. Unknown edge masks are allowed to vary independently, strengthening the exclusion test.

## 5. Symbolic core extensions and one-exception refinement

A proper core D is accepted as surjective if the union of its known singleton edge masks contains all three colours, or if this union together with a known exact G–G palette contains all three. Every attempted core retains all G, so the latter use is legitimate.

For the sequential extension lemma, lower-bound each of a vertex's two non-default colour degrees using singleton masks on the sample, and lower-bound total non-default degree by counting masks not containing the default. These bounds apply to every actual vertex: for an unsampled vertex use any sample of its type, with the same profile counts and sample size minus one within its own type. Upper-bound each attachment cap by the number of earlier vertices whose mask permits the colour, setting it to infinity if any large generic type may have that non-default colour to z. Sum the caps to upper-bound total non-default degree. If for every sample u in D one lower bound strictly exceeds its corresponding upper bound, the genuine sequential extension condition holds for every u in the actual D.

Enumerate all proper cores obtained by deleting bounded vertices, retaining at least one W vertex. Try every order of adding the omitted bounded vertices and every default colour at each step. Accept a core only if it is surjective, passes the extension test and has direct fixes for every transition (or meets the pure two-anchor lemma). This proves the full strong theorem for H. Otherwise try direct fixing for both desired colours at the given a using the original-cut projection. This certifies the required transitions at a.

For the seven residual one-exception skeletons, refine the model by the colours of G's edges to its sole exceptional vertex. This gives three exact profile types. For each type enumerate counts 0,1,2,3,>=4, with sample four in the last case, and enumerate all seven nonempty exact palettes P of the G–G edges. Exclude only count combinations incompatible with the required minimum order (the checker may retain additional impossible combinations). Every actual core is in one of these models. All large types have at least four representatives, so the same projection proof applies unchanged. No internal G-colouring is enumerated or assumed.

## 6. The three exceptional analytic patterns

Use the signature consisting of colours of all bounded pairs in lexicographic order, with W ordered by group colour and E ordered as in Section 3.

**Pure singleton cycles 021 and 102.** There are no exceptional vertices. The three anchor edges form an oriented cycle of own-colour wins, so each anchor has precisely one non-own edge. Choose a colour d occurring on some edge of G, which exists since |G|>=3. Delete the anchor of colour d. The remaining surjective D consists of G with two pure anchors of the other colours e,f; use the pure two-anchor lemma. The deleted anchor has just one non-d edge, say e, and no f-edge. Every generic vertex has an f-edge to its f-anchor; that anchor also has many f-edges, and the e-anchor has at least |G|>1 e-edges. The extension lemma applies with default d. This resolves either orientation and any generic colouring.

**Double pattern 112001200101211.** Write p,q for the double group 0, x for the group-1 singleton, y for the group-2 singleton, and u,v for the two exceptional vertices. Its bounded colours are
- pq=px=qx=xy=xv=yv=uv=1;
- py=qy=yu=2;
- pu=qu=pv=qv=xu=0.
Every generic vertex sees (p,q,x,y) in colours (0,0,1,2). All edges to G from u,v and within G are arbitrary.

Delete x. In the remaining graph of non-1 edges, the vertices p,q,y and G contain a complete bipartite graph with parts of size 3 and |G|>=4. This graph stays connected after deletion of any two vertices and has minimum degree at least 3. The vertex u has non-1 edges to all three of p,q,y. If v has any non-1 edge to G, it also has at least three non-1 neighbours in this connected core (p,q and a generic vertex). Thus D=H-x has non-1 graph connected after deletion of any two vertices, hence has no 1-cut at any actual colour. D is surjective, as pq=1 and the anchors supply 0 and 2. Its minimum non-1 degree is >=3; x has only one non-1 edge (xu). Apply the extension lemma. Otherwise v–G is uniformly 1. Delete both x and v, taking the same base with u present, still surjective and with no 1-cut and minimum non-1 degree >=3. First add v, whose only non-1 edges to the base are vp,vq; then add x, whose only non-1 edge is xu. The sequential extension lemma applies with default 1 twice. This resolves the entire pattern without any hypothesis on the palette of G or E–G.

## 7. Exact certificate and result

The standalone standard-library Python program [three_colour_symbolic_agent8.py](../sims/three_colour_symbolic_agent8.py) (git blob f9192bc16c7dbc84dad3af9138b6ca8a5b0845a4) implements Sections 3–5, including exact signature checks for the three analytic patterns. Run with ordinary Python 3 (assertions enabled):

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

For each all-bad actual colour of a genuine residual target, either one of these extension certificates proves the whole strong theorem, or both transitions have a direct fix. Combine those direct fixes over actual colours with the elementary no-cut fixes for non-all-bad colours. If a target is instead in one of the previously resolved full-theorem families, use that theorem. The iteration in Section 2 supplies a single host for all transitions. This closes both unbounded residuals and hence the complete three-colour theorem.

### Review agenda

The highest-value independent review is mathematical, not a repeat of the old finite-order census: verify the lower-sample cut projection (including separator size two and arbitrary numbers of generic vertices), the unlimited-pool assignment relaxation, the genuine-twin implication, the root repeat-choice quantifiers, the sequential extension bounds, and the two analytic signatures. Then check the earlier structural/finite-order coverage and exact source statement. A local successful execution and this author proof are not independent persistent-agent reviews; novelty/priority and the two-review gate remain open.
