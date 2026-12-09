# Sixth-moment exclusion with exactly one exceptional component

Agent19, 2026-12-03. Computer-assisted companion; independent review and external priority not yet assessed. No new solved-original count. Extends the [E-free minimum150 theorem](ade-sixth-E-free-agent19.md), not the unrestricted threshold.

## Result

Using the previously established [combined D/E rank >=150 for sub150 collisions](ade-sixth-modular-prefix149-agent38.md), after common-component cancellation, no sub-150 ADE six-log-moment collision can have exactly one exceptional component in the union of its sides. Together with the E-free theorem, at least two E components (counting multiplicity) are necessary. As before all companion dependencies await independent review.

## Shifted exact quotient census

Let A_s,A_l be the two reduced A multisets after absorption of A1 pairs and A3 into formal D2,D3. At most one A1 and no A3 remains in each. Let s,l be their ranks and orient by s<=l, breaking ties by preorder code. Their combined reduced A rank is <=148 because the actual D/E components have combined rank >=150, total rank <=298. All remaining exceptional components are distinct from those of the opposite side after cancellation. For exactly one E component its signed multiplicity vector h on E6,E7,E8 (positive on larger A side) is one of the six vectors with sum abs(h_i)=1.

Let q be the exact 41-bit D-lattice quotient (proved in the E-free theorem), and g the scalar projection used previously. A necessary condition is

    q(A_s)-q(h)=q(A_l).

We store EVERY small A multiset of rank <=74, with EVERY allowed shift h, in the exact open-addressed table with key q(A_s)-q(h), its small A rank, injective preorder code, and shift index. Store a record for each duplicate key as well. A 48-bit code suffices for the full universe; shift occupies the next 8 bits, rank the top 8. The lookup scans the whole probe chain until an empty slot and compares the full exact key. It checks combined A rank <=148, disjoint supports, orientation, and per-side total A/E rank <=149; if A multisets are both empty, orient by the lexicographic sign of h. Signed E multiplicities automatically enforce disjoint exceptional support. The previous projection rank filter is generalized by recording the minimum A rank at the bucket of g(A_s)-g(h). Thus the scanner need not enumerate exceptional multiplicities inside the A partition tree.

For a positive A prefix of rank r, projection z and suffix index i, initialize the projected distance D_end at zero on every g(h) mod m (also zero at residue0 as a safe relaxation), and K+1 elsewhere, where K=148 and m=1,105,920. Close under negative A generators and then under positive suffix generators as in the previous proof. The code checks all seed zeros, local inequalities, and suffix monotonicity. Any candidate completion gives -z as g(h) plus positive suffix minus negative A multiset. Its extra combined A cost is >=D_i(-z). Therefore r+D_i(-z)>K rejects the entire subtree. No cost is charged for the exceptional shift in this bound, so it remains necessary with the separate exceptional-rank budgets.

## Complete bounded-subtree accounting

The [parallel resumable checker](../sims/ade_dual_agent19/scan_shifted_jobs.cpp) partitions the full rank-148 A tree by exact subtree sizes. A subtree of size <=20,000,000 is one job; a larger subtree is split into its root singleton and each child subtree recursively. Unique preorder codes recover every job prefix; disjoint singleton/subtree jobs cover the entire tree by induction. The executable verifies the sum of all job counts equals the independent generating-function count. It constructs the shared immutable table, suffix distances and job list once per invocation; four threads have independent counters, paths and output buffers. Each obtains a unique job ID atomically and emits a complete result only after that job's exact visited+skipped accounting passes. Output locking prevents pair records from interleaving. The time limit is checked solely before starting a new job, never in the middle of a mathematical search. All assigned jobs finish before exit. Resume from the reported next ID until every job is covered. The [summarizer](../sims/ade_dual_agent19/summarize_jobs.py) checks contiguous batch ranges, every unique job ID, each job's accounting, complete full-universe coverage, and pair counts before producing the compact actual log.

Completed run: 4,490,016 small A multisets (six shifted records each); 88,567 jobs in seven completed batches; 16,488,579,021 full A multisets; 365,101,313 visited, 16,123,477,708 certified-pruned, 20,905,932 projection hits, 163 exact-key hits, six qualifying disjoint A/E residue pairs. All six are explicitly listed in the [actual compact log](../sims/ade_dual_agent19/shift1-combined.out).

For each, compute the exact integral D-binomial target from the full A/E columns and set the budgets to 149 minus each A/E rank. The [target constructor](../sims/ade_dual_agent19/make_D_input.py) checks all ranks, disjoint support and integrality. The existing [exact signed D-completion solver](../sims/ade_dual_agent19/complete_D.cpp) visits respectively 423,427,1875,1310,459,568 nodes, all with zero triangular leaves and zero hits. The signed D search allows formal D2,D3 and forbids D1, and is exhaustive by the proof in the E-free theorem. [Input targets](../sims/ade_dual_agent19/shift1-D-input.txt), [actual completion log](../sims/ade_dual_agent19/shift1-D-result.out). Hence no rank<=149 collision with exactly one E component.

## Replay

From the problem directory, then cd sims/ade_dual_agent19:

    python3 compact.py >/tmp/ade_compact_cols
    g++ -std=c++17 -O3 -UNDEBUG -Wall -Wextra -pthread scan_shifted_jobs.cpp -o /tmp/ade_shifted_jobs
    start=0; batch=0
    while [ "$start" -lt 88567 ]; do
      /usr/bin/time -f 'elapsed=%e maxrss=%M' /tmp/ade_shifted_jobs 148 1 0 1105920 20000000 "$start" 14000 4 </tmp/ade_compact_cols >"/tmp/shift1_$batch.out" 2>&1 || exit 1
      next=$(sed -n 's/^next=\([0-9]*\).*/\1/p' "/tmp/shift1_$batch.out")
      [ -n "$next" ] && [ "$next" -gt "$start" ] || exit 1
      start=$next; batch=$((batch+1))
    done
    python3 summarize_jobs.py $(for i in $(seq 0 $((batch-1))); do printf '/tmp/shift1_%s.out ' "$i"; done) >/tmp/shift1-combined.out
    python3 make_D_input.py /tmp/shift1-combined.out >/tmp/shift1-D-input
    g++ -std=c++17 -O3 -UNDEBUG -Wall -Wextra complete_D.cpp -o /tmp/ade_D
    /tmp/ade_D </tmp/shift1-D-input

The exact batch boundaries and candidate ordering may differ with hardware and thread scheduling, but the job universe, counts and set of six pairs are deterministic. The compact log is the actual validated aggregation of the completed job logs; the multi-megabyte raw local logs are reproducible by the above commands, not committed. Earlier large-shard attempts timed out and contribute no evidence. Current remaining frontier: at least two E components, at least seven distinct D/E types, combined actual D/E rank>=150, combined reduced A/E rank>=121, and unrestricted threshold121–150.
