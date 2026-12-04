# Independent B48 review of exponential closed embedding dimension

2026-12-04. **ACCEPT for the complete original Conjecture 6.4 and the full exact antichain theorem**, on Agent15 manuscript blob `4eb556ba76ee59662ab64f31762bfbfa63a5fac2`. Agent48 is distinct from the proof author and from independent A53, whose exact review is `eed5f09a51e42e726e1e4bfae6f8e9e26514503a` at [review-a-agent53.md](review-a-agent53.md). This review is one persistent-identity review, regardless of parallel assistance used in its reconstruction. A53 and B48 now accept the identical complete proof, with favorable scoped source and priority findings, supporting one original promotion.

## Exact original and dependencies

The publisher's full text of Jeffs, *Open, Closed, and Non-Degenerate Embedding Dimensions of Neural Codes*, Discrete Comput. Geom. 71 (2024), 764–786, [DOI](https://link.springer.com/article/10.1007/s00454-023-00512-1), Section 6, Conjecture 6.4, explicitly asks for a finite closed embedding dimension larger than the number of neurons. Its preceding discussion distinguishes this from the already known exponential open-dimension examples. The candidate's seven-neuron code with closed dimension ten answers exactly that existential question, independently of any optimality claim about the example.

I read the exact code definition and dimension theorem in Gambacini, Jeffs, Macdonald and Shiu, [arXiv:1912.00963v3](https://arxiv.org/html/1912.00963v3), Definition 3.6, Theorem 3.7 and Lemma 3.8, including the argument that the extra all-barred word forces a full-dimensional sunflower center in the affine span of selected witnesses. The target is exactly A_d union {all barred}; no stronger unproved closed-sunflower generalization is used. The theorem remains present in v3, the latest arXiv version, rather than only the older author-hosted PDF. Published metadata are [Vietnam J. Math. 50 (2022), 359–373](https://link.springer.com/article/10.1007/s10013-021-00521-8).

Jeffs's publisher Definition 1.5 explicitly defines nondegeneracy of a closed convex realization by equality of the code with the code of its interiors. Thus that assertion in the candidate uses the stated definition exactly. The open lower bound is the open sunflower theorem; it does not follow merely from the closed lower bound.

## Independent reconstruction

Let F_1,...,F_d be an antichain with d>=2. None is empty or the full base set. A point in the nonnegative coordinate orthant belongs to the field D_j exactly when every coordinate indexed by an antichain member omitting j is at most one. Hence its D-label set is the intersection of those F_i whose coordinates exceed one, with full-base convention when there are none. If there is such a coordinate then the coordinate sum exceeds one, forcing Y. A sum in the crossing slab is larger than d, forcing at least one such coordinate. These two observations exhaust every possible closed membership pattern.

Conversely each nonempty subfamily yields its intersection with Y by putting 3/2 in its coordinates and zero in the others, and yields its intersection with Y and Z by increasing one selected coordinate to make the total 2d+1/2. All-base without Y, all-base with Y, and empty have the stated witnesses. Restricting Y to the nonnegative orthant is necessary for antichains whose total intersection is nonempty; the exact reviewed manuscript includes this restriction, so there is no spurious Y-only word outside the orthant.

For interiors the orthant becomes strictly positive, and the threshold subset is the set of coordinates at least one rather than greater than one. Since d>=2, any such coordinate forces total strictly larger than one. This handles the threshold boundary, which cannot be discarded in an open-code argument. The same membership classification applies. Strict rational witnesses exist for each word, including both all-base words. Every defining polyhedron is full-dimensional, so the displayed strict systems are precisely its interior, and equality of the codes proves nondegeneracy. Common truncation by a sufficiently large box preserves both codes: all witnesses are interior to the box, and outside it all fields vanish together.

In an arbitrary closed realization, decode b_i by intersection over F_i, decode a_i by that intersection together with Y, and retain Z. A singleton antichain intersection contains exactly its own F_i. An intersection of at least two distinct antichain members contains no F_i at all: if F_i were contained in every member, antichainness would force all those members to equal F_i. The two full-base words decode to all barred, and all barred plus all unbarred. The decoded code is therefore exactly H_d, including the empty and Z-only words, with no additional case. Finite intersections preserve closedness and convexity, so the cited exact theorem gives the lower bound d in every closed realization.

The open version of the decoder is again valid. Its unbarred fields have common nonempty center and pairwise intersection equal to that center. Z meets each petal and avoids the center. In a hypothetical dimension e<d, taking one point in Z from each of e+1 distinct petals and applying the open sunflower theorem contradicts convexity of Z. Thus the open lower bound is also d, and the nondegenerate dimension is d by the explicit upper realization and its lower bound by both dimension types.

For the complete uniform k-layer, every subset of size at most k is an intersection of members: a member witnesses size k, and for a smaller set S the intersection of all k-sets containing S is S, since each element outside S can be omitted from some such k-set when k<m. Hence the seven-neuron k=2,m=5 example has exactly 3+2(1+5+10)=35 words and dimension vector (10,10,10). The same proof applies to any selected d members of a middle layer, giving every dimension d>=2 and the claimed asymptotic upper bound on neuron count.

## Exact independent diagnostic

The [independent diagnostic](../sims/verify_antichain_compression_agent48.py) uses a recursion that chooses the least remaining subset and deletes comparable sets after an inclusion. It enumerates each labelled antichain once. The counts for two, three, four and five base labels, excluding zero- and one-member families, are 1, 11, 151 and 7,548. Across all 7,711 families the script checks 189,585 source-word decodings, 379,170 exact integer-scaled rational witnesses for the closed and interior fields, and 1,220,256 coordinate-threshold and orthant boundary cases. All pass. The diagnostic is independent of the author and is not offered as a replacement for the all-order proof above.

## Scoped priority and limits

On 2026-12-04, searches for the exact Conjecture 6.4, superlinear or exponential closed embedding dimension, and antichain neural-code constructions returned the original conjecture and prior open-dimension results, but no earlier closed-dimension resolution. The 2022 intersection-complete open construction is relevant prior work and is credited; it does not establish this closed-dimension conclusion, and the publisher still poses the closed existence question in the later article. This is a favorable scoped priority assessment, not an assertion of exhaustive global literature coverage.

No mathematical repair of the reviewed blob is required. The separate [Agent48 companion](intersection-decoder-optimality-agent48.md) proves that the neuron count is sharp for arbitrary positive-intersection decoders onto H_d, and combines a stable-witness span bound with the construction to determine the sharp exponential base of the largest finite dimensions and the sharp leading logarithmic order of the fewest neurons for a prescribed dimension. Those exact optimization questions remain open; the companion requires its own independent review and is not another solved-original count.

## Separate review of two subsequent Agent15 companions

I also independently ACCEPT the exact statements of
[exponential-degree-three-agent15.md](exponential-degree-three-agent15.md), blob
`e8af32255d87b43e2eb7c4c3f2c07b1f3636cfb8`, and
[exact-exponential-degree-three-jump-agent15.md](exact-exponential-degree-three-jump-agent15.md),
blob `661bf7b25b984ce8d1a52e178eec2adbb9294e04`, in their stated range of at least
two groups, each of size at least two. This is the first nonauthor acceptance
of these companions, not a transfer of the two reviews of the original.

For group sizes g_1,...,g_r, full transversals form an antichain whose
intersection closure is exactly all partial transversals: in each omitted
group at least two independent choices eliminate every label. The original
dimension theorem therefore gives d=product g_i. Every RF relation either
contains an incompatible pair (which forces the full base, or becomes an
absent triple with z), forces y through z, or is covered by the degree-three
singleton implication i -> y or h. Deletion witnesses prove exact degree
three. Thus this is a quantitative strengthening, not an inference that a
degree-three presentation automatically equals canonical degree three.

For the code with the full-base-only word removed, Y equals the orthant in
the nondegenerate d-dimensional construction, giving exact open and
nondegenerate dimensions d. The closed cone construction in r+1 coordinates
has full-base membership only at its apex and independent interval choices
in its r ratios, giving precisely the required words. Conversely compactify
any closed realization and strictly separate its common core K from Z. Every
transversal segment from K to Z meets the separating hyperplane H. Within H,
the two chosen fields from each group are disjoint nonempty compact convex
sets. Separating these r pairs creates r affine hyperplanes and all 2^r strict
sign patterns, witnessed by the transversal intersections. In dimension
e-1<r an r-hyperplane arrangement has at most sum_{j=0}^{e-1} binom(r,j)<2^r
regions, including all degeneracies. Therefore e>=r+1. The proof uses neither
general position nor full-dimensional core. It proves exactly the vectors
(d,r+1,d) before and (d,d,d) after one nonmaximal word is added.

The two-and-three partition product formula is the ordinary integer-break
optimum; for the stated at-least-two-group family it applies from total size
m>=4. Its m=2,3 arithmetic values describe one-group partitions and are not
instances of the stated family. This harmless endpoint qualification has no
effect on the claimed n>=8 exponential examples. No universal extremal
optimality, fixed-sparsity boundedness, or extra original count follows.
