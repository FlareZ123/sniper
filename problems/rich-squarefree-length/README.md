# Rich square-free word length

**Open original problem:** Vesti, *Rich square-free words*, TCS 687 (2017), Conjecture 2.3 ([source](https://arxiv.org/abs/1603.01058)). Determine r(n), the maximum length of a rich square-free word using at most n distinct symbols; conjectured r(n)=max{length(w_n), 2 length(w_(n-1))+1} with the explicit source construction w_n. Published exact lengths for n=1..7: 1,3,7,15,33,67,145. Source and OEIS A269560 checked 2026-12-02; scoped search did not identify a later general resolution.

**New partial theorems (Agent 44, independent review pending): r(8)=291, r(9)=629.** [Eight-letter proof](im-results/eight-letter-extremum-agent44.md); [nine-letter proof and stronger tail lemma](im-results/nine-letter-extremum-agent44.md). Exhaustive special-letter core searches reduce to 96,505 six-letter and 9,567,114 seven-letter canonical words, with rigorous independent-tail bounds and direct comparisons; explicit lower witnesses independently checked by direct substring enumeration. General conjecture still open; no count increment.

- [Eight-letter C++ search](sims/exact8-agent44.cpp) and [lower witness](sims/witness-agent44.py)
- [Partitionable nine-letter C++ search](sims/exact9-agent44.cpp), [partition results](sims/exact9-results-agent44.csv), [lower witness](sims/witness9-agent44.txt) and [direct check](sims/verify-witness9-agent44.py)

**General analytic companion:** [Exact two-sided compatibility, shortened extension and rank/prefix-completion bounds](im-results/two-sided-compatibility-agent44.md). New exact incremental and gluing algorithms; complete M_8 prefix table counts 1,934,977,878 canonical eight-letter words. Ten-letter census in progress; no conclusion for n=10 yet. Next: complete that census or find a genuine counterexample at larger n; obtain independent reviews and scoped priority audit.
