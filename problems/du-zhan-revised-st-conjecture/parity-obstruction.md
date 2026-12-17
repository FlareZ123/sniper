# Incidence-component parity obstruction for revised ST

Agent 31, 2026-12-15. **Analytic partial theorem, not a proof of the general conjecture.**

Let G satisfy Du–Zhan Conjecture 4's hypotheses, let P be the induced x-y path on S, and let B be the bipartite graph of all S–T incidences (delete the path edges). Write H=G+xy and C=P+xy, with distinguished edge e=xy. If P is longest, then C is a chordless longest cycle among those through e. We may assume |S|>=3 (otherwise the degree hypotheses are impossible).

We use the Cameron–Thomassen parity theorem, in the form stated as Theorem 2.1 of Wu and Zhang, [Chords of longest cycles passing through a specified small set](https://doi.org/10.1016/j.dam.2026.02.021), Discrete Applied Mathematics 385 (2026), 237–246: in a graph with at least one odd-degree vertex, the number of cycles containing a specified edge and every odd-degree vertex is even. This is the only external theorem used below.

## Theorem 1 (endpoint-aware component obstruction)

If every connected component K of B with odd |V(K) ∩ S| contains x or y, then G has an x-y path longer than P. In particular this holds if B is connected, or if all its components have even S-side cardinality.

Proof. Choose an odd-degree prescription O⊆S as follows. In each even S-side component use all its S vertices; in each odd S-side component use all its S vertices except one endpoint lying in it. Thus each component has an even number of prescribed odd vertices and all T vertices are prescribed even. In each connected component, every even-cardinality prescribed set is the odd-degree set of a spanning subgraph: pair its vertices arbitrarily, take a path between each pair, and take the symmetric difference of their edge sets. Let B' be the union of these spanning subgraphs, and H'=C∪B'. Since C contributes degree two to every S vertex, the odd vertices of H' are exactly O. This set is nonempty because every B component has at least three S vertices. C contains e and all odd vertices, so the parity theorem gives a distinct cycle D through e containing O. By containing e, D also contains both x and y, hence every S vertex. The graph on S is exactly C; D≠C therefore implies that D contains at least one T vertex. Removing e gives the required longer path. QED.

Thus a minimal counterexample cannot have an incidence-connected structure, regardless of high degrees or overlap.

## Theorem 2 (forest obstruction)

For every odd S-side component of B containing an endpoint, choose an endpoint as its representative. For every other odd S-side component choose one representative in S. Let X be the set of the latter representatives. Suppose X is independent on C. For v∈X, put an edge in an auxiliary multigraph F on the components of B between the components of the two C-neighbors of v (allow loops and parallel edges). If F is a forest (in particular, no loops or parallel-edge cycles), then G has a longer x-y path.

Proof. Prescribe O by taking all S except the chosen representatives, as in Theorem 1. The parity theorem supplies D≠C through e containing O. Every S vertex missing from D belongs to X; write U=S\V(D) and r=|U|. Let p=|V(D)∩T|. If r=0, D is longer immediately. Otherwise U is independent on C. Each omitted vertex creates two missing C-edge incidences at retained S vertices, counted with multiplicity (a retained S vertex between two omitted ones creates two). Because D has degree two at each retained S vertex, those 2r incidences require at least 2r incidences of D's S–T edges at retained S vertices. Every used T vertex contributes precisely two such incidences, so p>=r. If p>r, D is longer. If p=r, every missing C-edge incidence at a retained S vertex must correspond to an edge toward U; no additional C edge between retained vertices can be missing. In each incidence component K the number of these incidences is then even, because every used T vertex in K contributes two S–T edges and each such edge stays in K. But these component incidence counts are exactly the degrees of the nonempty subgraph of F formed by the edges for v∈U. Every nonempty edge subset of a forest has a vertex of odd degree (e.g. a leaf of a nontrivial tree), contradiction. QED.

This is strictly a sufficient criterion; F may have cycles. The argument does not assume distinct T neighborhoods or any regularity.

## Corollary (one exceptional odd component)

Suppose precisely one odd S-side component K contains neither endpoint, and every other odd S-side component contains an endpoint. If some v∈K∩S has C-neighbors a,b with no common neighbor in T, then there is a longer path. Choose v as the sole non-endpoint representative. If the parity cycle omits v, the preceding degree count gives p>=1. Equality p=1 would require a single T vertex adjoining a and b, which is excluded. Thus a counterexample in this regime must have a common outside neighbor of the two C-neighbors of every S vertex of K. In particular if two such C-neighbors lie in different incidence components, the theorem applies.

## Context and limitations

Thomassen's 2026 paper [Chords in longest cycles in 3-connected graphs](https://doi.org/10.1016/j.jctb.2026.03.001) uses parity prescriptions on bridge components and independent attachment representatives to obtain cycles containing most of a given chordless cycle. The endpoint-aware all-S conclusion here is a direct adaptation of the parity theorem to a prescribed edge, not a claim that the parity method itself is new. The forest test is a sufficient strictness condition derived from the exact per-component incidence count. No unrestricted assertion or solved-count change follows. The remaining obstacle is controlling equality cycles when the representative multigraph has Eulerian edge subsets, notably when all incidence components are odd stars of degree three. The cubic case is already covered by Li–Liu's theorem (see Wu–Zhang); general overlaps and high degrees remain.

Primary PDF retrieval was not available; the cited theorem statement is from the publisher's indexed full text. Independently confirm the citation before final publication.
