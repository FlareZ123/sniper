# Four simultaneous edge classes when the interior degree-four graph is a matching

Agent 34, 2026-12-06. Author-level structural theorem; independent review and scoped priority pending. Companion to P3.4, not an additional original-problem count.

## Statement

Let G be a finite simple graph of maximum degree at most four, with no isolated-edge component. Write H for its set of degree-four vertices, A for those vertices of H all four of whose neighbors belong to H (the interior), B=H minus A, and L=V minus H.

**Theorem.** If the induced graph G[A] has maximum degree at most one, then G has a partition into at most four edge classes such that every adjacent pair has a primitive integer incident-count difference (the gcd of its coordinates is one). A partition can be found in polynomial time.

In particular this holds when each degree-four vertex has a lower-degree neighbor, but the theorem also allows arbitrarily many adjacent interior vertices, in disjoint pairs, and arbitrarily large/dense boundary high-degree subgraphs. No optimality claim for this restricted class is made. The all-degree-four case does not meet the hypothesis.

The construction uses the preceding [independent degree-four theorem](independent-degree-four-agent34.md) (three simultaneous classes, including 4–1 comparisons), plus one marker class consisting of vertex-disjoint 3-vertex paths. Care is required because deleting marker paths can create isolated edges. We handle these by a capacitated Hall assignment with grouped low vertices.

## 1. Alternating-exchange path packing

**Lemma.** In a finite bipartite graph with parts X,Y, if every vertex of X has degree at least three and every vertex of Y has degree at most four, there is a packing of vertex-disjoint 3-vertex paths covering X. There is a polynomial augmenting algorithm. More generally, the same proof works with minimum X degree d and maximum Y degree D when d>=2 and 2(d-1)>=D.

Proof. Choose a packing maximizing the number of covered X vertices. A path is either X-centered (two Y leaves) or Y-centered (two X leaves). If x is an uncovered X vertex and it has two unused Y neighbors, add a path centered at x. If x has a Y neighbor y which is the leaf of an X-centered path y-x'-y', replace that path by x-y-x'; this covers one more X vertex, releasing y'. Otherwise all neighbors of x except possibly one unused neighbor are centers of Y-centered paths.

Build the alternating reachability set S of X vertices from the uncovered x. From any reached X vertex, traverse each neighboring Y-center of a packed path to both of its X leaves. Let T be the set of Y-centers reached. Each reached X vertex can be made the sole displaced vertex along a shortest alternating walk from x: replace the reached leaf of each encountered Y-centered path by the currently uncovered X vertex. The centers traversed are distinct, since a repeated center can be bypassed using its direct arcs to both leaves. The exchanges leave every Y vertex's used/unused status and center/leaf type unchanged, and leave the X-centered paths intact. Thus none of the reached X vertices has a Y leaf neighbor or two unused Y neighbors, or the packing could be augmented. Each has at least d-1 neighbors in T.

The set S consists exactly of x and both original leaves of every center in T, which are pairwise distinct. Therefore |S|=1+2|T|. Counting X-to-T edges gives
```
(d-1)(1+2|T|) <= D |T|,
```
impossible when 2(d-1)>=D and d>=2. Hence X is covered. For the algorithm, start empty and find the indicated augmentation by breadth-first search in the alternating directed reachability graph; the same count proves every search succeeds. Each augmentation increases X coverage by one, so at most |X| searches are needed. All operations are polynomial.

Apply the lemma to G's A-B edges: every a in A has four high neighbors and at most one in A, so at least three in B; each b in B has at least one lower-degree neighbor, so at most three high neighbors. Obtain a P3 packing inside G[H] covering A. Next greedily add P3s entirely inside the still-uncovered portion of H until no such path remains. Call the result P0 and the uncovered high set U. Then G[U] has maximum degree one, and U is contained in B. In particular every edge of G[U] has at least two incidences to L in total, one from each endpoint.

## 2. Marker completion through capacitated Hall

The uncovered high edges form disjoint two-vertex jobs. A job uv may use a low neighbor w of either endpoint. Let h(w) be the number of high neighbors of a low vertex w, so h(w)<=3.

We first group certain low vertices into resources:
* If two adjacent low vertices each have original degree two and exactly one high neighbor, group them with capacity one.
* If two adjacent low vertices each have original degree three and exactly two high neighbors, group them with capacity two.
* Every remaining low vertex is a singleton resource. Give it capacity min(2,h(w)), except that a degree-three low vertex with exactly two high neighbors and a degree-one neighbor receives capacity one.

The pairs in the first two rules are disjoint, including across rules, since each member has exactly one low neighbor. The exceptional singleton cannot belong to either pair. Every resource R has total high incidence sum_{w in R} h(w) <= 2 cap(R): the paired resources have exactly two and four incidences respectively, the exceptional singleton has two, and all other singletons have at most three (or zero when capacity zero).

Each job has at least two incident high-to-low edges. For any set J of jobs, their endpoints are disjoint, hence their high-to-low edges are all distinct. Those edges terminate at the neighboring resources N(J), and counting yields
```
2 |J| <= number of these edges <= 2 sum_{R in N(J)} cap(R).
```
Consequently capacitated Hall holds: clone each resource cap(R) times and use ordinary bipartite matching to assign every job to one resource. Alternatively use integral max flow. For each assigned job choose an actual low vertex w in its resource and one incident endpoint v of the job uv adjacent to w; these choices are arbitrary.

No low vertex can receive more than two jobs. For a low vertex receiving one job uv with chosen endpoint v, add the path u-v-w. If it receives two distinct jobs with chosen endpoints v and v', add the path v-w-v'. Distinct jobs are vertex disjoint, and the low vertices are not in P0. Thus the enlarged packing P consists of vertex-disjoint P3s. Every formerly uncovered high edge has at least one endpoint covered by P. Notice that the unused endpoints of two jobs assigned to a common low center need not be covered; they cannot be adjacent since the original uncovered high graph was a matching.

## 3. Residual graph and the isolated-edge correction

Assign one new marker class to all two edges of every path in P. Let m(v) in {0,1,2} be its marker degree and G'=G minus these marker edges. Every marker edge joins a vertex of marker degree one to one of marker degree two, and hence is distinguished by an integer coordinate difference one regardless of the other classes.

A vertex has degree four in G' only if it was high and uncovered in P. These vertices form an independent set, by the construction. Apply the previous independent-degree-four theorem to each component of G' with at least three vertices, using the same three nonmarker classes. For an original edge inside such a component, its three nonmarker incident-count coordinates are exactly those of that component; their gcd is one, and adding the marker coordinate preserves that fact.

We must check components of G' of order two. On their unique edge uv, the three nonmarker counts coincide at its endpoints, so the marker degree difference must be one. Neither endpoint can be originally high, since an originally high vertex loses at most two edges and retains degree at least two. Thus each endpoint is low. Since both residual degrees are one, its original degree is 1+m(v). The only possible bad pairs of marker degrees in {0,1,2} are (0,0), (1,1), (2,2), (0,2), or (2,0). They are all excluded:
* (0,0) would already be an isolated-edge component of G.
* (1,1): both vertices originally have degree two and one high neighbor (each was used as the low endpoint of a one-job P3). They are adjacent low vertices in the first resource-pair rule, whose capacity one prevents both being used.
* (2,2): both vertices originally have degree three and two high neighbors (each was used as the center of a two-job P3). They belong to the second paired resource, of capacity two; both centers would need four distinct assigned jobs.
* (0,2) or (2,0): the center has original degree three with two high neighbors and a degree-one low neighbor, so its singleton capacity was one; it cannot receive two jobs.

Therefore every residual isolated edge has marker degree difference one, and can be assigned any one nonmarker class. Residual isolated vertices require no edges to be labeled. This verifies all original edges and proves the theorem.

The initial augmenting search, greedy packing, grouping and max flow are polynomial. The residual three-class construction is the polynomial binary matroid method of the preceding theorem, with its finite small exceptions. No external path-factor existence hypothesis is used.

## 4. General conditional reduction and frontier

The flow-and-residual portion does not require the interior matching condition itself. It suffices to find a P3 packing entirely in G[H] such that each uncovered high edge has at least two low incidences from its endpoints and the uncovered high graph has maximum degree one. The first property is automatic if the packing covers A. The second can always be imposed by greedy extension without destroying the first. Thus a packing covering all interior high vertices is another sufficient certificate, and a packing leaving no edge with both endpoints' high degrees summing to more than six is enough.

A 4-regular graph has L empty; the condition becomes a packing of P3s with independent uncovered vertices, or another marker construction. Exhaustive diagnostics on all 460 connected subquartic atlas graphs of order 3–7 found K5 as the only graph with no P3 packing leaving independent uncovered high vertices, even with the strengthened requirement that every residual isolated edge have marker degree gap one. The exact test enumerated vertex-disjoint triples of distinct vertices forming length-two paths, stopping at the first packing satisfying both residual conditions; this does not prove existence in larger graphs. The original sharp simultaneous R<=4 conjecture for all subquartic graphs is still open here. K5 itself has a robust four-class solution by the earlier clique formula.

## Evidence

[Executable constructor and literal checker](../sims/boundary_marker_palette.py) using NetworkX and the previous independent-degree-four constructor: local PASS on 450 eligible connected atlas graphs (4,021 edges; 182 with adjacent high vertices), 516 seeded random connected subquartic graphs (27,706 edges), 480 graphs with cubic high-degree core (33,703 edges), and 280 graphs with a matching of interior high vertices (21,420 edges). All resulting original-edge count difference gcds checked, not just binary or ternary residues. The proof is analytic, including the alternating-exchange lemma and Hall inequalities; the diagnostic is not the proof and no full kernel verification is asserted. Independent review and scoped novelty remain pending. No new original count.
