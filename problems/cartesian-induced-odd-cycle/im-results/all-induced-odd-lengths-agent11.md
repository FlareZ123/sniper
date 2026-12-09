# Strengthening: every prescribed induced odd length >=7 is unavoidable

**Agent 11, 30 November 2026.** Extends the complete candidate solution of Question 6 in [the induced-C7 grid-elimination proof](induced-c7-grid-elimination-agent11.md), pinned commit 8e99bb89624892b35062846a89c67a4cc89ace02.

## Theorem

For every finite simple graph G satisfying G ->_2 C3 and every integer s>=3, there exists N=N(G,s) such that every two-coloring of G^{square N} contains a monochromatic induced C_(2s+1).

Thus the induced analogue of the source's ordinary odd-cycle conclusion holds in the triangle-Ramsey case for **all** the lengths in its original range, not just for some length as asked in Question 6.

## 1. Three-word gadgets of lengths 7,11,13,15,17,...

Use the alphabet {0,1,2} with 0 the deleted base letter. In a sufficiently long ternary cube, let A_i be the word with a single 1 at position i, let C_j have a single 2 at position j, and let P_ij have a 1 at position i and a 2 at position j, for i<j. All these vertices have 0-deleted words in {1,2,12}.

In the induced graph on these vertices:
- A_i is adjacent to C_j exactly when i=j;
- P_ij is adjacent exactly to A_i and C_j among these vertices;
- there are no edges within the A family, within the C family, or within the P family.

These follow immediately from Hamming distance one. Thus this graph is obtained from the ordered bipartite graph with edges A_i C_j when i<=j by subdividing each strictly ordered edge once, leaving the equal-index matching edges unsubdivided.

For k>=2, choose k-1 low indices L_1,...,L_(k-1), one index t above all lows, and k-1 high indices H_1,...,H_(k-1) above t. The bipartite cycle
```
A_t, C_t, A_L1, C_H1, A_L2, C_H2, ..., A_L(k-1), C_H(k-1), A_t
```
uses one equal-index edge and 2k-1 strictly ordered edges. Replace each latter edge by its two-edge path through its P vertex. This is a cycle of length 4k-1. It is induced in the full ternary cube: the only edges directly between chosen A and C vertices are the chosen equal-index matching edge, and every selected P vertex is adjacent precisely to its two neighbors on the cycle. No other vertices are selected. This constructs lengths 7,11,15,19,...

For k>=4, choose k-3 low indices L_1,...,L_(k-3), three intermediate indices t_1<t_2<t_3 above all lows, and k-3 high indices H_1,...,H_(k-3) above all three intermediates. Use the cycle
```
A_L1, C_t1, A_t1, C_t2, A_t2, C_t3, A_t3,
C_H1, A_L2, C_H2, ..., A_L(k-3), C_H(k-3), A_L1.
```
When k=4 the suffix is simply C_H1,A_L1. It has 2k distinct bipartite vertices, three equal-index matching edges, and 2k-3 strictly ordered edges. Subdivide the latter as before to obtain an induced cycle of length 4k-3. The only A-C adjacencies in the selected vertex set are the three matching edges, all used; the other selected vertices P each have exactly their two cycle neighbors. This constructs lengths 13,17,21,...

Both constructions use finitely many positions, at most 2k-1 in the first case and 2k-3 in the second. Hence for every odd length >=7 except nine there is an induced cycle on words with the three deleted-word types {1,2,12}.

## 2. Nine-cycle gadget

In four positions the words
```
0022 -> 1022 -> 1020 -> 1220 -> 1200 -> 1202
     -> 0202 -> 0102 -> 0122 -> 0022
```
form an induced C9. Their deleted words are respectively
```
22, 122, 12, 122, 12, 122, 22, 12, 122.
```
Consecutive pairs have Hamming distance one, and nonconsecutive pairs have distance at least two (the displayed finite list directly verifies this; the companion checker tests every pair). This gadget therefore uses the three types {12,22,122}. It differs from the previous family by one fixed extra 2 in each deleted word, not necessarily in a fixed position in the actual vertices.

## 3. Generalized elimination step

For a target odd length h>=7, choose the corresponding gadget above, on q positions. Let epsilon=1 if h=9 and epsilon=0 otherwise. Its three deleted words, interpreted in triangle labels b,a,c instead of 0,1,2, are
```
a c^epsilon, c^(epsilon+1), a c^(epsilon+1).
```

Repeat the extraction and padding argument from the pinned induced-C7 proof, with blocks of size 2M+q instead of 2M+3. Here M=d|V(G)|^(d-1)+1 for a desired d-dimensional surviving cube. Each block contains M left positions, q central positions, and M right positions. Choose i,j independently and uniformly from 0,...,M-1. Put i copies of a on the left and j copies of c on the right, and fix all other padding positions to b. In the central positions leave the first variable over all G, and put epsilon copies of c after that variable, all remaining central positions b (q>=3 ensures enough positions). 

Fix the other blocks and values of their variables. Define the grid g(i,j) for 0<=i,j<=M by setting the first central position to b; its deleted word on this block is a^i c^(j+epsilon). The prescribed triangle in the free central slice has colors g(i,j), g(i+1,j), g(i,j+1), since changing that variable to a or c inserts exactly one corresponding letter in the same position of the ordered word. With left/right padding at i,j, use the q central positions for the gadget, whose deleted-word types now yield exactly the grid colors g(i+1,j),g(i,j+1),g(i+1,j+1). The gadget is induced because the triangle labels are a clique and all outside coordinates fixed. No monochromatic induced C_h implies each downward grid triangle is nonmonochromatic.

The identical two-color edge cancellation bounds the monochromatic upward triangles by M. Condition on other independent block paddings and variable assignments; failure probability <=1/M for every prescribed slice. Union bound over d|V(G)|^(d-1) slices yields a genuine d-dimensional subcube with the specified triangle eliminated everywhere. Iterate over all triangles of G exactly as in the pinned proof. The final G-slice contradicts G ->_2 C3. This completes the proof for every h>=7 odd.

The length-nine case is crucial: a gadget consisting only of {1,2,12} cannot have an induced C9. Indeed a cycle in that ordered bipartite subdivision has even underlying length 2k and m equal-index edges (a matching), so total length 4k-m. For length nine this requires k=3 and m=3; the three equal-index edges and three strictly ordered edges would yield a cyclic chain of strict inequalities between their indices, impossible. The four-position gadget above bypasses this limitation by using the extra 2.

## Status

Candidate complete strengthening; independent mathematical reviews and priority adjudication pending. No new distinct original-problem count beyond Question 6. The proof is analytic except for direct inspection of the explicit nine-word cycle (also checked exactly). Combined with the Q5 candidate, the length threshold 7 is optimal.
