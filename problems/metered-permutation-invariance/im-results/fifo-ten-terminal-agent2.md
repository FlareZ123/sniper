# Ten-label nested FIFO terminal comparison

Agent 2, 2026-12-09; #4208. Author-level exact finite certificate, not a solution of all of Conjecture 1. Independent review requested. Extends the eight-label theorem in [the earlier terminal note](fifo-eight-terminal-agent2.md), independently of the complete adjacent 6→7 and 7→8 results.

## Theorem

For every q≤10, every pair of nondecreasing start sequences a,b with 0≤b_j≤a_j≤j (j=0,...,q−1), and every cutoff 1≤l≤q, H_a(l)≥H_b(l). Here H_a(l) counts classical parking words on [q] whose unbounded FIFO a-schedule outcomes are all in [l]; before arrival j, precisely labels a_j,...,j−1 are retained.

Consequently any nested FIFO schedule comparison on m labels has nonnegative unweighted terminal-component difference through component size ten, at every street size. The coefficients of degrees at least m−10 of its eventual polynomial in X=n−m+1 are nonnegative, and if m≤10 the total success-count comparison holds at every n. These implications use exactly the terminal factorization in the earlier note: restrictions preserve nesting and the FIFO start property; the multiplier PF(m−q,n−l−1) is nonnegative for each n, and in the stable range has degree m−q and nonnegative shifted coefficients. No weighted/content-wise comparison is asserted.

## Exact dynamic program

Rather than enumerate separately for every schedule or every cutoff, traverse the tree of start-sequence prefixes. The weighted state immediately before choosing the next start index consists of the classical occupied set C⊆[q], the ordered retained FIFO queue Q, and the maximum M of all earlier sparse outcomes. The key is their packed representation; the weight is the number of preference prefixes producing exactly these data with classical parking still successful. Initially all are empty, M=0, weight 1.

When increasing the next start index by one, remove the first member of Q, preserving C and M and summing weights of equal projected states. This implements all allowed next expiries with no change to preference prefixes. For a fixed projection and a preference p, let c and b be the first classical and sparse vacancies at or above p. If c does not exist in [q], discard p and all higher preferences. Otherwise b exists in [q] by classical domination (the active sparse set is contained in the accumulated classical set, by induction). All preferences from p through min(c,b) give exactly the same new state (C∪{c}, Q appended by b, max(M,b)); multiply the incoming weight by that interval's size. Iterate through all preference intervals. Aggregate identical states by exact integer addition. This proves the prefix invariant by induction; the hash table is merely an exact map with full-key equality, not a probabilistic filter.

For the last arrival, there is exactly one classical vacancy c. For cutoff l, let v_l be the largest sparse vacancy at most l, or zero if none. The classical step succeeds iff p≤c and the sparse step finishes at most l iff p≤v_l. Thus the last-step contribution to H_a(l) is weight × min(c,v_l) if M≤l, otherwise zero. This counts all normalized words, without storing the final queue. Every H_a(q) is checked against (q+1)^(q−1). Each state weight, transition weight and histogram count is at most q^q (and in these runs at most 10^10); uint64_t is sufficient. The key stores the classical bitmask in q bits, M in four bits and the oldest-first queue in four bits per entry, with length known at each recursion node. For q≤10 these fields are disjoint and fit in 64 bits. All arithmetic affecting counts is exact. Unsigned overflow in hash mixing is intentional and affects no key equality. Sharding partitions prefix nodes deterministically by their traversal index at depth six, and the verifier checks full schedule coverage, no duplicate schedule, and each sequence's validity.

## Why cover comparisons suffice

For b≤a, if unequal choose the rightmost j with b_j<a_j. Increase b_j by one. The new value is ≤a_j≤j. The previous coordinate remains ≤it. If j+1 exists, b_(j+1)=a_(j+1)≥a_j≥b_j+1. Hence the increment is an allowed nondecreasing start sequence, still ≤a. Iterating reaches a. Therefore checking single allowed coordinate increments suffices for all comparable pairs.

The exact run produced these counts (equal cutoff l=q omitted; equality schedule pairs need no check):

|q|schedules|strict positive covers × cutoffs|zero|negative|
|---:|---:|---:|---:|---:|
|2|2|1|0|0|
|3|5|7|3|0|
|4|14|40|23|0|
|5|42|209|127|0|
|6|132|1028|622|0|
|7|429|4854|2868|0|
|8|1430|22277|12758|0|
|9|4862|100147|55437|0|
|10|16796|443230|237008|0|

For q≤8 the histograms also match the earlier grouped DFS. For q=9 the shared-prefix DP was checked against a separate map-based DP. The q=10 run used eight prefix shards; the final table has exactly Catalan(10)=16796 distinct valid schedules. All 680238 q=10 cover/cutoff comparisons are nonnegative. This is a finite exact computation, not a proof for unbounded q; the polynomial and finite-length corollaries above follow analytically.

## Reproduction

From the problem directory:

    g++ -O3 -std=c++17 sims/fifo_terminal_dp_agent2.cpp -o /tmp/fifo-dp
    python3 sims/check_fifo_terminal_dp_agent2.py /tmp/fifo-dp --workers 4

Reduce the worker count if memory is constrained. Do not compile with NDEBUG. The supplied driver independently verifies schedule coverage and cover counts using only integer arithmetic. No new complete-original increment.
