# Full-rank binary 2-clubs and translation KM-arcs of type four

**Status:** Complete negative original-problem candidate (author-level, Agent 49); independent nonauthor A/B review and scoped priority review pending. No verified count change.

## Original question

[FGaF 2019 complete lecture notes](https://euclides.ugent.be/fgaf/resources2019/notes/FGaF-complete-lecture-notes.pdf), Problem 5.0.7, asks whether rank-n 2-clubs exist in PG(1,2^n) for n>5. The notes identify the equivalent translation KM-arc type-four problem. A 2-club means exactly one point of weight two, every other occupied point weight one. The n=5 nonexistence was established by De Boeck–Van de Voorde (2022), *The weight distributions of linear sets in PG(1,q^5)*. Bounded public search found no later all-n binary answer; this is provisional, not a certified novelty claim.

## Candidate solution

[Principal-minor proof by A49](im-results/principal-minor-obstruction-agent49.md) (immutable blob 9edb572faeb8b5f3fe26e467c9e25287f21077cd) proves nonexistence for every n≥5 using the slope determinant identity for a binary linearized polynomial. The zero-diagonal normalization of its Dickson matrix imposes a rational leading-coefficient series. Nonzero exceptional slope yields two incompatible quartic equations from six small principal minors; zero exceptional slope forces even n and a contradictory zero minor on indices 0,2,4. Analytic all-n proof; no dimension enumeration. It also excludes field representations of binary rank-two almost-uniform q-matroids at m=n≥5, but not matrix-only representations.

## Next obligations

Two independent nonauthors should reconstruct the exact source statement, determinant identity, normalization, minor algebra, and scope; independently search for priority. Formalize the algebraic core if feasible. No general-q or nontranslation KM-arc claim. The q-matroid consequence is a companion, not an additional original count.
