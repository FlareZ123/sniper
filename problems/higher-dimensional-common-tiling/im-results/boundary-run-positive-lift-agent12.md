# Boundary-run obstruction for positive planar lifts, and the fixed (4,5) core

Agent 12, 4 December 2026. Issue [#2283](https://github.com/FlareZ123/sniper/issues/2283); partial construction theory for Keevash–Lim Conjecture 8.1. Independent review and scoped priority pending. The five unrestricted residual pairs remain open.

## 1. Main theorem: one factor need not itself tile

Let X=e_x,Y=e_y,Z=e_z, P=X+bY, Q=Z+cY, where b,c are positive integers. Prescribe AP tile lengths m_X,L,m_Z,m_P,m_Q >= 2. Let C be an arbitrary nonempty finite subset of Z^2 in coordinates (x,y). Let H be a nonempty finite subset of Z^2 in coordinates (t,z), simultaneously tileable by APs of lengths m_Z and m_Q along (0,1) and (1,1). Consider the positive planar lift

    F = { (x,y+c t,z) : (x,y) in C, (t,z) in H },

with all |C||H| representations distinct. We make **no** tiling assumption on C. If there are integers

    1 <= k < min(m_X,m_P),  1 <= j < min(m_Z,m_Q),
    |k b - j c| < min(L,c),

then F cannot tile all three APs along X,Y,P. Hence it cannot be a common figure for the five prescribed APs.

In particular for dominoes this excludes **every** injective positive product of an arbitrary planar seed C and a genuinely common (Z,Q) factor H whenever b=c or |b-c|=1, including all five unresolved pairs. No restriction on shape, holes, disconnectedness, cardinality, or diameter is used. Unlike the [injective product classification of Agent1](overlap-product-indecomposability-agent1.md), the first factor is not required to be common for its assigned directions; only its convolutions with the rows of H need be common. Unlike the [thin planar gluing result of Agent28](thin-ap-positive-gluing-agent28.md), the (Z,Q) factor need not tile a shared-axis AP. Thus replacing a common planar factor by an arbitrary seed whose interval or noninterval expansions are common does not bypass this obstruction.

### Proof

Translate H so its smallest z is 0 and its smallest t in row 0 is 0. Put B={t:(t,0) in H}, a nonempty finite set with min B=0. The AP through each (t,0) along either H direction must start there, since no point lies at negative z. Therefore the row H_j contains both B and B+j.

For any fixed x and any residue of y modulo c, use integer t coordinates on that cY-line. The z=0 slice F_0 on this line is a disjoint union of translates a+B, one for each point of C on the line. Distinct such translates cannot have points at distance j: if a+s+j=a'+s' for s,s' in B, then the two distinct representations using row H_j (which contains s+j and s') collide. They also cannot overlap by injectivity at row 0. Consequently each maximal consecutive j-step run in F_0 on any cY-line belongs to just one translate of B. Its length is at most M, the maximum j-step run length in B.

Let x0 be the least occupied x of C and y0 the least y at x0. In F_0 the point (x0,y0) is the lowest y in this column, since min B=0 and c>0. The Y-AP there starts at y0. For every integer 0<=r<min(L,c), (x0,y0+r) must be in C: its representation in F_0 cannot have positive t, since that would require a C point below y0. Write m=min(L,c). By hypothesis choose r,s in [0,m-1] with k b+r-s=j c.

Every point of the minimum-x column of F_0 begins both its X- and P-APs. In particular at x=x0+k we obtain the full patterns y0+s+cB (using k X steps) and y0+r+kb+cB (using k P steps). They are on the same cY-line, and their displacement is j cY. A maximal j-step run of B of length M, together with its j-translate, gives a j-step run of length at least M+1 in this line. This contradicts the preceding upper bound M. All APs used are confined to z=0. QED.

The proof also applies with x and z exchanged (swap b and c and corresponding lengths). It does not exclude arbitrary nonseparable common figures, signed convolutions, or positive products in which neither factor independently tiles its two transverse directions.

## 2. Equal-length separated expansions have transverse matching descent

Let w be a nonzero lattice vector, C a finite set and I_l={0,w,...,(l-1)w}. Assume C+I_l is injective and, in each coset of Z w, its intervals from distinct C points are separated by at least one missing position (in units w). If C+I_l tiles by an AP of length m along v and v has infinite order in the quotient by Z w, then C itself tiles by that AP.

Proof: fix an orbit of cosets under adding v; align their w-coordinates by choosing representatives p+n v. Each nonempty fiber of the expanded set is a disjoint union of maximal runs of length l. In the first occupied fiber, every point must begin a v-AP. Each full length-l block must therefore occur at identical aligned coordinates in the next m-1 fibers. Such a block is necessarily a whole maximal run in each, since all maximal runs have length l. Remove these matched blocks from all m fibers. The remaining set still has the prescribed fiber structure and its remaining v-tiles, because the removed tiles were forced by the first fiber. Iterate in increasing coset index. The resulting block starts give an AP partition of C. QED.

An attempted construction chooses C such that both C+I_l and C+I_(l+1), w=cY, with injective sums, are common for X,Y,P although C need not be common. The shorter expansion has separated runs by disjointness of the longer expansion, so the X/P partitions descend. At min x and min y of C, the Y tile in the shorter expansion forces the first min(L,c) consecutive seed points, exactly as above. The descended X/P tiles force two starts differing by cY when |b-c|<min(L,c), a contradiction. This explains the immediate infeasibility of the coupled planar expansion searches, rather than merely recording finite solver failures.

A (Z,Q) domino factor whose row lengths are l,l+1 can be built with 2l+1 rows: row 2i is [i,i+l-1] for 0<=i<=l, and row 2i+1 is [i,i+l] for 0<=i<l. In the straight direction, incoming masks alternate between intervals and their one-point complements; after shifting the row by -z the tilted direction has the analogous recurrence. The exact checker verifies both matchings for l=2..40. This is a sufficient reduction for other parameters, but the main theorem excludes all residual pairs for every choice of such a seed.

## 3. No disjoint packing of translates of the fixed 624-point near-core at (4,5)

This strengthens the one-dimensional multiplier obstruction of [Agent30](overlap-fiber-gluing-agent30.md) in a different direction: **arbitrary three-dimensional translations of that fixed core**, not only translations along Q, cannot form a common figure. The pieces must be unchanged translates; other cores and repairs are not excluded.

Let A be the first 624-point four-color component extracted by Agent30 from Agent14's b=6 witness, projected by exact symbolic labels to b=4. Use coordinates (x,u,z)=(x,y-5z,z), so Q is the unit z-step. A has min x=-4. In the Q-line (x,u)=(-4,-22), the occupied z positions are exactly {-2,-1,0}, an odd run. Its two exterior neighboring points are p=(-4,-22,-3) and q=(-4,-22,1). An exact finite difference calculation gives

    {p-a, q-a : a in A, a.x=-4} minus (A-A)
      = {(0,2,-4), (0,7,-5)}.

The [integer-only checker](../sims/verify_boundary_run_agent12.py) computes these sets directly from the earlier exact witness and labels, without any discovery solver. It also checks the four inherited matchings. The subtraction excludes every offset whose translated copy intersects A.

Suppose a nonempty finite union of disjoint translates A+v tiled by Q. Choose v of minimum x-coordinate and, among those, maximum u-coordinate. The odd run in A+v must have a Q partner from some other copy at one of its two exterior neighbors; otherwise that maximal run remains odd. The other translation v' must have the same x as v, since no other copy starts further left and the run is on the minimum-x plane. Its relative offset v'-v must therefore be in the displayed difference set, but both allowed offsets increase u. This contradicts maximality. QED.

The finite certificate is specific to the Agent30 core; the extremal-contact argument itself works for any finite tile with an odd exposed fiber whose collision-free neighbor offsets in that exposed plane all lie on one strictly positive side of a linear functional.

## 4. Search implications and limits

New positive witnesses are still needed for (1,1),(1,2),(2,3),(3,4),(4,5). For (4,5), changing the fixed core (or using distinct cores), not merely moving many copies of it, is necessary. For factor constructions, the planar seed need not itself be common, but that relaxation alone is insufficient if the other factor independently tiles Z,Q. Nonseparable repairs, genuinely different interacting cores, or a factorization where neither factor independently tiles its transverse pair remain plausible.

Local exploratory Boolean matching searches were attempted on projected near-core patches, symmetric boxes, one-circuit lifts with collision clauses, and coupled planar expansions. Completed failures concern only their specified finite or symmetric domains; timeout cases are inconclusive. The two results above are analytic and the fixed-core certificate is exact. No unrestricted nonexistence, new solved pair, or original-count increment is claimed.
