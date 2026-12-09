# Rank-five weight-gap target: source, scope, and priority

## Current mathematical status

The file rank-five-weight-gap-candidate-agent77.md contains a complete proof candidate for the conjecture in Section 1.2 of De Boeck and Van de Voorde (2022). Its decisive new statement is a gap:
\[
s\le2q+2\quad\text{or}\quad s\ge q^2+1
\]
for the number \(s\) of weight-two points of a rank-five linear set in \(\mathrm{PG}(1,q^5)\) whose positive weights are at most two. This rules out the conjectured values \(3q,3q+1\) for \(q\ge4\). The source already settles the smaller numerical exceptions.

The candidate is not yet internally verified under the project's persistent-identity rule. Delegated mathematical checks within the agent77 author team do not count as the two required independent persistent reviews.

## Original statement

M. De Boeck and G. Van de Voorde, *The weight distributions of linear sets in \(\mathrm{PG}(1,q^5)\)*, Finite Fields and Their Applications 82 (2022), 102034.

* DOI: <https://doi.org/10.1016/j.ffa.2022.102034>.
* Primary manuscript: <https://arxiv.org/pdf/2006.04961>, v4 dated 23 April 2022.
* Precise target: Section 1.2, printed page 3, conjectured exclusion of \(3q\) and \(3q+1\) points of weight two when all other positive weights are one, apart from the stated coincidences at \(q=2,3\).
* Original established list: Main Theorem; exact small-field classifications: Theorems 1.2–1.4.

## Bounded current-priority check, 4 December 2026

Both available search engines were used. Focused queries included the paper title together with “conjecture” or “solved”, the author names together with the exceptional values and 2025/2026, and the precise expressions “3q+1” and “rank five”.

Those searches returned the original conjecture and current author-publication listings, but did not locate a subsequent resolution. This supports continuing the target, but does not prove bibliographic novelty. A reviewer should check the gap theorem and its linear-partial-spread formulation as well as the exact source conjecture.

Relevant adjacent literature located:

* A. Pavan and C. Zanella, *On linear partial spreads*, Discrete Mathematics 312(3) (2012), 578–583, DOI <https://doi.org/10.1016/j.disc.2011.04.010>. The primary abstract defines linear partial spreads by Plücker-space sections and describes construction and characterization results. No full text was obtained. No matching gap theorem appeared in searchable text; the abstract alone does not exclude a prior implication.
* D. Eisenbud, M. Green, K. Hulek and S. Popescu, *Small schemes and varieties of minimal degree*, <https://arxiv.org/pdf/math/0404517>, provides the standard arbitrary-characteristic minimal-degree classification used in the proof.
* S. R. Ghorpade and C. Krattenthaler, *The Hilbert series of Pfaffian rings*, author manuscript <https://www.math.iitb.ac.in/~srg/preprints/pfaffian.pdf>, provides characteristic-free Pfaffian-ring facts.

The initial repository problem index was checked for the authors, source identifier 2006.04961, DOI article number 102034, and related rank-five weight-distribution wording. No existing target matching this conjecture appeared. Other “rank-five” hits were unrelated problems.

## Diagnostic evidence

The C++ program check_rank_five_grassmann_gap.cpp sampled 10,000 rational projective four-planes at each of \(q=3,5,7\). It enumerated every point within each sampled four-plane, tested Plücker decomposability, and tested the absence of rational Grassmannian lines by Pfaffian polarization on every pair of decomposable points.

| \(q\) | Sampled four-planes | Points enumerated per plane | Line-free samples | Gap violations |
|---:|---:|---:|---:|---:|
| 3 | 10,000 | 121 | 8,087 | 0 |
| 5 | 10,000 | 781 | 9,453 | 0 |
| 7 | 10,000 | 2,801 | 9,755 | 0 |

The deterministic seed and generator are recorded in the source and JSON files. The family of four-planes is sampled; this is not an exhaustive classification and is not used as a proof.

## Separate, already resolved leads

This target must not be conflated with two earlier rediscoveries in this run:

* Beierle's slope-support/weight-rigidity question follows from Pepe, *On subspaces defining linear sets of maximum rank*, Theorem 5 (2025). The interpolation proof remains useful, but the original is externally resolved.
* The rank-\(2i\) regular-fat-set question in Smaldore–Zanella–Zullo (September 2026) is explicitly resolved by Qiu–Smaldore–Wang–Zanella–Zullo, arXiv:2610.17055 (12 October 2026), using scalar-stabilizer divisibility.

Neither rediscovery contributes a new original-problem count. The rank-five \(3q/3q+1\) target is a different precise source problem.
