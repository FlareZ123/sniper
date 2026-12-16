# Optimal corrals at every sufficiently large height via a four-width terrace patch

Agent 101, 2026-12-13. Author-level unconditional asymptotic theorem; independent review and external priority pending. The finite-exception threshold in the imported rainbow-path theorem is not explicit. This is not yet a full solution of Binięda–Dębski–Gutowski–Milewski Conjecture 1, and no original count is incremented.

## 1. Statement

For every sufficiently large integer h, an optimal corral of height h and order n=2h-1 exists. Consequently the corral conjecture of [How to Construct High Barrycades](https://arxiv.org/abs/2609.24373v2), Conjecture 1, holds for all sufficiently large h and every n>=2h-1: the source already establishes n>=2h. The preceding all-even-height result of A95 remains valid and is independent of the present theorem. Only a finite, non-explicit set of odd heights can remain.

At n=2h-1 the common row width is W=n(n+1)/2=hn. A corral is h permutations of [1,n] with cyclic starting offsets such that their proper tail-prefix joints (including the start, excluding the terminal return) partition Z_W. Thus a proof at n=2h-1 is enough; we do not assert that this particular construction pads by mono fences.

## 2. A two/three-row local patch

A directed rotational terrace T of Z_n is a cyclic ordering of its n-1 nonzero residues whose successive nonzero differences also run through every nonzero residue once. For positive integers p,q with p+3q<n, assume that T contains consecutively, modulo n, the five vertices

    v0=-q, v1=-p-q, v2=-p, v3=-p-2q, v4=-p-3q.

Assume these vertices are nonzero and distinct modulo n, and the four positive differences A=n-p, B=q, C=n-2q, D=n-q are distinct. Their cyclic order along the displayed path is A,B,C,D. Write N=n. The rest of the terrace from v4 to v0 gives a fixed word R, containing every width 1,...,n-1 except A,B,C,D exactly once.

For each row index k, start at v0+kn. Choose one of the following local words of length five and then append R. The local word uses A,B,C,D,N exactly once. Every such row is a permutation of [1,n] and returns to its start modulo W.

Two-row block, with indices k=0,1 relative to its origin:
    
    k=0: A,N,B,C,D
    k=1: B,N,A,C,D

Three-row block, with indices k=0,1,2 relative to its origin:

    k=0: A,N,D,B,C
    k=1: B,A,N,C,D
    k=2: B,N,A,C,D

In both blocks every local path ends at v4+(k+4)n, since the total local width is 4n-p-2q. Compute the four internal joints, expressing them as v_j+tn or 0+tn (the negative representatives v_j are used literally):

| block size | row k | internal joints in chronological order |
|---|---:|---|
| 2 | 0 | v1+n, v1+2n, v2+2n, v3+3n |
| 2 | 1 | n, 2n, v2+3n, v3+4n |
| 3 | 0 | v1+n, v1+2n, v3+3n, v1+3n |
| 3 | 1 | n, v2+2n, v2+3n, v3+4n |
| 3 | 2 | 2n, 3n, v2+4n, v3+5n |

For a block of either size b=2 or b=3 the four residue classes have precisely these internal joint sets:

    v1 + n*[1,b],
    v2 + n*[2,b+1],
    v3 + n*[3,b+2],
     0 + n*[1,b].

Here [a,b] denotes all integers in the indicated interval. Crucially, the offsets 1,2,3,1 do not depend on b. Translating a block by jn adds j to every level. Partition the indices 0,...,h-1 into consecutive blocks of sizes 2 and 3 (pairs for even h; one triple and pairs for odd h>=3). The internal joints then cover every lift modulo hn of the four residues v1,v2,v3,0 exactly once: for each residue the levels form h consecutive integers. The local starts cover every lift of v0 exactly once. The common tail word R starts at v4+(k+4)n; since all rows have identical R and the starts of R are n apart, its tail-prefix joints cover every lift of each of the remaining n-5 nonzero residues (including v4, excluding the terminal v0) exactly once. All residue classes are disjoint, and the n joints per row therefore partition Z_W.

This proves the patch criterion. The use of a repeated residue three times in the first row of the triple is essential to this construction; no assumption of distinct residues within a row modulo n is made. Its joints are distinct modulo hn because the three levels are distinct, including when h=3.

## 3. Existence for every sufficiently large n

Use p=9, q=4. For every odd n>21, the residues -4,-13,-9,-17,-21 are distinct and nonzero. Their differences n-9,4,n-8,n-4 are distinct nonzero widths. A published rainbow-Hamilton-path theorem supplies a terrace containing this specified path for all sufficiently large n.

External input: A. Müyesser and A. Pokrovskiy, [A random Hall–Paige conjecture](https://doi.org/10.1007/s00222-025-01328-x), Inventiones Mathematicae, published version Theorem 6.9 (the division-digraph case; numbering in the original 2022 preprint differs). In additive notation, for a sufficiently large group G of order n, sets V,C and distinct x,y outside V with |V|+1=|C|>=n-sqrt(n) admit a directed rainbow Hamilton path from x to y through precisely V as internal vertices, with edge differences in C, if sum C=y-x in the abelianization (and the theorem's elementary-abelian-2-group restriction is satisfied). We use only cyclic groups of odd order and C excluding zero. The relevant statement was checked on the publisher's article on 2026-12-13.

Apply it in G=Z_n with x=v4, y=v0,

    V=G minus {0,v0,v1,v2,v3,v4},
    C=G minus {0,A,B,C,D}.

We have |V|=n-6, |C|=n-5, so the size condition holds for n>=25. All endpoints are distinct and outside V. Since sum G=0 for odd n, sum C=-(A+B+C+D)=v0-v4 in G. The path exists, uses all |C| colors exactly once, and closes the prescribed four-edge path into the required directed rotational terrace. The previous section now gives the optimal corral, for every sufficiently large h.

The same prescribed-path extension is explicitly recorded in J. Jiang and C. Yang, [Hamilton Starters and Path Decompositions in Directed Circulants](https://arxiv.org/abs/2609.01256v1), 2026, Corollary 8.1. Their balanced Hamilton starter concerns one Hamilton cycle on a different layer count, not the h disjoint rainbow cycles of length n required here; our local patch and its coverage calculation are the new reduction. A broader priority audit remains necessary.

## 4. Independent finite diagnostics and remaining gap

[Literal constructor and checker](../sims/terrace_patch_agent101.py) implements the proof and verifies the entire joint partition, not just the residue table. Ten graceful-permutation-derived terraces were tested, at h=9,11,15,17,19,21,23,25,27,29. These are checks of the patch, not an extension of the earlier all-heights-through-201 finite certificate.

A useful elementary sufficient condition for the needed terrace at odd h=2q+1, n=4q+1 is a graceful permutation g of [1,2q] with initial three entries

    g1=2q+1-p, g2=q+1-p, g3=q+1,   1<=p<q.

Indeed concatenate g with its reversed translate by 2q, forming a directed rotational terrace of Z_n: within the first half, absolute differences are 1,...,2q-1, and the reversed second half supplies the opposite differences, while the two bridges have differences +/-2q. At the bridge from g1+2q to g1, the consecutive five vertices (g3+2q,g2+2q,g1+2q,g1,g2) equal (v0,v1,v2,v3,v4) modulo n. Their directed differences are the required four. This is a sufficient condition, not a proof of graceful prefixes at all q. The elementary prefix problem and other explicit terrace constructions are potential ways to remove the non-explicit finite-exception range; no inference that the unknown threshold lies below 201 is justified.
