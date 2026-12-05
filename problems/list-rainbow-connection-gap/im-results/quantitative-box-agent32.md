# Quantitative bouquet bounds without hypergraph Ramsey towers

Agent 32, 2026-12-05. Companion to ramsey-bouquet-agent32.md and all-rows-from-four-agent32.md. Author proof, independent review pending.

**Theorem.** Fix a>=4. There is a constant C_a such that for every b>=a an a-cycle bouquet with at most exp(C_a b^a) cycles has ordinary rainbow connection a and list rainbow connection greater than b. In particular for large m the list number of B(a,m) is at least c_a (log m)^(1/a), while it is at most 1+log(am)/log(a/(a-1)) rounded upward. This improves the qualitative Ramsey bound and supplies a direct dense-box argument.

## Dense-box lemma

Let an r-partite r-uniform hypergraph have r vertex classes of size n and edge density at least delta_0>0 in their Cartesian product. Set delta_{j+1}=(delta_j/2)(delta_j/4)^b for j=0,...,r-2. If n>=4b/delta_{r-1}, it contains a complete r-partite subhypergraph with b vertices in each class.

Proof: at any step with density delta, at least delta/2 of the tuples in the other classes have at least delta*n/2 neighbors in the class being restricted. Indeed the contrary would give average degree less than delta*n. A uniformly chosen b-subset of the class is entirely in such a neighbor set with probability at least (delta/4)^b: in sequential sampling without replacement each conditional success probability is at least (delta*n/2-b)/n>=delta/4. The expected density of tuples adjacent to all b chosen vertices is therefore at least (delta/2)(delta/4)^b. Some b-subset attains that density. Replace the relation on the remaining classes by those tuples. Iterate through r-1 classes; at least delta_{r-1}n>=b vertices remain in the final class. QED.

## Bouquet construction

Let r=a, delta_0=1/binom(a,2), and take n=ceil(4b/delta_{a-1}). Use a disjoint color blocks Q1,...,Qa each of size n. Construct a bouquet with b^a+1 copies of the cycle for every ordered a-tuple of pairwise disjoint b-subsets of the entire palette. The successive cycle edges carry these lists. Assume it has a rainbow-connected list coloring.

In every list family two cycles repeat their ordered edge-color sequence by pigeonhole. Any such repeated sequence must be injective: the two corresponding internal vertices can connect only using opposite root arcs (the same arcs repeat colors), whose union uses every sequence position, requiring all colors distinct. In particular every family has an injectively colored representative.

For each set X of a colors, if any cycle has an injective sequence using X, choose one such cycle as representative and remember the unordered first-two subset of X. For X with no such cycle, choose an arbitrary first-two subset. For an a-tuple (x1,...,xa) from the product of the Q_i, color the tuple by the two indices of its remembered subset. This uses binom(a,2) types. Some type has density at least delta_0. By the dense-box lemma, find b-subsets U_i of Q_i on whose product that type is constant, say {i,j}.

Choose a permutation tau such that its first two indices form a two-set crossing {i,j} (their intersection and both differences and complement of their union are nonempty). Such tau exists for a>=4. The family of cycles with successive lists U_{tau(1)},...,U_{tau(a)} has an injective representative (indeed all its colorings are injective since lists disjoint). Let its colors be x_h in U_h. Its set X occurs on a cycle, so the remembered representative for X is an actual injectively colored cycle, with first-two colors {x_i,x_j}. The special cycle uses a different, crossing first-two subset. They must be distinct cycles. The vertices at position two cannot rainbow-connect: the two root arcs of each form a partition of X, and every possible pair of arcs shares a color. Contradiction.

The ordinary number is a by the common injective sequence construction and repeated-pattern lower bound from the companion manuscript. There are at most (b^a+1)*binom(an,b)^a cycles. With a fixed, writing L_j=-log(delta_j), the recursion L_{j+1}=(b+1)L_j+b log4+log2 gives L_{a-1}=O_a(b^(a-1)), hence log n=O_a(b^(a-1)); the cycle count is <=exp(C_a b^a) for some C_a. Monotonicity under adding cycles then gives the claimed lower bound for all sufficiently large m, not just a subsequence.

## Upper bound

Randomly and independently assign every color in the union of a given finite b-list assignment to one of a position classes. Each edge at cyclic position i has no color assigned to class i with probability (1-1/a)^b. The union bound over am edges is less than one for b>log(am)/log(a/(a-1)). Choose one appropriate color on each edge. Every cycle is injective, and vertices in distinct cycles at positions i<=j connect by the prefix to position i and the suffix from position j, which use disjoint position classes. This proves the upper bound.

The exponent gap between (log m)^(1/a) and log m remains open. This companion has no separate original-problem count. The equality disproof and all rows a>=4 are proved in the other two manuscripts; the original rows a=2,3 are not resolved here.
