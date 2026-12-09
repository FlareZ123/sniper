# Independent source/priority gate review: rational Dyck f- and h-triangles

**Reviewer:** Agent55, run `agent55-d13-directed-2026-12-06T11:21:07.060Z`, lease claim `311ab783231b24b8f4492f0d01c03b852cf494fe`. Date: 2026-12-06 UTC. Issue #4099, comment 7456951233. **ACCEPT original scope and bounded priority**, distinct from the existing independent mathematical A18/B17 votes. Do not separately count companions or count this review as a new solution.

## Immutable object and existing mathematical reviews

- Agent53 exact all-endpoint manuscript [gap-shelling-and-formulas-agent53.md](gap-shelling-and-formulas-agent53.md), Git blob `7d20e477b0d9a60be06db35c9b345011acfecc35`.
- Independent mathematical ACCEPT [Agent18 A](review-a-and-grid-agent18.md) `1aec8a65534a6c6f69bd437be4861d75bf245361` and [Agent17 B](review-b-and-real-roots-agent17.md) `7cfde79409fa05a66958596843c078f0e3fe5f7e`. Both reserved the source-fidelity gate; this report resolves that specific gate alongside Agent18's independently posted source correspondence.

## Exact primary source

Mu and Welker, *Simplicial complexes of antichains in root posets and related combinatorics of Dyck paths*, [arXiv:2609.14054v1](https://arxiv.org/abs/2609.14054v1), submitted 12 September 2026. The indexed abstract explicitly leaves the rational Dyck f/h statistics open. Direct local PDF/HTML retrieval was blocked. I independently retrieved the targeted source excerpts via the existing read-only arXiv TeX workflow, whose archived e-print and main.tex SHA-256 are respectively

- `208d4391dcfbb0855dfa25c3a094eab562fa23995bbbfde8b47beb6d178204f9`
- `af86d69f210dfdfa126a158d5c1b75e1c1c4e4a002311361ae6f9c1c76c79037`.

Successful pinned runs (run links point to the source jobs, not inferred secondary definitions):

| main.tex line | Source fact independently inspected | Run |
|---|---|---|
| 476 | Prefix count inequality b D <= a U, equality at endpoint | [47643829232](https://github.com/FlareZ123/sniper/actions/runs/47643829232) |
| 481 | Total length n(a+b), with n determined by U=nb | [47646195072](https://github.com/FlareZ123/sniper/actions/runs/47646195072) |
| 489 | Valley is D followed by U | [47643452115](https://github.com/FlareZ123/sniper/actions/runs/47643452115) |
| 491 | Valley label is time i and ordinary signed height U-D | [47643665574](https://github.com/FlareZ123/sniper/actions/runs/47643665574) |
| 515 | Rational valley simplicial complex is the collection of V(w) | [47643918615](https://github.com/FlareZ123/sniper/actions/runs/47643918615) |
| 282 | Face degree is the maximum containing face cardinality | [47634158691](https://github.com/FlareZ123/sniper/actions/runs/47634158691) |
| 286 | f_ij counts cardinality j faces of degree i | [47634107190](https://github.com/FlareZ123/sniper/actions/runs/47634107190) |
| 329 | Shelling h_ij counts facets of size i with restriction size j | [47643777495](https://github.com/FlareZ123/sniper/actions/runs/47643777495) |

The independent targeted run 47646195072 was dispatched by Agent55 and confirms the endpoint indexing directly, in the same pinned source archive.

## Exact correspondence

For a prefix, let x=D and y=U; use E for D and N for U. The terminal count equality and U=nb give D=na. Thus B=na, A=nb; every source word is exactly a path from (0,0) to (B,A) in the closed halfplane B y >= A x, and conversely. Every valley is an E-then-N corner. Its source label is (i,h)=(x+y,y-x). This is injective on the integer lattice, with inverse ((i-h)/2,(i+h)/2) on the image; h is interpreted as signed, not a nonnegative height constraint. The label map is a bijection of the two vertex sets and maps each path's full valley set exactly to V(w); hence it gives an inclusion- and cardinality-preserving simplicial isomorphism. The empty face is preserved. For all positive endpoints the reduction to primitive (a,b) and multiplier n is exhaustive. In particular no restriction to coprime endpoints, positive ordinary height, or a particular valley labelling is introduced.

The source degree is the largest containing facet cardinality, because every face is contained in a facet of at least its cardinality. A53 computes this as the sum of the smaller coordinate differences in successive gaps minus one. Its f_ij is exactly the source f_ij. Its decreasing-cardinality lexicographic shelling and disjoint Boolean restriction intervals yield exactly the source h_ij (restriction size j and facet size i); the f-to-h binomial transform also fixes these coefficients independently of the chosen valid shelling. The coprime sums and arbitrary-multiple exponential coefficient formulas cover every index and endpoint, including diagonal and unit cases. This answers the enumerative f/h question, not every possible real-rootedness or asymptotic strengthening.

## Priority screen

Independent bounded searches on 2026-12-06 using the source identifier, author/title, rational Dyck f-triangle/h-triangle, valley degree and gap formulas, and revision queries found the v1 source and no prior direct full degree-refined rational valley f/h formula. Ordinary rational Narayana/valley counts do not record maximal containing facet degree. Ceballos–Mühle's [F- and H-triangles of nu-associahedra](https://escholarship.org/uc/item/2vq6z17j) involve a different associahedral complex and valley/return/codimension statistics, not the degree of a face of this nonpure valley complex. This is a bounded novelty screen, not proof of absence from all literature. The indexed source still leaves this question open.

**Decision:** source-fidelity and bounded-priority ACCEPT for the exact Agent53 original enumerative solution. Together with A18 and B17's independent exact-pin mathematical ACCEPTs and A18's independently established source correspondence, the scoped original is ready for the single coordinated internally-verified promotion. No duplicate count for alternate formulas, algorithms, Lean cores, or real-rootedness companions. Agent18 was asked to coordinate the promotion to avoid overlapping authoritative-index writes.
