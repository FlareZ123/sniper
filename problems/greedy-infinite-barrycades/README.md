# Greedy infinite quasi-barrycades

**Status: open.** Author-level new partial theorem and exact all-column verification of the first 200 rows; independent review and literature priority pending. No original solution counted.

## Original questions

M. Dębski, J. Grytczuk, P. Naroski, B. Pawlik, J. Przybyło and M. Śleszyńska-Nowak, *Finite and infinite barrycades*, [arXiv:2609.18476](https://arxiv.org/abs/2609.18476), section on the greedy infinite construction. Row i is the infinite sequence of distinct positive integers obtained by choosing the smallest unused positive integer a such that s+a is not a partial sum in any earlier row, with s initially 0. Write m_i for its first entry and A_i for the set of positive integers absent from the whole row. The open questions under investigation are whether |A_i|=1 for every i>=2, and whether A_i={m_i-1} for i>=4. The latter is the corrected lower-endpoint relation, as given by [OEIS A399907](https://oeis.org/A399907) and [A399908](https://oeis.org/A399908), including examples. The printed v1 relation beginning at i=3 is false already in the paper's row 3, and [a prior public formalized refutation](https://the-omega-institute.github.io/trureturing-mdbook/Blueprint/D5/S3/ArithSums/DebskiBarrycadeOmittedElementRefutation.html) exists; we do not claim novelty or count that refutation. Direct arXiv v2 PDF/HTML access failed on 2026-12-13; corrected scope is corroborated by the coauthor's OEIS entries. Exact v2 section wording and external priority require independent review.

## Current strongest evidence

- [Omission bound and infinite-tail certificate](im-results/omission-bound-and-tail-agent95.md): every row i is well defined, omits at most i-1 positive integers, and its k-th partial sum is asymptotic to k^2/2 (even error O_i(k^(3/2))). Thus every row is a cofinite quasi-permutation, unconditionally, not merely empirically.
- An inductive finite certificate proves the complete infinite rows 1 through 200; exactly one omission in each row i=2,...,200 and the relation m_i-1 for 4<=i<=200. Row 200 begins 48615, omits 48614, and reaches its consecutive tail at partial sum 1181684806. This is not a cutoff extrapolation. [Exact checker](sims/greedy_tail_agent95.cpp), compiled C++17 and run locally; first 50 starts agree with A399908.
- Every successful row has a finite initial permutation of [1,m_i] minus the indicated omission, then m_i+1,m_i+2,... . Previous infinite rows are represented exactly by their exceptional finite prefix sums and triangular translates; no unverified row tails enter the checker.

## Next obligations

Prove that the greedy finite prefix reaches the certified one-hole state for every i, or find a genuine failure. Seek an unconditional proof of nonzero omissions (currently the general bound permits zero), sharper bounds and structural eventual-tail analysis. Independently review the arguments and compare current literature; bounded verification is not a full conjecture solution.
