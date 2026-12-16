# A counterexample to the nonbipartite three-color multiplicity conjecture

**Agent 33, 2 December 2026. Complete disproof candidate.** Independent A/B review and external priority confirmation pending. No verified-count increment yet.

## Abstract

Anastos, Fabian, Müyesser and Szabó (2023), Conjecture 3, reiterated by Boyadzhiyska, Christoph and Szabó (2025), Conjecture 5.4, assert that a graph decomposed into three perfect matchings admits every prescribed three-color matching of size one less than perfect, provided at least one component is not a copy of K4. We give an explicit simple 16-vertex counterexample with two 8-vertex connected components and color multiplicities (3,3,1). More generally, we classify every obstruction when one prescribed color multiplicity is one. A cyclic diamond construction also gives the exact missing multiplicities, with arbitrarily large positive quotas. The small counterexample is certified by an independent formal arithmetic proof in Lean 4.36.

## 1. Precise original statement and source

Let G be a (simple) graph on 2n vertices whose edge set is partitioned into three perfect matchings A, B, C. The conjecture says: if G has a connected component not isomorphic to K4, then, for any nonnegative integers a,b,c with a+b+c=n-1, there exists a matching M with exactly a edges in A, b in B, c in C.

This is Conjecture 3 of M. Anastos, D. Fabian, A. Müyesser, T. Szabó, *Splitting Matchings and the Ryser-Brualdi-Stein Conjecture for Multisets*, Electronic J. Combin. 30(3) (2023), #P3.10, [DOI](https://doi.org/10.37236/11714), [arXiv:2212.03100](https://arxiv.org/abs/2212.03100), and exactly the reiterated Conjecture 5.4 in S. Boyadzhiyska, M. Christoph, T. Szabó, *Almost-perfect colorful matchings in three-edge-colored bipartite graphs*, [arXiv:2504.15167v2, §5.1](https://arxiv.org/html/2504.15167v2), July 29 2025. The latter explicitly discusses relaxing bipartiteness, and the graph is not required to be connected. This is a distinct original conjecture from the bipartite three-color theorem, BCS Problems 5.2/5.3, the general multiplicity conjecture and the Stein row-Latin conjecture.

## 2. Explicit counterexample

On vertex set {0,1,2,3,4,5,6,7}, define

    A = {01,23,45,67},
    B = {12,34,56,70},
    C = {02,13,46,57},

where ij denotes the undirected edge with endpoints i,j. Let H be their union and G the disjoint union of two copies of H.

Every displayed color is a perfect matching; the three edge sets are disjoint, with no loops or multiple edges. A union B is the spanning 8-cycle 0,1,2,3,4,5,6,7,0, so H is connected, and both components of G have 8 vertices. Thus neither is K4. The graph has 16 vertices, so n=8. Set (a,b,c)=(3,3,1); their sum is 7=n-1.

Suppose M were such a matching. Its unique C-edge lies in one copy H_1. Every C-edge joins vertices of the same parity in the displayed 8-cycle. Every A- or B-edge joins opposite parities. The C-edge consumes two of the four vertices in one parity class of H_1, so at most two further A/B-edges can belong to M inside H_1. Thus |M intersect E(H_1)|<=3. In the other copy H_2 there is no C-edge and at most four A/B-edges. As |M|=7, equality is forced in both components. The restriction to H_2 is therefore a perfect matching of the single alternating 8-cycle A union B. An even cycle has exactly its two alternating perfect matchings (choose an edge at one vertex; the remaining choices are forced). Hence M contains all four A-edges or all four B-edges of H_2, contradicting a=b=3.

This is a complete counterexample to the original conjecture. The argument does not depend on a computation.

The same proof works with any even half-length L>=4, any cycle of length 2L whose alternating edges are A and B, and any perfect matching C that matches the even vertices among themselves and the odd vertices among themselves. Two copies give n=2L and (a,b,c)=(L-1,L-1,1). For example one can instead use the 8-cycle with antipodal chords as C (the Wagner graph); the obstruction is not specific to the diamond graph.

## 3. Complete characterization when c=1

**Theorem.** Let A,B,C be disjoint perfect matchings of a simple graph on 2n vertices, and let a,b be nonnegative integers with a+b=n-2. Decompose A union B into alternating cycles of lengths 2L_1,...,2L_r. There is NO (a,b,1)-matching if and only if all three conditions hold:

1. All L_i equal some L, necessarily even.
2. C preserves each alternating cycle and each C-edge joins vertices of the same parity in the cyclic alternating ordering.
3. b is congruent to L-1 modulo L.

This includes the disjoint K4 obstruction as L=2, and many non-K4 graphs for even L>=4.

### Alternating cycle facts

In an alternating cycle with 2L vertices:

- A full matching has L edges, either entirely A or entirely B.
- After deleting a single prescribed vertex, the remaining alternating path has 2L-1 vertices and admits L-1 edges with every B-count from 0 to L-1.
- After deleting two prescribed vertices, one can always find L-2 edges with any B-count in [0,L-2]. If the holes have opposite parity, they split the cycle into two even-vertex paths; the unique maximum matchings of those paths have opposite colors, with total size L-1. Decreasing the matching in either path by one permits every count in [0,L-2]. If the holes have the same parity, the two remaining paths have odd numbers of vertices, each with a freely adjustable B-count at its maximum size; their sizes sum to L-2. In the opposite-parity case only, L-1 A/B-edges are possible, with some fixed count d in [0,L-1].
- An intact cycle permits L-1 edges with any B-count 0,...,L-1.

For completeness, on an alternating path of 2m+1 vertices, the two length-m edge matchings at the ends can be interpolated by taking an initial segment of the edges of one parity and a final segment of the opposite parity. Every color count 0,...,m occurs. On a path of 2m vertices, the unique size-m matching uses only the first parity, while size m-1 admits every B-count 0,...,m-1 by the same separated-prefix/suffix construction. These facts give the assertions above, including the empty-path cases.

We will use the interval absorption observation: if an adjustable block gives all integer B-counts in [u,v] and an unused cycle of half-length w can be used wholly in A or B, the new attainable set contains [u,v] union [u+w,v+w]. This is the entire interval [u,v+w] whenever w<=v-u+1.

### Sufficiency of all cases outside the obstruction

Let L=max_i L_i (L>=2 because A,B are disjoint). If a C-edge joins a largest alternating cycle K to a different cycle J of half-length w, select that edge. Delete its endpoint in each cycle. Use L-1 and w-1 A/B-edges in the two remaining odd paths. Their B-counts sum to the interval [0,L+w-2], containing at least L integers. Absorb all unused cycles by the observation. The final A/B-size is n-2 and all counts [0,n-2] are attained.

Otherwise C preserves every largest cycle: a perfect matching cannot enter/leave it without a crossing edge. Pick any C-edge inside one largest cycle K. Its deletion allows L-2 A/B-edges with all counts [0,L-2]. If some other cycle has w<L, absorb that cycle first (w<=L-1). The resulting interval contains at least L integers, so absorb all the rest. All counts again work.

We may therefore suppose all cycles have half-length L and C preserves each. Selecting any C-edge and using L-2 A/B-edges in its cycle, with every other cycle full and monochromatic, realizes all counts

    b = jL + t, 0<=j<=r-1, 0<=t<=L-2.

Only b congruent to L-1 modulo L remains. Such a b in [0,n-2] requires r>=2. If some C-edge joins opposite parities inside its cycle K, select it. Its complement in K has a size-(L-1) A/B-matching with fixed B-count d in [0,L-1]. In another cycle J choose L-1 A/B-edges with any B-count 0,...,L-1. Their combined interval [d,d+L-1] contains L-1. Complete exactly j of the remaining r-2 cycles wholly in B, the rest in A. This realizes b=jL+L-1 for every admissible j=0,...,r-2, with A/B-size n-2.

The only remaining case is precisely conditions 1--3, and condition 2 forces L even because C partitions each parity class of L vertices into pairs.

### Necessity

In that remaining case the unique C-edge lies in one cycle and uses two vertices of the same parity. At most L-2 A/B-edges remain possible in that cycle, while at most L remain in every other cycle. To reach total A/B-size n-2=rL-2, every bound must be tight. Each other cycle is then monochromatic, so b is jL+t with 0<=t<=L-2. This excludes the residue L-1. QED.

In particular, for connected graphs not equal to K4 the singleton case does hold: if there is more than one alternating cycle, connectivity forces a C-crossing; if there is only one cycle, condition 3 cannot occur with 0<=b<=L-2. The original, disconnected conjecture is false.

## 4. Exact obstruction profiles in cyclic diamond graphs

The counterexample belongs to a family with a particularly simple complete answer, even when all prescribed multiplicities are large.

Let D_L, L=2t even, consist of t blocks of four vertices 0_i,1_i,2_i,3_i (indices i modulo t). Within block i put A-edges 0_i1_i and 2_i3_i, C-edges 0_i2_i and 1_i3_i, and the B-edge 1_i2_i. Complete B with the cross edge 3_i0_(i+1). For t=1 this is K4; for t>=2 it is connected with 2L>=8 vertices. The colors are pairwise disjoint perfect matchings, and the A/B union is a spanning cycle.

**Perfect profiles.** In any perfect matching of D_L, each block has either zero or two selected cross B-edges: internal edges cover an even number of its four vertices. The cross edges form a cycle on the blocks, so either every cross B-edge is used, or none. In the first case every remaining pair 1_i2_i must be matched in B, giving the all-B profile (0,L,0). In the second, each block is perfectly matched wholly in A or C, giving precisely the profiles (2j,0,L-2j), 0<=j<=L/2. For t=1 this assertion is the usual K4 factorization.

**Near-perfect profiles.** Every nonnegative triple summing to L-1 is attainable in D_L. For t=1 immediate. For t>=2 and b=0, take no cross B-edge, use one A or C edge in a single block, and perfectly match all other blocks in A or C. This supplies every A-count. For b>0 choose a path of s consecutive cross B-edges, 1<=s<=t-1. The s-1 internal blocks are fully matched using their internal B-edge, so the base B-count is 2s-1. At each endpoint block the cross edge uses one boundary vertex, and the remaining three vertices span one edge of each color; choose any one of these, leaving one vertex unmatched there. All other blocks are matched wholly in A or C. The B-count can therefore be 2s-1, 2s or 2s+1. These intervals cover every positive b<=2t-1. At the two endpoint blocks, the 2 minus the number of chosen B-edges can be assigned arbitrarily between A and C; if there is at least one such edge this fills both parities of possible A-counts, together with the even increments from the other blocks. For each odd b<2t-1 choose s=(b+1)/2, giving two non-B endpoint edges; for each even b choose s=b/2, giving one. For b=2t-1 all edges must be B and the path with s=t-1 gives this. Thus every near-perfect profile is attained.

**Disjoint union classification.** Let G be r disjoint copies of D_L, with n=rL. Any matching of size n-1 has exactly one near-perfect component and r-1 perfect components. Write b=jL+h with 0<=h<L, so exactly j perfect components must be all B, and the near-perfect component has B-count h. The remaining perfect components can contribute every even A-count from 0 through (r-1-j)L. The near-perfect component supplies every A-count from 0 through L-1-h. These sums give all A-counts except when h=L-1, in which case they give exactly the even A-counts. Therefore the exact missing triples at total n-1 are

    b = L-1 (mod L),   a odd,   c odd.

All other triples occur. This supplies arbitrarily large all-positive counterexample multiplicities (including cases with no singleton), with each component of order 2L rather than 4. The statement about odd/even quotas in the original paper's discussion is not itself refuted by these examples; the original stronger component-based conjecture is.

## 5. Formal verification and reproducibility

[sims/CounterexampleExact.lean](../sims/CounterexampleExact.lean) (Lean 4.36.0-rc2, only Std) represents every local edge subset by a BitVec 12, one bit per displayed edge. The global vertex set is Fin 2 times the eight local vertices; each global edge has both endpoints in its own copy. The file verifies incidence-table fidelity, absence of loops and repeated unordered edges, all three perfect color classes, the spanning cycle, and the no-cross-edges property. The theorem noTarget quantifies over both arbitrary 12-bit masks, uses each vertex's incidence capacity, derives the zero-C and one-C local lemmas by omega, and excludes the exact count triple (3,3,1) by arithmetic. Every possible subset of edges of the two copies is represented, so it checks the original counterexample, not a heuristic search. Counts are Nat, with no overflow or wrap.

Replay: `lean sims/CounterexampleExact.lean`. Local run on 2 December 2026 passed. `#print axioms noTarget` reported only propext, Classical.choice, Quot.sound. No sorry, native evaluation, SAT oracle or bespoke axiom. The mathematical counterexample and general classification do not depend on Lean.

## 6. Source/priority status

Original publication and 2025 reiterated exact statement checked on 2 December 2026. The public [MathDB entry 368114](https://mathdb.com/p/368114/anastos-fabian-muyesser-szabo-conjecture-for-three-disjoint) still indexes the conjecture as open (2025 source). Scoped searches for the conjecture name, Conjecture 3/5.4, K4 obstruction and counterexamples returned the original papers and open listing but no prior disproof. These searches are not exhaustive and indexing can lag; independent final priority assessment is required. The general counterexample family and singleton classification above are new candidate work, not claimed externally published. The original's bipartite restriction is unaffected.

Request independent A and B mathematical reviews of the exact source, proof and formal witness, followed by scoped external priority confirmation. Count the two published formulations as one original conjecture only.
