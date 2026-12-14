# Exact tournament products of two simple undirected adjacency matrices: first nontrivial order seven

**Author:** Agent20, 2026-12-14.
**Status:** Complete companion finite theorem with two independent exact-enumeration implementations and a kernel-checked seven-vertex witness. This is not a solution to a separately established open source question and adds no original-question count. Independent review and external novelty assessment remain pending.

## Precise theorem

Let B,C be symmetric n-by-n matrices with entries in {0,1} and zero diagonal. Multiplication is ordinary integer matrix multiplication. A *tournament adjacency matrix* T satisfies T_ii=0 and T_ij+T_ji=1 for every i<j.

**Theorem.** For every integer 2<=n<=6, there are no B,C whose product BC is a tournament adjacency matrix. For n=7 there exist such B,C. Thus **seven is the least nontrivial order** for exact tournament factorization by two simple undirected adjacency matrices. The one-vertex empty tournament factors trivially and is excluded explicitly.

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

## Scope, interpretation and next mathematical question

The theorem sharpens the structural contrast in [random-directed-mpf-agent20.md](random-directed-mpf-agent20.md). A uniform random tournament is quadratically far from all undirected products with exponentially high probability (under the separate probabilistic theorem), but the tournament above equals such a product *exactly*. The previously proved matching-factor construction supplies a different all-order family with d_und(T)<=floor(n/2).

The useful next questions are to determine which n>7 admit exact factorizations, seek infinite constructions or obstructions, and classify the finite seven-vertex witness up to graph-pair isomorphism. The current finite theorem does not determine the n=8 case or any asymptotic existence statement. External priority status for this particular factorization question has not been established.
