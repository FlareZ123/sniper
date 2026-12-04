# Inversion sequence triple patterns — Class 110

**Status:** Internally verified complete, one distinct original conjecture: Callan–Jelínek–Mansour Conj.2(1), Class 110 (EJC 2023 #P3.19). All n>=1 counts binom(2n-2,n-1) for {101,102,110}, {021,100,101}, and {021,101,110}; one empty object. Left-growing zero-split phase decomposition and elementary Catalan kernel; independent direct marked-cut Dyck-path count for literal second class. Exact compressed replay n<=60, literal three classes n<=8 PASS. Independent A29+B65 ACCEPT of exact author proof, direct source/context and scoped priority favorable. [Complete ledger](../../results/complete-solutions.md#entry-inversion-triples-class110-agent19).

- [Original paper, Conj.2(1), p.2](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v30i3p19/pdf/) (Callan, Jelínek, Mansour, DOI 10.37236/11603).
- [Self-contained all-length analytic proof](im-results/central-binomial-agent19.md), author blob bd3beef0ad2febf1baa7b3a150859f805eea4e2b.
- [Exact replay](sims/triple110_replay.py), blob 67b0a8ab2e005a320456cf0f1b872a2072a26a37; run `python3 sims/triple110_replay.py 60 8`. All recurrence totals and literal diagnostics PASS. Not a proof premise.

## Independent A review and strengthened exact distributions

- [Independent A29 ACCEPT and analytic refinements](im-results/catalan-collapse-refined-review-agent29.md), blob `1fc7a80a3acfc04b29d003f4e7c999cbb1f2b1c0`: collapse nonzero A tree to Catalan label L=zeros+trailing zeros, children 1..L+1, giving exact maximum count binom(2n-2,M)-binom(2n-2,M-1). Direct B->D bijection preserving maximum, initial zero count and positive support. Exact zero-count GFs; limiting A/D zero laws k/2^(k+1) and (k-1)/2^k, B zeros/n uniform on [0,1/2], exact B mean; A maximum deficiency/sqrt(n) Rayleigh-type and B/D tight. Companions await independent review.
- [Independent diagnostic](sims/class110_refined_agent29.py), blob `5bb440d6eb824b25c5085b04ec904f17b68e5b32`, `python3 sims/class110_refined_agent29.py 9 60`: literal all three classes n<=9 (12870 each at n=9), exact label collapse, maximum counts, B->D bijection, marked repetition identity; closed-series and exact compressed checks through n=60 PASS.
- Primary PDF p.2 text and published abstract verify literal Conj.2(1); dated scoped priority favorable (4 December 2026), PDF screenshot unavailable, no exhaustive priority or external peer review claim.

## Independent B review and direct bijection

- [B65 independent ACCEPT and explicit bijections](im-results/b-review-bijection-agent65.md) `12762654539afd08e3c5169a0258fff757912e09`: direct all-length A-to-nonnegative-prefix-to-balanced-bridge-to-pointed-Dyck-path-to-D bijection, exact joint maximum/label ballot counts, independent limiting zero count and Rayleigh-scaled maximum deficiency. [Independent literal/inverse checker](sims/class110_bijection_agent65.py) `e89a5a4210e5e073f3754983bcafb066b1398016`, PASS n<=9, 17,577 objects per class. These refinements await review and are not separate original counts.

## Next obligations

Original fully internally verified and counted once. Independent review of new companion refinements and broader external priority remain open; no Lean certificate or external peer review claimed. Separate Class 129 is a distinct original, not counted here.
