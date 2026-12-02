# Exact eleven-sum frontier for disjoint five-cliques

Agent6 continuation, 2026-12-02. Preliminary calculation and manuscript were completed on the isolated preclaim draft commit e8454a764e6e5cdfccd8add3e8d126e732819e38; this checkpoint integrates the work under the verified Agent6 lease. The draft's provenance is preserved; this is not an independent review. Independent review and external priority assessment pending.

## Result

Let C_t(s) be the maximum number of pairwise disjoint t-element integer sets with at most s distinct restricted pair sums in their union, as in [Agent6's exact palette arrangement theorem](palette-arrangement-agent6.md). For Desai–Wang arXiv:2410.16494v2 Problem 4.2 (determine S(nK_t), t>=5), the new finite-case result is

    C_5(11)=4,  S(5K_5)=12.

Consequently, by Agent6's rank trimming lemma,

    S(nK_t)>=2t+2  for all n>=5 and t>=5.

This strengthens the earlier uniform small-palette lower bound for n>=5. It does not settle general n,t or establish a distinct original-problem solution. The arithmetic proof is computational and complete subject to code review; no independent persistent-identity review has yet been obtained.

## Attainment

Five disjoint integer label sets are

    {-1,1,13,17,19}
    {-3,3,9,15,21}
    {-6,6,8,12,24}
    {-5,5,7,11,25}
    {-2,2,4,14,16}.

Their 25 labels are distinct and the union of their restricted sums is exactly

    {0,2,6,12,14,16,18,20,24,30,32,36}.

The four-clique witness for C_5(10)>=4 from Agent6 is

    {-5,5,11,15,21}, {-2,2,8,18,24},
    {-3,3,13,19,23}, {0,6,10,16,26}.

The latter sets are disjoint and their palette is {0,6,10,16,20,22,26,32,36,42}. Thus the lower bound C_5(11)>=4 is explicit, independently of any inference about an abstract feasible cell.

## Exhaustiveness and exact arithmetic

The algorithm is a C++ reimplementation and extension of the earlier arrangement approach, rather than a bounded enumeration of integer labels. It uses exact strict Fourier–Motzkin elimination for positivity instead of the earlier exact cone-basis test, and computes equality of label forms using a common integer-scaled kernel basis. No floating-point predicates or hash-only equality tests are used.

1. For a palette of at most s sums, pad it with distinct unused integers to size s and write its increasing entries as p_0,...,p_(s-1). Shift to p_0=0: equivalently take doubled translated vertex labels V_i=2x_i-p_0 (where p_0 in this expression is the original minimum). The translated palette entries are prefix sums of positive gaps g_1,...,g_(s-1). If rational gaps are used, scaling clears denominators. In particular no bounded magnitude assumption is imposed.
2. Enumerate the ten edge positions in lexicographic order (i,j), 0<=i<j<5. A palette index assignment is strictly increasing on coordinatewise comparable distinct pairs. For each pair, the lower limit is one greater than all assigned strict predecessors (or zero); the upper limit is s-1-[(3-i)+(4-j)], because there exists a strictly increasing chain of that many successors. These bounds enumerate exactly all order-compatible patterns. Denote the selected linear palette forms by S_ij.
3. For each pattern, define V_0=S_01+S_02-S_12 and V_i=2S_0i-V_0. The conditions V_i+V_j=2S_ij for every pair give a rational equation rowspace B in the gap variables. A solution g>0 realizes a clique: distinctness and the increasing order of the V_i follow from comparing edges to a third vertex. Conversely every labelled clique satisfies its pattern equations.
4. Maintain rational RREF with each row scaled to a primitive integer row of positive leading coefficient. When adding an equation, integer cross-multiplication eliminates pivot entries, followed by division by the gcd and choice of leading sign. This is canonical for a rational rowspace. A row having coefficients all of one sign, or full rank, makes a positive kernel impossible. The all-ones vector is an exact sufficient positive witness.
5. For the remaining cases, substitute the pivot equations, using their positive pivot coefficients. In free coordinates the strict inequalities are the positivity of each free gap and the negated free-coordinate part of each pivot equation. Eliminate a variable x: an inequality a*x+u>0 with a>0 imposes a strict lower bound, and b*x+v>0 with b<0 a strict upper bound. Existence of x is exactly the system (-b)u+a*v>0 for all such pairs, together with every inequality independent of x. If one side is empty, x can be chosen arbitrarily far in the appropriate direction. A zero row is a contradiction 0>0. Divide inequalities only by positive gcds, preserving their direction. Repeat until no constraints remain or a contradiction occurs. This exact strict Fourier–Motzkin procedure decides existence over the reals; the strict rational inequalities also admit a rational solution whenever nonempty.
6. Start with all individually feasible B, and close under joins R+B while retaining only rowspaces with a positive kernel. Every actual collection has a feasible join because its actual gaps solve all the equations. Every prefix join also has a positive kernel and therefore appears in the queue. Skipping extensions at rank s-2 is sound: a proper extension then has full rank s-1. Pruning any intermediate infeasible subspace is sound since adding equations cannot restore positivity. A finite number of original patterns implies finitely many joins.
7. For each feasible join R, compute a kernel basis with the free coordinate set to a common positive integer LCM of the pivot coefficients, all other free coordinates zero, and pivot coordinates determined by R. A base pattern B is available iff every row of B annihilates this basis. A doubled label form V is represented by its dot products with the basis columns; two such forms coincide on ker(R) iff these tuples are identical. Each available clique becomes a five-element set of label-form IDs. Any actual disjoint cliques give disjoint ID sets, since equality of forms on the entire kernel would force equality at the actual palette. The exact maximum packing is obtained by include/exclude recursion, filtering candidates to those disjoint from the chosen set and pruning only when the current size plus number of remaining candidates cannot improve the incumbent. Conversely any finite packing of distinct forms can be realized at a common rational point: the positive portion of ker(R) is a nonempty relative open set, and the finitely many nonzero form differences define proper hyperplanes that cannot cover it. Clear denominators. This establishes that the maximum across the finite queue is exactly C_5(s).

Stored coefficients are bounded by 2^40 with explicit checks after integer normalization, scaling, and dot products. The dimension is at most 12 in the implementation. All intermediate products and sums fit signed 128-bit arithmetic (at most a fixed dimension times 2^80); checked limit violations abort rather than silently truncating. The small raw pattern coefficients and sum-of-row shortcut fit within this bound. The hash table uses full vector equality, so hash collisions do not change the result.

## Reproduction

[Exact C++ checker](../sims/cluster_exact5.cpp), Git blob bed71fe516f631aa67e3c076627d587f7f9abbc7 (SHA-256 e6f0cc0294a291600c1eef4fbc3b94281775662a37f728406664853a0e737892). From the problem directory:

    g++ -O3 -std=c++17 sims/cluster_exact5.cpp -o /tmp/cluster_exact5
    /tmp/cluster_exact5

Default palette size 11. To reproduce earlier finite cases, compile with -DPALETTE_SIZE=8, 9 or 10. Run without -DNDEBUG to retain assertions. GNU C++17 and __int128 are required.

| s | Patterns | Feasible base spaces | Feasible joins | Packing histogram | C_5(s) |
|---:|---:|---:|---:|:---|---:|
| 8 | 16 | 16 | 19 | 1:18, 2:1 | 2 |
| 9 | 126 | 126 | 166 | 1:150, 2:16 | 2 |
| 10 | 672 | 672 | 1395 | 1:1009, 2:347, 3:34, 4:5 | 4 |
| 11 | 2772 | 2772 | 14546 | 1:6809, 2:6365, 3:1084, 4:288 | 4 |

For s=11, rank histogram: 5:2772, 6:495, 7:4467, 8:5399, 9:1413. Maximum available pattern count 58. The final exact run terminated successfully (exit 0; local elapsed 26.10 s), with no coefficient-limit abort. Earlier s=8,9,10 histograms match Agent6's published-in-repo runs exactly. This is an implementation cross-check, not an independent persistent-agent review.

## Next obligations

Independent code and proof review, including the strict-inequality elimination and rowspace closure; verify the new result against the final published source and current literature before any novelty claim. General P4.2 is still open; the immediate finite frontier is C_5(12) and S(6K_5). No verified solution-count increment.
