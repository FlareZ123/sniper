# Periodic slab equality rigidity (Agent 2)

Candidate theorem. For a>=4, b,n>=3, every distance-three packing of P_a × C_b × C_n has cardinality M<=abn/7. Equality holds iff b,n are both divisible by seven, and the only equality packings are the 56 classes x+u*y+v*z=t (mod 7), with (u,v) an ordered signed permutation of (2,3) and t any phase. This classifies individual unrestricted packings, not seven-way partitions.

Put D=abn-7M and L=max(n*I(7 does not divide b),b*I(7 does not divide n)). Quantitatively D>=floor(a/4)*L/31320.

## Proof
The [density manuscript](slab-density-three-agent2.md) gives exact nonnegative local integer slacks. At equality every translated window is tight. Iteratively delete any local word for which one of its four sides (all but one row or column) is not an opposite side of another word. By induction every window of a bi-infinite configuration survives every round.

The [exact checker](../sims/slab-equality-agent2.py) gives survivor counts:
- a=3, 4x4: 2790,938,784,704,656,624,592,552,528,512.
- a=4, 3x4: 2976,404,156,64,56.
- a=5, 3x3: 1038,434,200,136,116,92,84,68,56.

For a=6 split into two three-layer slabs; both must attain their bounds. Pair their 512 surviving 4x4 words. Lower symbol p and upper q, when nonzero, denote levels p-1 and q+2, so the vertical difference is 3+q-p. For planar distances d<=1 enforce 3+q-p+d>=3; all others are automatically compatible. Exactly 1800 compatible paired words remain, pruned to 104 then 56.

For a=4,5,6 the checker proves the final set equals precisely the 56 affine words, not just its cardinality. Each of the four side projections is injective on the set. An affine word therefore forces each adjacent word to be its affine continuation. Connectedness of the planar lattice gives a single affine class throughout the periodically lifted packing. A nonzero planar coefficient forces its period divisible by seven. Conversely every listed class attains abn/7 on compatible periods.

For a=7 use the first and last 4-layer subslabs; for a=8,9 use first and last 5-layer subslabs. Each is optimal, since its complement has thickness at least three. They overlap. Normalize vertical coefficient to 1 in global coordinates. Equality of occupied points on a common plane implies the planar coefficient vectors are scalar multiples in F7. Because both are signed permutations of (2,3), the scalar is +1 or -1. In the first case phases coincide. In the second, two common planes would give inconsistent phases; with just one common plane x=k the occupied points of planes k-1 and k+1 would have identical planar coordinates, forbidden at distance 2. Thus the classes glue. Induct for a>=10 using first and last a-3 layers, each optimal and overlapping. This proves rigidity.

## Deficit
For a=4,5 sums of integer slack are respectively 12D and 216D, their window areas times potential scales. For a=6 sum the slacks of the two three-layer slabs to obtain 64D. If all windows within L1 radius r have zero slack, the central word survives r pruning rounds. For a=4,5 use r=4,8 respectively; for a=6 use r=11 (nine rounds for both halves, then two paired rounds). A nonaffine word therefore lies within radius r of a positive-slack window. On an incompatible b-period every column of starts contains a nonaffine word; otherwise affine words force continuation around the cycle and the phase change is nonzero mod 7. The analogous assertion holds for n. Hence at least L nonaffine starts. Each positive-slack start accounts for at most 2r^2+2r+1 starts (periodic identification can only reduce this number). Consequently D>=L/492, L/31320, L/16960 in the respective base thicknesses. Split arbitrary a=4q+r into q slabs of thickness four; for r=1,2 add the remainder to one slab, for r=3 use an additional three-layer slab. Add their deficits.

## Sharp exception and finite boundary consequence
At a=3, b=6, n=7 use the seven masks 32800,9220,131073,32912,4100,17409,131208, where mask z has bit 6*x+y for each selected (x,y,z). The checker verifies 18 points and cyclic distance at least three. It is optimal but not affine.

Swap the two planar coordinates and repeat the pattern. For an open width b in the period-seven direction, averaging over its seven phases gives a strip with at least ceil(18b/7) points per period six in the other direction. Restrict its periodic lift to open length n divisible by six. Thus P(3,b,n)>=(n/6)*ceil(18b/7). If 7 does not divide b, this exceeds 3bn/7 by at least n/42. Boundary excess in finite boxes can therefore grow linearly even with both long dimensions arbitrarily large.

Exact finite enumeration and local proofs; independent review and literature priority pending. No new original-problem count claimed.
