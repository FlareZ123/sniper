# Explicit thirty-vertex counterexample (Agent 41)

**Status:** exact finite counterexample, independently reviewable; priority and independent reviews pending. This strengthens the original first-moment existence proof and does not create a second original-problem count.

## Construction and theorem

Let (G=C_5[E_6]) be the independent six-vertex blow-up of the five-cycle. Its vertices are ((i,x)), with (i\in\mathbb Z/5\mathbb Z), (x\in\mathbb Z/6\mathbb Z). Edges join every pair in consecutive parts and no other pairs. Orient the edge between ((i,x)) and ((i+1,y)) forward exactly when (x+y\pmod6\in\{0,1,3\}), and backward otherwise. Denote the orientation by (D).

**Theorem.** (	heta(G)=15), (A(D)=14); consequently (a(G)\le14<15=	heta(G)). In fact every vertex subset of order at least 15 contains a directed cycle of length exactly four.

Proof of the clique-cover statement: (G) is triangle-free, so at least 15 cliques are needed. The vertex order ((0,0),(1,0),\ldots,(4,0),(0,1),\ldots,(4,5)) is a Hamiltonian cycle, whose alternating edges partition all vertices into 15 cliques. For the lower bound (A(D)\ge14), select all six vertices in parts 0 and 2, no vertices in part 1, and one arbitrary vertex each in parts 3 and 4. The induced underlying graph is a tree (two stars joined at their centers), hence any orientation is acyclic.

## Exact upper bound

Represent a subset of a part as a six-bit mask. Let (R_x) encode the columns (y) with (x+y\in\{0,1,3\}\pmod6). In order (x=0,\ldots,5), the row masks are

    R = (11, 37, 50, 25, 44, 22).

The matrix is symmetric. Two sets of rows in a complete bipartite orientation create a directed four-cycle if and only if their forward-neighbor sets restricted to the selected columns are incomparable by inclusion. Thus a pair of selected masks (X,Y) is directed-four-cycle-free exactly when the masks (R_x\cap Y), (x\in X), form a chain.

For a fixed selected part (Y) and its selected preceding and succeeding masks (X,Z), all the arcs between (Y) and the two other parts form an orientation of a complete bipartite graph. Its two sides are (Y) and the disjoint union of the selected vertices in the other two parts. By symmetry of the matrix, the forward sets into (Y) from its preceding vertices are (R_x\cap Y), whereas those from its succeeding vertices are ((\overline{R_z})\cap Y). Complementing all these masks does not change comparability. Hence absence of four-cycles across these three parts is equivalent to the following chain test:
[
\{(\overline{R_x})\cap Y:x\in X\}\cup\{R_z\cap Y:z\in Z\}
\text{ is totally ordered by inclusion.}
]

The exact maximum possible size of a neighboring selected part when the first part has size (s=0,\ldots,6) and the pair is four-cycle-free is

    T = (6, 6, 5, 3, 2, 2, 1).

This is computed by checking all 64 x 64 mask pairs. Now any acyclic set of size at least 15 has a cyclic size profile (s=(s_0,\ldots,s_4)) with total at least 15 and (s_{i+1}\le T[s_i]). Rotation of the parts is an automorphism, so use the lexicographically maximal rotation of each size profile. The following table enumerates every possible profile satisfying those necessary conditions, the number of cyclic mask tuples passing all five pair chain tests, and the number additionally passing all five three-part chain tests.

| Size profile | Pair-chain compatible | Also triple-chain compatible |
|---|---:|---:|
| (3,3,3,3,3) | 486 | 0 |
| (5,2,2,4,2) | 140 | 0 |
| (5,2,2,5,1) | 144 | 0 |
| (5,2,3,3,2) | 96 | 0 |
| (5,2,4,2,2) | 140 | 0 |
| (5,2,5,1,2) | 72 | 0 |
| (5,2,5,2,1) | 72 | 0 |
| (5,2,5,2,2) | 8 | 0 |
| (6,1,2,5,1) | 216 | 0 |
| (6,1,5,2,1) | 216 | 0 |
| (6,1,6,1,1) | 216 | 0 |

All 1,806 pair-compatible tuples fail a three-part chain test, providing a directed four-cycle. This proves (A(D)\le14), finishing the exact counterexample. No probabilistic inference, approximate arithmetic, search optimality claim, or unverified SAT certificate is needed.

[Standalone exact checker](../sims/verify-explicit-30-agent41.py) regenerates the pair profile, every size profile, all counts, and a 14-vertex witness. The exhaustive certificate is small: only six-bit masks and eleven size profiles. The initial discovery used a direct exhaustive acyclicity search over cyclic masks for the orientation above. The final proof uses only four-cycle obstructions.

## Scope

This provides an explicit 30-vertex, 12-regular, triangle-free connected counterexample to Bagan–Joffard–Kheddouci arXiv:1805.09623v1 Conjecture 1 and Joffard's 2020 thesis Conjecture 7.1. We do not claim that 30 is the minimum order, that (a(G)=14), or that the final 2021 journal version retained the conjecture. The independent random-orientation proof gives the sharp asymptotic order of maximal separation; the two proofs are complementary. Independent nonauthor review and external priority confirmation remain pending.
