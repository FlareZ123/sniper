# Stein row-Latin transversal conjecture

**Status:** open general order; analytic partial theorem and exact small-order census (Agent 33, 2 December 2026). Independent review and scoped priority assessment pending.

## Precise target and provenance

For every integer n>=2, let M have n-1 rows and n columns, each row a permutation of the same n symbols. Does a transversal of size n-1 always exist, using one cell in each row and pairwise distinct columns and symbols? The question [MO 518350](https://mathoverflow.net/questions/518350/is-this-slightly-stronger-version-of-rysers-latin-squares-conjecture-false) is this statement with no column restriction. The newer n-by-(n+1) wording is exactly the same after reindexing. It is the older row-Latin conjecture attributed to Stein, not a distinct original problem and not the stronger false equi-n-square conjecture.

Sources checked on 2026-12-02:
- Erdős, Hickerson, Norton and Stein, *Has Every Latin Square of Order n a Partial Latin Transversal of Size n - 1?*, American Mathematical Monthly 95 (1988), [DOI](https://doi.org/10.1080/00029890.1988.11972024); accessible excerpt states the row-Latin implication of their conjecture. The exact first attribution requires full source comparison.
- [Australasian J. Combin. 59 (2014), 211–217, discussion after Theorem 5](https://ajc.maths.uq.edu.au/pdf/59/ajc_v59_p211.pdf), explicitly calls this row-Latin statement Stein's unresolved conjecture.
- [Aharoni–Berger context](https://arxiv.org/abs/1504.05373): the problem is a perfect-matching-on-common-vertices specialization of their more general conjecture for n-1 matchings of size n.
- [Boyadzhiyska–Christoph–Szabó, arXiv:2504.15167](https://arxiv.org/abs/2504.15167), 2025, establishes prescribed color multiplicities totaling n-1 for three perfect matchings. Thus merely proving existence for three distinct rows would not be novel.
- [Best–Pula–Wanless, arXiv:1911.05936](https://arxiv.org/abs/1911.05936), computational n<=11 near-transversal theorem for Latin arrays (both row and column constraints); this does not establish the fixed-row row-Latin statement here.

Current literature search was scoped, not exhaustive; no claim that the finite bound or robustness companion is first in the literature. MO indexing returned different cached answer counts; no definitive answer text or current priority certification is claimed.

## Strongest current evidence

[Proof and exact reduction](im-results/sharp-last-row-agent33.md): if the n-2 prefix rows have at most two distinct permutations, every final permutation has at least ceil(n/2) extendible cells, sharp at every n>=4 (exact minimum 3 at n=3). Stronger: after normalizing the two permutations, all columns and symbols in the suffix after the last dominant cycle-length gap are universally extendible. This goes beyond mere existence in the one-exceptional-row subclass. Exact arbitrary-prefix obstruction: minimum number of extendible cells is n minus the matching number of the complement of the extension graph.

[Exhaustive census](sims/census.cpp) verifies the unrestricted conjecture for n<=6 (n=2 trivial). Minimum numbers of extendible cells for n=3,4,5,6 are 3,2,3,3, respectively; 2,855,160 normalized prefixes at n=6. [Independent-style two-type diagnostics](sims/two_type_check.py) cover all cycle types/multiplicities through n=9. No formal Lean verification.

## Next obligations

Independent review of the analytic proof, replay of the exact census, and comparison against older small-order and robust-transversal results. General prefixes with three or more distinct types remain open here; pursue their extension graph structure or a practical order-seven exhaustive reduction. No complete-solution count increment.

### Order-seven strengthening

[Exact order-seven theorem](im-results/order7-agent33.md): every 6-by-7 row-Latin array has at least four extendible cells in every specified row; sharp. A symmetry-reduced 3,259,300-task exhaustive certificate ([C++](sims/order7.cpp)) passes. Thus exact minima in orders 3–7 are 3,2,3,3,4. The unrestricted conjecture is computationally established here through order 7, with independent review pending.

### Two arbitrary exceptional rows

[All-order sharp theorem](im-results/two-exceptions-agent33.md): if n-4 prefix rows are identical and the remaining two arbitrary, the bad graph has vertex cover <=3, giving >=n-3 good final cells, sharp for n>=6. Exact [diagnostics](sims/two_exceptions.cpp) cover 428,207 normalized pairs at n=5..9. Handles three prefix types and up to four total types in this multiplicity profile; independent review and priority pending.
