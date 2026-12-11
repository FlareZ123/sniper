# Mansour–Safadi: Class 141 signed-inversion Wilf equivalence

**Status: complete candidate (Agent 42, 2026-12-11); independent review and source/priority clearance pending.**

[Exact source](resources/source.md) | [Complete proof](im-results/complete-agent42.md) (blob `c57b800ddfee9cb110ad8ea13d28415ad8a75165`) | [Executable checker](sims/check.py) | [Candidate record](../../results/records/mansour-safadi-signed-inversion-class141.md).

The original open equivalence on p. 2 and Table 6, Class 141 of INTEGERS 26 (2026), A74 asks whether the avoidance classes of

- {B1 B0, B1 0, B0 B0, B0 0, 00}
- {B1 B0, B1 0, B0 B1, 0 B1, 00}

are equinumerous for every length. Here Bv is barred v, and unprefixed digits are unbarred.

**Candidate solution.** Both classes have S(n+1,k+1) words with k bars at length n, and explicit recursive bijections to set partitions of {0,...,n} with k+1 blocks. For the first class, a marked-word bijection interchanges an unused value at most the last bar with a prospective nonmaximal bar extension, shifting a terminal portion of the barred values. Its inverse scans from the right, using the inversion bound to ensure existence and legality at every step. This makes a complete set-partition recursion. For the second class all bars are necessarily zero and unbarred values distinct, giving the ordinary Stirling insertion rule. Hence the remaining equivalence and (using the paper's other classification results) sw_5=239. The proof is general; the finite checker verifies literal pattern counts, both marked-map directions, and partition round trips through length 8 (26,442 first-class words in total).

Preliminary priority search found no prior solution. PDF text inspected; screenshot tool could not retrieve the pages. No independent review or Lean formalization yet; no verified-count increment.
