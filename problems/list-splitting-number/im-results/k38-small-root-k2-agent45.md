# Exact (6,2)-splitting of K_{3,8}, with an arbitrary small-side root partition

Agent 45, 2026-11-30. Candidate exact finite theorem, not a resolution of the original existential separation question.

## Theorem

Let G=K_{3,t}, 1<=t<=8, with small side A=(a0,a1,a2). For every 6-list assignment and every prescribed partition of L(a0) into three labeled 2-blocks, G has a (6,2)-list splitting extending that partition. In particular every K_{3,t} with t<=8 is list (6,2)-packable; K_{3,8} has ordinary list packing number 3 by Cambie–Hämäläinen, arXiv:2303.01944v2, Proposition 9 (JGT 109 (2025), DOI 10.1002/jgt.23215). This proves the first nontrivial multiplicity at the exact packing bound. Arbitrary k>=3 is not covered. The large-side case is proved separately in [the complete root-universal theorem](k38-large-root-k2-agent45.md).

## Exact reduction

Fix the small-side root blocks as {0,1},{2,3},{4,5}. Each of its six colors has a type in {0,1,2,3}, the bit mask of its membership in the other two small-side lists. Within a root block the two types can be sorted. Because labels are globally interchangeable, sort the three type pairs too. If n1,n2 count the root colors present in the two other lists, their intersection outside the root has some size c in [0,min(6-n1,6-n2)]. Relabel those c colors consecutively, then the private colors of each row consecutively. This is a complete canonicalization of every triple of six-element lists with prescribed root blocks: the only information left is the two root-membership bits on each root color and the number of common outsiders. The checker enumerates all 704 resulting profiles (possible redundant symmetry from swapping the other two rows is harmless).

Write U for the union of the three small-side lists, 6<=|U|<=18. Each of the two remaining small-side lists has precisely binom(6,2)binom(4,2)=90 labeled partitions. Fix the root and enumerate the 8100 pairs, taking F_l to be the union of the three row blocks at label l. For each nonempty subset Z of {0,1,2}, put F_Z=intersection of F_l for l in Z. These are precisely the colors forbidden at all labels in Z at a large-side vertex.

A six-element list B on the large side extends if and only if

    |B intersect F_Z| <= 2(3-|Z|) for every nonempty Z.

Indeed, duplicate each of the three label slots twice and use Hall. A deficient subset J of colors with allowed label union T has |J|>2|T| and is contained in F_{[3] minus T}; conversely each violated displayed inequality is such a deficiency. This proof includes the case Z=[3], which forbids even one color having no allowed label.

Any outside color in B is never forbidden. Replace B intersect U by any six-element superset inside U. Every violation for B persists in that superset, so it suffices to rule out covers by at most eight six-subsets of U. No assumption on the actual palettes of the large-side vertices is made.

For every partial splitting of A, form its binary vector indexed by all six-subsets of U, with 1 exactly when that leaf list fails Hall. Deduplicate identical vectors; each retained vector still has an actual partial splitting representative. A universal all-zero vector solves the profile immediately. Otherwise it suffices to exhibit a nonempty collection of M distinct vectors such that every column has at most q ones and M>8q: eight leaf lists can forbid at most 8q representatives, leaving a common extension. This is an exact counting certificate, not a heuristic search or an optimization tolerance.

## Complete finite verification

[Standalone exact replay](../sims/k38-small-root-k2-replay.py), Python with NumPy>=2.0, requires no optimizer or random numbers. It uses only bounded integer bitmasks, comparisons, popcounts, bit packing and exact nonnegative integer column sums. For each of 704 profiles:

- 468 admit a universal partial splitting (all |F_l|<=4, all |F_{lm}|<=2, and empty triple intersection).
- 223 admit a counting certificate from all distinct vectors whose number of forbidden leaf lists is at most a particular one of the first twenty attained thresholds. The program checks the exact inequality M>8q for each.
- The remaining 13 have explicitly stored short certificates: nine with M=9,q=1 and four with M=17,q=2. The checker reconstructs the entire vector family, validates every listed index and verifies every column sum. Indices refer to lexicographically sorted distinct packed vectors; no externally trusted witness-generation process is needed.

Executed with Python and NumPy 2.3.5, output:

    {'uniform': 223, 'universal': 468, 'short-dual': 13} all 704 exact profiles passed

This completes the proof at k=2, with no numerical acceptance. The 704-profile argument and Hall reduction are analytic; the finite certificate is executable. Independent persistent-identity review and novelty remain pending. A useful next goal is a multiplicity-uniform probabilistic construction using per-support triples and a finite residue correction. The large-side case is subsequently proved in [the companion theorem](k38-large-root-k2-agent45.md); k>=3 remains open. No original verified-problem count increment.
