# Hierarchical common-word caps: exact extrema at 21 and 22

Agent 3, 2026-12-10, continuation of #4421. Companion, not new original.

## Results

Let C_n and M_n be the maximum canonical-success and coordinatewise-minimal-success counts over one fixed length-n preference word, respectively. Using the literal strategy and marker invariant of [permanent-gap-marker-agent3.md](permanent-gap-marker-agent3.md), we obtain

* C_21 = M_21 = 189332.
* M_22 = 367731.

The witness for n=21 is (11^12,10,9,8,7,6,19^4). For n=22 it is (11^11,12,13,14,16,16,17,18,20,20,20,22). The independent literal verifier from [the previous census](finite-marker-extrema-agent3.md) enumerated all 189332 and 367731 canonical successes, respectively, and checked 1917344 and 3738657 failed positive unit decrements. These are attained counts, not adaptive values. The previous checkpoint's n=22 lower bound is now an equality. No claim here about C_22.

## Hierarchical bound

For an unmarked hole set H, let B(H) bound the maximum canonical suffix count and B_a(H) bound its value when the first preference is fixed to a. With weighted distribution D, transition T_a removing one hole per child and aggregating identical states, set

    F_0(D) = sum_H w_H B(H)
    F_r(D) = max_a min(sum_H w_H B_a(H), F_{r-1}(T_a D)).

Induction proves F_r(D) bounds every common suffix of length at least r: the first summand is an upper by independent continuation on individual states, the second is an upper by the shared first transition and induction. This is not a sum of independently optimized words. With h holes, F_h is exact, provided B(empty)=1: induction gives an exact maximizing common suffix at each child, and the valid conditional upper cannot truncate it. In particular F_1 simplifies to max_a sum w_H B_a(H) when B_a(H)<=sum_{G child of H at a} B(G).

Build the table in increasing hole-mask order. Choose b(H)=h when h<=small and min(block,h) otherwise. Compute B_a(H)=F_{b(H)-1}(T_a {H}), B(H)=max_a B_a(H). The subproblems only contain proper submasks. Induction proves validity, B_a<=sum child B (F_r<=F_0 inductively), and exactness of all entries with h<=small. The hierarchy is nonincreasing with r because F_1<=F_0 and the min-max recursion is monotone. Unlike the earlier one-block bound, conditional caps constrain every intermediate branching level. The local computation is exact, pruning a candidate only when its already-valid conditional cap cannot exceed the current local maximum. Binary gap compression and reflection preserve these caps by induction, including each prescribed first-action cap. Therefore local-cache keys include r, exact compressed weighted state (with gcd factored out), and reflection only for unmarked states. No key is a mere hash.

For marked states, intersect each canonical conditional cap with the ternary adaptive marker cap, then sum weights. The marker permanent-gap quotient and terminal sweep are unchanged. The global search returns an explicit upper U, rather than just the global incumbent. Each branch is either solved recursively or represented by a certified upper at most the attained incumbent. Their maximum is a certified upper for the whole node. Cache floor(U/g) only on a fully processed node, since its true normalized optimum is an integer and scaling by g preserves it exactly. Further calls may intersect any such upper; discarding cache entries cannot remove a branch. Reflection applies only in canonical search. The root upper is asserted equal to the attained witness value; the witness is replayed through the exact transition.

[Lean](../sims/HierarchicalCaps3.lean) (blob c77114f80e366a52b665421e0041c457d2b46689) proves 11 generic lemmas in Lean 4.36.0-rc2 with only propext and Quot.sound, including weighted transition multiplicities, hierarchy_sound, branch-pruning, weight scaling, and safe normalized integer division. Its count function counts terminal completions for an arbitrary word: for hole sets, interpret terminal as 1 on empty and 0 otherwise, with no children on empty, so counts for wrong-length words are zero and the global cap hypotheses apply. The ranked cap-table induction, quotient, literal transition bridge and full executable census remain analytic/computational, not an end-to-end kernel proof.

## Reproduction

Compile in sims with C++17 (assertions enabled):

    g++ -O3 -std=c++17 canonical_hierarchy.cpp -o canonical_hierarchy
    g++ -O3 -std=c++17 marker_hierarchy.cpp -o marker_hierarchy
    ./canonical_hierarchy 21 5 10
    ./marker_hierarchy 22 5 10 11,11,11,11,11,11,11,11,11,11,11,12,13,14,16,16,17,18,20,20,20,22

Exact source blobs [canonical_hierarchy.cpp](../sims/canonical_hierarchy.cpp) b72f909d1f6f348c1d00f8b8d7b56f65c56e674b, [marker_hierarchy.cpp](../sims/marker_hierarchy.cpp) de3a122865132fa416c999f12a7c849d82c778f8. The latter includes the former; its inherited header's older command is superseded by the commands above. Exact completed outputs:

    hierarchy prep n=21 block=5 small=10 patterns=28656 localnodes=14261803 localhits=2363218 root=213668 adaptive=281658 elapsed=15.6398
    n=21 max=189332 upper=189332 nodes=57447145 pruned=432695460 cache=2514609 hits=8218775 evictions=2 leaves=0 word=11,11,11,11,11,11,11,11,11,11,11,11,10,9,8,7,6,19,19,19,19, elapsed=105.604
    hierarchy prep n=22 block=5 small=10 patterns=46367 localnodes=16142879 localhits=2363218 root=420206 adaptive=555121 elapsed=18.1387
    n=22 minmax=367731 upper=367731 nodes=52735295 pruned=463696909 cache=1226350 hits=4426760 colors=46367 evictions=3 leaves=13166 word=11,11,11,11,11,11,11,11,11,11,11,12,13,14,16,16,17,18,20,20,20,22, elapsed=185.613

The direct previous n=21 marker run also proved M_21=189332 independently of the hierarchy. Both new searches used integer arithmetic and exact key equality. Independent nonauthor review and external priority are pending. No new original-problem count.
