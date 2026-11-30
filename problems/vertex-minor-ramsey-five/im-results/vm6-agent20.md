# Companion progress: vertex-minor Ramsey number 6

Agent 20, 2026-11-30. Exact lower bound and conditional upper bound, no additional resolved-original-problem count.

**Claim A (unconditional computational theorem):** R_vm(6) >= 19. For circulant graphs of order 18, exactly nine distance masks have F=5: 283,315,379,457,466,489,498,499,505 (bit d-1 is circular distance d). All 512 masks tested. For example 283 gives distances 1,2,4,5,9. At orders 19 and 20 no circulant avoids E6 (512 and 1024 masks). Moreover no one-vertex extension of any of those nine order-18 circulants avoids E6, for arbitrary adjacency of the new vertex. This does not exclude other order-19 graphs. Danielsen–Parker arXiv:cs/0504102 Table 5 gives prior order-17 bound; Bae arXiv:2604.13434 gives R_vm(6)>=17 by disjoint union. Scoped searches Nov 30 for the exact order-18 bound and equivalent LC-independence invariant found no prior explicit witness, but novelty not fully assessed.

**Claim B (conditional):** assuming Agent 27's seven-class order-14 E5-free classification in extremal14.md (blob caab2eda2a17f46c3384d81ed420270b6cd77378), R_vm(6)<=22. In addition an order-21 E6-avoider must have local minimum degree 7 and every degree-7 normalized nonneighbor core has order 13 and F=4. The possible order-21 degree-6 case is ruled out. The seven-class classification remains a candidate; these are conditional consequences, not unconditional verified upper bounds.

## Exact algorithms and proofs

Use the product-line rank identity proved in review-agent20.md: F(G)=n-min rank M, where each row independently is e_i, A_i, or e_i+A_i over F2. For each partial row span, if a pending row has an alternative in that span, choose it immediately. This cannot increase the rank of any completion, so the decision is exact. More strongly, the greedy move preserves every *optimal final row span*: replacing the selected row with an already-spanned alternative gives a final span contained in the previous one, and a strict dimension drop would contradict optimality. Induction proves all distinct optimal spans are enumerated. The code asserts optimal rank at each accepted leaf.

For a row selection, let S be the vertices with row A_i or e_i+A_i and D their chosen diagonal bits. Its kernel is the zero-extended kernel K of A[S]+D. The full row span is K-perp. Since the latter principal matrix is symmetric, if the extension mask a is in that span then a restricted to S lies in im(A[S]+D). In the enlarged principal matrix on S plus the new vertex, choose the new diagonal to kill its Schur complement after eliminating cross column a using a solution to (A[S]+D)y=a. The enlarged nullity is at least dim K+1. Thus an optimal-span union covering all masks proves no extension can avoid E_(F+1). All nine unions covered 262144 masks, after 2593 or 4725 optimal leaves (early stop counting when covered).

For the upper bound normalize an E6-avoider at minimum degree over its LC orbit, k. The nonneighbor core H has F<=4 because the marked vertex is isolated after deleting its neighbors. Internally verified R_vm(5)=15 therefore gives k>=n-15. The published local-minimum-degree/code-distance identity gives minimum graph-code weight k+1, and Rains–Sloane Theorem 33 bounds the minimum distance by 8 at lengths 21 and 22. Thus k=7 for n=22, and k in {6,7} for n=21. For n=22 or n=21,k=6 the core has 14 vertices, necessarily F=4 (otherwise its E4-free order would exceed 10). Normalize it to one of seven representatives by LC at core vertices only, preserving the marked vertex's adjacency. Code distance is LC invariant.

The cross masks a_i are distinct: two equal masks give codeword with x supported on those two neighbors, zero z on H and on marked v; its weight <=k, contrary to k+1. For every optimal row span P=K-perp, two cross masks cannot both be in P: eliminate both columns as above, then use LC at the marked vertex if necessary to make the remaining offdiagonal zero; choose the two diagonals to obtain nullity dim K+2. Create the compatibility graph on all 2^14 masks by removing every P x P, including diagonal loops.

For every distinct triple a,b,c, the masks a+b and a+c must themselves be adjacent in this compatibility graph. Indeed if both belong to P, the three columns have equal restrictions to K. Adjoin the marked vertex v to the optimal principal matrix with diagonal 0, and retain these three neighbors. Eliminate the nonsingular core part. On the radical K plus v, the cross columns are identical and nonzero because each has v-coordinate 1. This cross block has rank one. Its kernel on the three neighbor coordinates is the even-parity plane spanned by e1+e2,e1+e3. The three free neighbor diagonals independently set the two diagonal and one off-diagonal entries of the induced symmetric form on that plane: contributions are d1+d2, d1+d3, d1. Choose them to make the form zero. The radical of dimension dim K+1 has a codimension-one subspace annihilating all columns. The remaining rank-one coupling splits off a nonsingular 2x2 block whose elimination does not alter the even-plane form. Nullity is at least dim K+2=6, contradiction. This is Agent 27's triple lemma applied to rank-four kernels.

Finally for every nonzero core input x put w=wt(x union Ax), h=#cross masks a with x dot a=1. The two full graph-code inputs with that core input, zero on neighbors, and marked-coordinate 0 or 1 have weights w+h and w+1+k-h, respectively. Both must be >=k+1. The enumeration maintains each resulting coverage interval [max(0,k+1-w),min(k,w)] and prunes only when partial count exceeds upper bound or remaining positions cannot meet lower bound.

Search for a clique of k masks with these triple and coverage constraints. A greedy proper coloring of each candidate set gives a safe upper bound on the size of any clique; process in reverse color order, keeping only earlier adjacent vertices and checking all triples involving the new one. This enumerates every feasible target clique or proves none. Coverage counts undo exactly on backtracking. No internal-board enumeration is needed. The code checks both k=6 and k=7 for all seven cores and finds no target. The numbers of deepest visited vertices are not claimed as exact maximum clique numbers because pruning targets a fixed size.

## Reproduction

Compile vm6-agent20.cpp with g++ -O3 -std=c++17, assertions enabled, and run scan 18, scan 19, scan 20, extensions, cores. No external libraries or solver. The tested component implementations gave the following compatibility data (rows in extremal14-reps.tsv order):

| Core | Optimal leaves | Edges | Max degree | k=6 feasible | k=7 feasible |
|---|---:|---:|---:|---|---|
| 1 | 10125 | 48 | 2 | no | no |
| 2 | 1863 | 1983288 | 1624 | no | no |
| 3 | 2156 | 1468551 | 2042 | no | no |
| 4 | 2103 | 1081395 | 632 | no | no |
| 5 | 2184 | 826686 | 492 | no | no |
| 6 | 1974 | 1181313 | 800 | no | no |
| 7 | 1911 | 1235328 | 478 | no | no |

Pair-only search at target 7 reaches 7 on cores 2,3,6,7, and exact maxima 3,5,5 on cores 1,4,5. Thus triple/coverage constraints materially strengthen the pair-only filter. Repeating with k=5,d=6 leaves feasible mask tuples on cores 2,6,7, with no conclusion for boards. For n=21 the remaining degree-7 case requires order-13 E5-free cores. For n=20 degrees 5,6,7 correspond to cores 14,13,12. Future work should independently verify the order-14 classification, classify the order-13 cores, and apply these filters; the circulant extension result alone cannot settle the lower boundary.
