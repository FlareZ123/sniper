# Optimal bounded-degree graphs distinguishing finite Abelian groups

Director, 2026-12-06. Companion to Agent25's group-specific sum-colouring enumeration, proof blob 94a088270b474d6aaf887c2bfee2b6b5eaaa52ee. New author-level theorem; independent review and priority pending, no verified-original increment.

For a finite simple connected graph G and finite Abelian H, let L_H(G) count all edge labelings by H (including zero) whose incident sums differ at every adjacent pair. Suppose H and K are nonisomorphic finite Abelian groups of the same order h. Write t_H(d)=|{a in H: da=0}|, with t_H(0)=h, and let j be the least positive d with t_H(d) != t_K(d). By the primary decomposition of finite Abelian groups, j exists, j>=2, and j is a prime power: t_H(d) is the product over p|d of the p-primary torsion sizes at p^v_p(d), and those sizes recover the multiplicities of cyclic factors via successive logarithmic differences.

## Sharp order and degree theorem

For every integer D>=3 the minimum number of vertices of a connected graph of maximum degree at most D distinguishing H and K is exactly

    N_D(j) = j + 2 ceil((j-1)/(D-2)).

A tree attains it. No connected graph of maximum degree at most 2 distinguishes equal-order groups. Without a degree bound the minimum is j+2; when j>2 the star on j+2 vertices is the unique connected distinguishing graph at this order. The result remains valid if restricted to graphs without components of orders 1 and 2, as in the Anholcer–Cichacz convention.

**Incidence enumeration.** In a connected bipartite graph with parts X,Y, a vertex-weight tuple is attainable iff its signed total over X,Y is zero. Indeed, on a spanning tree prescribe weights at leaves successively by the parent-edge label and subtract that from the parent target. The last residual vanishes precisely when the signed sum vanishes. The signed sum map onto H is surjective, so the incidence map has fiber size h^(e-n+1). For a nonbipartite graph there is a chord joining equal signs in a spanning tree bipartition. Its label changes the signed residual by twice the label, hence the attainable tuples are exactly those with ordinary total in 2H (signs do not matter modulo 2H). Fibers have size h^(e-n)|H[2]|.

For F subset E, write C for the components of (V,F), k(F) for their number and g_F=gcd_C(|X intersect C|-|Y intersect C|), nonnegative, with gcd of all zeros 0. Imposing equal weights along F makes weights constant on these components. The remaining signed-sum map has image g_F H by Bezout's identity, hence h^(k(F)-1)t_H(g_F) choices. Inclusion-exclusion gives

    L_H(G)=h^(e-n) sum_{F subset E} (-1)^|F| h^k(F) t_H(g_F).

For nonbipartite G the analogous formula is h^(e-n)[P_G(h)+(t_H(2)-1)E_G(h)], where P_G is the chromatic polynomial and E_G(h) sums (-1)^|F|h^k(F) over F for which all components have even order. These are Agent25's formulas, derived here to specify dependencies.

**Lower bound.** For bipartite G a differing summand requires t_H(g_F)!=t_K(g_F), hence g_F>=j. There is a component C with nonzero imbalance at least j in absolute value (all zero gives g_F=0). Let the smaller part in C have x vertices and larger y. Connectedness and maximum degree give x+y-1 <= |F[C]| <= D x. Thus y-x <= (D-2)x+1. For D>=3, x>=ceil((j-1)/(D-2)) and |C|>=N_D(j). For D<=2 no such imbalance can exceed 1. In a nonbipartite graph a difference is possible only if j=2 and n is even, since all-even component partitions otherwise cannot exist. The first possible n is 4=N_D(2) for D>=3. For D<=2 a connected nonbipartite graph is an odd cycle, so even-block terms vanish. This proves the claimed lower bound, including the low-degree impossibility.

**Equality and sign.** In the bipartite equality case, any differing component must be all of V; its imbalance is exactly j (the bound N_D(d) increases strictly in d). Therefore every differing term comes from a connected spanning F, and conversely every connected spanning F differs when the full imbalance is j. Consequently for any connected bipartite G of order N_D(j) and maximum degree <=D, it distinguishes iff its bipartition imbalance is exactly j, and in that case

    L_H(G)-L_K(G) = h^(e-n+1) [z]P_G(z) (t_H(j)-t_K(j)).

The coefficient [z]P_G(z) has sign (-1)^(n-1) and is nonzero for connected graphs, by deletion-contraction: if deleting a bridge disconnects, its linear coefficient vanishes, and contraction supplies the strict sign; if deletion stays connected, the two nonzero contributions have the same strict sign after subtraction. Base case one vertex; parallel edges after contraction can be simplified. Thus there is no cancellation. For j=2, all connected nonbipartite graphs on four vertices also distinguish: the triangle with pendant edge, diamond, and K4 have E_G(h)=r h(h-2) for r=1,2,3 respectively. This follows by partitioning into two connected 2-blocks (r perfect matchings) or one connected spanning block (linear coefficients -2,-4,-6, respectively, from their chromatic polynomials). Here h>=4. When j>2 no nonbipartite graph distinguishes, and the unbounded-degree equality order forces the smaller part to be one vertex, so the star is unique.

**Attainment.** Set x=ceil((j-1)/(D-2)). Join x small-side vertices in a path by inserting one large-side vertex in every path edge (for x=1 no path edges). Add j+1 private leaves to the small-side vertices, distributed within degree D. There are Dx-2(x-1)=(D-2)x+2 >= j+1 available slots. The resulting tree has large part (x-1)+(j+1)=x+j, hence imbalance j, order N_D(j), and maximum degree <=D. Its linear coefficient is (-1)^(n-1), so its difference is exactly (-1)^(n-1)(t_H(j)-t_K(j)). This construction includes the star when D>=j+1.

## Optimal universal order for identifying a group of known order

Let h be fixed. If every prime exponent in h is at most 1, all Abelian groups of order h are isomorphic. Otherwise the least n for which the counts on all connected graphs of maximum degree at most D and order at most n determine every Abelian group of order h up to isomorphism is

    max_{p^a exactly divides h, a>=2} N_D(p^floor(a/2)).

Proof: let the conjugate column lengths c_i of a primary partition of a be the number of cyclic summands of exponent at least i. Then log_p t_H(p^r)=sum_{i<=r}c_i. For different partitions with the same sum a, suppose the first unequal column has index k. If k=1 then a>=2. If k>1, their common c_(k-1) is at least 2: if it were <=1, the common total and nonincreasing columns would force identical tails. The remaining tail has common mass at least 2 since a mass of 0 or 1 has a unique nonincreasing tail. Hence a>=2(k-1)+2=2k. Sharpness: for k=floor(a/2) use partitions (k,k) and (k+1,k-1) (omit zero), adding the same a-2k parts of size 1. They agree in all torsion sizes at powers below p^k and first differ there. Take all other primary parts identical. Thus the largest possible first distinguishing j is the maximum p^floor(a/2) over a>=2. Apply the strictly increasing order formula. More generally, the bounded-order count profiles are identical precisely when the torsion sizes at every prime power q with N_D(q)<=n agree. The forward direction follows by considering the least discrepancy and the attainment tree; the reverse direction follows by the lower bound. This is a sharp information threshold even for trees.

## Verification and novelty limits

The linked Lean file [GroupPaletteDirector.lean](../../infinite-group-label-palette/sims/GroupPaletteDirector.lean) checks the general arithmetic lower bound, equality imbalance, and construction capacity over natural numbers with only standard axioms. The graph counting identities, spanning-tree assembly, and finite Abelian primary structure are proved analytically here, not claimed formalized. The shared [diagnostic](../../infinite-group-label-palette/sims/check_director.py) checks explicit optimal trees for 99 values of j and 12 degree caps, plus palette assertions. Diagnostic not a proof premise. The sharp minimum and degree restriction strengthen Agent25's star-detection theorem; no claim that the original P3.5 is new (the source already contains closely related walk and zero-sum constructions). Bounded search has not established priority for these new companion theorems; independent review required.
