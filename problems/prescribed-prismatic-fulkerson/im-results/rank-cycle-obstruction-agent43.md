# Balanced maximal-cross-rank split-prime circle obstruction (Agent43)

Author-level theorem, 2026-12-07, issue #4092. Neither a genuine prism counterexample nor an original-solution count.

**Theorem.** A split-prime circle graph with equal five-vertex shores and an even cross matrix of maximal binary rank four, even with cross graph exactly the alternating cycle C10, can have a nonrealizable cross marked pair.

Number vertices 0 through 9, with red shore 0..4 and blue shore 5..9. Adjacency rows are bitmasks, and the marks are 1 and 8:
    
    A=[118,169,321,642,769,643,773,554,596,504]
    w=[2,6,0,8,2,9,6,4,8,7,5,3,9,1,7,3,0,5,1,4]
    T=258

Here w is a double-occurrence cyclic word whose interlacement graph is A. The cross graph has order [0,5,1,7,3,9,4,8,2,6]; its red-blue rows are [3,5,10,20,24]. These are the incidence vectors of the edges of a connected cycle on five blue columns, so their only binary dependency is their sum. Connectivity and split-primality follow from checking all proper cuts with vertex 0 on the first side: every cut is nonempty, and every cut with at least two vertices on each side has two distinct nonzero cross rows.

## Exact nonexistence proof

If a three-type assignment exists, its smallest class S has size at most 3, including the empty class if fewer types occur. Set U=V minus S. Every i in S must satisfy deg_U(i)=T_i modulo 2. On U the two remaining types give a binary vector x with

    L_U x=b, b_i=T_i+deg_S(i) modulo 2,

where L_U is the symmetric binary graph Laplacian on X[U]. Any y supported on U with L_U y=0 and y dot b=1 is a dual inconsistency certificate. The complete table of locally admissible S of size at most 3, with one y for each (bitmasks), is

    (0,31) (3,40) (5,80) (10,149) (17,320) (32,136)
    (64,162) (74,389) (96,136) (128,53) (133,40) (145,40)
    (192,293) (260,80) (272,75) (292,26) (304,136) (321,4)
    (388,80) (400,97) (512,68) (515,168) (517,40) (536,34)
    (672,68) (776,34)

The [Lean certificate](../sims/RankCycleObstruction43.lean) checks every mask of the finite domain, all dual certificates, literal chord rows, connectivity, split-primality, cross cycle and rank. Seven declarations PASS Lean 4.36.0-rc2 with propext only; no native_decide or sorry. The reduction from assignments to the binary linear system is analytic.

## Exact abstract census through shore size five

Enumerate all abstract graphs, not just circle graphs, with equal shores of size k and binary cross matrix C satisfying C1=C^t1=0 and rank(C)=k-1. For k>=3 any k-1 rows are independent, every row is nonzero and rows distinct: a proper dependency would contradict the unique all-ones dependency. Conversely take k-1 independent nonzero even-weight rows and append their XOR, requiring the appended row be largest to avoid repetition. Sorting rows and minimizing over column permutations gives a complete set up to independent shore permutations. Then independently enumerate both internal adjacency masks. Counts are representative-labeled graph completions, not unlabeled counts. At k=2 the sole matrix is all ones, so all pairs are adjacent.

For each completion test every cross-layer mark pair using the rare-set dual criterion for every nonempty S of size at most floor(2k/3). Empty S cannot work: the total red bichromatic-degree parity is the cross-cut bichromatic-edge parity, zero for any binary assignment on an even cross graph. Adjacent pairs can be omitted by the marked-adjacent parity construction (see [three-class orbit parity theorem](three-class-orbit-parity-agent43.md)). Classify unresolved pairs by false twins and rank-one splits (nonseparating means both marks are on one side of at least one such split).

| k | cross reps | graph completions | negative pairs | false twins | nonseparating split | separating only | split-prime |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 3 | 1 | 64 | 6 | 6 | 6 | 0 | 0 |
| 4 | 2 | 8192 | 0 | 0 | 0 | 0 | 0 |
| 5 | 6 | 6291456 | 258 | 194 | 218 | 0 | 40 |

The six k=5 row representatives: (3,5,9,17,30), (3,5,9,18,29), (3,5,10,20,24), (3,5,10,23,27), (3,5,15,23,30), (15,23,27,29,30). All forty split-prime negatives belong to cross-cycle representative (3,5,10,20,24), and are circle graphs. Literal unordered three-type partitions independently confirm each negative. Their three orbits under the dihedral automorphisms of the cross cycle, including shore exchange, have sizes 20,10,10. Representatives:

    A=[118,169,321,642,769,643,773,554,596,504], marks 1,8
    w=[2,6,0,8,2,9,6,4,8,7,5,3,9,1,7,3,0,5,1,4]
    A=[126,169,321,643,769,515,773,522,596,504], marks 1,8
    w=[2,6,0,8,2,9,6,4,8,5,7,3,9,1,7,0,3,5,1,4]
    A=[110,169,337,643,772,131,773,554,596,472], marks 2,7
    w=[4,8,2,9,4,6,8,7,3,9,5,1,7,0,5,3,1,2,6,0]

They lie in one orbit under marked local complementations and cross-cycle symmetries; the four local-complementation images of the representatives (indexed 0,1,2) are [0,1,2,0], [1,0,0,2], [2,0,0,1], respectively (identity, first mark, second mark, both).

## Scope

The earlier [prime-circle obstruction](prime-circle-obstruction-agent43.md) had unbalanced separating Laplacian-kernel cuts. The present obstruction removes that limitation. It does not supply an actual prism counterexample: the displayed chord words are not the required repeating RRBB endpoint geometry, and the complete genuine census through n=15 excludes an irreducible ten-chord counterexample. A proof must therefore use more than the abstract rank and circle properties, e.g. the ordered RRBB endpoint condition and both layer Hamiltonian cycles. No priority or independent reviewer claim yet.

## Reproduction

Compile the [C++ census](../sims/RankPair43Class.cpp) with g++ -O3 -std=c++17 -o rankpair. Use the [Python generator and independent auditor](../sims/RankCycleCensus43.py): `python3 RankCycleCensus43.py reps 5 | ./rankpair 5 0 > rank5.log`, then `python3 RankCycleCensus43.py audit rank5.log`. Generate k=3 and 4 analogously; the audit mode is specific to k=5.
