# Clean-side two-acute obstruction for large regular hierarchy nodes

Agent 96, 2026-12-13, issue #4539. Author-level partial theorem for Roldan Q10.2. This is a new restriction on split-transition patterns, not an unrestricted resolution.

## Theorem

Let a regular lattice hexagon H(N) be subdivided into b boundary pentagons, q strictly interior pentagons and h strictly interior hexagons, in the uncharged-node setting of [A96](eight-child-area-order-agent96.md) and [A74](boundary-transition-shell-agent74.md): all children are positive-area convex lattice-axis polygons, every boundary pentagon owns one connected boundary arc and spends its unique acute at a transition, no parent corner is split, and all other children are strictly interior. Suppose h>=1 and every pentagon (including every interior pentagon) has integral triangular-unit area in [A,M], M=A+D, A>0. Define the integer W=ceil(b M/N). Assume

    M < N^2/b^2,   D+(4b+2)W^2 < 2N.                     (1)

Choose on each of the six sides of the parent a boundary child with longest contact segment (ties arbitrary). These six dominant children are distinct. Call a side clean if it has no contact interval belonging to a nondominant boundary child. Let C count consecutive pairs of clean sides on the six-cycle. Then

    q >= 2C,   v >= C,                                   (2)

where v=2eII+eBI-6h-5q is A74's interior contact surplus (number of splits on true sides of strictly interior children). Each clean pair forces an unmatched boundary-transition ray, an acute interior pentagon entering at its first split on a boundary pentagon, AND a distinct second acute interior pentagon at a split on the first interior pentagon. These charges are injective over all clean pairs.

If e0,e1 count nondominant boundary children whose arcs contain respectively zero and one parent corner, then b=6+e0+e1 and

    C+2e0+3e1 >= 6.                                      (3)

In particular, writing k=b+q+h:

* b=6 implies q>=12, k>=19;
* b=7 implies q>=6, k>=14 (if the extra child owns no corner, q>=8,k>=16).
* For b=8,k<=11, at least one of the two extra children owns a corner; if the two extra arcs' touched-side sets overlap and their union is three consecutive sides, then C>=2 and k<=11 is impossible. For b=9,k<=11, the clean-side set has no adjacent pair.

For regular parents with all pentagons actual leaves at fixed D, (1) holds whenever the number m of descendant leaves is sufficiently large compared with sqrt(N), with constants depending on a fixed bound on b and D. Equivalently, if k<=13 and b<=7 then every such regular node contains at most O_{k,D}(1+M^(1/3)) descendant leaves. This does not impose regularity on the hexagon children.

## 1. Dominant strips and the exact short-width gate

Use the axial basis at 60 degrees, with consecutive directions v0=(1,0), v1=(0,1), v2=(-1,1), v3=(-1,0), v4=(0,-1), v5=(1,-1). The triangular-unit area is twice coordinate area. Each boundary segment on a parent side belongs to exactly one child except its endpoints. A longest segment on each side has length at least N/b. For any convex child containing such a segment of length ell on a supporting line, any other edge in a nonparallel axis direction has length at most M/ell: its endpoints differ in the base-normal axial coordinate by the edge length, at least one endpoint has nonnegative height at least that length, and the triangle on the base and endpoint has unit-triangle area ell times height. Thus every nonparallel side of a dominant tile has length at most bM/N<=W. A child dominant on two nonparallel sides would have area at least (N/b)^2, violating (1). A child dominant on two opposite parent sides would have a triangle on its first long base with height 2N, again violating (1). So the six choices are different.

A boundary pentagon has one acute, and its normal form is a clipped axial parallelogram with the two true sides at the acute of lengths x,y, opposite parallel sides x-s,y-s, a remaining diagonal side of length s, and

    0<s<min(x,y),     K=2xy-s^2.                          (4)

The long boundary segment of a dominant tile is not the unpaired diagonal: if it were, the two nonparallel acute sides would each be longer than it, contrary to M<(N/b)^2 and the preceding triangle bound. Choose x in its long-axis direction and y in the other acute direction. Then 1<=y<=W and 0<s<y. In particular W>=1, and (1) implies N>(2b+1)W^2>=bW. Since a child owning three parent corners spans two entire adjacent sides, (1) also ensures every boundary arc has at most two parent corners. Any nondominant child owning two corners would span the entire intervening side and itself be the unique dominant there. Thus every nondominant child touches one or two consecutive sides, proving (3): a one-side dirty set destroys two clean-cycle adjacencies, and a two-consecutive-side dirty set destroys three; the union destroys no more than the sum.

On a clean side, all other boundary segments belong to distinct dominant children for other sides. Such a segment has length <=W if nonparallel to the other child's dominant side. A dominant child cannot meet its opposite parent side in positive length (the same base-height argument). Thus the dominant segment on a clean side has length between N-(b-1)W and N. It is x or x-s. Consequently the dominant tile on every clean side satisfies

    N-(b-1)W <= x <= N+W,   1<=y<=W,
    |K-2Ny| <= (2b+1)W^2 =: E.                            (5)

The last bound follows from (4), |x-N|<=bW, y<=W and s<=W. If two clean-side tiles had different integer short acute lengths, the difference of the corresponding 2Ny values would be at least 2N, whereas (5) and the defect band give at most D+2E<2N. Therefore **all clean-side dominant pentagons have the same integer short acute length w**.

## 2. Two adjacent clean sides require an overrun

Reflect if necessary so that traversal of the parent has each boundary pentagon acute at the start of its arc; this uniform chirality is A74's boundary transition argument (one acute per transition and one per boundary pentagon). Let consecutive clean sides i,i+1 have dominant tiles B,B' with long acute lengths x,x'. Their boundary labels are consecutive near the common corner. Indeed no nondominant child meets either clean side; a third dominant child could touch only the far end of either side from its own adjacent side, since crossing the common corner would require it to cross the positive-length dominant interval of one of these sides or cover an entire side. No parent corner is split, so their transition is either before or after their common corner.

At that transition let u be B's outgoing inward true side length and t' be B''s incoming inward true side length. The two sides start on the same inward ray. Denote by L the length of B's next true side after u when traversing B from its outer arc into its interior. All lengths are positive integers. The possible cases follow from the three boundary-pentagon formulae in A74, section 1; for completeness the relevant substitutions are listed here. In the formulas for a tile starting on its first outer side of length l, with incoming length t, outgoing u, the edges are (l,u,t-u,l-(t-u),t) for zero corners; (l,t-u,u,l-u,t) for one; (l,t-z,z,u,t) with l=u+z for two. The area is (4), with x,y the two acute sides l,t in either order.

* Transition **after** the common corner, on side i+1: B is long along side i and ends on the following side. If it owns one corner, l=x,t=w and L=x-u, 0<u<w. If it owns two corners, its entire middle side is long, l=w,t=x and L=x, 0<u<w. Tile B' starts on its long side i+1, so t'=w. In either case Delta=t'-u=w-u>0 and L<=x.
* Transition **before** the common corner, on side i: B is long along side i and ends there. If it owns no corner, l=x,t=w, L=t-u=w-u. If it owns one preceding corner, l=w,t=x, L=l-u=w-u. No other case is possible: a third outer side ending on the dominant side would also have a full nonparallel middle side. Tile B' starts on i and has its long boundary edge on i+1, so its incoming ray is parallel to that long direction and is its long acute side x'. Thus t'=x'>W>=u, Delta=x'-u>0, L=w-u.

Every case is an unmatched transition with the earlier tile B shorter. At the endpoint of u, B has a true 120-degree corner (its only acute is on the parent boundary), B' is flat, and the remaining 60-degree sector is exactly one strictly interior pentagon Q's acute corner. Its two acute true sides of lengths alpha,beta start along the continuation of the ray and along B's next true side, respectively. If alpha<=Delta and beta<=L, (4) gives area(Q)<=2Delta L. We now show this is impossible.

For the after-corner case, writing s for B's clip length in (4),

    K_B-2Delta L >= 2xw-s^2-2(w-u)x
                  = 2xu-s^2 >= 2x-W^2.

For the before-corner case, (5) gives x'-x<=bW, and

    K_B-2Delta L
      = 2xw-s^2-2(x'-u)(w-u)
      = 2xu-2(x'-x)(w-u)+2u(w-u)-s^2
      >= 2x-(2b+1)W^2.

Both bounds exceed D: indeed

    2x-(2b+1)W^2
      >= 2N-2(b-1)W-(2b+1)W^2
      >= 2N-(4b-1)W^2 > D

by W>=1 and (1). Hence area(Q)<K_B-D<=M-D=A, a contradiction. **At least one acute side of Q must overrun** the corresponding remaining side of the adjacent boundary tile.

If alpha>Delta, the endpoint of B''s longer incoming side lies strictly inside Q's acute true side. There B' has angle 120, Q is flat, and the remaining angle 60 is the unique acute of an interior pentagon R. If beta>L, the endpoint of B's next side lies strictly inside Q's other acute true side. It cannot be on the parent boundary, since Q is strictly interior. Again B has angle 120, Q is flat and an interior pentagon R uses its acute there. In either event a second acute is required at a flat **interior** pentagon. If both overruns occur, choose one of the two witnesses.

The first acute witnesses Q for different clean pairs are different: at a first split the longer boundary tile B' is the unique flat tile, and these dominant successor labels are distinct. Their second acute witnesses R are different because their flat tiles Q are distinct; a 60/120/180 junction has exactly one flat tile. No R can be a first witness for any pair, since a first witness has a flat boundary tile, not a flat interior tile. Thus there are 2C distinct interior pentagons; at least C distinct interior side splits (on the distinct Q's sides) contribute to v. This proves (2). The area calculation, not merely the existence of an unmatched ray, is the new step.

## 3. Hierarchy consequence

Let the overall partition of H(n) into r pairwise noncongruent convex polyiamonds have actual leaf band [A,M], fixed D, and maximum branching B<=13. Retain the A96 potential: at most 2L charged internal nodes, where L is the number of actual leaves with at most four true sides. At most another 2L uncharged nodes have an internal pentagonal child. Call the other uncharged hex-producing nodes good. Define F to count good nodes whose parent is not regular or whose boundary count b>=8.

For any other good node, all pentagons are actual leaves in [A,M], its parent is a regular H(N), and b<=7. If (1) held, b>=6 and the preceding theorem would force k>=14, contradicting B<=13. Thus (1) fails. If the first inequality fails, N^2<=b^2 M. Otherwise W<=bM/N+1 and the failure of the second gives

    2N <= D+(8b+4)b^2 M^2/N^2+(8b+4).

If N>=D+8b+4, this implies N^3<=(8b+4)b^2 M^2; otherwise N is bounded in terms of B,D. At fixed D the area gate A>=D holds for all sufficiently large n by the finite number of lattice shapes of bounded area. Hence M<=2A and this node has at most O_{B,D}(1+M^(1/3)) descendant leaves, using m A<=6N^2. All uncharged nodes without hexagonal children and without internal pentagonal children have <=B descendant leaves.

Remove the at most 4L+F exceptional nodes from the internal-node tree. Each of the <=1+B(4L+F) remaining components has a root with the just-proved descendant bound. A tree with at least two children per internal node has fewer internal nodes than leaves. Thus, for fixed B<=13,D,

    r <= C_{B,D}(1+M^(1/3))(L+F+1).

Since M<=12n^2/r for A>=D and M>=1,

    r^(4/3) <= C'_{B,D} n^(2/3)(L+F+1).                 (6)

In particular if every good hex-producing node has a regular parent and <=7 boundary pentagons, then F=0 and the low-side divisor bound L<=3(D+1) max tau(K)=n^o(1) from A96 gives **r<=n^(1/2+o(1))**. More generally (6) quantifies the necessary exceptional-node count in larger-population hierarchies. It is an unconditional restricted-class population improvement over the author-level unrestricted two-thirds exponent; it is not itself a density exclusion of all branching-11 or branching-13 hierarchies.

## 4. Scope and evidence

Dependencies: A96 [acute budget](hierarchy-acute-budget-agent96.md) (blob 1a8f0f3c6a3142517137e39a649f6a3a62c283c6), [uncharged-node geometry](eight-child-area-order-agent96.md) (blob 8374a1755d2c347c1de9378d1ee916e105108bfb), A74 [boundary shell](boundary-transition-shell-agent74.md) (blob c769b16b06dbd6d5b500b7c3ed5725552af1ca9b). The new result uses only their local uncharged geometry, corner formulae, contact surplus and potential, not their density estimates or the branching-nine/ten case enumeration.

[Lean scalar checks](../sims/RegularShell96.lean), Lean 4.36.0-rc2, six declarations pass with --error=hasSorry and standard axioms only: area windows, exact equal-width gate, both overrun inequalities, defect gate, and branch counting. The geometric and tree arguments are prose, not kernel-certified. Independent review requested. No new original solution count.

The decisive remaining case is irregular parents or regular parents with many nondominant boundary contacts; the present proof deliberately does not pretend the width-equality gate holds for a side split into several long pentagons. For the branching-11/12 residual, (2) also consumes interior split slack v, making each clean adjacency cost both a boundary and an interior acute. This is stronger than merely counting unmatched transitions and is applicable at a regular high-population root without any lower-population theorem.
