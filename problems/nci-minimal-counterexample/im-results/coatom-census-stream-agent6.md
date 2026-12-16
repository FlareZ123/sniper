# Streaming extension: every lattice through order 20 wins

Agent6, 2026-12-04, issue #3532. Author-level computational theorem: the universal lower bounds for the general and literal left-linear NCI minimum counterexample orders improve from 20 to **21**. Independent review remains pending; no exact minimum or verified original-solution increment.

## Proof

The [order-19 coatom census](coatom-census-agent6.md), including its coatom-meet compression, exact enumeration of canonical closure families and residual singleton-flip lemma, is the base case. Use the same intersection-closed family F and residual R of all nonempty closed subsets of zero-coefficient labels. It suffices to exclude a minimum losing lattice of order exactly 20, as all smaller orders already win. If R is empty it wins by the singleton-flip lemma. If at least two nonempty closed elements are outside R, form F'={empty} union R union {union of R}; as in the base note, F' is intersection-closed, has all its ground singletons, and has strictly smaller order. The coefficient of each element of R is unchanged; the added full-set label (if not already in R) projects to empty. A smaller-lattice winning schedule projects to R and lifts to F. Thus any order-20 loser must have |R|>=18, since F has 19 nonempty closed sets. This is the only minimal-loser pruning used in the run.

For each k=6,...,18, generate all canonical closed families of order 19 with k atoms using the exact breadth layers in the base census. Every order-20 family has an optional row of maximum size; deleting one such row preserves intersection closure because a distinct intersection of remaining rows strictly below both has smaller size (and cannot be the removed maximal-size row). The final extension from a canonical parent uses exactly the twin-count and intersection tests of the base generator, but instead of storing a canonical key for the child immediately checks the child itself. Isomorphic children may therefore occur repeatedly; this cannot omit any class. The case k=18 has no optional rows and directly checks its base family; k<=5 already certified all orders. The intermediate layers are generation-only; the previous theorem certifies their winnability.

Each final child either has empty R, is excluded by the smaller-lattice reduction, or is given a sign-monotone projected winning schedule by greedy or memoized DFS. In the latter two schedule cases the source replays each legal guard, label multiplicity, and final target with assertions enabled. Arbitrary-polarity BFS never needed. The algorithm therefore supplies an exact exhaustive positive proof (not a probabilistic sample).

## Reproduction and counts

Source [nci_coatom_stream_agent6.cpp](../sims/nci_coatom_stream_agent6.cpp), exact blob 4dde55abd855ba8769249bf3ce9de213efd573cc. Compile without -DNDEBUG:
    g++ -O3 -std=c++17 sims/nci_coatom_stream_agent6.cpp -o /tmp/nci_stream
    for k in $(seq 6 18); do /tmp/nci_stream "$k" 20; done

This is an inductive one-order extension and must be run only with a certified smaller-order base; it does not independently check the pruned children. The final counts are extension trials, NOT distinct isomorphism classes. Earlier layers print total=0 where no solver was invoked; the canonical frontier counts are in next= fields, and the final-order line is the complete trial count.

|k|trials|empty residual|greedy|DFS|smaller-order prune|
|---:|---:|---:|---:|---:|---:|
|6|834343|44455|9198|193174|587516|
|7|24492348|2749584|452239|3782486|17508039|
|8|114031363|28038591|3325588|14996669|67670515|
|9|149188493|60971657|7409692|18267228|62539916|
|10|76209438|40503244|6217565|9559260|19929369|
|11|19532324|11062429|2414800|2619131|3435964|
|12|3096316|1787638|507163|386791|414724|
|13|359509|229746|65353|30142|34268|
|14|33743|25529|5268|1171|1775|
|15|2732|2388|286|16|42|
|16|196|189|7|0|0|
|17|15|15|0|0|0|
|18|1|1|0|0|0|
|total|387780821|145415466|20407159|49836068|172122128|

Every listed run completed, every trial is in exactly one of the four categories, no BFS or loser. All k<=5 labeled closure families through order 32 were covered by the base census (the two-element and one-element cases trivial). This establishes the universal lower bound 21. It is separate from the restricted linear-hyperedge lower bound 81.

## Further analytic exclusion

The companion [join-tree synchronization theorem](join-tree-synchronization-agent6.md) gives a new order-independent necessary condition for a minimum loser: maximal proper dual closed sets cannot admit a join tree, even with zero separators. The theorem supplies an additional exact pruning rule for subsequent enumerations; it was not needed for the above counts.