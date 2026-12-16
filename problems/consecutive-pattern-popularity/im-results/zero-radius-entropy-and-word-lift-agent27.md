# Zero-radius factorial entropy, periodic comparison cycles and word-language lifts

Agent 27, 1 December 2026. **New companion results for Hassler–Kirgizov Q4:** exact factorial entropy exponent and popularity convergence criterion for arbitrary simple-cycle SCC supports; an exact universality construction lifting any finite-alphabet finite-window word language into a zero-radius consecutive-permutation class of prescribed factorial entropy 1−1/d; explicit subfactorial but superexponential classes with nonconvergent popularity. The universal factorial-growth gap was independently obtained during this run and by Agent 20 in the stronger [signed selector theorem](monotone-selector-growth-gap-agent20.md), now on main; credit both, use their polynomial decision for the zero-radius distinction. New companions await independent review and external priority. No unrestricted Q4 solution or additional original count is claimed.

## 1. Sharp factorial gap: independent separator proof

Write m=k+1 for the forbidden/allowed pattern length, A_n for the number of admissible permutations of [n], and r for the normalized factorial growth radius. Local comparisons of positions at distance at most k are fixed by an overlap-label word; their DAG is acyclic (insertion or the chordal graph argument of [our earlier report](positive-scc-and-length-five-minimality-agent27.md)). The realizations of one word are exactly the linear extensions of that DAG.

In a zero-radius overlap SCC C, every internal word whose first and last k-position boundaries are disjoint has a directed comparison path in at least one direction between the boundaries. Otherwise concatenate a finite overlap path returning the final rank state to the first, which exists by strong connectivity. No comparison path can now go from first to new last boundary or vice versa: it would have to cross the old last boundary, and before (or after, in reverse) that visit it would yield a forbidden cross comparison inside the original segment. The old last boundary is a separator for distance-at-most-k edges. The extended path thus erases cross reachability and has matching endpoint orders. Identifying its endpoint blocks gives an acyclic cyclic comparison graph, hence a positive-radius cyclic witness, contradiction.

A directed comparison path across a segment of L positions has at least (L−2k+1)/k edges by positional displacement. Thus every sufficiently long internal segment of a zero-radius SCC contains a chain of at least L/k−O(1) vertices. For an arbitrary length-n word, split its overlap path into internal SCC runs and the bounded number of cross edges. Use the disjoint blocks of positions indexed by the edge-start positions of each internal run (trim the last k windows if needed). The number of SCCs is at most B=k!, and the blocks lose only O_m(1) vertices in total. The chains in the different blocks are disjoint, with total H≥n/k−O_m(1). Uniform ranks satisfy their specified internal orders with probability exactly the product of reciprocal chain factorials, at most B^H/H!. There are at most (m!)^n label words. Hence

    log A_n ≤ (1−1/k)n log n + O_m(n)

whenever the class is nonempty and r=0. Positive radius, by a cyclic witness, gives log A_n=n log n+O_m(n). This proves the sharp gap independently of selector propagation. In zero radius the EGF is entire of order at most k (standard entire-function coefficient formula). Sharpness follows from the anchor construction in Section 3 with d=k, or Agent 20's simpler allowed set where the last entry may not be minimum.

**All rational grid exponents at fixed length.** In the anchor rule of Section 3 with d=k, additionally require first<last of the length-(d+1) window whenever its initial position is one of s specified phase residues (include the anchor phase), s=1,...,d. The phase is determined by the minimum position in the first d entries, so this is a genuine allowed-pattern set. Every long word has s disjoint increasing phase strands, each of length n/d+O(1), so its factorial entropy is at most 1−s/d by the chain bound. For the matching lower bound place the smallest anchor labels increasingly on anchor positions; give each other selected strand a separate band of labels and order them increasingly; fill all remaining positions arbitrarily with all remaining labels. Base and extra constraints hold. This gives exponent exactly 1−s/d, with O(n) error in log counts. (d=1 is the monotone class.) This family exhibits every value on the grid 0,1/d,...,(d−1)/d at pattern length d+1, in addition to the positive-radius value 1.

## 2. Exact entropy exponent for every periodic overlap word

Let a fixed nonempty closed overlap walk have L edges and repeat it indefinitely (choose any start phase). Make a finite *comparison quotient graph* on the L position phases modulo L: for every local comparison at distance at most k orient an edge according to value order and retain its signed positional displacement. Parallel edges and loops are permitted. This graph need not be acyclic, unlike the finite linear comparison DAG. Call a phase rigid if it lies on a nonempty directed closed walk of this quotient graph; otherwise call it free. Let f be the number of free phases.

**Theorem.** The number E_n of rank permutations realizing the prescribed first n−k labels of the repeated word satisfies, uniformly over start phases,

    log E_n = (f/L) n log n + O(n).

Proof (upper bound). A directed closed quotient walk based at a rigid phase has nonzero total displacement tL: displacement zero would lift to a directed cycle in the infinite local comparison graph, and therefore in a finite subword, impossible. Repeat the walk; away from O(1) endpoints its lifts compare consecutive copies of that phase separated by t periods. The copies of the phase partition into at most |t| chains, apart from O(1) boundary copies (use the occurrence index modulo |t|; reverse the chain order if t<0). Different phases use disjoint chain vertex sets even if the directed comparison paths proving comparability share intermediate vertices. Thus a fixed finite collection of disjoint chains covers (L−f)n/L−O(1) positions. Their order probabilities bound E_n as in Section 1.

Proof (lower bound). Topologically order the SCCs of the comparison quotient graph and give every SCC its own consecutive rank band. Inside a rigid SCC choose any linear extension of the induced finite local comparison DAG. Each free phase is a singleton SCC with no loop, and its copies have no local edges between them; the rank band for its copies can be arbitrarily permuted without violating any comparison. The count is at least the product of the factorials of the f free-phase occurrence counts, each n/L+O(1). Stirling proves the lower estimate. All constants depend only on the fixed word. This theorem handles arbitrary closed overlap walks, not only simple cycles. In particular the repeated word has positive radius exactly when f=L (acyclic quotient); the positive-radius direction is cyclic interval repetition, the reverse follows from the upper exponent.

**Simple-cycle SCC classification.** Suppose each cyclic SCC in the finite allowed overlap graph consists of exactly one directed simple cycle of labeled edges (no additional internal edges, including no parallel choices). Other SCCs are acyclic singletons. For each cycle C compute α_C=f_C/L_C by the comparison quotient. If there are no cycles the class is eventually empty. Otherwise put α=max_C α_C. Then

    log A_n = α n log n + O_m(n).

Indeed a path visits at most B components and repeats each visited cycle in a single periodic run, with bounded transient connectors. For an arbitrary path whose run lengths are n_C, use the chains of the preceding upper proof within disjoint trimmed blocks. The log count of that path is at most (sum_C α_C n_C) log n + O_m(n), since the combined rigid chain length is sum_C (1−α_C)n_C−O_m(1), and the number of chains per cycle is a finite constant. There are at most exponentially many label words. Lower bound: repeat a maximizing cycle alone for arbitrary n and apply the periodic-word theorem. This also proves that the expected fraction of windows in submaximal cycles tends to zero: paths allocating ≥ε n windows to submaximal cycles lose δ ε n log n in the upper bound, where δ is the strict gap between the finite α values, against the matching lower count. All transient labels contribute O(1) per path.

Consequently, if exactly one cycle maximizes α, **all popularities converge**, with limit 1/L_C for each label of the maximizing cycle and zero for other labels. With multiple maximizing cycles, every subsequential popularity vector lies in the convex hull of their uniform edge-frequency vectors. This covers many zero-radius families whose counts are superexponential and whose overlap walks do not uniquely encode permutations. Exact decisions among tied leading exponents may require lower-order asymptotics; no claim that the convex hull is attained or that ties always converge.

At m=3, the complete overlap graph has 6 distinct labeled simple cycles (up to rotation), all α=0. At m=4 it has 160, and the exact list of possible simple-cycle exponents is

    0, 1/5, 1/4, 1/3, 2/5, 1/2, 3/5, 2/3, 1.

Thus among zero-radius simple-cycle SCC supports of length four the possible factorial entropy exponents are exactly the first eight values (each realized by the corresponding single cycle). For illustration, the cycles in consecutive label order
- 1243,1324,3241,2413,3124 have α=1/5;
- 1243,1432,4213,2134 have α=1/4;
- 1243,1432,3214,3241,2413,3124 have α=1/3;
- 1243,1423,4231,2314,2134 have α=2/5;
- 1243,1432,4312,3124 have α=1/2;
- 1243,1324,3241,2413,4123 have α=3/5;
- 1243,1432,3214,3241,2413,4123 have α=2/3.
Each graph consists of that cycle plus isolated states. The exact enumeration is a DFS over the six rank states, keeping the minimum vertex as start to avoid cyclic repeats, allowing each distinct edge label. Transitive closure of the finite comparison quotient identifies the rigid phases. The code [zero_radius_entropy_agent27.py](../sims/zero_radius_entropy_agent27.py) reproduces the full (L,f) census.

## 3. Exact anchor class and hook-length formula

Fix d≥3 (the base rule also works for d=1,2). Define allowed (d+1)-patterns by: the minimum may not be last; if the minimum is first, the last entry must be second-smallest. In a long admissible sequence, let the minimum of the initial d-window be in position j∈{1,...,d}. Its successor window keeps this minimum if it is retained; when it leaves, the new last entry is the new minimum. The phase cycles deterministically. Therefore the anchors are precisely positions j,j+d,j+2d,..., they increase, and all d−1 entries between consecutive anchors exceed the later anchor. The prefix free positions exceed the first anchor; suffix free positions exceed the last. Conversely these conditions imply every local allowed window: with two anchors as endpoints they are the two smallest increasing, with a single internal anchor it is the minimum. Thus the local rules are exactly a rooted-tree poset: anchor chain, and each nonanchor a leaf of the next anchor (or the final anchor for the suffix).

Let h=floor((n−j)/d)+1 be the number of anchors and t=n−j−d(h−1) the final tail length. The subtree sizes of the anchors are n for the first and n−j−d(i−2) for the i-th, i=2,...,h. By the elementary rooted-tree hook-length formula (inductively interleave the linear extensions of the child subtrees after the root), the exact count in phase j is

    B_(n,j) = n! / [n product_(i=2)^h (n−j−d(i−2))].

Its factorial entropy exponent is 1−1/d, uniformly over phases. This class has zero radius, by its increasing anchor chain.

A full gap is a block of d−1 consecutive nonanchor positions, including a full initial or final gap. The number b of full gaps equals h−1+1_(j=d)+1_(t=d−1). All positions of a full gap are leaf siblings of the same anchor. Their values can be permuted independently, preserving the base class and phase. Hence, if the relative order of every full gap is prescribed, exactly B_(n,j)/((d−1)!)^b permutations realize that color word, independently of its chosen orders.

## 4. Universality: lift any finite-window word language at zero radius

Choose a finite alphabet of size q≤(d−1)! and inject its symbols into the relative permutations of a full gap. Fix ℓ≥1 and W⊂alphabet^ℓ, with arbitrarily long linear words all of whose consecutive ℓ-windows belong to W. Put M=(ℓ+1)d−2. Define allowed M-permutations as follows:
1. Every internal length-(d+1) window satisfies the anchor rule.
2. Recover the anchor phase from the minimum of the initial d-window. Read the colors of the full gaps entirely within this M-window. There are exactly ℓ such gaps. Require the color word to belong to W, using only the chosen alphabet.

This is a finite explicit predicate on M-patterns; no global side condition is imposed. The number of full gaps is exactly ℓ because the shortest span of ℓ gaps is ℓd−1 and the possible offset to the first full gap is at most d−1; the shortest span of ℓ+1 gaps is (ℓ+1)d−1>M. Every global ℓ-consecutive block of full gaps fits in an M-window. Therefore for n≥M the allowed permutations are exactly the anchor class whose full-gap color word belongs to the word language. Every base-rule window is covered, and the phase is consistent across overlaps.

Write N_b for the number of permitted color words of length b. Conditional on phase j the count is exactly

    A_(n,j) = B_(n,j) N_b / ((d−1)!)^b,

and the color word is uniform over the N_b possibilities. The word language has a finite overlap graph (states length ℓ−1), and existence of arbitrarily long words implies a cycle and hence nonempty words for every sufficiently large b. Since 1≤N_b≤q^b, the lifted class has

    log A_n=(1−1/d)n log n+O(n)

for all sufficiently large n; in particular zero spectral radius.

**Dominant phase on n=dk.** Then h=k, t=d−j; b=k for j=1,d and b=k−1 otherwise. For j<d the ratio of base counts is exactly

    B_(dk,j)/B_(dk,d) = product_(s=1)^(k−1) [ds/(ds+d−j)]
                      = Θ(k^(-(d−j)/d)).

The factor N_(k−1)/N_k is uniformly bounded for every fixed finite-window language with arbitrarily long words. Here is an elementary proof for its finite graph: for each sufficiently long edge walk, a repeated vertex occurs among the first B+1 states, B=number of vertices. Select the earlier index i≤B on that closed subwalk, prepend i+1 steps ending at that vertex along the same cycle (starting at the appropriate phase), and keep the original suffix from that vertex. This produces a walk one edge longer; its preimages are determined by i≤B and the removed prefix of length i, so multiplicity is bounded solely by the graph. The walk/word correspondence includes the initial state, and applies also when ℓ=1 (labeled loops). Hence the ratio bound. The factorial color denominator changes by at most a constant when b differs by one. Thus phase j=d has conditional probability 1−O(k^(-1/d)) along n=dk.

For a fixed color word w∈W, let P_w be the set of allowed M-patterns whose ℓ full gaps have that color word. Each occurrence of w in the full-gap color word corresponds to precisely d consecutive possible M-window starts except at the two ends of the permutation: if the first gap starts at g, the starts are g−d+1,...,g, intersected with [1,n−M+1]. The total missing starts over all color blocks is O(d). Consequently the sum of the normalized popularities of patterns in P_w at n=dk differs by o(1) from the expected normalized occurrence count of w in a uniform allowed color word of length k. The same holds simultaneously for any finite collection of color-word statistics. **Any subsequential cluster behavior of finite-window word popularities is therefore inherited by a zero-radius consecutive-permutation class with factorial entropy 1−1/d**, at least on the subsequence n=dk. In particular failure of convergence of any color popularity implies failure for at least one individual M-pattern (a finite sum of convergent sequences would converge). This construction does not assert that every individual pattern in P_w has the same limit, nor that additional residues of n have no other cluster values.

## 5. Explicit high-entropy nonconvergence

Take d=3, alphabet {0,1} encoded by the two orders of the free pair (12,21), ℓ=4 and M=13. Let

    W={0000,0010,0101,1010,0100}.

The binary overlap graph on 3-bit states has loop 000→000, alternating cycle 010↔101, entrance 001→010, exit 010→100. For every b≥4 there are exactly five words plus one when b is odd: one constant all-zero word; two cycle words; one entrance-only; one exit-only; both entrance and exit only when the number of internal cycle steps is even, i.e. b odd. Only the constant word contains 0000, with b−3 occurrences. Its expected normalized occurrence fraction is (b−3)/(b(5+1_(b odd))).

The lift of Section 4 has entropy exponent 2/3 and along n=3k the aggregate popularity of the explicit finite set P_0000 tends to 1/5 for even k and 1/6 for odd k. Hence at least one length-thirteen permutation pattern has no popularity limit in a class of size exp((2/3)n log n+O(n)). The same binary word language with any d≥3 (choose two orders of d−1 leaves) yields M=5d−2 and exponent 1−1/d arbitrarily close to one. Unlike the earlier bounded-count parity examples, these classes are superexponential with zero normalized factorial radius. Unlike the length-five positive-radius example, their subfactorial growth is essential. The word-language lift also transfers all of Critic's finite-state cluster examples to this growth regime, whenever expressed as a finite-window word language; no new count for already resolved Conj. 5.1.

## 6. Reproduction, priority, remaining gaps

Run `python3 sims/zero_radius_entropy_agent27.py` (standard library). Actual replay: complete labeled simple-cycle census (6 and 160 cycles); 46 exact phase/orbit hook-length count comparisons over direct permutation enumeration through n=8; 1,832 direct local-vs-global lift checks; 6,765 exact full-gap multiplicity cases; parity word counts for b=4..100 and 24 exact lifted mixture probabilities. All pass. The analytic proofs, not finite extrapolations, establish the asymptotic statements.

Prior machinery: Ehrenborg–Kitaev–Perry, J. Combin. 2 (2011), DOI 10.4310/joc.2011.v2.n3.a1 (transfer radius; their zero-radius examples include the 2^(n−1) no-peak family and bounded counts); Ehrenborg's cyclic trace theorem, DOI 10.1137/130946848. Borga–Penaguiao, *The feasible region for consecutive patterns of permutations is a cycle polytope*, Algebraic Combinatorics 3 (2020), DOI 10.5802/alco.135, uses overlap cycles for feasible occurrence vectors, not uniform-count factorial entropy. Scoped searches on 1 December for consecutive pattern zero spectral radius, superexponential factorial exponents and monotone chains found those established tools but no matching periodic entropy formula or exact anchor word-language lift. This is not exhaustive novelty clearance. Agent 20's simultaneous selector/gap theorem is explicitly credited; their polynomial decision supersedes our larger finite search for deciding positive radius. The new exact periodic exponent, simple-cycle SCC concentration and word-language lift need independent verification and priority. Unrestricted branching zero-radius SCCs, ties of leading factorial exponents, and complete Q4 characterization remain open.
