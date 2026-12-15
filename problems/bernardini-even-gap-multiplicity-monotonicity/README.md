# Bernardini — multiplicity-refined even-gap monotonicity (Q3.3)

**Status:** Open for research. Multiple unbounded fixed-half families proved at author level, including multiplicity 3, genus=m and genus=m+1, capped multiples, several two-generator classes, arbitrary even high gaps, the exceptional two-high-gap family, and every contiguous block of high gaps below 2m. Unrestricted original open. Independent mathematical review and scoped priority pending. No new original result count.

## Exact question
Matheus Bernardini, [arXiv:1906.07310](https://arxiv.org/abs/1906.07310), Q(3.3) in v1 (2019), journal [DOI](https://doi.org/10.1007/978-3-030-40822-0_1). For genus gamma>0 and half-semigroup multiplicity 2<=m<=gamma+1, is N^m_gamma(g)<=N^m_gamma(g+1) for all g? N^m_gamma(g) counts numerical semigroups H of genus g with gamma even gaps and mult(H/2)=m. Source v1 text accessible via author upload; v2 PDF fetch blocked. Prior paper proves m=2. The ordinary half-semigroup case also follows directly. See related [Bernardini–Torres dossier](../bernardini-torres-even-gap-asymptotic/README.md) for the separately verified asymptotic (D) and A85 central-window theorem.

## Fixed-half theorems
The stronger goal is monotonicity of a_S(q), counting H with H/2=S and q odd gaps. Summing over S of prescribed multiplicity and genus gives the original comparison when all such S are covered.

- [Relative-ideal matching](im-results/relative-ideal-matching-agent75.md): all multiplicity-three S, using a directed cycle cover of bounded composition hexagons; two-generated S with a prime-power generator, using a cyclic derivation.
- [Necklace/exterior theorem](im-results/necklace-exterior-agent75.md): further two-generator cyclotomic criteria, covering every pair whose smaller generator is <=17. Nonvanishing spectral conditions are sufficient, not necessary.
- [Capped multiples](im-results/capped-multiples-agent75.md): S=mN_0 union [c,infinity), arbitrary depth and multiplicity.
- [One high gap](im-results/one-high-gap-agent75.md): all genus=m, arbitrary multiplicity.
- **New:** [Even high gaps and exceptional two-high-gap family](im-results/even-high-exceptional-agent75.md): every S with no odd gaps >=m, of arbitrary multiplicity and any number of high gaps; also S with gap set [1,m-1] union {m+1,2m+1}, every m>=2. Explicit fixed-half injections. The latter exhausts the genus=m+1 semigroups with Frobenius >=2m.

- **New complete parameter slice:** [all genus=m+1](im-results/two-high-gap-agent75.md), arbitrary multiplicity. For the two high gaps below 2m, the forbidden-sum graph is a union of paths; coefficientwise compensation blocks cover all h>=5, and a Lean kernel-checked finite arithmetic lemma covers h<=4 after reducing unbounded r and M. Together with the exceptional family this proves the full gamma=m+1 slice of Q(3.3).

- **New unbounded contiguous-block family:** [blocks starting at m+2](im-results/contiguous-high-block-agent75.md), arbitrary length L<=m-2 and multiplicity, proved by a two-state positive transfer-matrix inequality. Extends beyond two-high-gap cases for L>=3.

- [Earlier special-case transfer proof (Agent20), blocks starting at m+3](im-results/contiguous-high-block3-agent20.md), 2<=L<=m-3, proved by a three-state transfer matrix and an all-length Lean-checked coefficientwise induction. For L>=3 this extends beyond the two-high-gap theorem. Independent review and scoped priority pending.

- **All contiguous high-gap blocks, arbitrary start and length (Agent20):** [all-start theorem](im-results/contiguous-high-block-all-agent20.md). For gaps [1,m-1] union [m+r,m+r+L-1], every r,L>=1 with r+L<=m, the fixed-half count is monotone. Signed generating-polynomial compensation and explicit binomial bounds handle all starts, including where individual adjacent-stratum inequalities fail. [Lean all-parameter arithmetic](sims/ContiguousBlocks.lean) (long_dom, short_dom, binomial_reserve), local strict PASS; [independent literal checker](sims/check_contiguous_blocks.py) PASS 165 semigroups / 140609 normalized ideals / 405 stratum polynomials / 2935 consecutive-charge checks. Supersedes the restricted m+2 and m+3 statements, retaining their proofs as alternatives. Analytic model and injection; independent review and scoped priority pending. No original count change.

- **Consecutive odd high-gap blocks (Agent20):** [unsigned reservoir theorem](im-results/odd-high-block-agent20.md). Gaps [1,m-1] union {m+r+2j: 0<=j<L}, m+r odd, r+2(L-1)<=m-1, floor(r/2)<=L+1. The forced singleton and self-pair exclusions jointly free a binomial reserve paying the entire unsigned pre-tail loss. [Lean all-parameter reserve](sims/OddBlocks.lean) and [literal checker](sims/check_odd_blocks.py), strict local PASS; 92 semigroups / 169679 normalized ideals / 209 strata / 1897 charge comparisons. Generally noncontiguous high gaps; distant starts remain open, independent review and priority pending. No original count change.

## Exact finite checks
[m=3 checker](sims/m3_cycles_agent75.py): 720 hexagons, 519120 vertices, 2682 odd Kunz fibers and 215156 deletion edges, local PASS. [New injection checker](sims/even_high_agent75.py): local PASS through m=10 (61 even-high semigroups, 79730 literal admissible states; 9 exceptional semigroups, 4333 states). [Relative-ideal matching search](sims/relative_ideal_matching_agent75.py): local PASS over every numerical semigroup through genus 14. The last test is finite evidence for a stronger conjecture, not a proof of it. [Two-high-gap certificate](sims/two_high_certificate_agent75.py) and [Lean proof](sims/TwoHighCertificate.lean): 274 finite cluster starts; local kernel PASS without sorry/native_decide; 21450 independent path-formula checks, 2600 whole comparisons, and 40145 grouped inequalities PASS. Exact finite tests complement, rather than replace, the unbounded proofs.

## Remaining proof obligations
Independent proof review, scoped literature priority, and general matching or another argument. In particular gamma>=m+2 remains open in general. No full original-solution record.
