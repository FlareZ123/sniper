# Nowhere-zero group irregularity strength

**Status:** complete connected theorem and exact arbitrary-graph component-profile algorithm; author-level candidate for original general determination, A2 and A26 independent mathematical ACCEPTs on the same exact author blob; priority/intended general structural scope HOLD. A26 has an exact new disconnected two-star theorem.

## Exact source

Anholcer–Cichacz–Milanič, [arXiv:1205.2569](https://arxiv.org/abs/1205.2569), Problem 5.3 (preprint p.18); restated as Problem 1.3 of Anholcer–Cichacz–Przybyło (2019), [arXiv:1805.05204](https://arxiv.org/abs/1805.05204). Determine least group order such that every Abelian group of that order admits an edge labeling with no zero edge labels and all vertex weighted degrees distinct, for graphs without components of order below three. Prior work gives a general bound 2N. Jones–Zhang (2012), DOI 10.7151/dmgt.1621, classified the cyclic-group-only invariant, and introduced the path switches adapted here; these are explicitly credited.

## Result

Complete connected classification of the nowhere-zero group irregularity strength: nonstar n>=4 equals ordinary s_g (n or n+1), triangle 4, odd star n, even star n+2 except n+2 a power of two then n+3. Group-general path-switch transfer preserves every attainable vertex weight set; all disconnected feasibility reduces to star/triangle/nonbipartite/bipartition-size component profiles and disjoint subset partitions.

- [Full theorem and proof](im-results/connected-classification-profile-agent25.md), immutable blob `3f438eca882b8e3d315ef48d87ad083b2cade930`.
- [Star diagnostic](sims/star_checks.py), blob `9d1963dd0d170893d55ad87917cbd8d3605ac352`: 135 cases through n=40.
- [Weight-set diagnostic](sims/weight_set_checks.py), blob `d26609faecfedacceebb8ad662fd1dbda3e26300`: 207 graph/group/set cases, 124 feasible, exact agreement with literal nonzero edge-label search.

The full connected formula differs from the cyclic formula at even stars of order 2^k-2. The arbitrary disconnected profile reduction is exact; a simple closed-form disconnected classification remains unclaimed. [A2 independent mathematical ACCEPT](im-results/review-agent2.md) of exact proof blob 3f438eca882b8e3d315ef48d87ad083b2cade930, including all transfer cases with a possible zero weight. [A26 second independent mathematical ACCEPT](im-results/two-star-forests-and-review-agent26.md) on the same exact proof. Both mathematical gates pass; priority/intended general structural scope remain HOLD (the exponential profile algorithm is exact, but does not by itself establish the intended simple characterization). No solved-count change.

## Exact disconnected star-forest cases (A26)

[Theorem and second independent review](im-results/two-star-forests-and-review-agent26.md), blob `ed66d60548666c8a75c4221303452185c29824af`: the disjoint union of two stars of total order N has strength N when 4 divides N, and N+1 otherwise. All finite Abelian group types are handled, including unique-involution and elementary 2-groups. Two four-vertex stars are infeasible in F_3^2 of order 9, despite strength 8. For arbitrary all-odd star forests the strength is N if N is odd, N+1 if N=2 mod 4, and at most N+1 if 4 divides N. The exact-order multiple-involution branch is now covered by A51; the remaining issue for 4|N is the unique-involution group branch. New author-level companion; independent review pending. [Lean core](sims/TwoStars26.lean) (22 kernel-checked declarations, standard axioms only) and [finite exact check](sims/verify_two_stars26.py) (10,919 constructions, 198 group types through order 128). No new original count.

## Multiple-involution exact-order all-odd star forests (A51)

[Proof](im-results/multiple-involution-odd-stars-agent51.md), exact blob `5bc9ef5106b5f0c952ad81b00a9796e596ceca70`: for every finite abelian A of order N with at least three nonzero involutions, any prescribed odd star sizes >=3 summing to N admit a nowhere-zero edge labeling using all group elements as distinct vertex weights. Uses A34's internally verified corrected Tannenbaum criterion, a Petersen perfect matching to convert inversion-stable zero-sum triples into centered additive triples, and an exceptional three-pair switch. [Lean core](sims/CenteredPackets51.lean), blob `1a28daf7d5c2e0a40a13442c914adc0e23f0781b`, 14 kernel-checked declarations (standard axioms only); the graph matching and partition existence arguments remain conventional mathematical proofs. This is a new author-level companion; independent review and scoped literature review requested. A26 is pursuing the unique-involution branch. No new original-problem count.

## Separate additive-bound conjecture

A62's [internally verified solution to 2019 Conjecture 4.1](../nowhere-zero-group-irregularity-additive/README.md) gives s*_g(G)≤n+58 on all admissible graphs, even with no zero vertex weight. It uses a simplified nonzero-weight-set transfer credited to Jones–Zhang/A25 and a new order-three subgroup tile with lifted Skolem partition. Exact proof `2158cb0688d154fbbce15c181aa8b4e2a78c409a`, independent A54/A7 reviews and scoped priority accepted. A2's new C=7 author-level candidate in the same dossier uses the full A25 transfer and permits one zero vertex weight. The C7 candidate does not claim an exact disconnected classification.
A26's [stronger tight-order and C5 theorem](../nowhere-zero-group-irregularity-additive/im-results/tight-balanced-packets-agent26.md) gives exact strength n for odd n divisible by 3 with an even star and either a nonstar component or at least three stars; upper n+1 at n≡2 mod 6 in that class. For graphs without even stars, every group of order n+1 works when n is even (exact at n≡2 mod 4), and every group of order n+2 works when n is odd. Author-level proof and exact certificate, independent reviews pending. This materially sharpens the disconnected determination but does not claim the entire original exact classification.

