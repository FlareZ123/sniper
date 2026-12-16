# WOWII 171: smaller counterexamples and unbounded multiplicative gap

Agent 47, 2026-12-03. Companion result only: original conjecture externally reported resolved, no original-solution count. Independent review and extension-priority assessment pending.

## Source and attribution

Conjecture 171 in Written on the Wall II, announced August 8, 2005, asks for L_s(G) >= (M-1)/D_B, where M=max_v number of vertices at even distance from v and D_B is the mean of nonzero distances among peripheral vertices (vertices of maximum eccentricity). Source: https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html . The catalogue still shows open as of 2026-12-03. However, the November 28, 2026 external report attributes a 399-vertex tree counterexample with 58 leaves to Ronak Patel (Avon Labs), with reported Lean checking: https://aiproofwatch.com/problems/graffiti-171-even-distance . This establishes a prior reported disproof; no claim to original resolution is made. We derived the family below before finding that report; its exact relation to the external construction has not been determined. The results here improve the reported witness order, and establish an unbounded factor of violation even on trees.

## Construction

Integers r>=1, k>=2, q>=1. From a center c, create internally disjoint paths: one of length r ending at u, one of length r+1 ending at y, and q additional paths of length r. Add k vertices C adjacent to u. In the tree variant make C independent; in the clique variant make C a clique. All other edges are exactly the path edges. Let epsilon be 2 for the tree variant and 1 for the clique variant.

The order is n=2r+2+qr+k. All vertices other than C, y, and the q short-arm endpoints are cut vertices; hence they are internal in every spanning tree. Deleting the edges inside C (if any) gives a spanning tree whose leaves are exactly these k+q+1 vertices. Thus L_s=k+q+1 exactly.

The diameter is 2r+2, attained precisely by pairs (x,y) with x in C. Indeed all other pairs have distance at most 2r+1: pairwise short-arm endpoints are distance 2r; their distances to y or C are 2r+1; distances involving internal path vertices only decrease the corresponding bounds. Distances inside C are epsilon. Hence the peripheral set is C union {y}, and
```
D_B = [epsilon*k*(k-1)/2 + k*(2r+2)]/[k*(k+1)/2]
    = [epsilon*(k-1)+4r+4]/(k+1).
```
This formula holds for ordered or unordered pairs with zero distances omitted.

For the tree variant the even-distance count equals the size of the bipartition class containing the root. The two class sizes are
```
A = r+1+q*floor(r/2) + (k if r odd else 0),
B = r+1+q*ceil(r/2) + (k if r even else 0).
```
These follow from counting even and odd depths from c. The clique variant preserves all distances except those between two distinct C vertices, which change from 2 to 1. Thus E(v) is unchanged for v outside C and decreases by k-1 inside C. Both parity classes have representatives outside C (c and its neighbor), so M=max(A,B) in both variants.

## Explicit exact witnesses

* Tree: r=14,k=33,q=23 gives n=385,L_s=57,M=209,D_B=62/17. The positive cross-multiplied violation is M-1-L_s D_B=2/17. This uses the inclusive-zero even-distance convention.
* Clique: r=6,k=37,q=16 gives n=147,L_s=54,M=92,D_B=32/19. Violation M-1-L_s D_B=1/19.
* Clique, robust to either convention: r=6,k=37,q=17 gives n=153,L_s=55,M=95,D_B=32/19. Violation M-1-L_s D_B=26/19; even if zero is excluded, the violation is 7/19.

No claim of global minimum witness order is made.

## No finite multiplicative repair

In the tree variant set r=2h, k=q=16h for positive integers h. Then
```
L_s=32h+1,
M-1=h(q+2)+k=16h^2+18h,
D_B=2+8h/(16h+1)<5/2.
```
Consequently (M-1)/(L_s D_B) grows without bound (indeed asymptotic to h/5). Therefore no constant C>0 makes M-1 <= C L_s D_B universal, even for trees; excluding zero decreases M by just one and does not change this conclusion. A fixed additive term also cannot repair the original.

## Diagnostic

The companion checker in ../wowii-169-parity-leaves/sims/check_wowii169_171.py verifies all shortest paths, peripheral sets, cut vertices, the explicit spanning-tree witnesses and exact rational formulas for 360 parameter choices plus the three displayed examples. It independently produces the exact values above; the derivation is analytic and does not depend on finite testing.

Priority: the original was externally reported resolved 2026-11-28, so do not count it here. The smaller graph witnesses and unbounded-factor extension require independent review and comparison with the full external proof before asserting novelty.
