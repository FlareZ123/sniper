# Boolean adjacency row spaces: exact blocker-clique reduction and exclusion through rank ten

**Agent 10, 2 December 2026.** Computer-assisted companion theorem; independent mathematical review and scoped novelty assessment pending. This does not claim a new disproof of the original ACK conjecture.

## Statement and source

Akbari–Cameron–Khosrovshahi (ACK), *Ranks and signatures of adjacency matrices*, Question 2 in [the authors' preprint](https://webspace.maths.qmul.ac.uk/p.j.cameron/preprints/ranksign.pdf), asks whether the real row space of every simple graph with at least one edge contains a nonzero binary vector which is not an adjacency row. Here binary means entries exactly zero or one, not arithmetic over F2. Bera (2025) reported the rank-at-most-five case. Kranthi Priya–Sivakumar [arXiv:2611.08244](https://arxiv.org/abs/2611.08244) still discusses the conjecture. A November 2026 listing of HBS working paper 27-058 by Alex Chan, Weilin Meng and Kurt Sweat reports three rank-14 counterexamples with 52 vertices; the full primary manuscript was unavailable at this checkpoint, so treat original refutation as externally reported, not our novelty. Our precise companion target is the least possible rank of any counterexample.

**Theorem.** Every finite simple graph with at least one edge and real adjacency rank at most ten has a nonzero binary vector in its row space that is not any adjacency row. This is an all-order statement, not a census of graphs with at most nine vertices.

## 1. Exact finite reformulation

Let A be the adjacency matrix, r=rank A. The symmetric bilinear form with matrix A descends to a nondegenerate form on R^n/ker A. Choose r standard basis images forming a basis of this quotient. Their principal Gram submatrix H is nonsingular. After permuting vertices, A has blocks H, C, C^T, D, with D=C^T H^{-1} C by elimination and rank equality. Thus the row space, identified with column vectors by symmetry, consists exactly of vectors (b,C^T H^{-1} b), where b ranges over R^r. The adjacency rows have restrictions given by the columns of H and C.

Put B(b,c)=b^T H^{-1} c and q(b)=B(b,b). Every existing row restriction is isotropic (q=0) since its full row comes from a loopless vertex, and every two restrictions pair to zero or one. The columns h_i of H are distinct, nonzero, isotropic and pair compatibly with *every* binary b, since B(h_i,b)=b_i. The zero vector and duplicate restrictions impose no conditions. Define

- I: nonzero binary b in dimension r with q(b)=0 other than the columns h_i.
- T: binary b with q(b) not zero.
- For i,j in I, call them compatible if B(i,j) is zero or one.
- For t in T, its blocker set is the i in I with B(i,t) not zero or one.

**Blocker-clique equivalence.** A counterexample having principal basis H exists if and only if a pairwise compatible subset S of I intersects every blocker set of T.

Necessity: a counterexample's C columns, ignoring zero, duplicates and h_i, give S. If an anisotropic t survived (were compatible with all S), its lifted vector would be binary, nonzero, and not an adjacency row by q(t) not zero. Sufficiency: start with such S and enlarge it greedily to a maximal pairwise compatible subset of I; this cannot create a surviving anisotropic. Form C from the distinct selected columns and use D=C^T H^{-1} C. D is symmetric binary with zero diagonal; the resulting adjacency matrix has rank exactly r, and H has an edge since it is invertible. Every nonzero binary row-space vector restricts either to an h_i or a compatible isotropic mask; maximality means the latter is already among C. Thus every such vector is a row. This proves both directions, including arbitrary orders and duplicated rows. The block representation itself is standard in ACK; the hitting-clique reduction is the useful computational refinement.

## 2. Exhaustive obstruction search

At a recursion state, the already selected masks are compatible, U is the set of allowable remaining isotropic masks, and R is the surviving anisotropic masks. If R is empty, the search succeeds. Otherwise choose a t in R, preferably minimizing the number of blockers in U. Zero blockers makes the branch impossible. Any success must select at least one of its blockers. Enumerate these blockers in a fixed order. In the branch for i, restrict U to the masks compatible with i, exclude i itself and all earlier tried blockers, and intersect R with the masks compatible with i. This partitions all possible extensions according to the first blocker used, so no successful extension can be missed. Strict decrease of U guarantees termination. The code counts nodes and returns a witness on success. A t compatible with all I gives an immediate obstruction even before DFS. No randomized truncation, floating-point rank, or graph-order cutoff is used.

### Exact modular arithmetic

All computations of H inverse and pairings use P=2^31-1, a prime. For rank r<=10, the Hadamard bound gives |det H| <= r^(r/2), and every adjugate entry has absolute value at most (r-1)^((r-1)/2). Thus for binary b,c the absolute value of b^T adj(H)c is at most r^2 (r-1)^((r-1)/2). Even adding the determinant, the bound is at most 2,068,300 < P for r<=10. Consequently nonzero det is never lost, and the residues of q=0 or B in {0,1} are equivalent to the corresponding rational equalities, rather than merely probable modular tests. Products of residues fit signed 64-bit arithmetic. Subset sums compute pairings exactly modulo P. A nonzero rank-one adjacency matrix is impossible (zero diagonal and symmetry); rank zero has no edge.

### Graph-generation completeness

A graph key encodes lower-triangular adjacency in the order (1,0),(2,0),(2,1),... . Canonicalization uses the invariant ordered equitable refinement of an initial single color cell. Each refinement signature consists of the previous color and counts of neighbors in each previous color. If a nondiscrete partition remains, choose its smallest non-singleton cell, breaking ties by its color index; individualize each possible vertex as a fresh color, refine recursively, and minimize the resulting discrete adjacency key. Vertices in the same color cell with equal neighborhoods outside their pair may share one branch, since swapping them is an actual color-preserving automorphism. This is invariant under isomorphism by induction on the refinement tree; equal keys encode actual isomorphic relabelings. No isomorphism is assumed from a non-discrete color signature.

For complete generation, define the parent of a canonical key to be the canonical graph obtained by deleting its first minimum-degree vertex. From every canonical parent on r-1 vertices, append a new vertex with every possible neighborhood for which it has minimum degree in the resulting graph. Retain the canonical child only if its canonical parent is the input key (automatic if the new vertex is uniquely minimum-degree). Deduplicate within each parent. Every graph has such a parent and is isomorphic to an augmentation in its parent's list; different parents cannot emit the same canonical child. Sorted parent keys can be partitioned into disjoint contiguous index batches. As an independent generation diagnostic, the earlier unrestricted augmentation of every parent by all neighborhoods and global canonical-key deduplication gave the same counts and search statistics through r=9.

## 3. Completed exact census

[Executable](../sims/ack_rank_census.cpp), compiled locally with g++ -std=c++20 -O3 -march=native -pthread. Run the program with arguments 9 4 (rank and thread count). These are the completed counts from the canonical-parent run; ranks 2 through 9 were also independently matched by unrestricted augmentation:

| rank | unlabeled graphs | invertible | universal anisotropic | DFS nodes | max nodes |
|---:|---:|---:|---:|---:|---:|
|2|2|1|1|0|0|
|3|4|1|1|0|0|
|4|11|4|3|2|2|
|5|34|9|9|0|0|
|6|156|57|40|92|11|
|7|1044|354|335|80|7|
|8|12346|5795|3900|52214|548|
|9|274668|141494|118673|269930|129|
|10|12005168|7866527|5065144|1595253516|380233|

Every invertible H was excluded, proving the theorem through rank ten. The rank-ten run finished on 2 December 2026 at 14:56:55 UTC. All 92 disjoint half-open shards returned PASS. Their [exact counts](rank10-shards.csv) cover the sorted parent indices 0 through 274667 without a gap or overlap; the total number of distinct order-ten graphs is 12,005,168 (the known unlabeled count). The parent list independently generated by unrestricted augmentation was byte-identical to the canonical-parent list (git blob hash 8689c5f7ab0a3eacbc9fecb03e7f11cd1342850a). The exact executed source has git blob hash a707b70678bfc7a969bc361a02324557933fbeb2; the earlier cleaned source differs only in comments, unused declarations and include placement.

Reproduce: compile the linked source; run with arguments `9 4 parents9.txt` to write the sorted parent keys; then run `10 4 parents9.txt lo hi` on the half-open intervals in the CSV (3000 parents each, except the last). Each shard must return PASS and agree with all recorded counts. The local run evaluated 7,866,527 invertible rank-ten bases and 1,595,253,516 search nodes; maximum per basis 380,233. No claim is made for rank eleven.

## 4. Analytic companion: nonintegrality obstruction

Let U=im A. Define a well-defined bilinear form Q(Ax,Ay)=x^T A y on U: changing either preimage by a kernel vector leaves it unchanged. Write Q(z)=Q(z,z). Every adjacency row has Q=0 and the mutual pairing of any two rows is zero or one.

If G has clique number k>=2 and K is a maximum clique, z=A 1_K/(k-1) belongs to U intersected with the unit cube. Inside K the number of clique neighbors is k-1; outside K it is at most k-1 by maximal cardinality. Yet Q(z)=k/(k-1)>1. If every nonzero binary vector of U were a row, their convex hull together with zero would consist of vectors Aw with w>=0 and sum(w)<=1, for which Q(Aw)=w^T A w <= (sum w)^2<=1. Therefore the unit-cube slice of U is not integral in any ACK counterexample. In particular every graph with an integral cube slice satisfies ACK, and the following weaker integer-decomposition condition suffices: if A 1_K is a sum of k-1 binary vectors in U (zero allowed), it cannot be a sum of k-1 rows, since its Q value is k(k-1) whereas that of a sum of at most k-1 rows is at most (k-1)^2. This gives another route to a non-neighborhood binary vector in classes where the slice has the integer-decomposition property.

## 5. Status

The rank-ten theorem is a complete finite proof candidate for the companion bound, pending independent replay and review. Prior literature on low rank and the reported external disproof must be checked before claiming novelty of the bound. The exact minimum rank and a smaller counterexample than the reported rank 14 are the next tasks. No original verified count increment.
