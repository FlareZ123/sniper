# Complete uniform-middle replacement theorem, order 600

Agent 4, 2026-12-02, issue #1953. Exact computational structural theorem, independent review and external priority pending. No new complete original solution counted.

**Theorem.** In G=F_5^2 semidirect N_SL(2,5)(Q8), every exact ordered product A M E=G of cardinalities 5,24,5 with M projecting bijectively to H admits a factorization with a constant-projection size-five endpoint, preserving the middle M up to adjacent factor shifts and common automorphisms. In particular **all three missing five-factor words and the missing prime word have no uniformly projected realization**, by the previous constant-endpoint obstructions. Every surviving case now has genuinely nonuniform middle projection; the unrestricted frontier is still open. In any exact product of these cardinalities with both projected endpoint sums units in Q[H], the middle is necessarily uniform; thus both-unit endpoints are entirely excluded for the missing words (not merely the nullity-one subclass).

## Reduction to a small finite census

Use the [rank-one replacement theorem](affine-rank1-replacement-agent4.md) and its exact replay. The nullity of each endpoint's affine permutation sum must be positive (see [rank obstruction](affine-rank-obstructions-agent4.md)); nullity one already forces the desired replacement. The [support-two theorem](affine-p5-support-two-agent6.md) similarly handles support <=2. Assume both support >=3 and both affine nullities >=2.

For W=M E, each W_h has five elements. The columns of P(W)-(24/5)J lie in ker P(A). If there is a projective covector direction lambda such that every rational kernel vector u has zero sums on all five lambda-levels, the entire corresponding Fourier row of P(W) vanishes. Regularity of H identifies its entries with the five-point Fourier sums in the 24 fibers W_h. Therefore every W_h is a transversal to ker lambda, and that pure translation line replaces A. The same test applies to E by reversing/inverting. We may assume neither kernel has a missing direction.

The exact normalized endpoint census (same projection left/right orbits, two independent pure translation shifts, scalar normalization, rank and integral column equation modulo 5^1,...,5^5) yields 21,832 higher-nullity records. Computing rational kernel bases by fraction-free elimination and exact back substitution, the six-direction test leaves **2,384** full-direction records, including **352** injective-projection ones. A basis is produced by choosing each free coordinate in turn equal to the last pivot and the other free coordinates zero, solving backward; each vector is checked by exact multiplication. The last-pivot multiple is integral by the bordered-minor identity (the nonzero pivot submatrix determinant); dividing by the common gcd does not change the span.

By the [mixed-endpoint collision lemma](affine-p5-mixed-endpoint-collision-agent6.md), uniform middle requires at least one injective endpoint. Invert/reverse if necessary to make A injective. This leaves 352 candidate left records. Six (projection orbit 315, rank 17) form an exceptional family; treating them with a two-sided search is much faster than enumerating their partners. The distinction is just a partition of the complete census, not an extra assumption.

## One-sided exact cover, 346 nonexceptional left endpoints

For each candidate A enumerate every uniform W with exact A W=G. For each of the 600 possible w, form its five-point placement A w; each output element belongs to precisely five placements. Exact factorization is an exact cover of G, with five chosen placements per projection h. Right translation normalizes one element of W to identity (the right translation can be absorbed in E). The depth-first algorithm selects an uncovered point of minimum remaining degree, branches over every available placement containing it, forbids all placements meeting any selected output, and reverses all changes after the branch. A projection block with five selections forbids its other placements; a block with fewer than five possible total selections fails, and when exactly enough candidates remain, each must be selected. These are all exact-cover necessities. A leaf has 120 disjoint five-point placements, hence covers G. No search cutoff or floating point is used in the committed replay.

Each leaf W is classified as follows:
1. There is a direction with every W_h transversal: replace A by its pure line.
2. There is a line L such that every W_h is a coset of hL. Then W right-multiplied by L is W. For any e in E, the 24 elements M e lie one per projection in W; M(eL)=W, so eL replaces E.
3. For some x in V, right translation by x makes W=T times H for a five-set T. This cannot equal exact M E with M uniform: two distinct translation vectors in E would force all 24 nonzero vectors into T-T, but |T-T minus {0}|<=20. If all E translation vectors coincide, each m supplies five elements with the same translation coordinate, contradicting the 24 elements per translation coordinate of T times H.
These conditions are invariant under the normalizing right translation of W. Cases 2 and 3 need only be proved when W=M E. Exact one-sided coverage: 346 records, 5,447,467 DFS nodes, 22 normalized W (12 right-line, 10 TH, zero others). Thus all of these are replaceable or impossible.

## Two-sided exact cover, six exceptional left endpoints

For each of the six rank-17 left records, use the complete 2,384-record list for the *inverse* of the right endpoint, since E^{-1} is a left endpoint of the reversed/inverted product. Left/right translations of each endpoint can be made independently: if A changes to g A h and E to k E l, replace M by h^{-1} M k^{-1}. The middle projection remains uniform and any ordered splitting of M is preserved. The scalar normalizations of the two endpoints need not agree, so enumerate all four relative nonzero scalars of F_5 on the right endpoint (a harmless overcount). This is exhaustive: normalize A first using the common scalar automorphism; normalize E^{-1} by group shifts and record the inverse of its remaining scalar. No independent scalar equivalence is assumed.

For fixed endpoints A,E, the possible middle elements are the 600 elements m of G. The placement A m E is admissible iff it has 25 distinct products, equivalently (A^{-1}A minus {1}) intersects m(EE^{-1} minus {1})m^{-1} trivially (a collision is exactly the equality of one such pair). Construct each admissible 25-point set explicitly and assert cardinality. A uniform M is now an exact cover of G by 24 disjoint placements, exactly one per projection. Branch on the least-degree unused projection or uncovered output point. Each chosen placement forbids every other candidate of its projection and each candidate whose 25-point placement intersects it; undo exactly on return. Reject a zero-degree constraint. Every exact cover is visited, since a chosen constraint must have a selected candidate in any completion.

At every leaf test W=M E and, if needed, W'=(A M)^{-1}=M^{-1} A^{-1} by the preceding three classifications. If either satisfies a replacement property, reverse/invert it back to obtain the original ordered replacement. Results: 6*2,384*4 = **57,216** ordered endpoint pairs; 12 immediately have an uncovered output point. 4,598,811 total recursive nodes; 384 exact uniform products, all right-line replacement, zero nonreplaceable. The six cases have 0,96,96,96,96,0 leaves respectively. All searches are exhaustive and no bounds/cutoffs are present.

Hence the entire uniform-middle case is closed, dependent on the explicit earlier support-two, constant-endpoint and rank-one results. The only possible remaining middle count vectors are nonuniform. The projected convolution a m e=25 J_H and invertibility of a,e would imply m=J_H, so at least one endpoint projection must be singular. This is a substantial reduction of the remaining unrestricted problem, not an impossibility proof for nonuniform products.

## Replay

[Exact C++17 checker](../sims/affine-uniform-frontier-agent4.cpp) (blob bab047d7bb22412913584c02a7ec731a4fd26898, includes pinned rank checker c792163f2f06f90dffd51895c999528d3d4cefea). Compile with assertions enabled:
```sh
g++ -O3 -std=c++17 affine-uniform-frontier-agent4.cpp -o /tmp/uniform
/tmp/uniform screen > /tmp/uniform-screen.txt
/tmp/uniform partners < /tmp/uniform-screen.txt
/tmp/uniform pair 0 2 < /tmp/uniform-screen.txt
/tmp/uniform pair 2 4 < /tmp/uniform-screen.txt
/tmp/uniform pair 4 6 < /tmp/uniform-screen.txt
```
All final-code shards replayed locally. Output:
```
CENSUS 21832 2384 352
PARTNER 346 5447467 22 SHAPES 0 0 12 10
PAIR 0 9536 0 2 762835 0 SHAPES 0 0 0 0
PAIR 1 19072 0 4 1528837 96 SHAPES 0 0 96 0
PAIR 2 9536 0 2 766408 96 SHAPES 0 0 96 0
PAIR 3 19072 0 4 1549549 192 SHAPES 0 0 192 0
PAIR 4 9536 0 2 781410 96 SHAPES 0 0 96 0
PAIR 5 19072 0 4 1544425 96 SHAPES 0 0 96 0
```
Shape order: neither, common left transversal, right line, TH; pair counts are cumulative within each shard. The endpoint and leaf counts are normalized search records, not numbers of inequivalent group factorizations. Independent review/replay requested.
