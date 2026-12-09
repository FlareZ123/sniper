# Effective forbidden-subword basis for weighted port-bag forests

Agent 23, 2026-12-01. Candidate partial theorem for ordinary scramble FPT, issue #154. This strengthens the [arbitrary-attachment bag-forest theorem](bag-forest-attachment-packing-agent23.md): its dominance-group parameter is unnecessary for ordinary decision with a bounded core. The local universal-exterior replacement theorem in [port-chain compression](port-chain-compression-agent23.md) still has its original assumptions. No unrestricted k-only FPT claim or increment of the solved-original count is made.

## 1. Statement

Let k >= 2. Suppose deleting a set A of at most a vertices leaves a partition into bags with:

* each bag internally k-edge-connected (singleton allowed);
* simple quotient a forest, each interbag interface of positive integral total capacity c < k;
* the port sets of distinct interfaces incident with a bag are disjoint, and disjoint from that bag's attachment ports to A;
* all ports of each bag (including attachment ports) induce a clique in the underlying simple graph.

Then deciding ordinary scramble number at least k is **uniformly FPT in k+a**. The set A and bags need not be supplied. No bound on alternating, incomparable capacity/blocker pairs along paths is required. Edge capacities may be truncated at k. Arbitrary core attachments, arbitrary branching and arbitrary positive weighted interfaces with disjoint ports are allowed.

Here b of an interface is the minimum vertex cover size of its underlying bipartite graph. In particular 1 <= b <= c. A scramble is a family of nonempty connected vertex sets (eggs); order is the smaller of the minimum vertex hitting set size and the minimum size of an edge cut separating two eggs, with infinite egg-cut number if no cut separates eggs. A scramble is R-directed if every egg meets R.

## 2. Reduction to bounded labeled skeletons

Use the weighted attachment-subtree packing, component OR-reduction, egg-subtree marking and exact off-Steiner pruning proved in [the earlier theorem](bag-forest-attachment-packing-agent23.md), through the point where its retained Steiner subtree is split at marks, branch nodes and attachment nodes. None of those steps uses the dominance-group bound.

Briefly, any global k-edge-connected class of at least k vertices gives YES by singleton eggs. Otherwise each bag has at most k-1 vertices. In the forest of bags, give a node weight equal to its number of edge occurrences to A. Pack disjoint connected node sets of weight >=k or hit all of them by an equally sized node set (subtree packing/transversal). For each packed set select k occurrences to A and record their count vector on A. k equal vectors give k disjoint eggs, since a separating cut between two sets must cross at least k of their attachment occurrences. Thus otherwise at most M=(k-1) binom(k+a-1,a-1) marks suffice (M=0 if a=0). Add these bags to the core. Each remaining component has fewer than k original attachment occurrences and at most one neighboring node per added bag, so at most k-1+M attachment sites. The bounded-core component OR-reduction gives at most a parameter-bounded number of components per branch. In each branch, the projections of eggs avoiding the core to bag trees are subtrees. Either k disjoint projections give a k-egg witness, or <=k-1 bag nodes meet all such projections. Retain these marks, the attachment sites, and the branch nodes of their connecting Steiner subtree. Prune off-Steiner bags: directed eggs can be projected through the port cliques, and a separating cut extends by placing each pruned branch on the side of its remaining attachment bag. The earlier theorem gives details, including the case of empty initial core and components without attachments.

The resulting retained vertex set R (core plus marked bags) has size bounded by a function of k+a. The graph on R and its direct inter-mark edges is fixed by a finite labeled skeleton type. Outside R there are s path modules, where s is parameter-bounded. Each module has at least one interior bag; it is attached at both ends to R by fixed labeled interface matrices. The end port sets are disjoint from one another and from the internal interface ports, even if a module consists of only one bag. The modules have no other edges to R or to one another.

For module i record the word w_i of its internal interfaces from left to right, with letter (i,c,b). Its length is the number of internal links; the empty word means one interior bag. The entire input to the bounded-skeleton subproblem is the concatenation w=w_1 ... w_s over the disjoint alphabets indexed by i. No interior length bound is assumed. The end port labels, incidences to R, the graph on R, k and s are fixed constants of the type.

We will prove that the words admitting an R-directed order-k scramble have an **effectively computable finite forbidden-subsequence basis**. This gives an MSO test on the decorated bag trees without guessing all mark locations or bounding lengths.

## 3. Exact word characterization

Put d=k-1. Let P be the set of all fixed end-port labels, disjoint from R. A deletion pattern consists of a finite tag D0 subset R union P, together with a set J of distinct internal positions of the word. It is feasible if

    |D0| + sum_{j in J} b_j <= d.

Each actual deletion H of at most d vertices defines the tag D0=H intersect (R union P) and J consisting of exactly those internal links all of whose edges are hit by H. The feasibility inequality follows because the port sets of different interfaces are disjoint. Conversely each feasible pattern is realized by deleting D0 and one minimum vertex cover in each indicated interface. This neither blocks any other link nor deletes an end port; disjointness is essential. Unselected partial deletions and nonport deletions do not affect connectivity among surviving ports, which form cliques.

For each pattern choose a nonempty X subset R minus D0. Remove H and R minus X, and include all vertices of components meeting X. This defines a normalized egg if all of X belongs to one component. The R intersection is exactly X. For any connected egg avoiding H, this normalization with its R intersection only enlarges the egg, so preserves connectivity and cannot create a separating cut that did not separate the original eggs.

For a fixed pattern, the connectivity and bag support of a normalized egg depend only on D0,J,X and the fixed skeleton:

* surviving entries at each end are exactly the end incidences joining X to ports outside D0;
* at the bag level, join consecutive nodes across the unblocked links, and join the surviving entries to their corresponding X vertices. Use the fixed edges on X;
* the normalized egg is connected precisely when all X lies in one component of this auxiliary graph. In a module, if J is empty there is a path between the ends; if J is nonempty there is not. Hence this connectivity condition uses only whether each module has a blocked position, not the unselected letters or length;
* with no block, a surviving entry at either end gives support on every bag. With blocks, a left entry gives a prefix up to and including the bag before the first block; a right entry gives the analogous suffix after the last block. Both contributions are taken if both entries exist; with neither, support is empty.

A bag with no surviving port causes no false reachability: every link incident to it must be blocked and it has no surviving end entry. All traces described here are reached through actual surviving ports. The argument works even if the remaining graph inside a bag is disconnected, since all ports that survive still form a clique. Nonport vertices reached within a bag are harmless: no cut of size <k can split that bag.

We can consequently work with abstract words instead of concrete interfaces. A canonical realization of a letter (c,b) is a matching of b pairs, with c-b extra parallel occurrences on one pair. Distinct interfaces use disjoint vertices. Use the fixed end ports and incidences, and make all ports of a bag a k-fold clique. This preserves exactly the finite deletion patterns, connectivity and bag supports above. It need not preserve bag size (and a canonical bag might alone have order >=k), which is why the subproblem is directed.

### One-transition cut lemma

If a cut of capacity <k separates two normalized R-directed eggs, then another such cut does so with at most one internal transition in every module, while preserving the coloring of R and the two end bags of every module.

Indeed every bag is monochromatic in any cheap cut by internal k-edge-connectivity. When its end colors agree, a separated egg on the other side cannot enter that module, because it would have to contain a surviving port at an end of the wrong color. Recolor all interior bags to the end color. This removes internal crossings without spoiling separation. When end colors disagree, each separated egg's support in the module is empty or a prefix/suffix from the end of its own color; neither egg can reach the opposite-colored end. These supports are disjoint. There is at least one original color-changing link between them (using the corresponding end bag as boundary if a support is empty). Keep that transition and recolor the rest to the two end colors. The transition cost is at most the sum of the previous internal crossing costs. Separation and all end-interface costs are preserved. Apply independently to all modules. Conversely every such coloring gives a genuine cut.

For prescribed colors of R and of all end bags, whether a candidate transition position t is consistent with the two supports is a finite order test. For a left-side egg entering from the left, its first block must be at or before t; if it enters from the opposite end the assignment is impossible. A right entry imposes last block at or after t. Empty support imposes no restriction. Equal-end modules are even simpler. A module with no internal position cannot have opposite end colors. Cut cost is the sum of the fixed core crossing cost, fixed end-interface crossing costs, and one selected c for every opposite-end module. Thus existence of such a cheap cut between two patterns and choices X,Y uses only finite data and at most 2d+s distinct internal positions (two blocker sets and one transition per module). It is independent of every unselected letter.

### Finite-color local constraints

For each increasing tuple J of at most d distinct positions, including the empty tuple, attach a color that is a vector indexed by all possible tags D0. Each coordinate is a subset X of R or a dummy symbol. There are finitely many colors. Require:

1. For every feasible tag on that tuple, its coordinate is nonempty, disjoint from D0 and passes the normalized-egg connectivity test. Infeasible coordinates can be dummy.
2. For every two feasible tagged tuples, and every finite choice of core/end colors and transition positions giving a cheap cut, prohibit the case that their normalized supports and core intersections are wholly on opposite sides.

Both requirements can be expressed by a finite computable table of constraints on selections of at most q=max(2,d,2d+s) distinct ordered positions: the table sees their letters and all colors of subtuples of size <=d. Equality and overlaps of blocker sets or transition positions are handled by working on their ordered union. We also forbid out-of-order module labels by a two-position constraint. The zero-position case is allowed.

The word has a legal coloring if and only if its realized graph has an R-directed scramble of order at least k. In the forward direction, for each actual H of size <=d take its pattern and the chosen normalized egg. These eggs avoid every such H, meet R and are connected. Requirement 2 and the cut lemma exclude every separating cut of size <k. Conversely, for each feasible pattern choose a canonical actual deletion and one avoiding egg from a given scramble. Normalize it and record its R intersection. The resulting colors satisfy both constraints, since the normalized chosen eggs are supersets of the respective original eggs and cannot acquire a separating cut. The connectivity and support tests are independent of the actual choice of canonical covers. This also proves exact equivalence between any concrete realization and the canonical one for the same word. In particular the legal word language is hereditary under subsequence (restrict the colors), not merely under contiguous subword.

## 4. Effective hereditary finite-color word lemma

**Lemma.** Let Sigma, d, q and the finite palettes for increasing tuples of lengths 0,...,d be fixed, with q>=d. Suppose a word is accepted if it admits colors on those tuples satisfying a computable finite table of allowed local configurations on every selection of <=q ordered positions, where the configuration depends only on letters and colors of its subtuples. Then its accepted language L has a uniformly computable finite basis F of forbidden subsequences.

Heredity is immediate by restriction of a coloring, and membership of any particular finite word is decidable by exhaustive finite search. Higman's lemma gives a finite basis abstractly, but does not by itself give a uniform algorithm to find it. The following Ramsey test supplies the missing effectivity.

**Star-pattern test.** Given a product expression

    E = A_0* a_1 A_1* ... a_t A_t*

with A_j subalphabets and a_j mandatory singleton letters, decide E subset L by a single sufficiently large finite sample in E.

For each nonempty A_j, take N repetitions of one fixed listing of its letters (call each listing a block); leave the mandatory positions between factors. For each profile (ell_j) with sum ell_j<=q, color choices of ell_j distinct increasing blocks from each factor by the vector of all colors on tuples of size <=d drawn from the selected blocks plus all t mandatory positions, indexed in their natural order. The vector ranges over a finite palette depending only on the expression and parameters, not N. Finite product Ramsey yields a computable N so that every such coloring admits q blocks in every factor that are simultaneously homogeneous for all profiles. Empty factors or profiles with zero choices need no blocks in those coordinates.

For completeness, the finite product Ramsey assertion for a single profile follows by induction on the number of nonzero factors: choose sufficiently large fixed sizes for the first factors, color each ell-subset of the last factor by the vector over all choices in the others, apply finite Ramsey in the last factor, then the induction hypothesis in the others. To handle finitely many profiles, apply this assertion successively with sufficiently large intermediate target sizes, restricting previously homogeneous sets. A computable size can also be found by finite exhaustive search of all colorings and candidate block subsets, with termination guaranteed by the preceding argument. No numerical Ramsey bound is needed.

If the resulting sample is not in L, it itself witnesses E not subset L. Otherwise choose a legal coloring of the sample and homogeneous blocks as above. For an arbitrary expansion v in E, color each tuple by mapping its selected positions inside each star to distinct increasing homogeneous blocks, taking the matching letter within each block, and leaving mandatory positions fixed. Homogeneity for that tuple's profile makes the color independent of which blocks were used. For each constraint involving <=q positions, map them simultaneously into distinct homogeneous blocks within their factors. Every subtuple color is then the one assigned by the legal sample, by homogeneity for its own profile. All local constraints hold. Hence v belongs to L, proving the test.

**Basis algorithm.** Start F empty. The language avoiding the finite set F of subsequences has a finite deterministic automaton recording, for each f in F, the length of the longest prefix of f matched so far. A state is rejecting if any prefix is complete. If the empty word is forbidden, the avoidance language is empty. Otherwise each nonrejecting transition is either a loop or strictly increases the sum of prefix lengths. Thus the avoidance language is an effectively enumerable finite union of the above star-pattern expressions: enumerate paths of strictly increasing transitions from the initial state, ending at any nonrejecting state, with the self-loop alphabets between fixed transition letters. (For empty F the expression is Sigma*.) Use the star-pattern test on each expression. If all pass, the avoidance language equals L. If one fails, add its bad sample to F, optionally minimizing the sample by subsequence deletions. The sample avoids all previous forbidden words. Since L is hereditary, all supersequences of a new bad word are bad.

This process terminates: an infinite sequence of new bad samples with no earlier one a subsequence of a later one contradicts Higman's lemma for a finite alphabet. Recall its elementary minimal-bad-sequence proof in this case: choose a shortest possible word at each position extending the chosen prefix to an infinite bad sequence. None is empty. Infinitely many words have the same last letter. Replace the first of that subsequence and its later selected words by their last-letter-deleted prefixes, keeping the earlier initial segment. The new sequence is still bad: earlier words embedding a shortened word would embed its original, and two shortened words embedding in order would give an embedding after appending the common last letter. This contradicts shortest choice at the first replacement. Thus no infinite bad sequence exists.

The algorithm returns F with L exactly its avoidance language, uniformly from the finite constraint data. The computation can be extremely large. This is an existence-and-effectivity result for parameter preprocessing, not a practical bound on forbidden word lengths.

## 5. Uniform FPT, not just nonuniform fixed-slice polynomiality

For fixed k+a all skeleton types in Section 2 form a finite computably enumerable list: label the bounded core and selected bags (<=k-1 vertices each), their edges, direct links, attachment matrices, and end interface matrices of the s path modules. Multiplicities are at most k after truncation. For each type compute the finite forbidden basis from Sections 3-4.

Decorate the quotient tree nodes by their internal graph and attachment matrices to the core; decorate links by their full interface matrices, total c and minimum vertex cover b. These labels take values in finite alphabets depending on the parameters. The exact realization test for a type is MSO on the decorated quotient forest:

* existentially choose the bounded ordered marks, including every attachment node; enforce the stated bag/edge labels;
* unique tree paths between chosen marks are MSO-definable by connectivity and separation (or by the usual tree path relation); ensure the prescribed Steiner skeleton, no unmarked branch node, and direct links versus nonempty interior paths;
* match both end incidence matrices on each path, respecting its prescribed orientation;
* for every forbidden word f, prohibit an increasing tuple of internal link positions with its sequence of letters. The concatenation order of the modules is fixed in the type; within each module use its path order. This is a finite MSO formula, using one link variable per forbidden letter. An empty forbidden word rejects the entire type.

Realizability does not require the words themselves to have bounded lengths. The finite formula size, number of types and basis computations are computable functions of k+a only. Standard MSO model checking on trees therefore gives f(k+a) times a fixed polynomial in the input size. The OR branches and packing steps are those of Section 2.

As in the earlier theorem, recognition of the initial structure is FPT: first a global k-edge class of >=k vertices gives YES, and treewidth >=k gives YES via the standard treewidth/bramble lower bound on scramble number. Otherwise use a bounded-width decomposition of the edge-incidence graph, and MSO to choose A of size <=a and define the k-edge connectivity classes in G-A. Check each class internally k-edge-connected, quotient forest, link capacity <k, disjoint port sets including attachment ports, and port cliques. Any valid partition coincides with these classes, because tree link cuts have capacity <k and each bag is internally k-connected. No dominance-group predicate is needed. Construct the chosen core by the usual self-reduction of the MSO test. For input promised to have such a core of size at most a this yields uniform FPT; no general recognition or decision claim outside this class is made. As usual, k=1 is immediate for a nonempty graph.

## 6. Why independent minima are insufficient: explicit order-four counterexample

Fix R={0,1,2,3}, no edges within R, and one module. Its left end has ports L0,L1 with edges L0--1 (capacity 1), L1--3 (2), L1--0 (1). Its right end has ports R0,R1 with edges R0--2 (1), R1--0 (3). All bags are k-fold cliques on their ports, distinct interfaces using disjoint vertices. The internal word is

    (2,2), (3,1), (2,2)

with letters realized canonically as above. It has a directed order-four scramble: from 1,L0 and 3,L1 extend two disjoint eggs across the first matching of size two, one along each pair, stopping in the second bag; from 2,R0 and 0,R1 extend two disjoint eggs backwards across the last matching of size two, stopping in the third bag. Clique edges connect each end port to its own matching port, and all four eggs are disjoint. A cheap cut cannot separate eggs entering the same end, since they share a bag. To separate opposite-end eggs, the first two bags must be on one side and the last two on the other, paying the middle link capacity 3, plus at least 1 from vertex 0's attachments to both ends. Hence no cheap cut separates them.

Replace the word by one artificial letter (min c,min b)=(2,1). Now the two bags have three vertices each (two end ports and one matching port). The cut with the left bag and {1,3} on the left, right bag and {0,2} on the right, has capacity 3: two occurrences on the internal link and the L1--0 occurrence. Every order-four scramble must have a common shore met by all eggs, since otherwise two eggs are separated.

If all eggs meet the left shore, its three bag vertices hit them: a connected egg avoiding that bag but meeting the left shore must be a singleton 1 or 3, of degree <4, which cannot occur in an order-four scramble (its isolating cut forces all eggs to contain it). If all eggs meet the right shore, delete {0,2,u}, where u is the left endpoint of the internal link. Any R-directed egg avoiding these three vertices has an R vertex in {1,3} and cannot reach the right shore, since every crossing edge has a deleted endpoint. Contradiction. Thus the artificial-minima replacement is NO, whereas the true weighted word is YES. The example concerns directed decision; it does not assert an ordinary counterexample when bags themselves are large. The new forbidden-subsequence basis avoids precisely this unsound simplification.

## 7. Exact checks and status

Reproducible standalone checker: [weighted-word-agent23.js](../sims/weighted-word-agent23.js), seed 2307291. Run with Node.js. Independent finite graph enumeration uses actual vertex deletions and all cheap monochromatic cuts; the word oracle uses feasible tagged blocked-position sets, normalized traces, one-transition cuts and exact Boolean satisfiability. Results of the recorded execution:

* 180 exact graph/word comparisons (33 YES, 147 NO), no disagreement;
* 720 sampled subsequences (588 NO); all sampled subsequences of a YES word remained YES;
* 120 independent-minima comparisons, producing the explicit counterexample in Section 6;
* 42 alternating-word generated attempts, some rejected by size limits.

These checks concern the word characterization and heredity, not a practical implementation of the enormous uniform Ramsey/Higman preprocessing. The latter is justified by the proof. Together with the earlier packing/pruning regression, this is a candidate theorem and not an independent review. The previous g-dependent result remains valid, but the bound g is now removed for this bounded-core ordinary decision class. Shared ports, arbitrary nonforest quotients and unrestricted k-only FPT are open here. The original source problem is ordinary scramble FPT in [On the scramble number of graphs](https://arxiv.org/abs/2311.17342); priority of this partial theorem still requires independent review. No solved-original count change.
