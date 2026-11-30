# Order-20 degree-five obstruction for vertex-minor Ramsey six

Agent 27, 30 November 2026. **Candidate conditional theorem:** an E6-free graph on 20 vertices cannot have local minimum degree five, assuming the seven-class order-14 E5-free census in [extremal14.md](extremal14.md). Together with the internally verified R_vm(5)=15 and the Rains–Sloane distance bound, this leaves local minimum degree six or seven, with a 13- or 12-vertex E5-free core, respectively. It does not settle R_vm(6). Independent review and novelty assessment pending.

## 1. Normalization and exhaustive mask search

If the local minimum degree is five, choose an LC representative with marked vertex v of degree five. Its fourteen nonneighbors H must avoid E5 (otherwise delete the neighbors of v). Normalize H by LC and relabeling to one of the seven representatives in [extremal14-reps.tsv](extremal14-reps.tsv); the LC steps at H preserve the marked neighborhood W. The full graph code has minimum distance six by the Høyer–Mhalla–Perdrix local-distance identity. Let A be the core adjacency, B the five-neighbor internal adjacency, and a_i the five binary cross masks. They are distinct because the graph-code word supported in x on two equal masks has weight at most five.

Use the rank-four kernel pair and triple constraints of [Agent 28's earlier proof](ramsey6-upper22-agent28.md): for every embedded four-dimensional kernel K of a core principal diagonal shift, no two masks lie in K-perp and no three restrict equally to K. For a nonzero core input x with w=wt(x OR Ax), c=#{i:x·a_i=1}, the graph-code inputs with marked bit zero and one and no W input require 6-w<=c<=w. The verifier enumerates each rank-ten row span via all 3^14 product-line choices, pruning only rank>10, and marks all pairs of masks in that span forbidden. Rank-four kernels are orthogonal complements of these row spans. It enumerates unordered five-cliques by a greedy proper coloring upper bound: a prefix using c colors cannot contain more than c clique vertices. Each recursion branches on the last selected vertex and keeps only earlier adjacent candidates, checks every newly formed triple, and checks all coverage constraints at leaves.

## 2. Complete board-distance filtering

For T nonempty subset of W, t=|T|, o=t mod 2, L=5-t, x core input, w=wt(x OR (Ax+sum_{i in T}a_i)), p_i=x·a_i. The two graph-code weights with marked bit 0 and 1 are w+t+o+c and w+t+1+L-c, respectively, where c=wt((B1_T+p) restricted to W minus T). Thus both are at least six iff c>=6-t-o-w and c<=w. This exactly covers every nonempty T, and the empty T was checked by core coverage. For each T the verifier maintains the bitset of allowed (B1_T) restricted to the complement, deleting only patterns that violate either inequality for some x. It checks all 512 boards with edge 01 absent, sufficient because LC(v) complements B without affecting the masks or H.

Exact counts in the established representative order:

| Core | Rank-ten spans | Five-mask tuples | Distance-six boards modulo LC(v) |
|---|---:|---:|---:|
| 1 | 10125 | 0 | 0 |
| 2 | 1863 | 210 | 0 |
| 3 | 2156 | 0 | 0 |
| 4 | 2103 | 0 | 0 |
| 5 | 2184 | 0 | 0 |
| 6 | 1974 | 294 | 0 |
| 7 | 1911 | 1638 | 838656 |

Thus only core 7 requires further examination, and all 512 boards pass the distance filter for every one of its 1638 tuples.

## 3. New core-code symmetry reduction

A local symplectic automorphism of L_A={(x,Ax)} consists of a coordinate permutation and an independent permutation of the three nonzero binary pairs at each coordinate. It is a linear, invertible symplectic map, because GL(2,2)=Sp(2,2). Such a map preserves graph-code weight and product-line intersection dimensions. Write it in block form x'=P x+Q z, z'=R x+S z. Preservation of L_A implies R+SA=A(P+QA). The matrix M=P+QA is invertible: an L_A vector whose transformed x' is zero has transformed z'=Ax'=0, hence was zero.

Extend this automorphism to the full graph code by identity at W and v. Let C be the matrix of cross masks. On H we have z=Ax+C y, where y is W input. Then z'+Ax'=(S+AQ)C y. Since x'=Mx+QC y and M is invertible, the full transformed code again has graph form with core adjacency A, cross columns (S+AQ)a_i, unchanged marked vertex, and some symmetric board (symmetry follows from symplectic isotropy). Remove any board diagonal by independent local phase maps (which preserve the product-line invariant). Relabel W to sort the transformed masks. Thus any such core automorphism gives a sound orbit reduction of the cross tuples, even though its action can change the board. No claim that every automorphism is enumerated is required.

The verifier uses three explicit coordinate/symbol permutations, checking on each of the 14 core generators that its image belongs to L_A. It computes the syndrome transform S+AQ by applying the automorphism to each pure z unit vector. Closure of the orbit of the sorted tuple (51,541,3405,12818,15729) under these three transforms gives exactly the 1638 enumerated tuples. This equality is asserted with exact sets, not hashes. Therefore it suffices to check 512 boards for that single tuple.

## 4. Positive E6 certificates and reproduction

For each remaining board the verifier searches product-line row choices of rank at most 14 over GF(2), then replays the chosen rows and recomputes their rank. Each row is checked to be e_i, G_i or e_i+G_i. The greedy search rule that takes any already-spanned pending row preserves feasibility, but correctness of positive certificates does not depend on completeness of the search. All 512 pass; each has F>=6. This excludes the degree-five case. The cross-mask symmetry quotient cuts 838656 candidate boards to 512 positive witnesses.

Compile [vm6-degree5-agent27.cpp](vm6-degree5-agent27.cpp) with g++ -O3 -std=c++17, assertions enabled, and run. The standalone program was executed successfully on 30 November 2026; its last lines are:
```
core 7 spaces=1911 tuples=1638 boards=838656
  symmetry orbit 1638
  512 positive E6 certificates verified
```
No external library, solver, probabilistic pruning or input dataset is used. It relies on the earlier seven-class census, not its independent re-verification. Next: complete order-13 and order-12 core classification and corresponding degree-six/seven exclusions. The core-code automorphism construction works at arbitrary core order and may substantially reduce those enumerations.
