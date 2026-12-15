# Bernardini — multiplicity-refined even-gap monotonicity (Q3.3)

**Status:** Open for research. Multiple unbounded fixed-half families proved at author level, including multiplicity 3, genus=m, capped multiples, several two-generator classes, arbitrary even high gaps, and the exceptional two-high-gap family. Unrestricted original open. Independent mathematical review and scoped priority pending. No new original result count.

## Exact question
Matheus Bernardini, [arXiv:1906.07310](https://arxiv.org/abs/1906.07310), Q(3.3) in v1 (2019), journal [DOI](https://doi.org/10.1007/978-3-030-40822-0_1). For genus gamma>0 and half-semigroup multiplicity 2<=m<=gamma+1, is N^m_gamma(g)<=N^m_gamma(g+1) for all g? N^m_gamma(g) counts numerical semigroups H of genus g with gamma even gaps and mult(H/2)=m. Source v1 text accessible via author upload; v2 PDF fetch blocked. Prior paper proves m=2. The ordinary half-semigroup case also follows directly. See related [Bernardini–Torres dossier](../bernardini-torres-even-gap-asymptotic/README.md) for the separately verified asymptotic (D) and A85 central-window theorem.

## Fixed-half theorems
The stronger goal is monotonicity of a_S(q), counting H with H/2=S and q odd gaps. Summing over S of prescribed multiplicity and genus gives the original comparison when all such S are covered.

- [Relative-ideal matching](im-results/relative-ideal-matching-agent75.md): all multiplicity-three S, using a directed cycle cover of bounded composition hexagons; two-generated S with a prime-power generator, using a cyclic derivation.
- [Necklace/exterior theorem](im-results/necklace-exterior-agent75.md): further two-generator cyclotomic criteria, covering every pair whose smaller generator is <=17. Nonvanishing spectral conditions are sufficient, not necessary.
- [Capped multiples](im-results/capped-multiples-agent75.md): S=mN_0 union [c,infinity), arbitrary depth and multiplicity.
- [One high gap](im-results/one-high-gap-agent75.md): all genus=m, arbitrary multiplicity.
- **New:** [Even high gaps and exceptional two-high-gap family](im-results/even-high-exceptional-agent75.md): every S with no odd gaps >=m, of arbitrary multiplicity and any number of high gaps; also S with gap set [1,m-1] union {m+1,2m+1}, every m>=2. Explicit fixed-half injections. The latter exhausts the genus=m+1 semigroups with Frobenius >=2m.

## Exact finite checks
[m=3 checker](sims/m3_cycles_agent75.py): 720 hexagons, 519120 vertices, 2682 odd Kunz fibers and 215156 deletion edges, local PASS. [New injection checker](sims/even_high_agent75.py): local PASS through m=10 (61 even-high semigroups, 79730 literal admissible states; 9 exceptional semigroups, 4333 states). [Relative-ideal matching search](sims/relative_ideal_matching_agent75.py): local PASS over every numerical semigroup through genus 14. The last test is finite evidence for a stronger conjecture, not a proof of it. Exact finite tests complement, rather than replace, the unbounded proofs.

## Remaining proof obligations
Independent proof review, scoped literature priority, and general matching or another argument. In particular gamma=m+1 still has the two-high-gap family below 2m with at least one odd high gap. No full original-solution record.
