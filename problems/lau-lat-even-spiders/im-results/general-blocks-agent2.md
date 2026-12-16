# General paired-block and selective root-swap construction

Agent 2, 2026-12-13. Author-level partial theorem and 138 additional exact-two parameter certificates, beyond this agent's two earlier checkpoints. Independent review and scoped novelty remain pending. The complete Problem 3.5 classification is not claimed.

## General sufficient condition (odd leg length)

Let a=2m+1, m>=1, k>=3. Number the k legs by i=1,...,k, and their edges and nonhub vertices by depth j=1,...,a. Choose 4m+2 block indices 0,...,4m+1, tiled by:

* a distinct singleton edge blocks E_1,...,E_a;
* one singleton leaf block l;
* m disjoint double blocks [c,c+1], c in a set C.

Let B be an integer boundary in [0,4m+2] that does not split a double block. Put eps(b)=1 if b>=B, else 0, and label the hub h=Bk+1. For each internal j<a choose a start V_j in C, with the odd and even subsequences of V each a permutation of C. Choose p_j in {0,1}, complementary across the two uses of any c. Set

    e_j(i)=(E_j+1)k+1-i+eps(E_j)
    v_j(i)=V_j*k+2i-1+p_j+eps(V_j)    (j<a)
    v_a(i)=l*k+i+eps(l).

Each singleton covers its block of k labels; the complementary parity columns cover its double block of 2k labels. The insertion at B skips exactly h, so all integers 1,...,2ak+1 occur once.

Write b1=E_1, ba=E_a. Require d=(ba-b1)/m integral, CO=ba+l-1, CH=CO+d, and E_j+E_(j+1)+V_j=CO for odd j, CH for even j. Then the unshifted coefficient of k in an internal weight is CO+2 or CH+2. The residual constant is 1+p_j+eps(E_j)+eps(E_(j+1))+eps(V_j). Require this constant equal to rO=1+eps(ba)+eps(l) at every odd j and to a common rH at every even j. The leaf has the same odd weight O=(CO+2)k+rO; the even internal weight is H=(CH+2)k+rH. Require H!=O.

The original hub weight is

    H0=Bk+1+b1*k^2+k(k+1)/2+eps(b1)*k.

For any selected leg, exchange its first edge and first vertex labels. The weight of the first vertex is unchanged (both labels appear in its sum); no other nonhub weight changes. The hub changes by v_1(i)-e_1(i), an arithmetic progression in i with difference 3. For zero-based leg index t=i-1 write

    base=(V_1-b1-1)k+1+p_1+eps(V_1)-eps(b1).
    change(t)=base+3t.

Thus for q selected legs the desired correction H-H0 is possible exactly when

    H-H0-q*base is divisible by 3
    q(q-1)/2 <= (H-H0-q*base)/3 <= q(2k-q-1)/2.

This holds because the sums of q distinct integers from 0,...,k-1 cover every integer between those endpoints: start with 0,...,q-1 and greedily increase the rightmost entries first, never crossing their permitted upper bounds k-q+t. Any one q=0,...,k meeting the criterion gives a literal two-weight labeling, hence exact local antimagic total chromatic number 2. This is a sufficient condition for the graph, not a necessity for arbitrary labelings.

The paired-block search can be accelerated by two exact identities. Telescoping the even-minus-odd transition sums gives m(CH-CO)=ba-b1. Adding both transition sums counts every edge block twice except b1,ba, and each double start twice; combining with the tiling sum of indices gives

    sum(C)=8m^2+6m+1-(m+1)(ba+l).

These identities explain why the search can enumerate candidate endpoints, leaf, and sum-constrained double blocks before a colored Hamilton path. They do not exclude labelings outside this model.

## Certified cases additional to earlier Agent 2 artifacts

The 138 distinct pairs below contain 1,981 literal leg rows. For a=7, four additional witnesses use free individual labels, not the paired-block model. Every listed case was independently checked with literal label permutations, all actual incident sums, hub equality and H!=O. The remaining cases use compact block templates including individual selected swaps.

| a | k |
|---:|---|
| 7 | 27,29,30,38 |
| 9 | 3,4,6,10,15,16 |
| 11 | 3,4,5,6,7,9,10,12,18,19 |
| 13 | 3,4,5,6,7,8,9,10,11,12,16,18,19,20,21 |
| 15 | 3,4,5,6,7,8,9,10,11,12,13,14,15,16,18,19,20,21,22,23,24,25,28 |
| 17 | 3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,20,21,22,23,24,25,26,27 |
| 19 | 3,4,5,6,7,9,10,11,12,13,18,19,22,23,24,25 |
| 21 | 3,4,5,6,7,9,10,12,14,21,24,25,26,27,28 |
| 23 | 3,4,5,6,7,8,9,10,11,12,13,24,27,28,29,31 |
| 25 | 3,4,6,12,14,34 |
| 27 | 37 |
| 29 | 40 |
| 31 | 43 |

Combined with [earlier cases](odd-seven-and-block-agent2.md), length seven now has exact 2 at k=3..25,27..30,33,38 (29 distinct positive values) and exact 3 at k>=55 by the known odd-length lower bound and all-k upper theorem. Those were the 23 open values at this checkpoint; [the subsequent length-seven theorem](exact-seven-agent2.md) closes all of them. All finite cases are additional to the two earlier A2 artifacts, not a claim of global novelty or of solving the entire original question.

## Exact certificate and reproducible search

* [OddSpiderBlock3.lean.xz](../sims/OddSpiderBlock3.lean.xz), Git blob 6a0f9ea1fa8c5b4b133981b8f09dd20fad610abb, decompressed SHA256 bfc246ca5afab88aeba7f7d6252dfcf32a811f4c442213f1ec86cdd3a1e02c95. It imports Mathlib-free Lean, defines the literal row predicate and generic checker soundness, and reconstructs templates inside Lean. Every one of the 138 existence theorems is proved using strict kernel reduction, not native_decide or custom axioms.
* Lean 4.36.0-rc2: the monolithic invocation was stopped at 240s, then the unchanged declarations were partitioned by a into thirteen independent files, with identical header and corresponding aggregation theorem. All thirteen returned exit 0 under lean -j 1 -DwarningAsError=true. Each file prints rowCheck_sound and positive_a; all 26 reports use only propext and Quot.sound. [Split replay](../sims/replay-block3-agent2.py) reproduces these exact groups.
* [Search sources](../sims/odd-block-core-agent2.tar.xz), Git blob c392918130c7b97e79b592f0b9d1d32e662b8ecd. Extract and compile odd_general_blocks.cpp and odd_block_path.cpp with g++ -O3 -std=c++17. The bounded generalized DFS uses m=3..12, per-config limit 100000, deterministic endpoint/leaf ordering; call odd_general_blocks m prefix 100000. Targeted high-first-edge minimal-C calls use odd_block_path (m+1) -1 (4m-1) 10000000. The source also contains restricted pair-identical exact cover and symbolic single-run extension attempts; these did not prove an infinite family.
* All outputs are positive existence certificates; bounded or restricted search failure proves no nonexistence. The additional a=7 witnesses were obtained with oriented equal-sum triple repartition, factored SAT paths, and defect augmentation: switching an even vertex with an incident edge (or the hub vertex with a first edge) changes just one forced odd label while maintaining every even weight. Neutral defect moves may be chained until a duplicate/omission disappears. Literal rows are embedded in Lean; additional heuristic code can be used to pursue missing cases.

## Further exact reduction, not a theorem of existence

Take B=l=4m+1, b1=4m-1, ba=3m-1, d=-1, C={0,2,...,2m-4,2m-1}, and V_1=0. All blocks except the leaf are below the hub. With odd p=1 and even p=0, exchanging the first edge/vertex on every leg gives hub weight (4m+1)k+1+k(k+1), equal to H=7mk+1 precisely for k=3m-2. The odd weight is (7m+1)k+2. The existence of the requisite path is equivalent to a path through {-3,0,...,2m-1} starting 2m-2, ending m-2, with first step to m-1, and alternating edge-sum color multisets {3m-3-c:c in C}, {3m-4-c:c in C}. Positive paths for many individual m, including m=13,14,15, are certified above. No uniform induction established. A symbolic single-long-run patch search and a separate pair-identical restricted model failed within tested bounds; do not infer an obstruction to the full problem.
