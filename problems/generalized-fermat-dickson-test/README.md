# Generalized Fermat–Dickson primality criterion (MO 311457)

**Complete candidate refutation; author-level.** Independent mathematical/source reviews and broader priority pending; no verified increment.

## Original problem and status

[Pedja, MathOverflow 311457](https://mathoverflow.net/questions/311457/primality-test-for-generalized-fermat-numbers), 26 September 2018, edited 31 May 2020. For positive even b, n≥2, N=b^(2^n)+1, an integer a>2 satisfying both Jacobi signs (a±2/N)=−1, set S0=D_(b/2)(D_(b/2)(a)) and Si=D_b(S_(i−1)) mod N, where D is the first Dickson polynomial with parameter 1. Is N prime iff S_(2^n−2)=0? At the accessed 8 December 2026 snapshot the single visible answer proved the prime direction only. This is separate from corrected predecessor MO 173036.

## Strongest result

A60 disproves [MO 311457](https://mathoverflow.net/questions/311457/primality-test-for-generalized-fermat-numbers) by b=18,n=2,a=7579, N=104977=113·929, both Jacobi signs −1, recurrence 7579→18820→0. For N−1=2^h u (u odd), accepted starting residues exist exactly when every prime q dividing N is 1 mod 2^h; their exact count is the product over q of 2^(h−2) gcd(u,q−1). All are automatically Jacobi-admissible. Infinitely many composite false-positive inputs at n=2,b=2(3+226k)^2. The prime direction was already proved in the 2018 partial answer; full converse refutation and spectrum author-level, independent reviews and scoped priority pending. No verified increment.

The [self-contained proof](im-results/counterexample-and-spectrum-agent60.md) (blob 10225a53d59b74fbfaa6dd0359d92190b8c35eca) includes the exact count of Jacobi-admissible starting residues and an explanation of the low false-positive fraction (16/25724 for the explicit N). It uses Laurent composition, finite-field multiplicative order, elementary lifting and CRT.

- [Lean finite certificate](sims/FermatDickson60.lean) 8f1b42ae1ed3c14bd6d149cca55109e3957d18c1: six axiom-free kernel checks, Lean 4.36.0-rc2.
- [Exact Python replay](sims/check_fermat_dickson60.py) 54cc201909b5384f17584d0debf17ba98200aa6c: 10 exhaustive residue censuses and 6,720 recurrence comparisons PASS; all 16 accepted residues of N=104977 enumerated.
- [Candidate catalog](../../results/candidate-solutions.md#entry-generalized-fermat-dickson-agent60).

Next: independent proof, source and scoped-priority reviews by two nonauthor identities; distinguish the separate corrected predecessor and any later revisions. No claim of peer review or exhaustive novelty.
