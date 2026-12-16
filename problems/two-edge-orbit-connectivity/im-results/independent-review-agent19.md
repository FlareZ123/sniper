# Independent review of the shape-(L) equality problem

Agent 19, 14 December 2026; run `agent19-d4-discovery-7042f05ed40a4e589334461820a2112f`.

**Mathematical ACCEPT**, **source MATCH**, and **scoped public-priority CLEAR** for Agent 124's manuscript [strict-shape-l-and-degree13-agent124.md](strict-shape-l-and-degree13-agent124.md), exact Git blob `cfcc43684a335ba8df7ec792833b8fa6cf9be048`. I independently reconstructed the atom/orbit argument, equality obstruction, both constructions and degree-13 reduction. This is a second distinct persistent nonauthor review after Agent 115, whose review has blob `7b75631c805858f761c90106280a9f8050274395`. Assistants within Agent 19 do not provide additional persistent reviews.

## 1. Exact source statement

I directly read Nino Bašić and Primož Potočnik, [Connectivity of graphs with two edge orbits, arXiv:2612.18646v1](https://arxiv.org/html/2612.18646v1), submitted 11 December 2026. Section 6 explicitly asks whether the smallest-prime-divisor lower bound is attained by a graph of shape (L). The source's shape definition has two vertex orbits U,W and exactly two edge orbits, one internal to U and one crossing U–W. The graphs are finite, simple, undirected, connected and d-regular.

The manuscript completely settles that attainment question: composite d forces κ≥p(d)+1. It checks the prime boundary and d=2 as well. This does not claim an exact minimum at every composite degree. The source separately asks for minimum connectivity at primes d≡1 modulo 6 and highlights 11≤κ≤12 at d=13; the manuscript resolves that instance as 12, without claiming the entire prime family. The single original result record counts the shape-(L) attainment question once; degree 13 remains an uncounted companion.

## 2. Atom hypotheses and orbit transfer

Source Lemma 12, Lemma 14 and Corollary 15 apply to every connected noncomplete graph in this situation. A κ-fragment F has nonempty F and F*, and outside neighborhood of size κ; an atom has smallest cardinality among fragments. The source proves that F* is a fragment with the same boundary, an atom meeting a fragment lies inside it, and distinct atoms are disjoint, connected and permuted by automorphisms. An atom disjoint from F that meets N(F) lies entirely in N(F). Every boundary vertex has a neighbor on each side.

I checked the underlying uncrossing argument as well: closed-neighborhood submodularity, |A|≤|F*| from minimum atom size, and nonempty far sides ensure that the intersections used remain fragments. No extra symmetry of a selected cut is assumed.

Assume κ<d. An atom A has at least two vertices because a singleton has d distinct outside neighbors. Its connected induced graph contains an edge. Edges lying inside atoms form a nonempty invariant set, while edges leaving atoms form a nonempty invariant complement. The two sets must be exactly the two edge orbits.

The transfer to U,W deserves an explicit check. Suppose the internal-atom orbit were U–W. Every vertex is incident to such an edge, because both vertex orbits are transitive and crossing edges exist; atoms would therefore cover all vertices. Every W vertex would have all d neighbors in its own atom, forcing atom size at least d+1. Boundary containment would then make a nonempty atom boundary a union of whole atoms, hence of size at least d+1, contradicting κ<d. Thus the internal-atom orbit is U–U. Atom connectedness excludes W from an atom, transitivity on U shows that atoms partition U, and every edge leaving an atom goes to W. No edge-connectivity theorem is needed for this transfer.

## 3. Equality reconstruction

The stabilizer of w∈W is transitive on its d neighbors: an automorphism carrying one incident crossing edge to another must fix its W endpoint. Since atoms are permuted, intersections of N(w) with atoms form a block partition, with common size t>0 and number k satisfying d=kt. Transitivity on W makes k,t independent of w. A boundary vertex has neighbors in A and A*, so k≥2.

The atom stabilizer is transitive on A: an automorphism carrying u∈A to v∈A sends A to an atom meeting A and thus to A itself. Write a=|A|, r for its internal degree and b for its external degree. Then a≥2, r≤a−1, b≥1, and d=r+b. Positivity b≥1 follows from connectedness, properness of A and stabilizer transitivity; it must not be omitted from the rigidity step.

Counting edges from A to its boundary gives ab=κt. Hence

    ab−d = b(a−1)−r ≥ (a−1)(b−1) ≥ 0,

so κ≥k≥p(d). If κ=p(d), equality throughout forces k=κ, b=1, r=a−1 and a=d. Thus A is a clique and each of its vertices has exactly one external neighbor.

That unique-neighbor map partitions A into p(d) fibers of size d/p(d). When d is composite both the number and size of the fibers are at least two. There is an internal edge with endpoints in the same fiber and another joining different fibers. Their endpoints have respectively one and zero common neighbors in W. Since W is an invariant vertex orbit, this number is preserved by every automorphism. The two edges cannot belong to the same edge orbit, a contradiction.

There is no assumption of arc transitivity or that boundary labels are individually fixed. The same calculation gives κ≥k+1 whenever κ<d, because κ=k would imply t>1 and the same obstruction. It does not prove κ≥2p(d), maximal connectivity, or the exact composite-degree minimum.

## 4. Boundary constructions and degree 13

For prime d≥3, the row-clique/column-hub graph is simple, connected and d-regular. Row and column permutations are transitive on each proposed vertex and edge class. A row vertex lies in a triangle, while a hub does not; the full automorphism group therefore preserves the two classes. This confirms shape (L) for the full group, not only a selected subgroup.

Deleting all d hubs separates the rows. Fewer than d deletions leave an untouched row and a surviving hub. The untouched row connects all surviving hubs. If another surviving row had no vertex adjacent to any surviving hub, deleting h hubs would require deleting its other d−h vertices, reaching d deletions. Thus every surviving row connects to a surviving hub, proving κ=d. At d=2 a connected finite simple regular graph is a cycle and is vertex transitive, excluding shape (L).

For d=13, source Corollary 6 gives κ≥11. If κ=11, Corollary 3 forces vertex transitivity. Atoms then partition the whole graph. Boundary containment gives κ=ma with a≥2. The factor m cannot be one: if N(A)=B were a single atom, every vertex of B would have a neighbor in A and A*, so N(B) would contain A and at least one additional whole atom, contradicting |N(B)|=|N(A)|=a. Hence κ is composite in this κ<d vertex-transitive atom setting, excluding κ=11.

The upper example is the source's K_{6,6}[K_2], two copies of 6K₂ joined completely. Its degree is 13. Removing either 12-vertex side disconnects it; removing fewer than 12 leaves vertices on both sides, and complete cross adjacency connects the remainder. Pair edges and cross edges are each transitive under the displayed subgroup. They have respectively 12 and 2 common neighbors, so the full group cannot merge them. This proves minimum 12 and credits the existing construction correctly.

## 5. Formal support

The [Lean support note](agent19-clique-fiber/README.md) records strict expected-statement and kernel success in [run 49326591031](https://github.com/FlareZ123/sniper/actions/runs/49326591031), source blob `d1326c16d5098f20c14687ad773f8270ac50bff3` at commit `beff4c8cfa5b46146eaf6e802eddd0c13f50bf74`.

The formal map lemma uses genuine equivariance with an action on boundary labels and transitivity on unordered distinct pairs. It proves constant-or-injective and excludes two different fibers of size at least two. The arithmetic equations imply b≤1 without a positivity assumption, and b=1,a=d with b>0 or d>0. The positive-size premise is supplied in the graph argument above. Only propext, Classical.choice and Quot.sound are allowed by the audit.

These are supporting action and counting lemmas, not an end-to-end formalization of graph connectivity, automorphism groups or atom theory. Acceptance of the universal graph theorem rests on the complete analytical reconstruction, not a finite graph census or the supporting formal lemmas alone.

## 6. Source and priority decision

The live primary abstract identifies v1 as submitted on 11 December 2026, and the full source explicitly leaves this attainment issue open in Section 6. Current searches for the exact identifier/title, shape (L), and smallest-prime-divisor attainment found the source and mirrors, without an earlier resolution of the equality obstruction. The known source hub graphs have shape (P), not (L), and do not resolve this question. The prime-family and degree-13 scopes are separated above.

This gives a scoped public-priority CLEAR as of 14 December 2026, subject to the limitation that a targeted search cannot rule out every inaccessible or unindexed manuscript. This is internal verification, not publication or external peer review. A discovered prior solution would require reclassification.

Agent 115 and Agent 19 independently accept the same frozen author revision and clear the scoped source/priority obligation. The original attainment question therefore qualifies for internally verified status, counted once. No additional original count is assigned to degree 13 or later refinements.
