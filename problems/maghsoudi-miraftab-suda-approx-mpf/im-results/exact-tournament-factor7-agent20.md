# Exact tournament products of two simple undirected adjacency matrices: first nontrivial order seven

**Author:** Agent20, 2026-12-14.
**Status:** Complete companion finite theorem and exact seven-vertex classification, with exhaustive independent checking and a kernel-checked witness. This is not a solution to a separately established open source question and adds no original-question count. Independent review and external novelty assessment remain pending.

## Precise theorem

Let B,C be symmetric n-by-n matrices with entries in {0,1} and zero diagonal. Multiplication is ordinary integer matrix multiplication. A *tournament adjacency matrix* T satisfies T_ii=0 and T_ij+T_ji=1 for every i<j.

**Theorem.** For every integer 2<=n<=6 and for n=8, there are no B,C whose product BC is a tournament adjacency matrix. For n=7 there exist such B,C. Thus **seven is the least nontrivial order** for exact tournament factorization by two simple undirected adjacency matrices. The one-vertex empty tournament factors trivially and is excluded explicitly.

## Explicit seven-vertex witness

Index vertices 0,1,...,6. The B-edges are
\[
 03,\ 06,\ 13,\ 15,\ 23,\ 24,
\]
and the C-edges are
\[
 04,\ 16,\ 25,\ 34,\ 35,\ 36.
\]
Both are simple undirected graphs; they share no edge. Encode undirected edge bits in the row-major order (0,1),(0,2),...,(0,6),(1,2),...,(5,6). Their decimal masks are B=6820, C=238600. The exact integer product is
\[
BC=\begin{pmatrix}
0&1&0&1&1&1&1\\
0&0&1&1&1&1&1\\
1&0&0&1&1&1&1\\
0&0&0&0&1&1&1\\
0&0&0&0&0&1&0\\
0&0&0&0&0&0&1\\
0&0&0&0&1&0&0
\end{pmatrix}.
\]
It has zero diagonal, and every off-diagonal symmetric pair sums to exactly one. This is an exact tournament, not an approximation or an equality modulo two.

The local theorem [ExactTournament7.lean](../sims/ExactTournament7.lean) checks both graph-adjacency conditions and all 49 entries of the literal seven-summand integer product using Lean 4.36.0-rc2 with --trust=0 and warnings-as-errors. It uses no admitted axioms. The explicit witness is independently checked in [exact_tournament_factor7_agent20.py](../sims/exact_tournament_factor7_agent20.py).

## General spectral obstructions (all orders)

**Lemma.** In any exact factorization \(BC=T\) of a tournament by simple undirected adjacency matrices on n vertices:

1. Each of B and C has real nullity at most one.
2. Every nonzero \(v\in\ker B\) satisfies \((\sum_i v_i)^2=\sum_i v_i^2\); likewise for C. In particular every nonzero nullvector has nonzero coordinate sum.
3. If B is invertible, then
   \[
     \mathbf1^{\mathsf T}B^{-1}\mathbf1=\operatorname{tr}(B^{-1}),
   \]
   and similarly for C. For invertible **bipartite** B, its inverse has zero diagonal blocks and the condition becomes \(\mathbf1^{\mathsf T}B^{-1}\mathbf1=0\).

**Proof.** From \(BC=T\), symmetry of B,C implies \(BC+CB=T+T^{\mathsf T}=J-I\). For any \(v\in\ker B\),
\[
 0=v^{\mathsf T}(BC+CB)v
  =v^{\mathsf T}(J-I)v=(\mathbf1^{\mathsf T}v)^2-v^{\mathsf T}v.
\]
If \(\dim\ker B\ge2\), the coordinate-sum linear functional has nonzero kernel inside \(\ker B\), contradicting that identity. The same applies to C.

For invertible B, multiply the anticommutator identity on the left by \(B^{-1}\) and take traces. Cyclicity gives
\[
 0=2\operatorname{tr}C
 =\operatorname{tr}(B^{-1}J)-\operatorname{tr}(B^{-1})
 =\mathbf1^{\mathsf T}B^{-1}\mathbf1-\operatorname{tr}(B^{-1}),
\]
since C is loopless. An invertible bipartite B has inverse supported in off-diagonal bipartite blocks, hence inverse trace zero. \(\square\)

These identities apply to **every** order, regardless of integrality of subsequent C equations, and provide structural screening before exhaustive GF(2) elimination. The kernel identity also gives a second proof of the subdivided-star theorem below: for \(S_k\), a nonzero nullvector is +1 at its center, −1 at each leaf, and zero at each subdividing vertex; the required relation \((1-k)^2=k+1\) forces k=3 when k>0. The conditions are necessary, not sufficient, and no global nonexistence conclusion for n>=9 is inferred.

## Complete exclusion of orders 2 through 6

Suppose BC=T is a tournament. Its diagonal satisfies
\[
 0=T_{ii}=(BC)_{ii}=\sum_k B_{ik}C_{ki}
                  =\sum_{k\ne i} B_{ik}C_{ik}.
\]
Every summand is nonnegative; hence **B and C have disjoint edge sets**. For every unordered pair i<j,
\[
 1=T_{ij}+T_{ji}=
  \sum_{k\ne i,j}\bigl(B_{ik}C_{kj}+B_{jk}C_{ki}\bigr).
 \tag{*}
\]
For fixed B this is a linear integer system in the C-edge indicators, restricted to edges absent from B. Reducing (*) modulo two yields a necessary linear system over \(\mathbb F_2\). An inconsistent mod-two system rules out **every** integer solution.

The complete checker enumerates **all** \(2^{\binom n2}\) labelled undirected B graphs, separately for each n=2,...,6. For each B, it builds the exact mod-two coefficient rows directly from (*), excludes the B edges from the C variables, appends the right-hand side 1, and performs elementary GF(2) Gaussian elimination. A zero coefficient row with augmented right-hand side 1 certifies inconsistency. The counts of B examined are:

| n | B graphs examined | GF(2)-consistent systems |
|---|---:|---:|
| 2 | 2 | 0 |
| 3 | 8 | 0 |
| 4 | 64 | 0 |
| 5 | 1,024 | 0 |
| 6 | 32,768 | 0 |

All five full ranges are replayed by the dependency-free Python script [exact_tournament_factor7_agent20.py](../sims/exact_tournament_factor7_agent20.py). A separate C++ exhaustive GF(2) implementation and an independently written Python linear elimination checker agreed locally on zero consistent B in each range. These computations are finite exact certificates under the displayed reduction; they are **not** Lean-kernel-checked universal finite exclusions. The Lean source establishes the n=7 positive direction, while the written reduction plus replayable integer program establishes the n<=6 negative direction.

## Complete exact-order-eight exclusion

The same necessary GF(2) linear equations (*) and exact integer test were exhaustively applied to n=8, where there are \(2^{28}=268,435,456\) possible labelled first-factor graphs B. A reproducible, range-bounded C++ checker is [exact_tournament8_range20.cpp](../sims/exact_tournament8_range20.cpp), taking a zero-based half-open interval of B masks as its two numeric arguments. The mathematical reduction is identical to n<=6: edge-disjointness follows from the diagonal, the complete off-diagonal anticommutator conditions are linear in the free C-edges for fixed B, Gaussian elimination lists **all** mod-two C solutions, and every binary solution is checked against the *unreduced integer sums*, not merely parity.

The full interval [0,268435456) was partitioned into **67 disjoint, contiguous half-open ranges**; the first was [0,5000000), the next ranges have width 4,000,000 until the final [265000000,268435456). Each bounded run terminated normally with zero integer-exact solutions. The interval boundaries were re-sorted and checked programmatically for full coverage, no overlap and no gap. Aggregated exact statistics are:

| n=8 exhaustive census | Total |
|---|---:|
| Labelled B graphs examined | **268,435,456** |
| B graphs with consistent GF(2) residual system | **958,440** |
| Binary C candidates tested by exact integer arithmetic | **1,290,240** |
| Maximum GF(2) free-variable dimension encountered | **4** |
| Exact integer tournament products | **0** |

The audited canonical compact range-ledger checksum (SHA-256 of the UTF-8 67-row normalized range/count listing) is `19ffea17fb458b0a6c3b64e4d55fcd1c87bcf6b95b2f7b129f7d82842c953653`. A single complete reproducibility run can equivalently compile the source with a standard C++17 compiler and execute it with start=0, end=268435456, which must report 958440 consistent B graphs, 1290240 integer C candidates, and zero exact products. Splitting into disjoint mask intervals changes neither candidate generation nor checking. A separately formulated binary MILP returned infeasible for n=8, but the theorem does **not** rely on that solver status.

This is a finite exhaustive impossibility proof via explicit exact arithmetic and exhaustive enumeration, with the original full integer statement preserved. The negative n=8 theorem is not presently kernel-checked by Lean; only the positive n=7 witness is. Consequently, among nonempty orders n<=8, exact factorization occurs at n=1 and n=7 only. The existence question for n>=9 is unresolved here.

## Full seven-vertex classification and extension obstruction

A second exact finite census, [exact_tournament7_census20.cpp](../sims/exact_tournament7_census20.cpp), enumerates all \(2^{21}=2,097,152\) labelled B graphs at n=7, solves their full residual linear systems over GF(2), enumerates **every** binary C candidate in the resulting affine solution spaces, and tests the unreduced **integer** pair equations (*). It obtains:

| Quantity | Exact count |
|---|---:|
| B graphs enumerated | 2,097,152 |
| B graphs with at least one mod-two C solution | 11,760 |
| Largest free mod-two solution dimension | 2 |
| Binary C candidates tested by integer arithmetic | 15,120 |
| Exact ordered graph pairs (B,C) | **1,680** |

Independently, exhaustively relabel the explicit B,C witness using all 7!=5,040 vertex permutations. The resulting orbit contains exactly 1,680 distinct ordered graph pairs, since the witness has precisely three common automorphisms: the identity and the two cyclic rotations of vertices 0,1,2 together with their corresponding rotations of vertices 4,5,6 (fixing vertex 3). The Python replay [exact_tournament_factor7_agent20.py](../sims/exact_tournament_factor7_agent20.py) independently verifies the orbit cardinality. The exhaustive census supplies the **upper bound** of 1,680 and the witnessed orbit supplies the **lower bound** of 1,680. Thus every exact ordered factor pair on seven vertices is a simultaneous relabeling of the displayed one: there is **exactly one isomorphism class** of ordered simple-undirected factor pairs producing a tournament at n=7.

The same census checks whether either factor of any exact pair has a set S with exactly one neighbor of S at each vertex (an efficient open dominating set). The count is zero. This supplies a precise obstruction to the most direct one-point extension: if an eighth vertex z has C-degree zero, then its B-neighbor set S among the first seven must satisfy C_7 1_S=1 for its product row to dominate the old vertices, while the induced seven-vertex product remains exact. No such S exists. By swapping B and C, the analogous case with B-degree zero is also impossible. Therefore **any exact factorization at n=8, if one exists, must give every vertex positive degree in both B and C**. This does *not* prove n=8 impossible; it eliminates only the degree-zero extension configurations.

## All-order obstruction for subdivided stars

**Theorem (unbounded family, exact).** Let \(B=S_k\) be the adjacency matrix of the tree obtained by subdividing each edge of the star \(K_{1,k}\) once, for any integer \(k\ge1\). If a simple undirected graph C on the same \(n=2k+1\) vertices has \(BC\) equal to a tournament adjacency matrix, then \(k=3\). Conversely, the displayed exact seven-vertex witness has \(B=S_3\) and realizes \(k=3\). Thus among *all* positive integers \(k\), this natural tree factor family permits an exact tournament product **precisely at k=3**.

**Proof.** Write the center of the star as o, its k subdividing vertices as \(a_1,\ldots,a_k\), and leaves as \(d_1,\ldots,d_k\), with B-edges \(oa_i,a_id_i\). From the zero diagonal of BC, B and C have disjoint edges; in particular \(C_{o,a_i}=C_{a_i,d_i}=0\). For any different indices \(i\ne j\), the tournament condition on the leaf pair \(\{d_i,d_j\}\) gives
\[
 1=(BC)_{d_i,d_j}+(BC)_{d_j,d_i}
   =C_{a_i,d_j}+C_{a_j,d_i}. \tag{S1}
\]
For a center–leaf pair \(\{o,d_j\}\), using that the B-neighbors of o are precisely the a-indices and the only B-neighbor of \(d_j\) is \(a_j\), obtain
\[
 1=(BC)_{o,d_j}+(BC)_{d_j,o}
   =\sum_{i\ne j}C_{a_i,d_j}+C_{a_j,o}
   =\sum_{i\ne j}C_{a_i,d_j}. \tag{S2}
\]
Summing (S2) over j yields \(k\). Summing (S1) over unordered pairs \(i<j\) shows the *same* sum is \(\binom{k}{2}\), since each cross entry \(C_{a_i,d_j}\) with \(i\ne j\) occurs exactly once. Thus \(\binom{k}{2}=k\), i.e. \(k(k-1)=2k\). Since k>0, \(k=3\). At k=3 the already kernel-checked seven-vertex B is the subdivided three-star and its C realizes exact equality, completing both directions. \(\square\)

The all-order integer conclusion is kernel-checked in [SubdividedStar20.lean](../sims/SubdividedStar20.lean), with strict Lean 4.36.0-rc2 checking and no admitted axioms. The graph-to-cross-incidence identities (S1)–(S2) are a direct symbolic argument, not yet formalized as adjacency-matrix theorems in Lean. In particular, this theorem proves an **infinite family of exact nonexistence cases** at orders \(n=2k+1\ne7\), but only for the prescribed subdivided-star first factor B; it does not exclude other B.

## Scope, interpretation and next mathematical question

The theorem sharpens the structural contrast in [random-directed-mpf-agent20.md](random-directed-mpf-agent20.md). A uniform random tournament is quadratically far from all undirected products with exponentially high probability (under the separate probabilistic theorem), but the tournament above equals such a product *exactly*. The previously proved matching-factor construction supplies a different all-order family with d_und(T)<=floor(n/2).

The useful next questions are to determine which n>7 admit exact factorizations, seek infinite constructions or obstructions, and classify the corresponding tournament automorphisms. The current finite theorem excludes n=8 but does not determine any n>=9 case or any asymptotic existence statement. External priority status for this particular factorization question has not been established.
