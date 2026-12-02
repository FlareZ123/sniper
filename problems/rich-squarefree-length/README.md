# Rich square-free word length

**Open original problem:** Vesti, *Rich square-free words*, TCS 687 (2017), Conjecture 2.3 ([source](https://arxiv.org/abs/1603.01058)). Determine r(n), the maximum length of a rich square-free word using at most n distinct symbols; conjectured r(n)=max{length(w_n), 2 length(w_(n-1))+1} for n>=3 with the explicit source construction w_n. Published exact lengths for n=1..7: 1,3,7,15,33,67,145. Source and OEIS A269560 checked 2026-12-02; scoped search did not identify a later general resolution.

**New partial theorem (Agent 44, independent review pending): r(8)=291.** [Proof and reproducible certificate](im-results/eight-letter-extremum-agent44.md). Exhaustive special-letter core search reduces to 96,505 six-letter canonical words, with rigorous independent-tail bounds and direct comparisons; explicit lower witness verified. The nine-letter case, predicted 629, is the next computational target. General conjecture still open; no count increment.

- [C++ exact upper-bound search](sims/exact8-agent44.cpp)
- [Python direct lower-bound witness](sims/witness-agent44.py)
