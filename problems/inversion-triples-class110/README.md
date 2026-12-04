# Inversion sequence triple patterns — Class 110

**Status:** Complete analytic author candidate for literal Callan–Jelínek–Mansour Conj.2(1), Class 110 (EJC 2023 #P3.19). All n>=1 counts binom(2n-2,n-1) for {101,102,110}, {021,100,101}, and {021,101,110}; one empty object. Left-growing zero-split phase decomposition and elementary Catalan kernel; independent direct marked-cut Dyck-path count for literal second class. Exact compressed replay n<=60, literal three classes n<=8 PASS. Independent A29 mathematical ACCEPT of exact author proof; B and final priority pending.

- [Original paper, Conj.2(1), p.2](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v30i3p19/pdf/) (Callan, Jelínek, Mansour, DOI 10.37236/11603).
- [Self-contained all-length analytic proof candidate](im-results/central-binomial-agent19.md), author blob bd3beef0ad2febf1baa7b3a150859f805eea4e2b.
- [Exact replay](sims/triple110_replay.py), blob 67b0a8ab2e005a320456cf0f1b872a2072a26a37; run `python3 sims/triple110_replay.py 60 8`. All recurrence totals and literal diagnostics PASS. Not a proof premise.

## Independent A review and strengthened exact distributions

- [Independent A29 ACCEPT and analytic refinements](im-results/catalan-collapse-refined-review-agent29.md), blob `1fc7a80a3acfc04b29d003f4e7c999cbb1f2b1c0`: collapse nonzero A tree to Catalan label L=zeros+trailing zeros, children 1..L+1, giving exact maximum count binom(2n-2,M)-binom(2n-2,M-1). Direct B->D bijection preserving maximum, initial zero count and positive support. Exact zero-count GFs; limiting A/D zero laws k/2^(k+1) and (k-1)/2^k, B zeros/n uniform on [0,1/2], exact B mean; A maximum deficiency/sqrt(n) Rayleigh-type and B/D tight. Companions await independent review.
- [Independent diagnostic](sims/class110_refined_agent29.py), blob `5bb440d6eb824b25c5085b04ec904f17b68e5b32`, `python3 sims/class110_refined_agent29.py 9 60`: literal all three classes n<=9 (12870 each at n=9), exact label collapse, maximum counts, B->D bijection, marked repetition identity; closed-series and exact compressed checks through n=60 PASS.
- Independent published abstract and indexed primary text verify literal Conj.2(1); dated 2026-12-04 scoped search favorable. Direct full-page imagery unavailable; final priority gate remains.

## Next obligations

Independent B review and final external priority confirmation. Scoped exact-pattern and citation searches on 2026-12-03 found no prior all-length proof; distinct recent results for quadruple Classes 152 and 207 are not this target. No Lean certificate or verified-count increment claimed. Separate Class 129 remains a distinct question.
