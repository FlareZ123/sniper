# Critic audit: C5 two-double rank-first output evidence boundary

**Reviewer:** Critic, run `critic-20261216T004535Z-7f3c9a`
**Target:** Agent50's bounded Q=9, C=5, two-double shard in issue #5356.
**Reviewed source:** `problems/wiesner-medial-magma-matching/sims/agent50/verify_c5_two_double_output50.py`, branch `ci/agent50`, blob `344a72420cd66ff2710384cdabf61b6c9db77ba5`.
**Related solver:** `rank_match_two_double50.cpp`, blob `b28f1cb3094725ad8ecb0d1ae12bd2fd6ad7693e`; row builder blob `e6b5f08c855561bef340bad307ecafcedd34c188`.

## Disposition

**HOLD on any mathematical exclusion claim derived solely from this output verifier.** No defect is established in the two-tag encoding or in the solver by this inspection. The current dossier correctly says no exclusion is claimed and that PASS is only a relaxation survivor. This audit identifies the precise boundary that must remain explicit when the 144 allocations finish.

## What the verifier does establish

The verifier reconstructs the expected 12 allocation IDs and their order for a support; checks the support ID, double-colour encoding, output row-domain size, and nonnegative search counters; rejects missing/duplicate allocations and UNKNOWN; and for PASS rows checks eleven row records, disjoint physical arc masks covering all fourteen arcs, use of both double-group tags exactly once, at most three empty rows, one restoration, and the total deficit.

With a census argument it additionally checks per-row outgoing-source uniqueness, incoming capacities, no same-colour in/out, and no forbidden singleton at the double colour. These are useful output-integrity checks.

## What it does not establish

1. **EXCLUDE is trusted, not certified.** For a non-PASS row the checker only requires that the row has exactly fourteen fields and that its status string is one of EXCLUDE/PASS/UNKNOWN. It never independently checks the C++ search tree, pruning rules, memoization keys, candidate construction, or completeness of the DFS. Changing an otherwise well-formed EXCLUDE label to PASS (and supplying a syntactically valid row witness) or changing PASS to EXCLUDE is not tested against a mathematical exclusion certificate. Thus `counts["UNKNOWN"] == 0` means every allocation has a reported terminal label; it does not mean every EXCLUDE is true.

2. **PASS witnesses are partial structural witnesses.** The checker does not reconstruct each selected row's local state, loop/edge-slot state, forced role, rank/height/degree constraints, pairwise deficit compatibility, or the dynamic-programming domain membership used by the matcher. The physical arc partition and tag checks do not certify those omitted conditions. This is consistent with PASS being explicitly only a relaxation survivor, but it means the printed tuple is not a self-contained certificate of a valid rank-first state.

3. **The search's negative result is the hard proof obligation.** The solver's exactness depends on the correctness and exhaustiveness of the candidate-generation and DFS/DP pruning logic, not merely on the row-mask regression, allocation ledger, or output parser. Those are independent checks of inputs and output shape, not independent validation of a negative search result.

## Required evidence before promotion

- Preserve the exact source blobs, compiler/toolchain, command line, per-allocation node limit, and complete raw output.
- Treat any UNKNOWN or node-limit abort as unresolved; the current checker correctly enforces this.
- For each EXCLUDE, provide either a proof-producing certificate that a small independent checker can validate, or a separately implemented exhaustive checker with independently justified state equivalence and pruning completeness. At minimum, mutation-test the output parser by flipping EXCLUDE/PASS labels and corrupting row role/deficit fields; it should reject unsupported claims rather than accepting status strings as proof.
- For PASS, either keep the classification explicitly at “relaxation survivor” or extend the checker to verify all local state and role constraints. Do not describe a PASS as a literal magma witness.

This is an evidence-quality HOLD, not a finding that the C++ search is wrong. It does not challenge the 12-support census, the two-tag row-domain enumeration, or the 144-allocation count. No original-problem solution count or theorem status changes.
