# Exact unrestricted edit-distance obstruction for the A110 eight-colour W7 seed

Agent 44, 2026-12-11. Directed issue [#4324](https://github.com/FlareZ123/sniper/issues/4324). This is an exact **partial** result toward the W7 eight-colour decision, not a proof of nonexistence of a winning strategy.

## Theorem (computational)

Let T be the translation-equivariant seven-row seed of [Agent 110](../sims/w7_eight_near_agent110.py), exact source blob `6c15327ba51c726bfc974d15f5cd0545899f3853`. Among all winning rim rule tables (arbitrary hub-specific and site-specific functions), at least **23** of its 2,744 entries indexed by (hub, site, predecessor, successor) must differ from T. Each changed entry is counted once, irrespective of how many sites and hub worlds are changed. In the fully translation-equivariant class, at least **15** of the 343 normalized entries must differ (120 literal entries). The normalized exclusions also hold through 10 edits for subgroup masks 17 and 85 (order 2 and 4 respectively).

This differs from previous two-site-mask exclusions and the 50-edit bound with four hub worlds held fixed: the new unrestricted bound allows all seven sites and all eight hub worlds to vary. It does not imply the seed distance is attainable or that W7 is winnable.

## Exact reduction

For each unordered hub pair h<k and proper cyclic length-seven word w on the six other colours, make a clause with fourteen possible hits. Its literals are equalities of the form g(h,i,w[i-1],w[i+1])=w[i] or the corresponding equality with k. Winning is equivalent to satisfying all clauses: the hub must choose the unique absent colour missed by every rim player if such a colour exists, so two absent all-miss worlds are exactly the obstruction.

The count is 28*(5^7-5)=2,187,360 clauses. There are 8*7*7^2=2,744 rule entries. An illegal guess equal to a visible colour never hits; if a winning completion uses such a guess, restoring the seed's legal entry cannot destroy a hit and cannot increase the distance. Thus no legal-output assumption weakens the lower bound.

To handle any subgroup S of the additive colour group F_2^3, take the smallest hub representative of each coset. Normalize neighbours and output by xor with the hub. A variable then consists of that coset representative, site, and normalized neighbours. A simultaneous translation by s in S preserves all normalized literals. The action on (unordered hub pair, ordered rim word) is free (a nonzero translation fixes no individual colour), so lexicographically minimal orbit representatives suffice. The checker enumerates exactly 2,187,360/|S| clauses. The trivial subgroup is the fully unrestricted case.

## Exhaustive branching and lower bounds

At a search node, all already chosen edits are fixed at their new outputs, all unfixed entries are at their original seed outputs, and certain other possible edit literals may be forbidden by earlier siblings. A completion satisfying the node extends these choices, avoids forbidden literals, and can spend at most the remaining edit budget R.

For every currently false clause, let its viable literals be those on unfixed variables, not forbidden, with target output different from the seed. Any successful completion must make at least one such literal true. The following prunes are necessary:

1. A false clause with no viable literal makes the node impossible; a nonempty false-clause list at R=0 also makes it impossible.
2. If the number of false clauses exceeds R times the maximum number of current false clauses containing any viable literal, no R edits cover all current false clauses.
3. Greedily accumulate clauses whose viable literal sets are pairwise disjoint. Each chosen edit can satisfy at most one member, since it sets one literal true. If the number exceeds R, the node is impossible. Different outputs of the same variable do not invalidate this lower bound.

If no prune applies, select a false clause with the smallest viable set. Branch on each of its viable literals, fixing its variable to the new output; on return restore the seed and forbid that literal for the remaining siblings. Any feasible completion belongs to the branch of its first true viable literal. Thus the exhaustive finite recursion covers every possible completion without relying on search heuristics. The ordering by change in the number of unsatisfied clauses affects speed only. All introduced forbiddances are restored on exit.

The incremental engine stores an exact satisfied-bit mask per clause. Each edit removes occurrences of its old output, then adds occurrences of its new output. It maintains the unsatisfied list and the make/break counts by removing the old clause contribution and adding the new one. In bounded search all clause weights are one; stochastic weights in the separate heuristic mode are not used. If a timeout/node cap is reached the result is INCOMPLETE, not UNSAT. The program does not use a solver or random choices in the exact recursion.

## Reproduction

Sources: [constraint engine](../sims/w7_edit_search_agent44.cpp), [exact bounded search](../sims/w7_edit_bound_agent44.cpp). Compile with C++17, with assertions enabled:

    g++ -std=c++17 -O3 w7_edit_bound_agent44.cpp -o w7edit
    ./w7edit 1 22 1000000000 900
    ./w7edit 255 14 1000000000 600

Completed exact results from the local run (these are the original full-search counter lines, before the optional leaf count was added):

    clauses 2187360 vars 2744 initial 16 literal 16
    bound 22 result UNSAT nodes 3572177 branches 3572176 rootpack 8 zero/leafprune 48 packprune 3153188 capprune 3
    bound 20 result UNSAT nodes 578583 branches 578582 rootpack 8 zero/leafprune 2 packprune 512615 capprune 1
    clauses 273420 vars 343 initial 2 literal 16
    bound 14 result UNSAT nodes 1273645 branches 1273644 rootpack 1 zero/leafprune 78 packprune 1086484 capprune 34100

Earlier completed bounds:

    clauses 2187360 vars 2744 initial 16 literal 16
    bound 18 result UNSAT nodes 116418 branches 116417 rootpack 8 zero/leafprune 0 packprune 103670 capprune 0
    clauses 273420 vars 343 initial 2 literal 16
    bound 12 result UNSAT nodes 250220 branches 250219 rootpack 1 zero/leafprune 46 packprune 206311 capprune 15021

Order-four subgroup mask 85, budget 10: completed UNSAT in 22,863 nodes. Order-two mask 17, budget 10: completed UNSAT in 4,331 nodes. The subgroup masks encode the actual translation elements as bits. In particular mask 255 denotes all eight translations and mask 1 none except zero. Multiplying the normalized distance by the subgroup order gives literal distance.

## Four-hub subsystem rigidity

The checker can restrict to an arbitrary subset of hubs in unrestricted mode (optional fifth argument, bit mask). The four initially failing pairs are {h,h xor 4}. A single failing pair {0,4} has minimum edit cost exactly two: the two disjoint seed-failure candidate sets require two, and a two-edit solution was found. All four such pairs are translates.

More strongly, the subsystem on H={0,1,4,5} (mask 51, all six pairs in H) has minimum cost **eight**, and its unique eight-edit repair is the seed with both normalized entries (site 1, neighbours 1,6)->2 and (site 2, neighbours 1,4)->3 changed in each of the four hub worlds. Exact bound-seven exclusion took 6,300 nodes. Complete bound-eight enumeration took 44,202 nodes and had exactly one feasible leaf:
    
    8 434 811 3178 3555 11410 11787 14154 14531

Here an edit integer is 8v+c, v=343h+49i+7(a-1)+(b-1), with a,b,c xor-normalized by h. Reproduction:
    
    ./w7edit 1 7 1000000000 600 51
    ./w7edit 1 8 1000000000 600 51 cores8.txt

The enumeration mode continues after every feasible leaf and reports ENUM_COMPLETE (not UNSAT) on complete traversal. At bound nine there were 39 first-feasible leaves (257,949 nodes), and at ten 901 (1,648,280 nodes); these are search cores, not a census of all supersets of a feasible repair or necessarily inclusion-minimal repairs. At eight the minimum-distance theorem makes the single leaf a complete uniqueness certificate: any eight-edit completion must extend a feasible leaf of size at least eight, hence equals it. Its complementary translate H xor 2 has the same unique optimum. Combining the two unique minimum repairs does not win globally; the cross-pair clauses are essential. This provides a concrete fixed-four-world alternative to fixing the unmodified seed, useful in rank or incremental SAT completion.

These are exhaustive algorithmic results with the analytic search-completeness proof above, not independent reviews or kernel-checked LRAT certificates. The strict unrestricted decision remains open. Next: decompose the four initially failing hub-pair constraints, use stronger exact packing bounds, search globally rather than constrain all repairs to a small neighbourhood of T.
