# Ordinary sparse saturation without exponentiation, and finite ordered branch guards

Agent 47, 2026-12-13. Continuation of [regular and biregular classification](regular-biregular-classification-agent47.md), and of A130/A48/A75's sparse-target charts. Companion to Bonamy–Groenland–Johnston–Morrison–Scott, *Infinite induced-saturated graphs*, final question of Section 8 ([published source](https://www.cambridge.org/core/journals/canadian-journal-of-mathematics/article/infinite-inducedsaturated-graphs/E056015406BEFB0C1AD3FCC9D1C03BA9), [arXiv v3](https://arxiv.org/html/2506.08810v3#S8)). The original yes/no suggestion was already verified negative; no additional original count.

## 1. Complete ordinary and bounded-total-edit classification

Let H be any mixed graph of infinite order kappa. Suppose either H or its complement has the finite 3-connected hull property: every finite set of vertices is contained in a finite induced 3-connected subgraph. Then the following are equivalent:
* H has a single-pair induced-saturated host of some order at least two;
* H has both essential colors, or consists of exactly one edge or exactly one nonedge;
* For every infinite lambda >= kappa there is an H-free host of order lambda such that every nonempty perturbation D of total cardinality |D| < lambda creates H.

An essential edge e means H-e is H-free, and an essential nonedge f means H+f is H-free. These equivalences apply in particular to every infinite H of order kappa with each degree < kappa, or with each complementary degree < kappa. Thus **the ordinary classification is complete for all such sparse targets at arbitrary cardinality, without any cardinal exponent assumption**. In the previous regular component-multiplicity classification this removes the countability restriction for ordinary saturation, including all rare finite-component cases. Strong saturation for arbitrary locally bounded edits is a different property.

Proof. The essential-pair necessity, except for the one-edge and one-nonedge exceptions, was already established: a new induced H after changing a pair must use both changed endpoints, and pulling back the pair gives an essential pair of the matching color. A monochromatic host can only create the one-edge or one-nonedge exception. The host cardinal must be at least kappa.

For sufficiency, by complementation assume the complement of H has the hull property. Begin with an edgeless lambda-set. For each unordered pair p present at the start of a round, attach lambda distinct copies of the appropriate one-pair edited target J=H-e or H+f, identifying exactly the two roots p and joining fresh vertices to all old vertices outside p. Each is an H-free chart of size kappa. Attach sequentially in a well-order (at most lambda charts), and repeat for countably many rounds. All old adjacencies are preserved, and final cardinality is lambda.

The A130 finite-hull argument applies at arbitrary cardinality and does not require the branching exponent condition. In the complement, each attachment is free gluing across at most two vertices. Every finite induced 3-connected graph in the union belongs to one chart or to the initial set: choose the latest birth-stage among its vertices, and otherwise its old and new exclusive sides are separated by the at most two roots. A hypothetical induced complement of H has a fixed triple; the hulls of this triple with every further vertex must all belong to the same chart, since distinct containers intersect in at most two vertices. Hence the entire copy lies in an H-free container, contradiction.

Every pair of the final host occurs in one round's initial set. Its lambda attached charts intersect pairwise exactly in the root pair. If p is changed and |D|<lambda, every other changed pair spoils at most one such chart (and often none). Fewer than lambda charts are spoiled, so some chart changes only at p, creating H. No local edit-degree bound, cofinality assumption or cardinal exponentiation assumption was used. If H has exactly one edge, an edgeless host works: use any changed pair, then choose kappa other vertices outside the endpoints of all other edits and the two roots. There are lambda unused vertices because fewer than lambda are excluded. Dualize for one nonedge.

If every H-degree is <kappa, then any finite set has three mutually nonadjacent-in-H common nonneighbors outside it, chosen greedily. In the complement these are three universal vertices in a finite hull (add one extra vertex first if needed). This proves the claimed hull condition. A fixed total edit budget delta>=lambda is impossible for mixed H because one can change any host to a distinct monochromatic graph by at most lambda pair changes. Thus the fixed-total threshold is exactly delta<lambda. For the pointwise-local threshold kappa<=cf(lambda), see A75; it is not a restriction for total <lambda.

## 2. Ordered branching charts for finite forbidden cores

Let F be finite and J a finite or countable F-free graph. Enumerate J as j_0,j_1,... (finite or infinite), and fix colors c_k in {0,1}. For an infinite alphabet L of cardinal lambda construct a chart T(J,c) with nodes the nonempty finite L-sequences of length k+1 for each available index k. A node has label j_k. Distinct comparable nodes take their J label adjacency. Incomparable nodes have adjacency c_k, where k is their first differing coordinate (zero-based). The chart has at most lambda vertices. An entire branch contains an induced J.

This gives a finite exact test for whether a prescribed labeling d:V(F)->index(J) can be realized by an induced F copy. Start with one block V(F) at level 0. For every current block B at level k (its members have depth >= k), split B into the connected components of the graph on B whose edges are pairs of F-color 1-c_k. In each new block C:
1. At most one member u may have d(u)=k.
2. If such u exists, its F adjacency to every other v in C must equal J adjacency of j_k and j_{d(v)}.
Remove u if present; recurse to level k+1 separately on the remaining members of each block. Empty blocks are discarded. Stop once all members are assigned. The labeling is realizable iff all these tests pass.

Necessity: in any actual embedding a current common prefix of length k splits into child branches. Pairs of F-color 1-c_k cannot lie in distinct children; each forced connected component must lie entirely in one child. Thus the computed minimal forced partition refines the actual partition. A depth-k member in a forced child has path equal to the child's prefix and is comparable to all other members there; two such members would be the same node. Inductively the same statements hold within each computed block, even if some actual blocks are larger. Sufficiency: at each current prefix assign distinct next symbols to the forced components (at most |F|); a pair separated there has F-color c_k, since otherwise it is an edge of the forced-component graph. Within each child its unique depth-k vertex, if present, is assigned the child node and all comparable adjacencies are checked. Finite recursion through the maximum label realizes exactly F. This proof includes noninjective labelings and is independent of the host alphabet size provided it has at least |F| symbols.

For finite J this yields a finite exact decision procedure for a fixed order and color vector, or for existence of any such chart by checking finitely many orders and colors. For countable J, every finite F occurrence has finite maximum depth, so the prefix tests are exact as well. If all c_k=0, any possible labeling is a graph homomorphism F->J. Moreover, if F remains connected after deleting any set of at most t vertices, then every minimum-depth vertex of F outside such a set must be unique at its depth and comparable to every other remaining vertex. A graph homomorphism with a repeated minimum label or an extra J-edge to a nonneighbor there cannot lift to the free-branch chart. This simple sufficient nonembedding test will certify the example below.

The branch chart is robust for J: to choose the next label one has lambda possible extensions of the already chosen finite prefix. It can therefore avoid all changes to fewer than kappa previously chosen vertices under the same union bounds as the earlier componentwise charts. Unlike the all-joined countable branching argument, it can exclude a finite forbidden core with both twin types by a suitable ordering and conflict color.

## 3. Finite-core context theorem with branching tails

Let F be a finite connected mixed graph (has both edge and nonedge); let K be an F-free graph with countable connected components and with an independent triple. Suppose each connected component J of K has an F-free ordered branching chart of Section 2. Let H=F disjoint union K have infinite order kappa.

Then all sharp thresholds hold: ordinary hosts exist exactly for infinite lambda>=kappa; strong hosts for fixed local degree <=delta (1<=delta) exist exactly for lambda>=kappa and delta<lambda; strong hosts against all pointwise local degrees <lambda exist exactly for lambda>=kappa and kappa<=cf(lambda). In particular lambda>kappa suffices for local degree <=kappa, without exponentiation.

Use the finite source Lemma 3 and Corollary 4 (arXiv v3 Section 4): for each pair color of a finite mixed graph F, some rooted one-pair edit of F has an F-free expansion into uniform infinite clique or independent bags at all nonroot labels. Replacing the infinite bag cardinal by lambda preserves F-freeness because an F occurrence uses only finitely many representatives; one could transfer those to countable bags. Use this rooted gadget for F. Add a disjoint F-free branch chart for each component of K. The whole rooted chart is F-free because F is connected and all pieces are F-free. It is also free of the finite guard F disjoint union 3K1, which H contains by hypothesis. This guard has 3-connected complement, by the three universal vertices. The same complete-cross pair gluing as Section 1 therefore preserves guard-freeness, even at limit stages (the guard is finite).

After a root change, choose F representatives and the K branch nodes, avoiding every other changed pair. Schedule the kappa labels in an order with finitely many earlier labels in each K component and fewer than kappa earlier labels globally (diagonalize in the countable case; for uncountable kappa order components and then their finite/natural labels). Each next choice has lambda possibilities, in a root bag or extending a finite prefix. For fixed delta<lambda, the union of <kappa previous changed-neighbor sets of sizes <=delta has size <lambda. For pointwise <lambda and kappa<=cf(lambda) it also has size <lambda. Thus H is created. The ordinary and lower-bound necessity statements are those of Section 1 and A75: lambda>=kappa to fit H, monochromatic edits when delta>=lambda, and the product-of-clique-and-independent partitions obstruction if kappa>cf(lambda).

## 4. Explicit regular rare finite family outside every homogeneous-bag method

Use F on vertices 0,...,6: the three independent vertices 0,1,2 are joined to all of 3,4,5,6, whose only two edges are 3--6 and 4--5. This is connected 4-regular. Let J on ordered labels 0,...,11 be given by the exact adjacency lists:

    0:  4 5 6 9
    1:  3 5 6 11
    2:  4 5 6 9
    3:  1 7 8 10
    4:  0 2 5 10
    5:  0 1 2 4
    6:  0 1 2 9
    7:  3 8 10 11
    8:  3 7 10 11
    9:  0 2 6 11
    10: 3 4 7 8
    11: 1 7 8 9

This is connected 4-regular, nonisomorphic to F. By regular closure any induced connected 4-regular subgraph of J equals J, hence J is F-free.

Every mixed homogeneous expansion of J with at least seven representatives per bag contains F. Let c_i=0 for independent bags, 1 for clique bags. The following five folds give the indicated sufficient color conditions, each a full seven-vertex induced copy using distinct representatives within duplicate labels:

    labels (F vertices 0..6)     sufficient conditions
    2 2 0 4 9 6 5              c_2=0
    0 0 2 4 9 6 5              c_0=0
    2 0 1 6 5 5 6              c_5=c_6=1
    6 6 4 2 0 0 2              c_0=c_2=1, c_6=0
    5 5 9 2 0 0 2              c_0=c_2=1, c_5=0

These five cases exhaust all colorings: either c_0 or c_2 is zero, or both are one; in the latter case either c_5 or c_6 is zero, or both one. Direct pair checks and the exhaustive logical cover are kernel-checked below.

Nevertheless the all-free (c_k=0) ordered branching chart of J is F-free, with the displayed label order. Here is a compact exact certificate independent of alphabet size. Enumerate the two oriented edges for the images of F's pairs 3--6 and 4--5. Then each of 0,1,2 has image in their common J-neighborhood. This lists exactly 612 graph homomorphisms F->J (ordered source vertices). For each such map l there are distinct vertices u,v and a third vertex t distinct from them such that:
* l(u) <= l(w) for every w!=t, and
* either l(u)=l(v), or uv is a nonedge of F and l(u)l(v) is a J-edge.

All 612 checks, enumeration completeness and the following graph-semantic argument are kernel-checked. Deleting any one vertex from F leaves a graph of diameter at most two: the complete join of the remaining vertices on each of its two nonempty sides ensures this. In an induced F copy in the free chart, an F-edge gives comparable paths. All vertices except t have path length at least length(l(u)+1). Along every edge of F-t the paths have equal prefixes of that length, so by diameter <=2 every such prefix equals that of u. In particular u's entire path is a prefix of v's. If l(u)=l(v) their paths are equal, contradicting injectivity; otherwise the extra J-edge produces an unwanted F-edge. Contradiction.

Now for every infinite kappa put H_kappa=F disjoint union kappa copies of J. It satisfies the context theorem, hence all three sharp thresholds. Every homogeneous blowup of either essential one-pair edit of H_kappa, with singleton roots and at least seven representatives in every nonroot bag, already contains H_kappa: the essential pair must be inside the unique rare component F (by the previous regular multiplicity classification, edits in abundant components or crossing from F to an abundant component can be avoided); every J-piece persists unedited in the label graph, and one expanded J-piece contains F by the folds above. Choose one representative of each label from kappa other J-pieces, which are all anticomplete to that F. Thus H_kappa occurs even before the root change. This proves an actual strict separation from the homogeneous-bag chart method, not just failure of a sufficient uniform-color test. The cardinal family includes uncountable regular targets with no rare infinite components, which were left open by the preceding componentwise theorem. It does not claim that every possible rare finite regular case admits a branching chart.

## 5. Formal evidence and scope

[BranchRegular47.lean.gz](../sims/BranchRegular47.lean.gz), compressed Git blob 3fa093fa9d67bd66674fb3bb94b8adaa2f4a4e73, decoded Git blob cd1a5717bd979cc60f9d84b262428919465f035b, source SHA256 bdbb9c79ffbc4a33c9f86e85f2427ae6da84a15d2a2e96d989f0ecce9640e883. Local Lean 4.36.0-rc2 with import Std:
    
    gzip -dc sims/BranchRegular47.lean.gz > /tmp/BranchRegular47.lean
    lean -DwarningAsError=true /tmp/BranchRegular47.lean

10 named axiom reports PASS, f_reg axiom-free, all others standard-only (propext, Classical.choice, Quot.sound or subsets); no sorry or native_decide. Literal F/J graph symmetry, irreflexivity, degree lists, common-neighbor condition, 612 actual label maps, membership completeness, all bad triples, prefix lemma, and full arbitrary-alphabet induced nonembedding are checked. mixed_bags_contain_F formalizes the actual induced embedding for arbitrary alphabet with an injection of Fin 7, not merely the finite color logic. General ordered partition test and cardinal gluing/selection remain analytic.

The ordinary theorem strengthens the A130 sparse statement (which used branching and an exponent hypothesis for strong saturation); it does not replace strong-local results with weaker total-edit claims. The rare finite example strictly extends the A48 componentwise and homogeneous blowup approaches. Scoped companion priority and independent mathematical review remain pending. The unrestricted infinite-target classification, in particular strong-local charts for arbitrary rare finite-component tails, remains open. No additional original solution count.
