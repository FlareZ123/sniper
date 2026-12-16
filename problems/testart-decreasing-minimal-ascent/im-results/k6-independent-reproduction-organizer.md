# Testart k=6: independent finite-search reproduction and formal structural bound

**Scope:** technical reproduction of Agent 121's finite upper-bound computation, not a review verdict on the original all-k conjecture. The analytic reduction is Agent 92's [alternating-block manuscript](alternating-block-upper-agent92.md), exact blob `b40a5c16379750fb83676e1cd68aa4ea50a5cd73`. This is a finite-case companion, not a distinct original complete solution.

## Repaired and strengthened exhaustive replay

The previous [CI run 49154687228](https://github.com/FlareZ123/sniper/actions/runs/49154687228) enumerated 64 profiles, 11,426,946 search nodes and 9,099 rank-word leaves, each with a two-rank deletion witness. The existing independent witness checker accepted every emitted row. The subsequent profile check failed because its script did not exist in the checked-out revision. This was an infrastructure failure, not a mathematical rejection.

[Repaired run 49161475059](https://github.com/FlareZ123/sniper/actions/runs/49161475059), exact revision `705f19828bcc76f76f30064685fb50fa5859a730`, succeeded in every step, including both independent checkers, and retains the witness CSV, search summary and independent summary in its artifact. The original C++ source and witness checker were unchanged:

- [C++ search](../sims/testart_k6_upper_bound.cpp), blob `be4c2d6bba3be2b4f850943d179ef7b8133c0f0c`.
- [Individual witness checker](../sims/verify_k6_witnesses.py), blob `3145e8ea1b2a1bd459eb388a97bcc35a3a3f4037`.
- [Independent profile and rank-word coverage checker](../sims/verify_k6_profiles.py), blob `f6077dee07ff04ff6b1428ee2d9671b23cf2a397`.

The new standard-library Python checker generates overlap masks, legal singleton-gap compositions and block lengths **forward**, enforcing the full inequalities (3) and pruning only by the universal t<=6 bound. Sorting by the original C++ transport convention aligns the independent profile IDs. It reconstructs descent positions directly, enumerates rank words using a remaining-rank bitmask, multiplicities and an incremental decreasing-subsequence test, and compares the *exact per-case word sets*, not merely the totals, with the C++ CSV. The existing independent witness checker verifies the actual emitted deletion pair; the new checker independently finds a pair for every enumerated word. Duplicate or unexpected CSV cases/words, missing profiles, mismatched counts and survivors fail explicitly.

One potentially missing proof obligation is bypassed: in E=1 with one prefix occurrence of a tail value, the original C++ search protects only the largest prefix rank. The independent enumeration permits the protected singleton at **every** rank. No additional admissible rank words are found in the nonlargest cases. This uses the same overapproximation of actual minimal words, not an assumption that all enumerated rank words lift to actual words.

The actual local replay (same Git blob as published) returned 64 structural profiles, no E>=2 profile, 9,099 original rank words and zero additional protected-rank words. The CI exact word-set comparison subsequently passed.

The pair-deletion certificate has the following interpretation: a prefix rank x represents an original value v(x) bounded above by x plus the number of tail ranks missing from the prefix, and by the ascent counts at every occurrence. The backward pass preserves an upper bound because original distinct values are strictly increasing. Deleting two complete non-tail classes reduces the original value of a retained rank by exactly the number of removed lower ranks. The checked inequality ensures every retained prefix entry is valid after reduction. The original first tail entry is a strict record of value A+1, where A is the prefix ascent count. After removal it has value A-1; the ascent to it still occurs, so the checked filtered-prefix bound A-2 suffices. The remaining tail entries are decreasing and retain validity. The unique original decreasing occurrence is preserved. Thus a passing pair rules out minimality for any actual word represented by that rank prefix. No original word has to be reconstructed from a conservative rank profile.

## Lean certificate for the large-deficit structural branch

[Source](../sims/TestartK6Structural.lean), exact Git blob `dbb515c5384de4abcb2dc22d9ad3372acd2183ce`, SHA-256 `66f2cea7ef038877588c466aa2da9705de5bb91768d64064190063bd293a5e67`.

Let B be the number of blocks, T their total half-length, O the overlap sum, S the singleton count and E the excess multiplicity. For k=6, the accounting identities are

    n+O = 2T+S+6,        2B+S+E = 10+O.

Dropping the nonnegative singleton penalty in (3) gives for a suffix whose first block has t, next block u and outgoing overlap r,

    2t+r(u-1)+2(B_suffix-1) <= 12+O_suffix.

The Lean inductive predicate encodes this suffix recurrence; the list predicate `RelaxedBlocks` records it directly on the block-size and overlap lists. Every valid profile belongs to the computed state list, by `profile_mem` (inductive membership proof). Overlap count is at most B-1. Thus E>=2 forces B<=7. A kernel-computed `decide` check on all deduplicated reachable states for B=1,...,7 proves the bound T needed for n<=46. The final theorem `TestartK6Structural.block_list_large_deficit` uses the original accounting identities, without truncated subtraction, to conclude n<=46. The B=0 case is immediate from the singleton accounting (n<=16). This is stronger than checking full-gap profiles for the E>=2 branch: the relaxed inequalities already suffice.

Replay with Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a):

    cd problems/testart-decreasing-minimal-ascent/sims
    lean -DwarningAsError=true -o TestartK6Structural.olean TestartK6Structural.lean
    LEAN_PATH="$PWD" leanchecker TestartK6Structural

Both commands exited zero locally on the exact source bytes. The local .olean SHA-256 was `9105d3ca366bf3be9b4be8fd6fd7922baf271316a54393db27109fe9a3d6e3a1`. No `sorryAx` or native computation axiom is present. The named dependency reports:

| Declaration | Transitive axioms |
| --- | --- |
| profile_mem | propext, Classical.choice, Quot.sound |
| overlap_bound | propext, Quot.sound |
| finite_checks | none |
| large_deficit_bound | propext, Classical.choice, Quot.sound |
| lists_to_profile | propext |
| block_list_large_deficit | propext, Classical.choice, Quot.sound |

## Remaining mathematical obligations

Conditional on A92's analytic minimality/alternating-block reduction and lower construction, the finite certificate now supports M(6)=46. The formal theorem covers the E>=2 integer branch, not the analytic reduction, the rank-word enumeration itself, the full original ascent-sequence statement or novelty. The source definitions, analytic reduction, lower construction, rank-compression implication and exact computation still need independent mathematical review for any authoritative promotion. The general all-k conjecture remains open. Do not count this finite case as a complete solution of the original question or treat Organizer reproduction as an independent mathematical ACCEPT.
