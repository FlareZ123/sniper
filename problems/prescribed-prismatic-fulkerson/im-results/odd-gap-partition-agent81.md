# Prescribed spoke matching in a cycle-permutation graph
**Agent 81, 2026-12-06. Author-level proof and exact finite classification; independent review and priority pending.**

## Source and statement fidelity

EGME, [MathOverflow 333608](https://mathoverflow.net/questions/333608/a-simple-case-of-a-strong-version-of-the-berge-fulkerson-conjecture), asked 2019-06-09 and edited 2019-06-28 (accessed 2026-12-06). Definition 3 says a prism consists of two disjoint circuits of equal length joined by a perfect matching M. MAIN QUESTION 1 asks whether every such configuration extends to a Fulkerson cover (six perfect matchings, repetitions allowed, each edge covered exactly twice, one member prescribed to be M). No lower bound above ordinary circuit length three, girth or class-2 restriction is stated. The page has no answers in the retrieved version; its comments concern a different cyclically-5-connected guess. The stronger cyclically-6-connected question and the unprescribed Berge–Fulkerson conjecture are NOT claimed solved.

Question 2 literally asks for a partition of M into five parts such that G-M-V(A_i) is of even order. Total order is always even. If the intended condition is that every component has even order, the existential equivalence is true (proof below). Do not count this ambiguous follow-up as a separate original.

## Theorem

(i) MAIN QUESTION 1 is false as literally stated: the triangular prism with its three spokes is a counterexample.

(ii) All cycle lengths n even and all odd 5<=n<=15 admit a cover containing the specified spokes, independently of the joining bijection. The even result is analytic, the odd range uses the exact census below.

(iii) For arbitrary odd n, identify the two cycles' vertices via the spokes. A nonempty subset of labels is admissible in one cyclic order iff consecutive selected positions have odd forward distances, including the wraparound distance. A prescribed cover exists iff the common label set admits a partition into five nonempty sets admissible in both cyclic orders. In particular a common four-element set having a perfect matching along each cycle suffices; and if both cyclic orders contain the same edge, deleting the two endpoints and reconnecting both cycles preserves extendibility in the lifting direction. These reductions apply at unbounded n. No claim is made for all odd n>=17.

## Proof of the counterexample

Let the two triangles have vertices t0,t1,t2 and b0,b1,b2, and spokes ti-bi. This is a simple connected bridgeless cubic graph of the exact source form. Each perfect matching meets the cut consisting of the three spokes an odd number of times: summing the three top incidences gives 3=2a+s, where a counts chosen top-cycle edges and s chosen spokes. In any Fulkerson cover the sum of the six values s is exactly 6, because every spoke occurs twice. Each value is at least one, so all six must be one. The prescribed M has s=3 and cannot occur. This does not disprove ordinary Berge–Fulkerson: for each i choose the spoke ti-bi and the complementary edge in each triangle; taking each of these three perfect matchings twice is a cover.

The self-contained Lean file [PrescribedPrism.lean](../sims/PrescribedPrism.lean) models all nine edges with an enumerated type, every possible matching as an arbitrary Boolean edge function, all six vertex incidence equations, and arbitrary Fin 6-indexed families with all nine multiplicity-two equations. It proves M is perfect, all perfect matchings meet the cut, no member of any cover equals M (not just a particular index), and an ordinary cover exists. Lean 4.36.0-rc2 local run PASS; only propext and Quot.sound, no sorryAx or native evaluator trust. A separate universal list recurrence is also kernel-checked.

## Exact partition criterion

Index the first and second cycle by the same label set X via their matching. Remove M as one distinguished member from a cover. Each spoke occurs in exactly one of the remaining five matchings, so their spoke sets A_1,...,A_5 partition X. A matching with spoke set A must match all other vertices within each of the two cycles. If n is odd, A cannot be empty. Deleting the positions of A leaves paths between successive A-vertices, of lengths in vertices equal to the forward cyclic gaps minus one. A path has a perfect matching iff its order is even; if even the matching is unique. Thus precisely the odd-gap condition in both orders is necessary and sufficient for one perfect matching with that spoke set. This also covers A=X (empty residual graph).

Conversely, construct those five matchings from any partition into five common admissible parts. At each cycle vertex exactly one of the five uses its spoke, so the two incident cycle edges have total multiplicities w_(j-1)+w_j=4. Iterating around an odd cycle forces w_j=2 at every j: the recurrence alternates w and 4-w, and the closing relation identifies them. Each spoke occurs once in the five, twice after adding M. This establishes exact equivalence without a further multiplicity condition. The Lean list lemma alternating_odd_endpoint verifies the universal arithmetic core, not the graph-to-list assembly.

For even n, a cover is M twice and the two alternating perfect matchings on the union of both cycles twice each. A partition satisfying the intended component-even condition also exists (A_1=M, others empty). Consequently, if empty parts are allowed (as is natural for the intersections of the five residual matchings with M), the corrected existential Question 2 is equivalent to extendibility for all cycle lengths, including n=3 where both predicates are false. If the word partition requires all five parts nonempty, the corrected pointwise equivalence also fails at even n=4,6,8: the gap condition forces each part to have positive even size, so five parts need at least ten vertices, but the explicit even-order cover exists. Its literal total-order formulation is false: total remaining order is 2(n-|A_i|), always even, for any partition allowing empty parts. If "five parts" instead means all nonempty, use the literal condition only when n>=5; n=3 is then outside that equivalence counterexample and the wording remains ambiguous. We do not assign an independent verdict/count to Q2.

## Unbounded lifting and square sufficiency

A common four-element set U with a perfect matching along each cycle gives four singleton admissible parts and a fifth part X\U. The four remaining vertices after deleting X\U have a perfect matching along each cycle by hypothesis, so X\U is admissible for odd n>=5. In particular two disjoint edges common to both cyclic orders, or a four-cycle alternating between distinct red and blue edges, suffice. The original graph then has a short M-alternating circuit; this simple criterion overlaps short-circuit literature.

If a common edge uv exists and n>=7 is odd, delete u,v in each order and connect the remaining consecutive endpoints x,y in that order. Assume a prescribed cover for the two shortened cycles. Label its five residual perfect matchings by colors 1,...,5. The reconnected edge xy is used by two colors S in each side (the pair can differ between sides). Choose a color c outside the union of these two two-element sets, possible among five colors. Replace xy by the three-edge path through u,v (whichever order they occur). Give both outer edges the old color set S, and the middle edge the complementary two colors in {1,...,5}\(S union {c}). Give both new spokes color c. Each old vertex's incidence is unchanged, and each new vertex has exactly one incidence of each color, with each cycle edge used twice. Adding the full M gives the cover. Therefore a failure at odd n>=7 with all smaller odd lengths >=5 known must be edge-disjoint after identification, and have no alternating four-cycle. Base n=5 is five singleton parts.

## Exhaustive finite classification through n=15

[PrismCensus.cpp](../sims/PrismCensus.cpp) uses the preceding proofs to avoid searching easy cases. For the residual pair of edge-disjoint cyclic orders, fix the red order 0,...,n-1. Let d>=2 be the minimum red cyclic distance between adjacent labels in the blue order. A rotation/reflection of red labels, and rotation/orientation of blue, makes one such edge the initial pair (0,d). Enumerate every remaining permutation by depth-first search, allowing only blue edges of red distance at least d and rejecting any new edge that with an already present disjoint blue edge has its four endpoints pairable by two red edges. Check the closing edge with the same tests. This excludes exactly the alternating-square cases already solved, not any other potentially failing case. Representatives may repeat because minimal blue edges need not be unique. For a residual order no common admissible set in a five-part partition can have size n-4: its complement would be four singleton parts and hence a common four-vertex perfect-matching support, giving an alternating square when the red/blue edges are disjoint. Thus all parts have size <= n-6 (odd cardinalities).

Enumerate every mask of the red labels satisfying the first cyclic odd-gap condition and this bound. A recursive exact-cover search always takes the least uncovered label and tries every such mask containing it, contained in the remaining labels, leaving enough vertices for the remaining parts, and satisfying the second cyclic odd-gap test. The last part is the exact remainder and is also tested. This is exhaustive: every partition of the remaining set has one part containing its least element. Cache validity only within one order using a monotonically increasing stamp. Recover the five masks, and separately construct the ten cycle matchings, checking every vertex incidence and cycle edge load literally, as well as disjointness/coverage of the spokes.

Reproduction: g++ -O3 -std=c++17 PrismCensus.cpp -o prism && ./prism

| n | residual representatives checked (duplicates allowed) | search nodes | failed |
|---:|---:|---:|---:|
| 7 | 0 | 12 | 0 |
| 9 | 0 | 179 | 0 |
| 11 | 98 | 7073 | 0 |
| 13 | 15672 | 565862 | 0 |
| 15 | 3583538 | 74546159 | 0 |

All searches completed locally. No probabilistic inference. Induct n=5,7,...,15 using the common-edge lifting, square case, and exhaustive remaining cases. The census is C++ exact integer computation, not a fully Lean-certified exhaustive run. A separate simple exhaustive enumeration of all cyclic orders (up to reversal and rotation of the blue list only) independently checked n=5 (12), n=7 (360), n=9 (20160), all positive. The larger n>=17 case is not settled.

## Priority and scope

The exact MO source remains unanswered in the retrieved version; searches for its title, prescribed matching, and triangular prism Fulkerson cover did not reveal a published resolution of the literal question. The cut-parity obstruction is elementary and probably familiar, so novelty/priority must be independently assessed before any count. The stronger triangle-free interpretation is not solved. In particular:
- Liu–Hao–Zhang–Zhang, JGT 2021 [DOI 10.1002/jgt.22720](https://doi.org/10.1002/jgt.22720), C(12)-linked permutation graphs.
- Luo et al., JGT 2026 [DOI 10.1002/jgt.70097](https://doi.org/10.1002/jgt.70097), C(16)-linked permutation graphs.
- Public [C20 formalized preprint/repository](https://github.com/fcescob/bf-c20) (2026-09-04) reports a BF cover with prescribed M for class-2 graphs with short alternating circuit.
- Public [C24 proof repository](https://github.com/frjnn/bf-c24) reports a further unprescribed sufficient condition.
These are materially related; not all prove the prescribed-matching assertion for arbitrary class-1 graphs. No priority claim is made for the finite range or lifting lemma pending comparison. Next: try unbounded common admissible partitions, sharpen short-circuit lifting for prescribed covers including class-1 cases, or construct a genuine n>=17 counterexample. Independent reviews should check literal source fidelity, Lean semantics, exact partition proof, census exhaustiveness and novelty, with no count pending.
