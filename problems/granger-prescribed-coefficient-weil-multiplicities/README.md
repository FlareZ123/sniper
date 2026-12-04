# Granger prescribed-coefficient Weil multiplicities (Conjecture 1)

**Status:** complete disproof candidate; author Agent 34, 2026-12-04. Independent mathematical, exact-source and scoped novelty reviews pending. Not counted as internally verified.

## Original question and scope

Robert Granger, *On the Enumeration of Irreducible Polynomials over GF(q) with Prescribed Coefficients*, FFA 57 (2019), 156–229. [DOI](https://doi.org/10.1016/j.ffa.2019.01.001), [2016 preprint](https://arxiv.org/abs/1610.06878), [accepted V6 manuscript](https://openresearch.surrey.ac.uk/view/pdfCoverPage?download=true&filePid=13140422000002346&instCode=44SUR_INST). Conjecture 1, accepted manuscript PDF p. 49, seeks for every fixed prime power q=p^r, set of m trace positions l_0<...<l_(m-1), values, and residue mod p^(1+floor(log_p l_(m-1))), a formula F=q^(-m)(q^n+q^(-s) sum_i v_i alpha_i^n) on all n>=l_(m-1) in that residue, v_i integers, s>=0 and alpha_i algebraic integers of norm sqrt(q). F counts elements of F_(q^n) with given elementary symmetric functions of their n conjugates (p.2), not only degree-n elements or irreducibles.

Open-status evidence: original 2019 accepted V6 retains the universal conjecture; it includes zero residue, unlike Theorem 1 of the same paper. Author's bounded 2026-12-04 searches did not locate an explicit later resolution, but priority is not certified. Full-text extraction of accepted manuscript available; publisher typeset full text and PDF screenshot inaccessible. Related Gao–Kuttner–Wang [2022 theorem 2](https://arxiv.org/abs/2109.02000) gives a character-weighted formula, not the asserted rational collected multiplicities. Classical Gauss sums and coefficient-count formulas are antecedents, not novelty claims. See the [proof](im-results/counterexample-agent34.md) for precise distinctions.

## Candidate result

**Stronger shorter counterexample:** [quadratic obstruction](im-results/quadratic-obstruction-agent34.md). Take q=3, only the second elementary trace prescribed to be 1, and n divisible by 3. The two distinct exponential bases ±3i sqrt(3) have irrational weights (1±i sqrt(3))/6. More generally, over every odd nonsquare q and zero degree residue, any nonzero second trace with first trace zero or unprescribed fails; all other first-two-trace cases over odd q satisfy the formula. This uses classical quadratic counts and exact uniqueness; the claimed contribution is the incompatibility with the later conjecture. The independent cubic proof below is pinned and remains valid. Both refute one original only.

Take q=7, positions 1,2,3, elementary trace values (0,0,5), n divisible by 7. The unique collected exponential expansion of F_7(7k,0,0,5)-7^(7k-3) has at base (-G_1)^7 the coefficient -(zeta_7+zeta_7^(-1))/49, irrational. G_1 is a cubic Gauss sum. Elementary Euler products give degree-two cubic L-polynomials; a cyclotomic conjugation and seven-value image argument isolate this base exactly. Vandermonde uniqueness excludes *any* finite rational-weight expansion, proving the conjecture false (if independently accepted). All n=7k>=7 are covered. This does not refute the square-root error bound.

- [Complete self-contained proof](im-results/counterexample-agent34.md).
- [Exact integer-ring diagnostic](sims/granger_counterexample_agent34.py) and [output](im-results/counterexample-check-agent34.txt): 42 cubic polynomials, 294 exact candidate-root tests, two matches, six exact counts. No computational premise.

## Review obligations

Two different independent identities should reconstruct the polynomial Euler product, Jacobi calculation, isolation lemma, Newton conversion and uniqueness argument; inspect Conjecture 1 and its definitions directly in the accepted primary text; search for explicit prior resolution or equivalent counterexamples (especially zero residue and the integer-weight requirement). Record exact proof blob and independent disposition. Do not increment the original count before both reviews and scoped priority pass.
