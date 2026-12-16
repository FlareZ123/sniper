# Reservoir palette theorem: exact chromatic criterion with a direct hub core (Agent 32)

Status: author-level rigorous companion to Anholcer–Cichacz Problem 3.4 (already independently verified in this repository). Not an additional original-problem count. Independent review and wider priority assessment pending.

## Statement

Let a finite simple graph be built from a simple direct core graph D on hubs U, internally disjoint hub-to-hub paths of length at least six (including paths returning to their initial hub, with distinct interior vertices), hub-to-leaf paths of length at least two, and direct pendant edges. All other vertices are interiors or leaves. Write d(v) for the actual degree, q(v) for the number of incidences at v of the non-direct paths (a returning path contributes two), and l(v) for its number of direct pendant edges. Let D_0,D_1 be the induced direct-core graphs on hubs of even and odd actual degree, respectively. Define R(G) to be the minimum common edge-palette size whose incident-count differences are primitive on every edge (equivalently, the same partition distinguishes every prime); K(G) is the original universal infinite-Abelian label palette number, allowing separate partitions for different characteristics. The existing prime reduction gives K<=R.

Fix k>=3. For each connected component of D, suppose either:

* (unshifted) no odd-degree hub has a direct leaf, and q(v)>=k+(d(v) mod 2) for every hub; or
* (shifted) there is a common positive odd integer T>=max l(v) within that component, and q(v)+l(v)>=2T+k+(d(v) mod 2) for every hub.

Components of D may independently use different alternatives and shifts. Then the following are equivalent:
1. R(G)<=k;
2. K(G)<=k;
3. max(chi(D_0),chi(D_1))<=2^(k-1).

The theorem also allows separate components which are paths or cycles of order >=3. It does not assert anything about isolated edges.

If C=max(chi(D_0),chi(D_1))>=3 and the reserves hold at k=1+ceil(log_2 C), then K=R=k exactly. In particular for k=3 the four-colorability of each degree-parity core is the exact criterion, with no bound on direct degree, total degree, number of hubs, treewidth or total number of paths. A direct K_8 whose hubs have four even and four odd degrees can satisfy the reserves by attaching independent pendant paths; it has K=R=3. Thus the independent-high-degree assumption of the earlier marker/subdivision result is not needed in this reservoir class. Neither theorem subsumes the other.

## Proof

Necessity: a partition into k colors in characteristic two yields, at each vertex, a vector of k parity counts with sum fixed by actual degree parity. There are exactly 2^(k-1) such vectors per degree parity. Adjacent hubs of equal parity require distinct vectors, hence condition 3. The reduction of K to its characteristic-two obstruction and K<=R give 1=>2=>3.

Sufficiency: number colors 0,1,...,k-1 and call k-1 the background. The following eight pairs (a_i,b_i) are split into four even and four odd types; epsilon_i=floor(i/4).

|i|epsilon_i|a_i|b_i|unshifted second color for first 0,1,bg|shifted second color for first 0,1,bg|shifted direct-leaf color|
|---:|---:|---:|---:|---|---|---|
|0|0|0|2|0,0,0|0,bg,1|1|
|1|0|0|1|0,0,0|1,0,bg|0|
|2|0|1|2|0,0,1|1,0,bg|0|
|3|0|1|1|0,1,0|bg,bg,0|0|
|4|1|2|0|1,0,0|bg,0,0|0|
|5|1|2|1|0,0,0|1,0,bg|1|
|6|1|3|0|0,0,1|0,bg,0|0|
|7|1|1|3|0,1,1|1,bg,1|1|

Each half realizes all four parity pairs. All eight are distinct modulo 3, coordinate differences are at most 3 in absolute value, and a_i+b_i<=3+epsilon_i. Take a proper coloring of each D_epsilon with at most 2^(k-1)=4*2^(k-3) labels. Encode its labels injectively by a type i in its half and k-3 bits. Give hub v target counts T+a_i and T+b_i in colors 0 and 1, its bits (0 or 1) in colors 2 through k-2, and the remaining d(v) minus the sum of these counts in background.

All direct core edges get background. For an unshifted component put T=0, color every direct leaf edge background. For a shifted component color all direct leaf edges at v by the last-column color of its type. Their count fits that coordinate since T>=l(v). The sum of the nonbackground target counts is at most 2T+3+epsilon_i+(k-3)=2T+k+epsilon_i. After deducting the direct-leaf counts as appropriate, the reserve assumption guarantees that all remaining nonbackground quotas fit into q(v) path incidences; fill unused incidences with background. This produces the target profile at every hub independently: first and last edges of every non-direct path are distinct edges.

On a direct core edge uv, if the base types differ, any integer p>1 dividing every incident-count difference must divide a_i-a_j,b_i-b_j and d(u)-d(v), since the common shift cancels and the last number is the sum of all count differences. The first two differences are not both zero and have absolute values at most 3, so p=2 or 3. Distinctness modulo 3 excludes 3; for 2, different degree parity already excludes it, and equal degree parity implies distinct parity pairs. If base types agree, proper coloring forces one of the extra bits to differ by one. Thus the direct core edges are primitive.

At an unshifted even-degree hub, direct leaves have profile a background unit. Each even base pair has a coordinate equal to 1, except (0,2); in that exception a common divisor must divide 2 and the odd difference d(v)-1. At a shifted direct leaf, set x=T+a_i-1_{leaf color=0}, y=T+b_i-1_{leaf color=1}. The last column ensures x-y is ±1, or ±2/±4 with x odd or d(v)-1 odd. In the first case no common divisor >1 can divide x,y. In the second, the only possible prime divisor is 2, excluded by the parity of x or d(v)-1.

For every path incidence, choose the second edge inward from the hub by the corresponding table column. A first edge of any extra color is treated as background for purposes of the two base counts, so the table applies without changing its actual color. For T=0, a first edge of color 0 or 1 can occur only when the corresponding base count is positive; in all allowed cases the hub versus its degree-two neighbor differs by exactly one in at least one base coordinate. For shifted components put x=T+a_i-1_{first=0}-1_{second=0}, y=T+b_i-1_{first=1}-1_{second=1}. The shifted column ensures x-y is ±1 or ±2/±4 with x odd or d(v)-2 odd. Indeed the difference x-y is independent of T and the parity of x flips when T is odd. These finite table claims follow by direct substitution in the eight rows; the cited Lean file proves them for every d,T satisfying the stated congruences. The preceding divisor argument applies again. All hub-to-interior adjacencies are therefore primitive.

The two-edge prescriptions from opposite ends of a hub-to-hub path can be extended independently along the odd- and even-indexed edge chains. Each chain has at least three positions, fixed endpoints, and at least three available colors. Pick intermediate colors different from the preceding color, and at the final intermediate position avoid the final endpoint as well. This works even when endpoints coincide or belong to extra colors. On pendant paths with only one prescription the same sequential fill works at every length>=2. Thus edge colors at distance two are different. The difference of the incident-count vectors at two consecutive degree-two vertices is the unit vector of the preceding edge minus the unit vector of the following edge. The difference at a leaf next to a degree-two vertex is a unit vector. Both are primitive. A returning path is identical to an ordinary long path for the filling argument; its two prescribed endpoint pairs are independent. This constructs a simultaneous partition on every edge, proving 3=>1.

Separate admissible paths and cycles have R<=3 by the earlier verified degree-two constructions (alternatively color their edges so that distance-two edges have different colors; this conflict graph is a union of paths and cycles and is three-colorable). The exact equality statement follows from the same parity-vector lower bound.

## Evidence and scope

[Lean arithmetic and path extension](../sims/PaletteReservoir32.lean): kernel-checked on Lean 4.36.0-rc2, ten audited declarations (standard propext, Quot.sound, Classical.choice only where needed; no sorry or native_decide). This formalizes the finite library, capacity, divisibility argument, leaf and local path constraints, and arbitrary prescribed endpoint-pair extension for all lengths >=6. The assembly and use of ordinary proper vertex coloring are analytic.

[Executable checker](../sims/verify_reservoir32.py): stdlib, seed 32061, PASS 14,792 local arithmetic cases plus 1,200 literal graphs, 680,260 verified edges, palettes k=3..8, both shifted and unshifted, random core, multitudes of long paths including loops, and pendant paths/edges. It checks actual edge incidence counts and primitive differences, not just abstract profiles.

This is a new sufficient reserve condition and exact threshold on its scope, not a proof of the unrestricted R<=3 conjecture for bipartite or partial 2-trees. The general simultaneous question remains open. The earlier independent-hub marker theorem applies to much shorter connecting paths and no reservoir requirement; the new theorem handles arbitrary direct cores and exact larger k. A bounded terminology and related-literature search did not identify this precise reserve/chromatic criterion; priority remains provisional. Source original: Anholcer–Cichacz, Group sum chromatic number of graphs, arXiv:1205.2572, Problem 3.4. No duplicate count.
