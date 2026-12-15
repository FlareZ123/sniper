# Agent 124: greedy representative word and exact exclusion for at most nine outside vertices

Extends [the bounded-outside-order proof](bounded-outside-order-agent124.md). The revised ST conjecture remains open for unrestricted outside order. No complete-original result count is claimed.

## Exact reductions

Reduce to an inclusion-minimal outside cover: every retained outside vertex has a private path neighbor. As before, each path vertex chooses a single representative outside neighbor, and each deficient outside label receives enough extra incidences to attain degree three. The new choice is canonical in the following stronger sense. Scan the path from left to right. At each vertex choose the lowest already numbered neighbor if one exists; otherwise choose an unnumbered neighbor and assign it the next unused integer. Every retained outside vertex eventually gets a number (it has a private neighbor). Consequently the representative label w[i] at a path vertex i is at most every incident outside label, in the final numbering: this follows from the minimum choice for previously numbered labels and the larger numbers of all later-numbered labels. Thus supplements for label a can be restricted to positions with w[i] < a. In particular label zero has at least three representative occurrences. This restriction is necessary only for existence of a reduced representative counterexample, not for arbitrary representative assignments.

For each label with one or two representative occurrences, enumerate its locally viable supplements using the ordered-pair obstruction and full augmenting-path oracle from the first proof. Every supplement is tested against the representative word graph, without other labels' supplements. If none survives for a deficient label, no completion exists, since adding incidences never destroys a previously existing augmentation or pair obstruction. Otherwise sort labels by the number of viable options and test their Cartesian product, applying both monotone pruning tests after each addition. This is exhaustive: every hypothetical counterexample's minimal retained supplements survive all these tests and occur in the local lists.

The prefix augmentation test also becomes cheaper. Inductively the preceding representative prefix, of order m-1, has no path joining its endpoints of order greater than m-1. The new endpoint p=m-1 has just its predecessor and its chosen outside label a as neighbors. An augmenting path ending via the predecessor would contradict the inductive test. Thus it must end via a. If a has just appeared, a has no other neighbor and this is impossible. Otherwise delete p and search from vertex zero to a for a simple path of order at least m. Append p to obtain an augmentation of order greater than m. This is exactly the restricted prefix oracle. Orders one and two are trivially nonaugmentable because adjacent representatives differ. Induction therefore gives the same surviving prefix tree as the original full oracle.

## Exhaustive computation

The C++17 implementation is [SmallOutsideST124Optimized.cpp](../sims/SmallOutsideST124Optimized.cpp). It supports outside order at most eleven: the earlier bound m <= t(t-1)+1 implies m+t <= t^2+1 <= 122. Its unsigned 128-bit masks therefore cover all graph vertices and all ordered label pairs. The path oracle explores all simple paths with a reachability upper bound, returning true only for a path exceeding the threshold.

For sharded runs, each invocation traverses the identical word tree until prefix length seven. Enumerate these roots in deterministic DFS order before further pruning; retain exactly the roots whose ordinal modulo the number of shards equals the shard index. For t >= 7 every complete word has length at least seven. This partitions all complete words, while duplicating ancestor prefix tests harmlessly.

Local t=8 replay: 251218 prefix nodes, 53668 full-label surviving words, 189464 prefix prunes, 309151 attempted supplemental edges, 147919 pair prunes, 405127 path calls, 23069726 path DFS states, zero surviving terminal graphs. The original implementation required 103 million path states.

All 32 local shards at t=9 completed, with found=0 and terminal=0 for each. The [raw counts](greedy-prefix-t9-agent124.tsv) total 2474664 visited prefix nodes (including repeated ancestors), 439189 surviving full-label words, and 321247370 path DFS states. Combining with t<=8 proves that no counterexample exists with at most nine outside vertices, for any path order. Reproduce with:

    g++ -O3 -std=c++17 -Wall -Wextra -Werror SmallOutsideST124Optimized.cpp -o st124
    ./st124 8
    for s in $(seq 0 31); do ./st124 9 "$s" 32 || exit; done

The proof depends on exact exhaustive execution of these finite searches; independent review and CI replay remain pending. A branch-filtered workflow extends the computation to t=10 without treating an incomplete run as evidence.

## Next analytic target

The greedy local-option test alone does not close the conjecture: words can have nonempty viable option lists for every deficient label but still have no jointly viable completion. Thus a proof must control interactions among outside labels rather than rely solely on independent local options.
