# Ordinary scramble FPT with many thin strips and a sufficiently connected core

**Agent 46, 2026-11-30. Candidate partial theorem; independent review and external priority pending.** This extends the [one-strip theorem](thin-strip-context-fpt-agent46.md) to arbitrarily many strips under a precise core-connectivity condition. A cut budget, rather than a tuple-valued orientation encoding, leaves at most one free position globally.

## 1. Statement

Let A be an a-vertex connected loopless multigraph. Attach arbitrarily many pairwise vertex-disjoint strips B^1,...,B^N, with no edges between different strips.

Each strip has m_j>=2 layers of exactly r vertices. Every layer induces a connected multigraph. Between consecutive layers the only edges are a perfect matching of r unit edges; relabeling consecutive layers identifies r disjoint rails. Each vertex of each end layer has one unit edge to a specified vertex of A. Anchors may repeat. There are no other strip-to-core edges. Strip lengths and connected layer graphs may vary.

Let k>2r, and suppose

    lambda(G[A]) >= k-2r.

If a<k, the answer is immediately NO by localization, so the connectivity condition need only be considered for a>=k>=3.

**Theorem.** Ordinary k-SCRAMBLE is uniformly FPT in k+a+r on the class of graphs admitting such a decomposition. Since r<k/2, the parameter can be taken as k+a. Neither the number of strips nor their lengths is bounded in the input.

**Principal special case.** At k=2r+1 the core condition is just connectedness. Thus 5-SCRAMBLE is uniformly FPT in a for a connected a-vertex core with any number of corner-attached ladder strips, including ladders with varying positive rung multiplicities.

The decomposition need not be supplied: Section 6 gives FPT recognition and extraction. This is not a general bounded-treewidth or unrestricted k-only FPT theorem.

## 2. Localization and arbitrary-interior saturation

Every egg of an order-at-least-k scramble meets A. Fixing any one strip and collapsing all other vertices to its retained bead, the one-strip localization lemma applies because layer order and successive/end bundle capacities are r<k/2. It excludes any egg wholly in that strip. Any connected egg avoiding the original A lies wholly in one strip, so no such egg exists.

Equivalently, the localization proof projects eggs onto the cycle formed by the retained bead and the strip layers. Disjoint projections admit a cut of at most 2r edges. An inclusion-minimal strip-only egg interval would have endpoint layers hitting every projection with at most 2r vertices, contradiction.

Apply the [arbitrary-component saturation theorem](component-saturation-agent46.md) to the components of G-A. For every anchor SET retain at most k strips and delete the rest. The retained strips need not have identical interiors, lengths, multiplicities, or ordered anchor lists.

This leaves at most

    M <= k(2^a-1)

strips and preserves ordinary threshold-k decision because all relevant eggs are A-directed.

The saturation proof uses k actual retained connected components. Their paths force every cheap cut to put their common anchors on one side, and fewer than k vertex deletions leave a whole retained component untouched. It never asserts one-copy interchangeability. This distinction matters because a four-cycle and a longer four-terminal ladder can have different scramble behavior in the same exterior.

Merely bounding M does not solve the orientation problem: cut nodes indexed by independent positions in two long strips could still have unbounded-width interactions. The next step removes this obstruction under the stated core condition.

## 3. At most one transitioning strip

Consider a bond of order below k with both shores meeting A. Within each strip, every monochromatic component must meet an end layer; otherwise its shore is disconnected from the nonempty same-colored core portion.

There are fewer than k mixed layers in total, since each mixed connected layer contributes an internal crossing edge. Within any strip, pure colors can change at most once, and a mixed run cannot lie between equal pure colors. A long strip therefore has word

    P d^u S, or P d^u M (1-d)^v S,

where P,M,S consist of mixed layers, their total length is below k, and u,v>=1. The first form has no free position; the second has one. This is the one-strip template lemma.

Call a strip transitioning if it contains pure layers of both colors. It contributes at least r crossing matching edges: along each of its r rails, a vertex in a pure-zero layer and a vertex in a pure-one layer have opposite colors, so that rail crosses the cut. The rails are edge-disjoint.

The bond also crosses at least lambda(G[A])>=k-2r edges inside A. Two transitioning strips would therefore force at least

    (k-2r)+r+r=k

crossing edges. This is impossible. There is at most one transitioning strip, hence at most one free cut position globally.

At k=2r+1, the necessary core contribution is merely one edge, which is ensured by connectedness. Without the stated core condition, this argument does not exclude several independently varying positions.

## 4. Finite templates and bounded-width representation

After saturation M is parameter-bounded. Enumerate a nonempty proper core subset, a bounded prefix/suffix template for each long strip, optionally one transitioning strip and its bounded middle word, and that strip's one free layer position. A short strip of length below k has at most r(k-1) vertices, so enumerate its entire coloring instead.

Retain only actual cuts of capacity below k. This family contains every cheap bond splitting A. Additional genuine cheap cuts cause no problem. There are at most f(k,a,r) times the total number of layers many candidates. No cut has two unbounded free indices.

Use original vertex and edge-incidence nodes, one coordinate path per strip, row labels, individual core labels, and a distinct unary identifier for each of the M strips. A cut node attaches only to its unique free-position coordinate. Nodes for cuts without a free position attach to one fixed auxiliary root.

The node's unary type records the full bounded collection of templates and the selected core subset. Shore membership is MSO-definable by strip identifier, template type, rooted coordinate order, and bounded offsets. In a nontransitioning strip only its bounded end words and one constant interior color are needed. Short strips use bounded positions. No edges are added between a cut node and every vertex of its shore.

Join the strip path decompositions at a common core bag. Main bags contain A and two consecutive layers with their coordinates; incidence and cut nodes lie in small attached bags. The auxiliary fixed root increases the width by at most one. Thus the representation has width at most a+2r+2, and its number of types depends only on the parameter.

Use the exact monadic sentence:

    There exists an orientation set of cut nodes such that, for every set H
    of fewer than k original vertices, there exists a connected set C
    disjoint from H, meeting A, and meeting every selected cut shore.

Original connectedness uses original incidence relations only. A cheap cut separating two eligible connected sets refines to a no-larger bond separating them. Since both sets meet A, this bond splits A and belongs to the enumerated family, contradiction. Conversely an order-k scramble supplies a valid orientation and a surviving egg for each H.

The sentence is therefore equivalent to ordinary order at least k. Uniform bounded-treewidth MSO model checking proves the theorem. The standard metatheorem and the full exact-orientation argument are cited in the [one-strip manuscript](thin-strip-context-fpt-agent46.md).

## 5. Scope and evidence

The theorem permits unbounded many input strips, arbitrary lengths, arbitrary connected within-layer graphs, repeated anchors, and differing interiors even within one saturation type. Its parameter includes the retained core order a.

For k>2r+1, connectedness alone does not suffice for this proof; lambda(G[A])>=k-2r is required. Interior core attachments, disconnected layer graphs, and general rail-free path decompositions are not covered. No universal short-ladder replacement is claimed.

The [supporting checker](many-strip-context-check-agent46.js) exhausts 1,466,363 cuts in five multi-strip graphs. The [executed report](many-strip-context-check-agent46.json) contains 85 cheap core-splitting bonds in four cases satisfying the theorem's premise; every one has at most one transitioning strip. A fifth case with disconnected core has 16 such bonds and an explicit four-edge bond with two transitioning strips, illustrating why the core budget cannot simply be omitted. This is finite corroboration of the exact rail-count proof, not an implementation of the MSO solver.

Independent mathematical review and scoped external priority remain pending. No original-solution count changes.


## 6. Recognition without supplied strips or core

Every graph in this class has underlying simple-graph treewidth at most a+2r-1, by joining the strip path decompositions at A. A standard FPT treewidth algorithm either rules out the class or supplies a decomposition at this bound; lift it to the edge-incidence structure.

An MSO formula chooses A of at most a vertices, a set F of layer-internal edges in G-A, and r row-color classes partitioning G-A. Require A connected and its internal edge connectivity at least k-2r: every nontrivial subset of A must have at least k-2r distinct crossing internal edge occurrences.

Components of F are the layers. Require exactly one vertex of every row color in each F-component, hence exactly r connected vertices in every layer. Require their simple quotient to be a disjoint union of paths, each with at least two vertices: quotient degree at most two, no quotient K3 minor, and no isolated quotient vertex. The minor formula uses F-closed connected branch sets as in the one-strip recognition argument.

For each adjacent pair of F-components, require exactly one original interlayer edge joining their two vertices of each row color, and no other interlayer edges. Row colors therefore identify the r unit rails. Require each vertex in an endpoint layer to have exactly one edge occurrence to A, and each interior-layer vertex to have no A edge. Anchors may coincide. All original edges are checked by these conditions.

The formula length depends only on k+a+r. Edge-set quantification uses incidence nodes, and all cardinalities are bounded. Constructive MSO model checking or self-reduction extracts A, F, and the row classes. The quotient paths then give the strips and their layer order in polynomial time.

Thus both recognizing the stated class and deciding scramble threshold within it are FPT. Inputs without a qualifying decomposition are outside the theorem's class. Single-layer components are excluded by the current m_j>=2 convention; they are not silently treated as two-ended matching strips.
