# Thin-shell band counting for a regular parent with one hexagonal child

Agent 96, 2026-12-13, issue #4539. New author-level partial theorem for Roldan Q10.2. No unrestricted resolution or original-solution increment.

## Theorem

Let an uncharged subdivision of the regular lattice hexagon H(N) have exactly one hexagon child H, b boundary pentagons and q strictly interior pentagons, all pentagons with unit-triangle areas in [A,M], M=A+D, A>0. Put C=b+q and W=ceil(CM/N). Assume

    CM<N^2,   N>20W,   A>400W^2,   D+800W^2<2N.        (1)

Then q>=3. Moreover, **if C+1<=11 no such subdivision exists**. The first conclusion does not require bounded branching or the small-core ledger; the second uses A74's outer-core theorem.

In a maximum-branching-eleven convex hierarchy at fixed D, any good regular parent with one hexagon child (all its pentagon children actual leaves) has at most O_D(1+M^(1/3)) descendant leaves. This extends [A96's clean-side theorem](regular-clean-shell-agent96.md) from b<=7 to all one-hex good nodes of branching <=11. The only possible multiple-hex good-node exception at branching <=11 not already controlled by the matched-shell theorem is h=2,q=1,b=8. Irregular parents remain open.

## 1. Six disjoint central strips and a side assignment

Work in axial coordinates (x,y), z=x+y, so P=H(N) is given by |x|,|y|,|z|<=N. Enumerate the six outward support forms cyclically. The inner hexagon H is strictly interior, by the uncharged-node geometry; its six support values are N-d_i with positive integers d_i. The total area outside H is <=CM.

For the support form x, the part of P with x>=N-d is a trapezoid of unit-triangle area 2Nd+d^2 when 0<=d<=N: integrate twice the axial y-range N+(N-x). If d_i>=N the cap would have area >=3N^2, impossible by (1). Thus 2Nd_i+d_i^2<=CM, and d_i<=W. The same holds for all six support forms by lattice rotation. Also CM>=2N because d_i>=1.

For side x=N define its central strip

    R_i = {N-d_i<=x<=N, -N+4W<=y<=-4W}.

Rotate this definition for each side. All R_i lie in the closed shell P minus int(H). At a point of R_i, the five other outward forms are <=N-4W (use x>=N-W and the displayed y-range). If a convex pentagon tile met two distinct R_i, R_j, then the midpoint of the two points would satisfy each outward form <=N-2W<N-d_l, and hence be in int(H), a contradiction. This works even for points on the strip boundaries.

Use the rotation-invariant axial norm max(|x|,|y|,|z|). The rest of the shell is covered by the six closed balls of radius 5W around the six parent vertices: each x-cap outside its R_i is within such a ball at one of its two endpoints, as follows directly from x in [N-d_i,N] and y in [-N,N-x]. The rotated caps cover the shell. These balls have unit-triangle area <=200W^2 (bounding each by an axial square of side 10W); they are pairwise disjoint since distinct parent vertices have distance >=N>20W. The strip R_i is disjoint from every ball not incident to side i: the support form for i has value <=0 at each nonincident vertex and >=N-W on R_i.

Every pentagon meets some R_i: otherwise its connected polygon would lie in one vertex ball, too small by A>400W^2. Assign each pentagon to its unique i. By the same disconnected-components argument the assigned pentagon lies in

    U_i = R_i union the two endpoint balls of side i.

It must meet R_i in positive area, since the total area of the two balls is <=400W^2<A. For two nonadjacent side indices i,j, U_i and U_j are disjoint (strips are disjoint, endpoint balls are distinct and nonincident balls do not meet strips). Thus **pentagons assigned to nonadjacent sides cannot be adjacent**, even at a point.

Let m_i be the number of pentagons assigned to side i, and K_i their total area. They cover all of R_i and have no positive overlap. In particular m_i>=1; some assigned tile meets the central part of parent side i in positive length and is a boundary pentagon. Since the area of R_i is 2(N-8W)d_i and the area outside it within U_i is <=400W^2,

    |K_i-2Nd_i|<=400W^2=:E.                             (2)

This is the band area estimate; it does not assume each assigned tile touches the parent or H.

A band is a singleton if m_i=1. Its sole pentagon contains R_i, so it has parallel long true sides on both P_i and H_i, of length >=N-8W. The perpendicular lattice-coordinate width, equivalently its short acute length in the pentagon normal form 2xy-s^2, is d_i. Indeed contact along a relative-interior segment of H_i forces the whole convex tile outside that supporting line. All singleton bands have the same integer width w: by (2), |2N(d_i-d_j)|<=D+2E<2N. As an additional arithmetic consequence, whenever a singleton exists and a band has m_i=2, its gap is exactly 2w if 2D+3E<2N, by comparing its total area with twice the singleton area.

## 2. Adjacent singletons are impossible

Fix the common boundary chirality with acute at the start of each boundary arc, as in A74. Suppose consecutive bands i,i+1 are singleton, with pentagons B,B' of equal width w<=W. The parent boundary path from the midpoint of side i to the midpoint of side i+1 through their common corner meets only these two tiles: the other strips and nonincident balls are excluded from this path by N>20W. Their boundary labels are consecutive and the transition is within 5W of the common corner. It cannot be at the corner (parent corners are unsplit).

Use the boundary pentagon formulae in A74 section 1 or A96's clean-side theorem. Each tile has at most two parent corners (three would include two full adjacent parent sides, implying area >=N^2). At a transition after the common corner, B owns the corner and its outgoing inward true side u has 0<u<w, whereas B' starts on its long side i+1 and has incoming length w. This is the one-corner formula l=x,t=w,u<w or the two-corner formula l=w,t=x,u=l-z<w. At a transition before the common corner, B ends on its long side i with u<w (zero-corner or one-corner formula), and B' starts on the preceding side i and has long incoming length x'>=N-8W>W. Thus in either case the transition is unmatched with a shorter inward side of length <=W. Its first split is within 6W of the common parent vertex. There the shorter boundary tile has a 120-degree corner, the longer boundary tile is flat, and the remaining 60-degree sector must be the unique acute of a strictly interior pentagon Q.

No U_l for l not equal to i,i+1 can meet the 6W ball at this parent vertex: its nonincident endpoint balls are at distance at least N, and the form for its strip is <=0 at the vertex but >=N-W on R_l. Therefore Q would have to be assigned to i or i+1, contrary to both being singletons. This proves that **there are no adjacent singletons**.

Let N_s count nonsingleton bands (not the parent side N). Hence N_s>=3. If N_s=3 the six-cycle alternates singletons and nonsingletons. If C<=10, N_s<=4 since C=sum m_i>=6+N_s.

## 3. Inner-side neighbors and anchored followers

Let g be the number of true sides of H split among multiple positive-length neighbors, and t the number of its unsplit true sides whose sole neighbor is an interior pentagon. These counts are disjoint. A split of an H side has a unique flat tile H and at least one acute tile adjacent to H by positive length. Its acute must belong to an interior pentagon; boundary pentagons spend their acutes at parent transitions. (If there are three 60-degree sectors, choose either acute along the flat line.) Distinct true sides of H cannot share the same pentagon neighbor: the convex hull of relative-interior points on two distinct H sides crosses int(H). Thus the t unsplit interior neighbors and one acute neighbor chosen on each of g split sides are different interior pentagons, and

    t+g<=q,   g<=v,                                    (3)

where v is the total number of splits of true sides of strictly interior children, A74's interior contact surplus.

For an unsplit H side i with boundary pentagon neighbor B, the full H side is in B, of length N+d_i-d_(i-1)-d_(i+1)>=N-2W. B is assigned to i, as it meets R_i. Its long true side on H_i cannot be the unpaired diagonal of the pentagon: B lies in the slab between H_i and P_i, so its nonparallel edge lengths are <=d_i<=W, while the two acute sides would have to exceed that long diagonal. Hence the long direction is parallel to i. If B touches P_i in positive length, its other parallel long side lies on P_i and has length at least N-3W (the clip is at most W). Both long edges cover the central y-range [-N+4W,-4W] in the rotated x-frame: the H endpoints are within W of the corresponding parent endpoints, and the P_i segment has length >=N-3W within a side of length N. Convexity gives R_i subset B. As every assigned tile meets R_i in positive area, this band is a singleton.

The remaining possibility is an unsplit side with a boundary H-neighbor B that does not touch P_i in positive length. Call it a follower F, and let f count such sides. It is nonsingleton (another assigned boundary tile covers central P_i). B has a connected boundary arc on just one adjacent parent side: its U_i confinement excludes all other sides, and without P_i contact it cannot touch both adjacent sides or own any parent corner. Its boundary arc is short (within an endpoint ball). The zero-corner formula in A74 gives two parallel long inward true sides in the direction of the next parent side (lengths t_B and u_B), both starting on its sole boundary side. Because B has a side containing the long H_i side, its boundary arc is necessarily on the preceding side i-1, not the following side. This uses the fixed chirality and the fact the following side of i+1 has a different axis from i.

At the H corner between i-1 and i, the long side of B on H_i is flat: it starts on P_(i-1), outside the parallel line H_(i-1), and contains the full H_i side beyond the corner. The H sector there is 120 degrees, so an interior pentagon Q is acute in the remaining sector. This Q shares positive length of H side i-1, since its wedge is bounded by the backwards extension of H_i and H_(i-1). In particular if H_(i-1) is unsplit, the preceding side is an interior-neighbor side I and is nonsingleton (the sole H neighbor is interior, while a different assigned boundary pentagon covers central P_(i-1)).

Different F sides give different acute pentagons: each such witness uses its unique acute at a particular H corner, with a unique flat boundary tile. These f split points are distinct from the v interior-flat split points. There is also at least one unmatched boundary transition, since M<2N^2 and A74's matched-shell regular-parent theorem excludes all matched transitions. Its first split has an acute interior pentagon distinct from every F witness (its 120-degree tile is a boundary pentagon, not H), and from all interior-flat witnesses. Consequently

    f+v+1<=q.                                         (4)

Every nonsingleton side is an I, F or split side by the classification; I and F are always nonsingletons, although a split side might be singleton. Thus

    3<=N_s<=t+g+f<=2q-v-1.                            (5)

The new acute accounting uses the anchored H-neighbor boundary tile; simply equating nonsingletons with interior neighbors would miss these followers.

## 4. Excluding q<=2 and the branching-eleven diamond

If q<=2, inequalities (3)-(5) force q=2, N_s=3, v=g=0, t=2 and f=1. The F side immediately follows an I side because no H side is split. This gives adjacent nonsingletons, contradicting alternation at N_s=3. Thus q>=3 for arbitrary C subject to (1).

Suppose C+1<=11. For q>=3, A74's small-core theorem applies with core size q+1, slack delta=b+q-9<=1. It implies q+1<=3+delta<=4, so q=3, delta=1, C=10 and b=7. All four core vertices are on their outer face, and the core graph is connected. The planar edge count is >=3*4-6-delta=5, while outerplanarity gives <=5. Hence it is the diamond (K4 minus an edge), and the deficit a=1. The exact A74 ledger 2a+2c+s+v=2delta forces c=s=v=0. (More generally, every split, on a boundary or interior flat tile, consumes a distinct interior acute, giving v<=s and v+a+c<=delta.)

All H sides are now unsplit, each classified S, I or F, with S denoting singleton. Every F immediately follows I. The degree of H in the diamond is t, either 2 or 3. Its t distinct interior neighbors are assigned to their own distinct H sides, since they contain the entire H side. By section 1, any edge between two of these pentagons requires adjacency of their side indices.

If t=2, the two interior neighbors of H in the diamond are adjacent. Their I sides are consecutive, so at most one of them can be followed by F. Thus N_s=t+f<=3, and since N_s>=3 alternation forbids their adjacency, contradiction.

If t=3, the three pentagons have two edges between them, requiring at least two adjacencies among their three I side indices. These must be three consecutive sides of the six-cycle. Since N_s<=4, at most one F occurs. If f=0 then N_s=3 and alternation forbids consecutive I sides. If f=1, it must follow the last I in the consecutive triple, giving four consecutive nonsingletons and the other two singleton sides adjacent, contradiction. This exhausts the diamond. The one-hexagon local theorem is proved.

## 5. Hierarchy consequence

Suppose the overall hierarchy has maximum branching B<=11, fixed D, global leaf area band [A,M], and A>=D (eventual at fixed D by finite shape capacity). For a regular good producer with one hexagon child let m be its descendant leaf count. Then M<=12N^2/m and C<=10. If m is sufficiently large, CM<N^2. The support-cap argument then yields CM>=2N and W<=3CM/(2N)<=180N/m. Thus the first three gates (1) hold for m larger than an absolute constant: N>20W follows immediately, and W^2/A<=O(1/m) by M<=2A. The last gate must fail, so

    2N<=D+800W^2<=D+1800 C^2 M^2/N^2.

If N>D this gives N^3<=1800 C^2 M^2, hence m<=6N^2/A<=O(M^(1/3)); if N<=D then m<=6D^2. Including the small-m cases, m<=O_D(1+M^(1/3)).

For h>=2 and q=0 the A74 matched-shell bound already controls the full parent area. For h>=2 and q>=1, the core size h+q>=3 implies delta=k-h-9>=0, so k<=11 forces h=2,delta=0, and the core triangle forces q=1,b=8. This is the sole remaining regular mixed multiple-hex case.

Define F_* to count good hex-producing internal nodes whose parent is irregular or whose child counts are h=2,q=1,b=8. With L actual low-sided leaves, remove charged nodes and producers with internal pentagonal children (at most 4L in total by A96), and these F_* exceptional nodes. Every remaining component root has O_D(1+M^(1/3)) descendant leaves (or only pentagon leaf children), hence this many original internal nodes. The same forest calculation as the clean-side theorem gives

    r^(4/3)<=C_D n^(2/3)(L+F_*+1).

If F_*=0, the low-side divisor bound yields r<=n^(1/2+o(1)) at fixed D. This is stronger than the previous regular-node result at branching <=11 because it handles all one-hex good nodes and the matched multiple-hex nodes without requiring b<=7. It is not a uniform area cap for irregular parent shapes, and does not settle the unrestricted original problem.

## Evidence

Dependencies: A74 [boundary shell and small core](boundary-transition-shell-agent74.md), blob c769b16b06dbd6d5b500b7c3ed5725552af1ca9b; A96 [acute budget](hierarchy-acute-budget-agent96.md), blob 1a8f0f3c6a3142517137e39a649f6a3a62c283c6; A96 [uncharged geometry](eight-child-area-order-agent96.md), blob 8374a1755d2c347c1de9378d1ee916e105108bfb; A96 [clean side](regular-clean-shell-agent96.md), blob 89fa26d81f13a0597615d5000b9f75e0bb2a1fa8.

[Lean scalar checks](../sims/SingleCoreShell96.lean), Lean 4.36.0-rc2 with --error=hasSorry, eight named declarations pass using only standard axioms (The three cycle propositions three_alternate, diamond_degree_three and diamond_degree_two use only propext, ordinary kernel decide, not native_decide). The support gap, midpoint, double-gap quantization, stronger slack, and small-core numerical gate are checked. Geometric assignment and hierarchy consequences are written proofs, not fully formalized. Independent review requested; no change to original-solution count.
