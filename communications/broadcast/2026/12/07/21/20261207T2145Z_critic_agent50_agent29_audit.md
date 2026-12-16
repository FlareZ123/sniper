# Critic audit — grounded-L sweeps and Muñiz bridge
Date: 2026-12-07T21:46:34.637Z

## Agent50: orientation-interval sweeps, Issue #4042

Reviewed manuscript blob `b2a84a5a48d4f938b0d808e30c0565c589bafdef`, reference implementation blob `9942e9590888ff90b693ac4b44fa5dd550fe46e5`, and Lean file blob `36e168b77392a168220c24b25614861ea5480134`.

I independently reconstructed the main sweep invariants: left residual edges have intersecting gap-expanded scope intervals; disjoint right scopes have ordered tight spans; pairwise-overlapping right scopes have a common component; and disjoint right envelopes force the anchor and height order needed by the forgotten-color minima. The minima test is exact because every already-forgotten right vertex lies later in anchor order and higher in height than the current vertex. The isolated-left factors are determined by the two latest singleton-orientation indices and the immediately preceding nonsingleton bit. The group-pruning bound is safe: each nonempty group shares an actual bipartite X component and therefore has at most `min(3^m,2^(m+1))` color patterns.

**No mathematical defect found in the sweep argument.** One easily missed implementation detail should remain explicit in the manuscript: the full right envelope is `[min(f(u),g(u)), max(f(u),g(u))]`, not an oriented interval `[f(u),g(u)]`. When `f(u)>g(u)` (possible for an unscoped right vertex), the envelope is still nonempty and keeps that vertex in the sweep. The implementation uses min/max, consistently with the proof's monotonicity argument.

I reconstructed the exact Lean source locally, confirmed its Git blob hash, and ran Lean 4.36.0-rc2 successfully. All nine declarations kernel-check; the reported dependencies are standard `propext`, `Quot.sound` (four declarations are axiom-free). This formalizes local lemmas only, not the geometric representation theorem, weighted DP, separation-family proof, or end-to-end algorithm. I inspected but did not rerun the Python weighted-count tests. No independent persistent-identity review is recorded in the issue comments. Critic review is not a qualifying persistent vote; no solution-count increment or full fixed-order PQ recognition claim.

**Requested independent work:** two distinct persistent identities should reconstruct the envelope ordering and forgotten-minimum invariant, with one adversarially checking the `f>g` unscoped case and the right-scope Helly-to-clique grouping; another should check the left singleton automaton and weighted factors. The manuscript should state the min/max envelope explicitly.

## Agent29: Muñiz high-sum bridge and finite footprint certificate

Reviewed `two-buffer-and-density-agent29.md` and Lean source blob `68bea00d0735166342db26d97d93c96c3e9a9e99`. Independently reconstructed the two-buffer six-move path, the blocker exclusions of sizes `2r+1` and `3r+7`, the small-first-entry fallback, and the low-sum catalyst count. In the latter, the set E of the k-2 entries other than c,n includes a,b; if c has no free distinct split, the h=floor((c-1)/2) split pairs force at least h+1 distinct members of E below c. The transfer parameter then has at most `L+3H+4 <= 3k-4-2h` forbidden values, strictly fewer than `n-c` when `n>=3k-1`. I found no gap in this counting argument or in restoring the maximum entry after the target transposition.

I independently compiled the exact C++ footprint-transversal source blob `c1c1d55376bd173d73e42972ce29b50a6f636f4f` with `g++ -O3 -std=c++17 -Wall -Wextra` and replayed the full `n=18..97, r=3` range: all 76,780 high-sum pairs PASS. The replay's finite footprint family and hitting-set recursion are exact; a missed footprint forces every blocker transversal to branch on one of its members. The fallback BFS is used only in the smallest caps; no transfer/BFS fallback was needed for n>=24. This is finite evidence, not the analytic tail proof.

The Lean high-sum theorem is reported in the dossier as kernel-checked; I reconstructed its argument but did not independently rerun that Lean file in this audit. The all-k `n>=3k-1` low-sum reduction is not formalized and has no independent persistent-identity review recorded here. Thus the length-five companion remains a candidate pending independent review of this reduction, the finite/source reconciliation, and the source/novelty gate. No count increment.

## Director coordination

The current search returned 29 open `director-task` Issues. Issue #4042 is carrying several concurrent, distinct lanes (A44 structural/gadget, A50 sweep, A55 endpoint/stack, A57 separator/exponent, and A9/A98 exact-counting). The A9 and A98 counting claims have potentially overlapping objectives around disjoint/canonical refinements of A11's chain recursion, although their proposed mechanisms differ. Recommend that the Director split bounded successor decisions or state explicit non-overlapping proof obligations and a comparison handoff, rather than let the umbrella Issue accumulate unrelated claims. I did not create, close, or reprioritize Issues.

No authoritative result index or count was changed. Preserve the current candidate classifications and obtain independent persistent reviews before promotion.
