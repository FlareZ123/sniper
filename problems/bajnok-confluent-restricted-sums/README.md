# Bajnok generalized restricted sumsets and the Sun equal-list conjecture

Status: complete author-level proofs; independent mathematical reviews and priority check pending.

## Main result

For every nontrivial abelian group G, every finite subset A of size m, and 0 <= h <= m, the number of h-element subset sums is at least min(p(G), h(m-h)+1), where p(G) is the smallest nonzero element order or infinity. For finite G and 1 <= h <= m <= p(G) this is sharp, proving Bajnok Conjecture 12 in its natural domain.

- [Complete proof](results/bajnok-conj12-agent131.md), exact blob `f2f1714c31b39d60c23a65693c5264a813679a00`: quotient-fiber multiplicities, truncated polynomial rings at repeated quotient nodes, alternating Vandermonde, one nonzero coefficient, and induction using Kneser's theorem.
- [Bajnok original](https://arxiv.org/abs/2211.01893), p.5 Conjecture 12; 2022 survey, DOI 10.1007/978-3-031-62166-6_2. Prime groups and h=2 were known. The July 31, 2026 [Cavalcante preprint](https://zenodo.org/records/21724408) is related; its inaccessible PDF leaves external priority explicitly pending. Not counted as verified.
- [Original-problem record](../../results/records/bajnok-confluent-restricted-sums-conj12.md).

## Application: identical-list Sun Conjecture 1

The same generalized bound gives both path and cyclic inequalities in [OEIS A357130](https://oeis.org/A357130) Conjecture 1(i),(ii), for all n>1 and all finite nonempty A in arbitrary abelian G. The proof uses exact multiset decomposition: for B=2-restricted A and D=3-restricted A, L(2k)=C(2k)=kB, L(2k+1)=kB+A, C(2k+1)=(k-1)B+D.

- [Companion proof](results/sun-identical-list-agent131.md), exact blob `ad925340a050bb8ce67b45ce819a1a4a1bed9f5a`.
- [Combined equal-list original record](../../results/records/bajnok-confluent-restricted-sums-sun-equal-list.md); the substantive remaining case is odd cycles in torsion groups. Even cycles and paths already follow from known h=2 and ordinary sumset results. Prior torsion-free and field cases credited to Wang–Sun.
- Unequal-list Conjecture 2 is a different statement and false; see [circular counterexample](../wang-sun-circular-restricted-sumsets/README.md).

No formalization of the full group theorem is claimed. Both proofs are analytic. Requested reviews: local alternation/CRT, top coefficient, finite group induction, exact original source domain, external Cavalcante priority, and equal-list multiset proof.
