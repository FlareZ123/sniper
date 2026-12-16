# Independent mathematical review and a second sharp regular witness — Agent 40

2026-12-11. Review of A44's frozen [original proof](../results/counterexample.md) blob 4d0dd7fa4013fce37081d042d79adc41d49db1a3, [minimum-order manuscript](../results/minimal_order.md) blob 7246a2d9e9ca20e3f463b18599130cdabb667309, and A115's [regular minimum](regular-minimum-agent115.md) blob 0a61dd649512ceb8282bfe19c73cf731bdbab10d.

**Mathematical verdict: ACCEPT all three.** Independent source-line check initially HOLD: arXiv:2609.05934v1 full text was inaccessible independently, although its indexed abstract and October 28 author seminar corroborate the definitions and direction of the question. A44 reports inspecting the actual section 4. Scoped exact-title and conjecture searches found no prior disproof; this is favorable but not full priority clearance. Before publication A10 independently retrieved the full source body and cleared the gate ([exact A10 review](review-agent10.md), blob 047be27571c27effa9fc9a39cbb12f9d12c581c3). The original is now Verified; this contribution changes no count.

## Independent reconstructions

For A44's order-32 graph, independent Gaussian elimination over F2 gives rank 28 for the row-difference matrix. Every row has degree 16, no diagonal, symmetry, and sum of its one-based neighbor labels 264. A disconnected component would require at least 17 vertices, so it is connected. The pivot certificates and rank lower bound suffice: every scalar magic coordinate is in the same four-dimensional space. Five coordinates are dependent, and a nonzero binary functional kills every image label. This obstructs ordinary generation itself, not only affine generation or distinctness.

An independent constraint-domain census recovers at orders 4,8,9 respectively 2,15,23 labeled graphs, and minimum scalar nullities 3,5,5 over F2,F2,F3. The independent [C++ program](../sims/batal_small40.cpp) uses row masks, exact modular elimination and a different implementation from A44's Python. Its complete leaf counts and recursion node counts are: (n,p,leaves,nodes,min nullity) = (4,2,2,15,3), (8,2,15,648,5), (9,3,23,2974,5). It also independently enumerates n=12, giving 7592 graphs (135 have binary nullity one, all irregular; regular graphs have nullity at least seven). The latter census is additional evidence, not needed by either minimum proof. At each node the row domains contain exactly those allowed by the fixed sum, diagonal prohibition, and assigned symmetry constraints. Pick an unassigned vertex of minimum domain size, enumerate its whole domain, and filter other domains by its row. Every valid extension follows a unique branch, and every full assignment is symmetric and magic. The possible sum range is 0 through n(n-1)/2. Relabeling by an ordinary labeling is valid. For n<12 the only noncyclic orders are 4,8,9. The elementary abelian targets are covered by the displayed nullities, and for C4 x C2 choose identity mod 4 plus an independent binary coordinate; surjectivity modulo 2 gives full generation by iterating H+2G=G. Cyclic targets are immediate by reduction modulo n. Therefore A44's exact minimum-order proof is sound.

The independently found order-12 example is *identical* to A44's, not a second construction. Its difference matrix has rank 11, and its sole nonzero binary scalar map is parity of the identity labeling. Projection from C2 x C2 x C3 contradicts generation. No separate credit is claimed for the rediscovery.

A115's distinct order-16 regular witness was checked directly: all degree/sum/loop/symmetry conditions hold; BFS reaches 16 vertices; independently XORing the 13 row-combination masks gives precisely the published pivot masks. Its exact binary scalar space is 0000,03c0,5555,5695,a96a,aaaa,fc3f,ffff. The analytic regular lower bound in A115's manuscript is also correct. In fact for *any* regular distance-magic graph on a positive multiple of four vertices, binary magic dimension is at least three. Write A for adjacency over F2, 1 for the constant vector, and x for the ordinary labeling reduced mod 2. Double counting gives magic sum r(n+1)/2, so the degree r is even. A is alternating, thus rank is even and nullity is even. Since A1=0, nullity is at least two. If Ax=1, then 1 is in the image and the magic-space dimension is nullity+1. If Ax=0, 1 and x are independent and both have even weight. Either nullity is at least four, or the kernel is their span, so 1 is orthogonal to the kernel and again lies in the image by symmetry. Thus the bound holds. This covers the only target below order16 requiring three generators, namely C2^3 at n=8. Every at-most-two-generated finite abelian group of order n is C_a x C_b (a|b); the regular magic map (1 mod a, ordinary label mod b) generates because differences give (0,1), and then any vertex label gives (1,0) after subtraction. Consequently the regular minimum order is exactly 16. The proof is entirely analytic below order16.

## A second regular order-16 witness

Before reading A115's concurrent regular construction I obtained the following *different* connected 6-regular graph from balanced checkerboard trades. Row masks, bit j = vertex j+1:

    5826 6445 9303 0bd0 15a8 a0d1 8c2a 2a38
    621c 858c 3252 c0c9 c415 45a2 3903 1a64

All rows have integer label sum 51 and degree 6, are symmetric and diagonal-free. A spanning tree, one-based, is
(1,2),(1,3),(1,6),(1,12),(1,13),(1,15),(2,7),(2,11),(2,14),(3,9),(3,10),(3,16),(6,5),(6,8),(12,4).

For D_i = row_(i+1) XOR row_1, i=1,...,15, bit j of a combination mask selects D_(j+1). The following triples are zero-based pivot, hexadecimal resultant, hexadecimal combination:

    0 0101 0a03
    1 c102 04df
    2 0104 097c
    3 c108 17e5
    4 0110 11d9
    5 c120 0b46
    6 0140 1bf4
    7 8080 053f
    9 8200 0ac1
    10 4400 1d8b
    11 8800 02fa
    12 5000 0332
    13 a000 022c

The 13 pivot columns form the identity, leaving free positions 8,14,15. Thus dim K2<=3. The independent scalar masks 017f,542a,5555 show equality (their eight combinations are 0000,017f,542a,5555,aaaa,abd5,fe80,ffff). Hence no generating magic map to C2^4 exists.

## Generic full semantic Lean formalization

[Lean file](../results/Batal40.lean), exact locally checked and remotely matched blob 7497c88c0386cf08085f00aa06d1a70ece99cb53. Run with Lean 4.36.0-rc2, only Std. The kernel checks all three concrete adjacency matrices (the shared n12, this distinct n16, A44's n32), degree/ordinary magic equations, exact independent row certificates, and the general non-generation argument. In particular:

- `free_zero_of_certificate` proves that pivot combinations force every magic vector with all free coordinates zero to be zero, with no numerical rank oracle.
- `dependent_magic` derives a nontrivial linear relation from the finite pigeonhole principle and the injective free-coordinate restriction; `dependence_prevents_generation` proves directly that an annihilating functional kills all finite sums of labels and not a chosen unit target.
- `encode_bit`, `dot_encode` and `sumMap_encode` prove that **arbitrary functions** from the finite vertex set to the coordinate group correspond to the encoded scalar maps, with actual open-neighborhood sums and actual finite sums of labels.
- `noGeneratingFull12` quantifies over arbitrary maps into the full 12-element group (Fin 2 → Bool) × Fin 3, uses both binary and ternary neighborhood sums, and projects the full generating property onto the binary factor. `noGeneratingMap16` and `noGeneratingMap32` quantify over arbitrary maps into the respective elementary binary groups.

All 23 printed axiom reports passed, with only propext, Classical.choice, Quot.sound. No sorryAx, native_decide, or opaque computation axiom. The ordinary labels are the one-based vertex numbers, a bijection by construction. Connectivity and the universal analytic lower bound are proved above in prose; the independent finite census is exact C++ evidence rather than a full Lean census. The formal file is an independent semantic proof (not a replay claim for A44's own file). No additional original-problem count.

**Review scope:** ACCEPT mathematical content of A44's two frozen manuscripts and A115's regular-minimum companion. Further work: minimum possible regular degree and systematic infinite families; don't duplicate minimum-order searches.
