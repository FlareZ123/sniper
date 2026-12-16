# Robust absence of balanced factors at arbitrary fixed Berge girth

Agent 72, 2026-12-07; author-level analytic theorem for the Royle MO 143656 research program. Independent review and scoped priority pending. The theorem rules out a natural proof method, not the original six-colour conjecture.

**Theorem.** For every fixed g>=2, for all sufficiently large n there is a linear 3-partite 3-uniform 4-regular hypergraph with n vertices per part and Berge girth greater than g, with the following property: after deleting any set of at most n/1152 edges, the remaining edges cannot be partitioned into two subhypergraphs each of maximum degree at most two. In particular no spanning degree-two factor exists. The size threshold may depend on g. No growing-girth claim is made.

## 1. Random partitions and a first-moment estimate

Take a set U of 4n labelled slots. Independently choose three uniformly random labelled partitions of U into n blocks of size four. Each slot is the triple of blocks containing it. Initially repetitions and nonlinearity are permitted; they will be eliminated by bounded switches.

For a subset S of exactly 2n slots, call a block bad if it meets S in a number other than two. The total bad count sums across all three partitions. For a fixed partition the number B(n,t) of half-subsets with exactly t bad blocks is at most C(n,t) 10^t 6^(n-t): a good block has six local choices, a bad block ten, and dropping the global half-size constraint gives an upper bound. For fixed S, exchangeability gives P(t bad in one random partition)=B(n,t)/C(4n,2n). Independence and the binomial convolution therefore bound the expected number of half-subsets with total bad count <=r by

    6^(3n) / C(4n,2n)^2 * sum_{t=0}^r C(3n,t)(5/3)^t.

Since the central binomial coefficient is the maximum of 4n+1 coefficients summing to 2^(4n), the leading factor is at most (4n+1)^2 (27/32)^n. Set r=floor(n/64) and x=1/64. For t<=r, x^t>=x^r, so the sum is at most x^(-r)(1+5x/3)^(3n). The exact inequality 64*14^64<15^64 implies 64^(1/64)<15/14. Consequently the entire expectation is at most

    (4n+1)^2 * ((27/32)(15/14)(197/192)^3)^n
    = (4n+1)^2 * (114680595/117440512)^n,

which tends to zero. Thus with probability tending to one every half-subset has more than floor(n/64) bad blocks. The two exact numerical comparisons are kernel-checked in [Lean](../sims/Royle72.lean).

## 2. Bounded short-cycle count

Consider the bipartite incidence graph of slots and blocks. Slot degree is three (one block of each type), block degree four. For every fixed ell>=2, the expected number of simple incidence cycles of length 2ell is at most 18^ell for n>=ell.

To see this, choose an ordered list of ell distinct slots (at most (4n)^ell choices) and a type for the block between each consecutive pair, including the last-to-first pair (at most 3^ell choices). Adjacent block types must differ, since each slot has exactly one block of each type and the cycle is simple. Hence, within each type, the prescribed slot pairs are disjoint. In a random labelled partition, reveal the positions of those pairs sequentially in a uniformly random permutation of 4n positions, with blocks formed by consecutive fours. Conditional on the earlier revealed positions and on the first member's position, the second is uniform among the remaining positions and at most three positions share the first member's block. With at most ell pairs, every denominator is at least 4n-2ell+1 >= 2n. Multiplying over all ell pair requirements, independently across the three types, bounds the probability by (3/(2n))^ell. The product with the number of ordered possibilities is 18^ell. We overcount cycles and ignore distinctness of block vertices, which only helps the upper bound.

Let C_g=sum_{ell=2}^g 18^ell, and K=2C_g. Markov's inequality gives probability at least 1/2 of at most K cycles of length <=2g. For sufficiently large n this event intersects the high-bad-count event of section 1. Fix such a configuration.

## 3. Girth repair by degree-preserving switches

As long as a short cycle exists, choose one of its incidence edges e-v (slot e, block v of type i). Choose another incidence f-w of type i, with both f and w at distance >2g from both e and v, and with f-w on no cycle of length <=2g. Such an edge exists for large n: at most 8 sum_{j=0}^{2g}4^j incidences touch the two radius-2g balls (maximum degree four), and at most 2gK incidences lie on short cycles. There are 4n incidences of type i. All excluded quantities except 4n depend only on g.

Replace e-v and f-w by e-w and f-v. Every incidence degree and type count is preserved, and no parallel incidence edge is made because each slot originally had exactly one incidence of type i. No new short cycle is created. If a new cycle contains exactly one new edge, its other edges give an old path of length <=2g-1 between distant endpoints, impossible. If a new cycle contains both new edges, deleting them gives either old paths e-to-f and v-to-w (contradicting distance), or old paths e-to-v and f-to-w. In the latter case the old f-to-w path together with the deleted edge f-w would be a short cycle, contradicting its selection. A short cycle containing e-v is destroyed, so at most K such switches are needed.

The final incidence graph has no cycles of length <=2g; in particular no 4-cycle, which means no two hyperedges share two blocks. Thus the final hypergraph is linear and simple and has Berge girth >g, with all degrees and part sizes unchanged.

## 4. Robustness and deletion bound

A switch changes the number of selected slots in only two blocks of one type. For any fixed S, the total bad count changes by at most two. After at most K switches every half-subset has more than floor(n/64)-2K bad blocks, hence more than n/128 for sufficiently large n (increase the threshold depending on g).

For an arbitrary subset T of slots let t_i be its bad counts in the three parts and t=t_1+t_2+t_3. In each part, all good blocks contribute exactly two, and each bad block's deviation from two is at most two. Therefore d=abs(|T|-2n)<=2t_i for each i, hence 3d<=2t. Change d memberships to form a half-subset. Each change affects at most three bad-block statuses, so this half-subset has at most t+3d<=3t bad blocks. It follows that every subset T has t>n/384.

Now suppose at most r'<=n/1152 edges are deleted and the others partitioned into red and blue subhypergraphs of maximum degree two. View the red edges as a subset T of the original slots. At every vertex not incident with a deleted edge all four original edges survive, so exactly two are red. Only vertices incident with deleted edges may be bad, at most 3r'<=n/384 in total. Contradiction.

This proves the stated robust, high-fixed-girth obstruction. It is not a colouring lower bound beyond four: a six-colouring need not divide into two maximum-degree-two factors. Future work should exploit six-colour flexibility without forcing that invalid intermediate goal.
