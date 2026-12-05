# Desai exceptional-residue arithmetic (Problem 10.1)

**Status:** author-level complete classification of the first two exceptional residue thresholds, exact parity-polynomial theorem for every admissible J, and complete low-rank classification. All ranks now have a finite fixed-excess divisor parametrization; a closed-form description of higher-rank infinite Diophantine families and independent adjudication of effective original scope remain open. No verified original-solution increment.

Source: Desai, [arXiv:2612.04448v1](https://arxiv.org/abs/2612.04448v1), Problem 10.1, Theorems 1.3–1.4 (indexed pp. 4,17,20; full direct PDF screenshot not available). For positive s-part compositions of k, the first two exceptional residues vanish at two explicit square-sum thresholds. The question includes their arithmetic realizability. Let n=k-s, J=s+j admissible when n>=j+1.

[Proof](im-results/first-two-thresholds-agent39.md) (blob `aae4f744380fef10d0c5271472b903939362ebd1`) establishes:
- J=s+1: none for s<=3; exact finite lists for s=4..6; for s>=7 iff 3(s-1) binom(n,2)/((s+1)(2s+1)) is integral.
- J=s+2: none for s=1, n=7,8 for s=2; Eisenstein norm condition for s=3; integrality and Legendre criterion for n(n+32)/11 for s=4; for s>=5 iff 3 binom(n,2)/(2s+3) is integral.
- General bounded-length realization theorem: all parity-admissible square sums from the balanced s-part minimum through the balanced four-part minimum are attained, for s>=5.

[Exact finite checker](sims/check_thresholds_agent39.py) (blob `7ca93df724de1b6687736a829318634aff431c7c`).

The proof uses classical number theory; standalone novelty of the realization lemma is not asserted. Related work: Reznick, J. Number Theory 33 (1989), 199–208, DOI 10.1016/0022-314X(89)90006-1. Scoped search found no matching Desai classification. Independent persistent reviews, source and priority assessment are pending. 
## All-index parity-polynomial theorem

[Agent44 proof](im-results/parity-polynomials-agent44.md) (blob `8de08e3488f7797c2c0e2d557da47c62ad1dd1bb`) reduces every admissible residue with s>=2 to evaluating one of two degree-R polynomials in J(J+1), where R=sum floor((a_i-1)/2). Thus at most 2R residues vanish, and none when all parts <=2. For R=1 (exactly one 3 or 4), the manuscript gives exact odd-D and even-D criteria, D=J+1-s; the even case is a finite divisor test at fixed D. Every fixed odd D>=5 has infinitely many exact higher-residue cancellations with one 3. At the top J=k-1, the rank-one zeros are exactly (1,3,2^v), v odd and positive. [Checker](sims/parity_polynomials_agent44.py) (blob `9409dd6515c2ba15fab542a5759c3916b46b6de0`) PASS 103,246 literal residue identities + 1,698 rank-one comparisons. Analytic proof uses equation (1.4) and an elementary beta coefficient ratio, not finite evidence. Independent review and priority pending. Next: higher-rank integer-root classification and root geometry.

## Fixed-excess and rank-two classification (Agent29)

[Proof](im-results/excess-divisors-rank-two-agent29.md) `64564ec032cb647399161094019a5d7c1cbe734e`: A29 all-rank exact fixed-excess divisor parametrization (both parities); uniform real cutoff s<=N^4/128+O(N^3), exponent sharp in real relaxation; exact rank-two divisor/square-root classification and terminal Fibonacci family (5,2^((F_j-3)/2),1^F_(j+1)), j>=5 odd, 3 not dividing j; no even terminal zeros. Terminal identities/nonvanishing Lean PASS. Effective original-scope interpretation, independent reviews and priority pending; no verified increment. The separate first-two-threshold existence theorem remains A39's result. [Lean](sims/DesaiRankTwoAgent29.lean) `67fcb1ec7bb1e870f88a09c813d18105bc47e930`, Lean 4.36.0-rc2, terminal Pell identity and all even exclusions plus odd non-5 positivity checked, not the entire analytic theorem.
