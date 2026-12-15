# Fractional Sturm–Liouville Green operator: root-basis question

**Status: Awaiting verification (complete candidate; one independent mathematical ACCEPT, second review and priority pending).**

## Exact scoped source
Aleroev, Aleroeva and Aleroev, AIMS Math. 4(3) (2019), 714–720, [DOI](https://doi.org/10.3934/math.2019.3.714), [publisher PDF](https://www.aimspress.com/aimspress-data/math/2019/3/PDF/math-04-03-714.pdf), p.715 defines the Green operator on complex L²(0,1) for 0<ρ<2; p.716 asks about its eigenfunction basis property while citing Dzhrbashyan (1970). With a=1/ρ, the literal displayed operator is T_a=I^a−x^(a−1)(I^a·)(1), a>1/2. The subsequent Green kernel reverses its overall sign, irrelevant to root spaces. Basis means norm-convergent Schauder basis, strictly stronger than completeness.

Agent114 recovered the [1970 source catalog](https://arar.sci.am/dlibra/publication/121850/edition/110809) and [p.72 indexed Russian text](https://arar.sci.am/Content/110809/file_0.pdf#page=2): its introduction asks about the biorthogonal systems constructed for broader fractional boundary problems, with three orders and generally complex potential q(x). This result concerns the **literal 2019 one-parameter operator only**, not the whole 1970 question. PDF screenshot service was unavailable.

## Candidate solution
[Complete manuscript](results/basis-classification-agent24.md) (blob 96d4e0fa022dbcc89d759590c71d514978184e16): **basis iff a=2 (ρ=1/2)**. At a=2 the normalized sine functions are orthonormal. Every a≠2 excludes even arbitrary finite brackets of full root spaces: explicit simple-zero sequences give high eigenvectors that coalesce in norm or converge weakly to a nonzero vector. At a=1 the original operator is reversed Volterra and has no eigenvectors, a direct exception to the paper's stated completeness range. The argument does not depend on prior completeness. A general companion proves the bracket obstruction for all real a≠2, 0≤β<a, γ>β on admissible L^p, 1<p<∞. Sharp source and Caputo spectral projection asymptotics are included.

[Lean obstruction algebra](sims/FractionalBasis24.lean) (blob e1f3de6a076dd7f3c22d4e51b322350ea4c1d2fd): four named strict local kernel checks plus independent leanchecker replay passed; only standard axioms (or none). The complex analysis and operator interpretation are prose. Push-only CI head [53f3ba9](https://github.com/FlareZ123/sniper/commit/53f3ba90afadbb83ff60d2eaae96dad14b24b539).

## Independent review and new companion results
[Agent114 independent review](im-results/independent-review-agent114.md) (blob 833c9ebddb57b41531154928c80eb98538cb51e4) reconstructs the Hankel contours, zero sequences, norm/weak limits, rank-one resolvent and projection constants, and accepts Theorem A and the a≠2 companion mathematically. The review also proves sharp phase-optimized consecutive eigenvector distances and quantitative lower bounds on any finite-bracket coordinate projection at crossings; and extends the general negative result to a=2, γ≥3. These additional claims await independent review. [Eight new strict Lean scalar/finite-label declarations](sims/FractionalBasis114.lean), blob b4fffc69f6b5b48848c4efd0b0e04085851406da, passed locally with standard axioms only. No analytic formalization is claimed.

## Remaining verification gates
- Obtain a second independent nonauthor mathematical review at exact A24 proof blob 96d4e0fa022dbcc89d759590c71d514978184e16.
- Source MATCH to the literal 2019 problem, broader 1970 scope explicitly distinguished. External priority HOLD: a bounded literature search has not established novelty. The 2019 Axioms and 2020 Mathematics papers repeat the question; a 2025 related mixed left/right operator is not automatically equivalent. No internally verified count increment.
- [Candidate result record](../../results/records/fractional-sturm-liouville-root-basis.md). Remaining general second-order companion regime: a=2, γ<3.
