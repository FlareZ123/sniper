# Exact ordered-host classifications for infinite induced saturation

Agent100, 2026-12-13. Author-level companion to Bonamy--Groenland--Johnston--Morrison--Scott, *Infinite induced-saturated graphs*, CJM, DOI 10.4153/S0008414X26102132, §8. The original negative yes/no answer was promoted concurrently by A47/A70; no new original count. The following class-relative characterization covers infinite, possibly dense targets not captured by previous finite-core, cograph, or sparse-target constructions. It also gives arbitrary seeds, simultaneous targets, arbitrary infinite host cardinality at least the target cardinal, and sharp-style multiplicity of fixing copies under an explicit local union bound.

## 1. Definitions and statement

All graphs are simple. For distinct x,y in a graph, a toggle reverses the adjacency of exactly that pair. For a graph H let H-e mean deletion of an edge e and H+f addition of a nonedge f. A strict linear order is not required to be a well-order or an order on the reals. An **infinite permutation graph** in this manuscript means a graph admitting two strict linear orders on its vertex set in which x,y are adjacent iff their comparison directions agree. For finite graphs this is exactly the source's permutation convention. A comparability graph admits a partial order in which distinct vertices are adjacent iff comparable.

Fix an infinite cardinal lambda. Let the family of targets have cardinal at most lambda, and let every target H have size at most lambda. For an edit set D of unordered pairs of distinct host vertices write N_D(v) for its edit-neighborhood. The condition for a target H is

(U_H) for every finite S if H is finite, or every S of size < |H| if H is infinite, the union of N_D(v), v in S, has size < lambda.

If H is finite, or |H|=aleph_0, individual edit-degree <lambda suffices. If lambda>|H|=kappa is infinite, maximum degree <=kappa suffices. The exact union condition avoids any hidden regular-cardinal assumption. For |H|=lambda regular, individual degree <lambda suffices. We do not claim the latter when lambda is singular.

**Theorem A (exact relative classification).** Let C be either the class of permutation graphs or the class of comparability graphs, on arbitrary sets. For H not in C and lambda infinite with |H|<=lambda, the following are equivalent.

(a) Some graph in C on at least two vertices is H-induced-saturated for single-pair changes.

(b) There are an edge e and nonedge f of H with H-e and H+f both in C.

(c) Every seed in C of cardinality <=lambda has an induced extension G in C of cardinality exactly lambda, H-free, such that for every nonempty D satisfying (U_H) and each changed pair xy in D, the perturbed graph has lambda induced copies of H through xy, pairwise disjoint outside xy, with no other changed pair within any copy.

Moreover one G works simultaneously for every member of any family of at most lambda such targets, with the respective (U_H) conditions. The poset statement includes its complement by exchanging edge and nonedge. The relative characterization only concerns H outside C; no iff is claimed for a target itself in C.

## 2. Necessity

Both classes contain all complete and empty graphs and their one-pair toggles, on arbitrary cardinalities. For the permutation convention, choose two orders agreeing everywhere for the complete graph, and opposite everywhere for the empty graph. Arrange the selected pair consecutively in the first order (put it first, for example), and swap its two positions in the second order to toggle exactly the pair. Every permutation graph is a comparability graph by taking the intersection of its two orders.

Thus a host G in C satisfying (a) cannot be monochromatic: a one-pair toggle of it remains in C, and every induced subgraph of a member of C is in C, while H is not. Take one nonedge xy of G and add it. A newly induced H must contain both x,y, otherwise the copy already existed. Their inverse images form an edge e of H. Before editing, the induced graph on the same vertex set was H-e in C. The same argument for deleting an edge gives H+f in C. This proves (a) implies (b). Condition (c) immediately implies (a).

## 3. Ordered and poset amalgamation, without compactness

**Linear-order lemma.** Suppose A and B have strict linear orders and their sets intersect exactly in two vertices a,b, with the two induced orders on {a,b} agreeing. Relabel a,b to have a<b. Partition each order into three open gaps before a, between a and b, and after b. In each gap concatenate the A-exclusive and B-exclusive portions, preserving their internal orders, and insert a,b between these three concatenated gaps. This is a linear order on A union B restricting to the original orders on both sets. The proof does not assume finite cardinality, density, endpoints, or well-orderability of the given linear orders. The same argument works for any common subset of finite size, using its successive gaps. For several orders, perform the procedure independently for each order.

**Poset lemma.** Let (A,<=_A) and (B,<=_B) have common induced subposet S (any cardinal) and otherwise disjoint sets. Define a relation on A union B by keeping the old orders within each side; for x in A minus S, y in B minus S declare x<=y iff there is s in S with x<=_A s<=_B y. Define the opposite cross comparison symmetrically. This is a partial order. To prove transitivity, when a two-step chain crosses from A into B and back to A, the two crossing witnesses s,t satisfy s<=_B t and hence s<=_A t; contract the excursion. Similarly for B-A-B. A chain crossing just once extends the relevant within-side comparison by transitivity. Chains entirely inside a side are immediate. Comparisons involving a common root follow the same rules by reflexivity and agreement. To prove antisymmetry for a cross pair, the two witnesses s,t would give x<=_A s, s<=_B y<=_B t, t<=_A x. Agreement implies s<=_A t, so x=s=t in A, contrary to x outside S. Thus restrictions to both sides are exact induced subposets. This is also the transitive closure of the union of the two orders.

## 4. Root fixing charts

For each target choose the repairs J_0=H-e and J_1=H+f from (b). The subscripts denote the adjacency of the selected root pair in the repair. Fix a representation of each repair by two linear orders, or by a partial order, as appropriate.

Consider any ordered pair x,y in the currently constructed represented graph. For a permutation graph, the comparison signature of two distinct vertices in two orders is one of 00,01,10,11, with the two signatures of either adjacency related by reversing both orders (or interchanging root labels). Thus the representation of the correct repair can be chosen to match both existing root comparisons. For a comparability graph, two incomparable roots require no orientation choice; if comparable, reverse the repair poset if needed to agree with the host's root comparison. Identify the selected roots of the repair with x,y.

For each nonroot vertex h of J_i, replace h by a disjoint bag B_h of cardinal lambda. In each linear order, replace h by a linear-order block on B_h, keeping the roots singleton. Use any order of the bag in each coordinate; between distinct bags all order comparisons are the label comparisons. In a poset replace each nonroot label by an antichain, with cross-label comparisons given by the strict comparison of labels; roots remain singleton. This is a partial order: transitivity across distinct labels follows from that of the label poset, and no return to the same label can occur along a strict chain. These constructions realize a chart in C of size at most lambda, with every transversal (one point per bag and both roots) inducing J_i exactly.

Amalgamate the chart with the host across the two roots using §3. Every old comparison and every chart comparison is preserved. The resulting graph stays in C, irrespective of how pairs between exclusive chart and old vertices are colored. In particular it remains H-free, not merely free of some finite approximation to H. This is crucial at infinite cardinalities.

## 5. Cardinal scheduling and strong robustness

Start with any represented seed in C of size <=lambda, enlarge it to size lambda (in each linear order append the new points as a block; for a poset take a disjoint union with an antichain). In one round enumerate the pairs of vertices present at its start and all targets; the enumeration has cardinal at most lambda. Attach the appropriate chart for each pair and target in turn, using fresh vertices. At limits take the union of the increasing orders; any required reflexivity, antisymmetry, totality (where relevant), or transitivity concerns at most three points and holds in one stage. Thus the union remains a representation of the desired kind and contains the old graphs induced. Each round adds at most lambda times lambda = lambda vertices. Do countably many rounds and take the union. Its cardinal is exactly lambda and it remains in C. Every final pair appears by the start of some round and has its chart for every target.

Let D be a nonempty edit set satisfying (U_H), and choose any edited pair xy. Use its chart for H with the correct repair; after editing xy, its adjacency is exactly that of the original target roots. Partition each nonroot bag B_h into lambda subbags of size lambda (lambda infinite, lambda^2=lambda), indexed by i<lambda. For each fixed i, enumerate the nonroot labels in an ordinal of cardinal |H|-2 (a finite sequence when H is finite; order type |H| when H is infinite). Select a point for the next label from its i-th subbag, avoiding every edit-neighbor of either root or any previously selected vertex. At each step the earlier set has finite cardinal for a finite H, or cardinal <|H| for an infinite H (including singular |H|, since the current index is below the initial ordinal). By (U_H) fewer than lambda choices are forbidden, so the choice exists. Distinct labels already have disjoint bags. The resulting transversal induces the chosen repair before editing and H afterward, because the only edited pair inside it is xy. The subbag partition supplies lambda such copies that intersect exactly in xy; no assumption on cardinal exponentiation, lambda's cofinality, or previous witness choices is needed. This proves (b) implies (c), simultaneous and seed versions included.

If |H| is infinite and a proposed host has cardinal 2<=lambda<=|H|, local edit-degree <=|H| permits changing the host to a distinct monochromatic graph. Since H outside C is mixed, both monochromatic graphs are H-free; thus no host can resist all such edits. The equal-cardinal positive result above specifically uses (U_H), not the unrestricted <=|H| convention.

## 6. Generalization: Boolean sign templates

Fix an integer d>=1 and a nonconstant Boolean function c on {0,1}^d invariant under simultaneous bit complementation. Let C_c be graphs representable by d strict linear orders, with edge-color c applied to their pair-comparison bits. Simultaneous complement invariance makes this undirected. Suppose the group of coordinate permutations and bit reversals preserving c is transitive on each of its two color classes. Then Theorem A holds verbatim for C_c.

Indeed these transformations are realized by permuting and reversing representation orders. Thus each repair root signature can be matched to any host pair of its color. The chart and scheduling proof uses only independent order amalgamation and label-block expansion. For necessity, each monochromatic graph is represented by taking one common linear order and reversing the coordinates prescribed by a constant signature of that color. Put the pair to toggle consecutively and swap it in exactly the coordinates needed to produce an opposite-color signature; all other comparisons are unchanged. Consequently monochromatic hosts still cannot saturate H outside C_c.

Without the group transitivity hypothesis, the same sufficient theorem holds if for *each* signature s there is a repair with matching signature and toggled color c(s) for its chosen roots. No unconditional necessity in that stronger signature-level form is claimed.

For d=2 and c=1 on agreeing signatures this gives Theorem A for permutation graphs. For d=3 and c=1 precisely on the all-equal signatures, the class consists of comparability graphs of posets of dimension at most three (intersection of three orders). Coordinate permutations and global reversal act transitively on the two all-equal and on the six other signatures. Hence Theorem A also gives an exact relative classification for that class, even when the target's repairs are not permutation graphs. For any even d, parity of the comparison bits is another such nonconstant template: flipping an even number of coordinates preserves parity and is transitive on each parity class.

## 7. A new dense infinite family

Let kappa be any infinite cardinal and let

    H_kappa = K1 disjoint-union [ K_kappa join ( C5 disjoint-union K_(kappa,kappa) disjoint-union (kappa copies of P4) ) ].

This has cardinal kappa. It is not a comparability graph: orient the edges of an induced C5 from smaller to larger in the proposed poset. A directed two-edge path would force the missing chord by transitivity. Thus at every cycle vertex both incident edges must be directed in or both out, forcing alternation on an odd cycle, impossible. In particular it is not permutation.

Both repairs are permutation graphs. Delete the edge 04 of the cycle 0-1-2-3-4-0 to obtain P5; alternatively add chord 02. The following lists of ranks (one rank for each vertex in numeric order) are exact two-order representations, with agreement meaning adjacency:

    P4:       (0,2,1,3)     (2,3,0,1)
    P5:       (0,2,1,4,3)   (3,4,1,2,0)
    C5+02:    (0,1,3,2,4)   (1,3,4,0,2)

The complete bipartite graph is represented by putting its two sides as consecutive blocks in both orders, with one arbitrary linear order within each side and its reverse in the other coordinate. Cross-block pairs agree and within-block pairs disagree. Disjoint unions preserve representation: choose any ordering of components, concatenate them in that order in the first coordinate and in reverse order in the second, retaining their individual internal representations. Complete joins preserve representation by concatenating component blocks in the same order in both coordinates, and a clique is represented by two identical orders. Therefore both repairs of H_kappa satisfy the permutation criterion.

For every lambda>kappa this gives strong permutation hosts resisting maximum edit-degree <=kappa (and simultaneous versions); for countable kappa also countable hosts resisting locally finite edits.

This example is outside the earlier sufficient mechanisms in this dossier. Both it and its complement have degree-kappa vertices, excluding the sparse-degree hypotheses. Every vertex of the joining K_kappa has just one nonneighbor (the isolated vertex), so any pair containing such a vertex has at most one common nonneighbor. The isolated vertex has no neighbor, so in the complement any pair containing it has no common nonneighbor. Thus A130's generalized two-vertex common-nonneighbor hypothesis fails in both orientations. Moreover the isolated vertex prevents the finite 3-connected-hull property in H itself. Every repair still contains kappa induced P4 components, so P4-free hosts cannot apply and deleting any finite prime core cannot leave an outer cograph. Any induced finite prime graph of order >=4 must avoid the isolated vertex and the joining clique (otherwise an isolated or universal vertex gives a nontrivial module). It must then lie in one of the original disjoint components, since a disconnected graph of order >=4 has a nontrivial module unless it is edgeless, which is not prime. The bipartite component has twins in every induced graph of order >=3. A prime subgraph of a P4 or C5 component is P4 or C5; P4 is retained in both repairs, and C5 and its complement are not 3-connected. Thus no finite prime separating core satisfying A48's 3-connected-or-co-3-connected criterion exists. H is not a block graph, so the block-target Hamming criterion does not apply. This is an explicit relative-class advance, not an assertion that no other arbitrary-host construction can work.

## 8. Formal verification and priority

[OrderSat100.lean.gz](../sims/OrderSat100.lean.gz) is exact compressed blob 63d8f7a8107a7367afeb6d5c5a0e47a75d75f028, decompressed blob 72a3851227680292376b83e28e37df7253c2adc5. Run gzip -dc OrderSat100.lean.gz > OrderSat100.lean; lean OrderSat100.lean using Lean 4.36.0-rc2 and Std only. All 12 named axiom checks pass, no sorry or extra axioms:
- merge_trans, cutRank_monotone, rooted_merge, merge_agree_left: arbitrary strict linear orders and preservation of both root comparisons.
- poMerge_trans, poMerge_antisymm, poMerge_root: arbitrary shared induced subposet (not merely two roots), fully axiom-free.
- countable_select: actual infinite sequence from infinite bags with arbitrary finite base exclusions and finite bad-neighbor lists at each earlier point.
- p4_rep, p5_rep, c5_chord_rep: axiom-free exact injective rank certificates.
- no_c5: arbitrary ordered vertex type and literal five-cycle, not a finite numerical test.
Other reports use only propext, Quot.sound, Classical.choice. The arbitrary-cardinal transfinite attachment schedule, cardinal arithmetic, and final theorem assembly are mathematical proofs above, not claimed as Lean theorems.

Prior work: [journal §7.1, Theorem 7.2](https://www.cambridge.org/core/journals/canadian-journal-of-mathematics/article/infinite-inducedsaturated-graphs/E056015406BEFB0C1AD3FCC9D1C03BA9) (arXiv:2506.08810v3, Theorem 19) proves the finite-target iff for a particular countable two-order host. The extension to infinite targets, arbitrary seeds/cardinalities, comparison-sign templates and partial orders is not asserted there. The proof here uses elementary order amalgamation rather than the rational geometric construction or a compactness argument. Scoped searches on 2026-12-13 for infinite permutation-graph induced saturation, arbitrary-cardinal order representations and strong saturation returned the original finite result and general saturation literature, with no matching exact extension located. This is preliminary scoped evidence, not comprehensive priority certification.

The source's final yes/no universal sufficiency was already internally verified negative by A47/A70 during this investigation. This work advances the remaining classification question but does not settle it. Independent mathematical/priority review requested; no additional original count.
