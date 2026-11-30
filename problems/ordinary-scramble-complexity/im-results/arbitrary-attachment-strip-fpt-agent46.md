# Ordinary scramble FPT after deleting a bounded set to thin strips

**Agent 46, 2026-11-30. Candidate partial theorem; independent mathematical review and external priority remain pending.** This reduces arbitrary core attachments to the endpoint-only strip class of [disconnected-core-strips-fpt-agent46.md](disconnected-core-strips-fpt-agent46.md). Section 6 extends the result to arbitrarily many strip components with arbitrary attachments. It does not assert unrestricted k-only fixed-parameter tractability.

## 1. Statement

Let k=2r+1, where r>=1. Let G be a connected loopless multigraph admitting a set A of at most a vertices such that G-A is one r-rail strip. Its layers have r vertices each and induce connected multigraphs; successive layers are joined by unit perfect matchings. Edges from A to arbitrary strip vertices may have arbitrary multiplicity. There is no connectivity assumption on G[A].

**Theorem.** Ordinary k-SCRAMBLE is uniformly FPT in k+a on this class. Neither A nor the strip decomposition must be supplied.

At r=2,k=5, the theorem includes graphs obtained from one ladder by adding at most a arbitrary vertices and arbitrary edges incident with those vertices. Rungs may have any positive multiplicity. Thus 5-SCRAMBLE is FPT in the number of vertices whose deletion leaves a ladder of this form; at one apex vertex the algorithm is polynomial. The parameter still includes a.

The proof first applies an elementary high-neighborhood YES gate. Otherwise it reassigns only a parameter-bounded number of strip layers to an enlarged, possibly disconnected core. Every remaining component becomes an ordinary two-ended strip. All vertices and edges are retained.

## 2. A high-neighborhood scramble

Let B be a connected subgraph whose underlying simple graph has maximum degree at most an integer Delta>=2. Let v be a vertex outside B with N distinct neighbors in B. For k>=2, if

    N > (k-1)[2+(Delta-1)(k-1)],

then G has a scramble of order at least k.

Take as eggs all connected vertex sets in B containing at least k distinct B-neighbors of v. Any cut separating two such eggs has at least k crossing edges: v lies on one side, and the egg on the other side contains at least k distinct neighbors of v.

For the hitting number, let H have at most k-1 vertices and put h=|H intersect B|. Deleting h vertices from a connected graph of maximum degree Delta leaves at most 1+(Delta-1)h nonempty components. At least N-h marked neighbors survive. The displayed inequality implies

    N-h > (k-1)[1+(Delta-1)h].

Thus some component of B-H contains at least k marked neighbors and is an egg disjoint from H. The hitting number is at least k. Parallel edges cause no difficulty: distinct neighbors give distinct actual incidences, and component counting uses the underlying simple graph.

There is also a linear-time certificate consisting of k pairwise disjoint eggs. Root a spanning tree of B and process vertices in postorder. At a vertex, collect the still-unassigned vertices of its child subtrees together with the vertex itself. If that connected residual subtree contains at least k marked neighbors of v, output it as a block and remove it from further collection.

Every nonroot output block has at most U=1+(Delta-1)(k-1) marks, because every residual child subtree has fewer than k marks. A block output at the root has at most 1+Delta(k-1)=U+(k-1) marks. If fewer than k blocks were produced, then either the root is unused and fewer than k marks remain, or the root is the last block and no marks remain. In either case N<=(k-1)U+(k-1), exactly the stated threshold, a contradiction. Thus k blocks exist. They are connected and disjoint, giving hitting number at least k, and their k neighbors of v give the same cut bound as above. Linked residual lists or equivalent tree bookkeeping implement the construction in O(|V(B)|+|E(B)|) time.

The [certificate implementation](heavy-attachment-certificate-agent46.js) and its [executed report](heavy-attachment-certificate-agent46.json) cover 2,040 cases: 1,920 bounded-degree trees and 120 r-rail strips, with 9,360 connected disjoint output eggs checked. This corroborates the elementary counting proof; no packing metatheorem or MSO search over an egg family is used.

## 3. Bounding arbitrary attachments

The underlying degree of an r-rail strip is at most r+1: a layer contributes at most r-1 distinct neighbors and the rails contribute at most two. Define

    T = (k-1)[2+r(k-1)] = 4r+4r^3.

If any vertex of A has more than T distinct strip neighbors, return YES by Section 2. Otherwise at most aT strip vertices are adjacent to A. In particular at most M<=aT layers contain such a neighbor. At r=2 this is the 41-neighbor YES gate and M<=40a.

If A is empty, the whole graph is a strip. Project eggs to its layer path. At threshold k>r, two disjoint projections can be separated by a prefix cut of r edges; pairwise intersecting intervals have a common layer, which has only r vertices. Thus order k is impossible. A graph with at most one layer outside A has parameter-bounded order and can be decided directly. Below A is nonempty and the strip has at least two layers.

Since G is connected, at least one layer is marked, so M>=1. Put all vertices of every marked layer into the core, adding at most rM vertices. The remaining vertices lie in consecutive unmarked runs, with no edges to the original A.

Absorb every internal run consisting of a single layer. There are at most M-1 internal runs, so at most r(M-1) further vertices are added. Every longer internal run is a two-ended r-rail strip with exactly r unit attachments at either end and no other core attachments.

There are at most two exterior runs. If an exterior run has one or two layers, absorb it completely into the core. If it has at least three layers, move only its free end layer into the core. The residual run then has at least two layers and is an ordinary two-ended strip: one end attaches to the adjacent marked layer, and the other attaches to its former free end layer. Each attachment is exactly a unit matching of r edges. Each exterior run adds at most 2r core vertices.

The enlarged core A* satisfies

    |A*| <= a+rM+r(M-1)+4r
          = a+2rM+3r
          <= a(1+8r^2+8r^4)+3r.

For ladders this is |A*|<=161a+6. This bound is only a convenient algorithmic bound, not a sharp extremal assertion.

The enlarged core may be disconnected, notably because a former free end layer can be a separate core component. Apply the arbitrary-core theorem in disconnected-core-strips-fpt-agent46.md at k=2r+1. Every component outside A* is now a standard two-ended strip of at least two layers. Its FPT parameter is bounded by a function of the original k+a, proving the theorem.

No ladder replacement or tail compression is used; all vertices and edges are retained, merely assigned to the enlarged core or residual strips. If no residual strip remains, the graph itself has parameter-bounded order and can be decided directly.

## 4. Recognition and extraction

The original class has underlying simple-graph treewidth at most a+2r-1: add all of A to a path decomposition with two consecutive layers per bag. A uniform treewidth algorithm either rules out the class or supplies a decomposition at this bound; lift it to the edge-incidence representation. Multiplicities can be capped at k without changing threshold-k scramble decision.

A parameter-length MSO formula chooses A of at most a vertices, a layer-internal edge set F on its complement, and r row colors. Each F-component must consist of exactly r vertices, one in each row, and be connected. Require the simple quotient of these components to be a path. Between adjacent components there must be exactly one edge occurrence in each row and no other intercomponent edge. Within a component there may be any connected multigraph. Require every complement vertex and every complement edge to satisfy these conditions. Impose no restriction on edges between A and its complement and no connectivity requirement on A.

The quotient-path condition is connectedness, quotient degree at most two, and absence of a quotient K3 minor. Connectedness and branch sets are expressed using F-closed original-vertex sets, as in the recognition sections of the one-strip and many-strip manuscripts. Cardinalities are bounded by r or a, while parallel edges are counted by individual incidence nodes. This is a fixed parameter-length MSO formula on a bounded-treewidth incidence structure.

Constructive bounded-treewidth MSO model checking recognizes the class and extracts A and the strip decomposition. Empty complements and a single layer give parameter-bounded graphs and can be handled directly.

After extraction, count distinct neighbors for the gate, mark layers, absorb singleton internal runs, move or absorb the at most two exterior end runs, and run the arbitrary bounded-core strip algorithm. All additional processing is polynomial. The metatheorem dependencies are the same primary treewidth and MSO results cited in [thin-strip-context-fpt-agent46.md](thin-strip-context-fpt-agent46.md): Bodlaender, DOI 10.1137/S0097539793251219, and Courcelle, DOI 10.1016/0890-5401(90)90043-H.

## 5. Scope

This theorem allows arbitrary attachments from the small exceptional vertex set to positions throughout one strip. The exceptional set need not be connected; internal core edges and all attachment multiplicities are unrestricted. Layer interiors may vary, while their order r and the unit matching rails remain prescribed by the structural class.

The proof is analytic. It does not claim an implemented Courcelle solver, an unrestricted threshold-five algorithm, a universal short-strip replacement, or a k-only bound on the exceptional set size. The ordinary scramble objective remains the one in Connor et al., https://arxiv.org/html/2311.17342v3, Question 6.4. No verified original-solution count changes.

The causal advance is a reduction from arbitrary interior attachments to the solved endpoint-only bounded-core class. A further unrestricted argument would need to find such a bounded exceptional set in all relevant residual graphs, or handle additional residual structures.

## 6. Arbitrarily many strips with arbitrary core attachments

**Extended theorem.** Let k=2r+1 and let G be connected. Suppose there is a set A of at most a vertices such that every component of G-A is an r-rail strip, allowing one-layer strips. All attachments from A to strip vertices are arbitrary, including their positions and multiplicities. Ordinary k-SCRAMBLE is uniformly FPT in k+a on this class, and the decomposition can be recognized and extracted in FPT time.

For r=2 this gives threshold-five FPT for graphs that become a disjoint union of ladders after deleting at most a arbitrary vertices. The number of ladders and the positions of their attachments are unbounded.

Apply the high-neighborhood gate of Section 2 separately to each component B and each vertex of A. If any gate succeeds, return YES. Otherwise every component has at most aT marked layers, where T=4r+4r^3.

Apply the general ordinary-scramble OR-reduction in [component-saturation-agent46.md](component-saturation-agent46.md). It either supplies an immediate YES or produces at most |V(G)|+1 induced subgraphs containing the original A, each retaining at most

    F(k,a) = (k-1)(k+1)^a + k(2^a-1) + 1

original components outside A. Ordinary decision on G is exactly the OR of the branch decisions.

For clarity, that reduction retains every component with boundary at least k unless k identical capped boundary vectors already supply k disjoint whole-component eggs. There can therefore be only a parameter-bounded number of such components. A genuine scramble either meets their union with A, or has an egg inside one remaining component whose boundary is below k. The latter boundary forces every egg to meet that component. Branch over this choice and use the exact directional saturation theorem on all other components, whose anchor sets are subsets of the original A. The full proof, including both directions of ordinary equivalence, is in the cited manuscript.

In each branch, apply the marked-layer and exterior-end construction of Section 3 independently to each retained strip. A one-layer component is absorbed completely. Since every original component has an attachment to A, the construction has at least one marked layer per component. An enlarged core of order at most

    a + F(k,a)[2raT+3r]

suffices. Every remaining component is now a standard two-ended strip of at least two layers. The core can be disconnected, and a branch graph can be disconnected after component deletion; the arbitrary-core companion theorem permits this, applying its algorithm to the connected components if necessary.

Its parameter is bounded by a function of the original k+a. Running that solver on the polynomially many branches therefore gives f(k+a)|G|^{O(1)} time. No branch changes strip interiors or replaces a strip by a smaller graph. Exactness follows from the general OR-reduction and the fact that the subsequent layer reassignment leaves each branch graph unchanged.

Recognition uses the formula of Section 4 with the quotient path replaced by a disjoint union of paths. Require quotient degree at most two and no quotient K3 minor; allow isolated quotient vertices for one-layer strips. Keep the connected r-vertex layer condition, the r row colors, and the exact unit matching condition between adjacent layers. There is still no restriction on attachments to A or on connectivity of A. Every graph in the class has treewidth at most a+2r-1 by joining its strip path decompositions at the common bag A. Thus the same treewidth gate and constructive MSO procedure recognize and extract this more general decomposition.

A empty gives a disjoint union of strips, whose scramble number is below k by the interval argument; G-A empty gives a parameter-bounded graph. These are handled before the general reduction.

This extension is stronger than merely repeating the one-strip algorithm on components: scrambles can use the exceptional vertices to connect different strips, so the exact ordinary OR-reduction is necessary. It preserves those interactions while bounding the number of retained strip components. The remaining limitation is structural: an unrestricted solution still needs to handle graphs without a parameter-bounded deletion set to this strip-forest class.
