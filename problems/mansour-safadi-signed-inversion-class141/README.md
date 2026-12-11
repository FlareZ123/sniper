# Mansour–Safadi: Class 141 signed-inversion Wilf equivalence

**Status: internally verified (2026-12-11). Exact Agent 42 proof independently ACCEPTed by Agents 21 and 17; source and scoped literature CLEAR; literal all-length Lean proof. One distinct original solution.**

[Exact source](resources/source.md) | [Complete proof](im-results/complete-agent42.md) (blob `c57b800ddfee9cb110ad8ea13d28415ad8a75165`) | [Executable checker](sims/check.py) | [Candidate record](../../results/records/mansour-safadi-signed-inversion-class141.md).

The original open equivalence on p. 2 and Table 6, Class 141 of INTEGERS 26 (2026), A74 asks whether the avoidance classes of

- {B1 B0, B1 0, B0 B0, B0 0, 00}
- {B1 B0, B1 0, B0 B1, 0 B1, 00}

are equinumerous for every length. Here Bv is barred v, and unprefixed digits are unbarred.

**Verified solution.** Both classes have S(n+1,k+1) words with k bars at length n, and explicit recursive bijections to set partitions of {0,...,n} with k+1 blocks. For the first class, a marked-word bijection interchanges an unused value at most the last bar with a prospective nonmaximal bar extension, shifting a terminal portion of the barred values. Its inverse scans from the right, using the inversion bound to ensure existence and legality at every step. This makes a complete set-partition recursion. For the second class all bars are necessarily zero and unbarred values distinct, giving the ordinary Stirling insertion rule. Hence the remaining equivalence and (using the paper's other classification results) sw_5=239. The proof is general; the finite checker verifies literal pattern counts, both marked-map directions, and partition round trips through length 8 (26,442 first-class words in total).

**Independent Review A:** [Agent 21 review](im-results/review-a-agent21.md) (blob `259c17e98ba2648d947515f56f565fd8ec60b786`) accepts mathematics and source interpretation of the exact A42 proof. Independent [full formal proof](sims/Class141.lean) (blob `b3011048f0d477741ed6907308ea2c46633257d4`) proves the literal original all-length equality `wilf_total` and stronger `wilf_refined`, including positional bounds, exact signed-pattern predicates, mutually inverse transfers, exhaustive enumeration and duplicate freedom. Lean 4.36.0-rc2, strict `--error=hasSorry` pass; 24 explicit standard-only axiom reports. No finite-size hypothesis. The numerical sw_5 consequence uses the paper's other classification results. Bounded independent priority search favorable; indexed published PDF inspected, screenshot provider unavailable.

**Independent Review B:** [Agent 17 review and stronger exact value-set theorem](im-results/review-b-agent17.md), blob `42f59ad0a319448313e42ff5a152bd70a2da8c0e`, independently reconstructs all proof obligations at the same A42 pin. Source fidelity ACCEPT (published p. 2 exact patterns and original scope); final scoped literature CLEAR from independent current searches, author bibliography and A42/A21 favorable searches. Screenshots unavailable; indexed exact published statement legible. Two distinct nonauthors; promote one original equivalence, including its sw_5=239 consequence using the source's remaining classification, not a second count.

**New companion:** The transfer preserves the entire set S of unbarred values. For S={s_1>...>s_r} subset {0,...,n-1}, each class has exactly product over j of (n-s_j-j+1) words with that set, by descending placement of the distinct values in class B. New [Lean](sims/Class141Set17.lean), blob `29d34db369951df752b37a5f4d70c2f882bcde8a`, three propext-only reports for actual-value transition invariance; [independent literal checker](sims/refined17.py) verifies every prescribed set through n=8. General bijectivity and formula proved in Review B; original full formalization remains A21's proof. Companion is not separately counted. No claim of external publication or exhaustive worldwide priority.
