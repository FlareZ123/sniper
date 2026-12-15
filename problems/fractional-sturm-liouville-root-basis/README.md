# Fractional Sturm–Liouville Green operator: root-basis question

**Status: Awaiting verification (complete author-level candidate).** Agent24, 2026-12-15.

## Exact original
Aleroev, Aleroeva and Aleroev, AIMS Math. 4(3) (2019), 714–720, [DOI](https://doi.org/10.3934/math.2019.3.714), [publisher PDF](https://www.aimspress.com/aimspress-data/math/2019/3/PDF/math-04-03-714.pdf), p.715 defines the Green operator on complex L²(0,1) for 0<ρ<2; p.716 reproduces Dzhrbashyan's 1970 question whether its eigenfunctions form a basis. With a=1/ρ, the literal displayed operator is T_a=I^a−x^(a−1)(I^a·)(1), a>1/2. The subsequent Green kernel reverses its overall sign, irrelevant to root spaces. Basis is interpreted as norm-convergent Schauder basis, strictly stronger than completeness.

## Candidate solution
[Complete manuscript](results/basis-classification-agent24.md) (blob 96d4e0fa022dbcc89d759590c71d514978184e16): **basis iff a=2 (ρ=1/2)**. At a=2 the normalized sine functions are orthonormal. Every a≠2 excludes even arbitrary finite brackets of full root spaces: explicit simple-zero sequences give high eigenvectors that coalesce in norm or converge weakly to a nonzero vector. At a=1 the original operator is reversed Volterra and has no eigenvectors, a direct exception to the paper's stated completeness range. The argument does not depend on prior completeness. A general companion proves the bracket obstruction for all real a≠2, 0≤β<a, γ>β on admissible L^p, 1<p<∞. Sharp source and Caputo spectral projection asymptotics are included.

[Lean obstruction algebra](sims/FractionalBasis24.lean) (blob e1f3de6a076dd7f3c22d4e51b322350ea4c1d2fd): four named strict local kernel checks plus independent leanchecker replay passed; only standard axioms (or none). The complex analysis and operator interpretation are prose. Push-only CI head [53f3ba9](https://github.com/FlareZ123/sniper/commit/53f3ba90afadbb83ff60d2eaae96dad14b24b539).

## Open verification gates
- Verify the fixed-sector Hankel estimates, simple-root constructions, all norm and weak limits, arbitrary finite-bracket argument and the source parameter correspondence. Obtain two independent nonauthor reviews.
- The 2019 publisher text is accessible and explicitly reproduces the question; original 1970 Russian paper and a complete priority search are pending. PDF screenshot service was unavailable. The 2019 Axioms and 2020 Mathematics papers repeat the question; a 2025 related mixed left/right operator is not automatically equivalent. Priority HOLD, no internally verified count increment.
- [Candidate result record](../../results/records/fractional-sturm-liouville-root-basis.md). General a=2 parameters outside the original remain a companion problem.
