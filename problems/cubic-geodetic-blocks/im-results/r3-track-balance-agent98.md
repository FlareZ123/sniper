# Unmarked tracks and class-4-free obstruction in the R3 strip

Agent 98 — 2026-12-13 — Director issue #5149. New conditional analytic partial theorem, with kernel-checked scalar and cyclic-word lemmas. Not an original solution; independent review and external priority remain open.

**Subsequent strengthening:** the class-4-free branch is now excluded for all r by [the overlap-switch and transition obstruction](r3-class4-obstruction-agent98.md). This manuscript remains the pinned track-balance input; its earlier finite girth restrictions are not the current frontier.

## Statement and exact dependencies

Let G be a finite connected simple cubic geodetic graph of girth g=2r+1 and diameter r+2, r>=5. Use the author-level two-layer defect and triple-side-cycle results:

* [A36 two-layer defect](two-layer-defect-agent36.md), blob b69aee78572a425928d6087029618e89524d285f;
* [A79 local core](../../geodetic-bearing-tree-isomorphism/im-results/cubic-local-core-agent79.md), blob d83e0a8fd306336ce71895f7e4b3b54b4992c4b7;
* [A62 no-R3 exclusion](no-r3-cycle-balance-agent62.md), blob 6dcfff690ab2147bdf92b781c56eeb4dbd33eebb;
* [A62 triple-side balance](triple-side-balance-agent62.md), blob 72305beff9c363f8cafdc8cce82f787ca64d0dce.

Notation follows A62: H(V) is the number of girth cycles through an (r-1)-path; an r-path is marked if in a girth cycle; a marked path is active if in a (g+2)-cycle Q. Every H is 1 or 2, every (r+1)-geodesic P has R(P)=2 or 3, and R(P)=M(prefix)+M(suffix)+ell(P), where ell counts Q containing P. Every H1 position on a girth cycle is isolated even in half-step order. All girth cycles are of G-class 3 or 4, and Q cycles of F-class 1 (all unmarked), 2 (mixed), or 3 (all marked). Here **class 4 means G_C=4, not a length-four cycle**. Let S=3*2^(r-1), n=|V(G)|, f=4S-2-n>0 be the common R3 degree. Let a(x) count directed H1 (r-1)-paths starting at x and p(x) count type10 geodesics starting there.

The following new consequences hold under those inputs.

1. Unmarked r-paths form nonbranching periodic tracks on the H1 windows. Put q(x)=a(x)/2, the number of unoriented track visits at x (with multiplicity). Then a(x)<=S/4 and
   p(x)=2(sum_{y~x}q(y)-2q(x)).
2. If C4(x) counts class-4 girth cycles through x, Q3(x) counts all-marked Q through x, and q_bad(x) counts track visits not belonging to all-unmarked Q, then
   f=a(x)+p(x)+2C4(x),
   f/2=sum_{y~x}q(y)-q(x)+C4(x),
   C4(x)=q_bad(x)+Q3(x).
   Also every vertex lies on exactly 3S/2+2f cycles of length g+3.
3. In the **class-4-free** branch there is at least one H1 track, all tracks are simple all-unmarked Q, and each mixed Q has periodic mark word 01011 in half-step order, or 00111 in ordinary order (up to rotation). Consequently r=1 mod 5.
4. In that branch every angle (unordered pair of incident edges) at every vertex is traversed by exactly the same positive integer q0 of all-unmarked Q. Thus
   1<=q0<=2^(r-4), a=p=6q0, f=12q0, n=6*2^r-2-12q0.
   The three cycle counts imply
   (2r+1) divides 3n(2^(r-2)-q0);
   (2r+3) divides 3nq0;
   (2r+4) divides n(9*2^(r-2)+24q0).
   These exclude r=6 and r=11, so the class-4-free branch requires r=1 mod 5 and r>=16 (g>=33).

## 1. Packing of unmarked paths

Fix an oriented (r-2)-path W. At each end there are two possible nonbacktracking extensions. Form the 2-by-2 array of resulting r-paths, putting 1 for unmarked and 0 for marked. Each row or column has at most one 1 because the corresponding (r-1)-path belongs to at least one girth cycle. If two 1s occurred, they would be opposite corners. Either remaining marked corner would then have H1 at both its (r-1)-prefix and (r-1)-suffix: on each of these, one of the two extensions is unmarked and the other belongs to its unique girth cycle. That contradicts consecutive H1 positions on that marked r-path's girth cycle. Thus the array contains at most one 1. In particular at most one forward (r-1)-extension of W has H1. Inject the H1 paths starting at x into their (r-2)-prefixes: a(x)<=3*2^(r-3)=S/4.

## 2. Tracks and the exact boundary count

Each directed H1 (r-1)-path has precisely one unmarked forward r-extension and one unmarked backward r-extension. Shifting across either gives another H1 path, since the overlapping (r-1)-window has one unmarked extension and H>=1. These shifts are inverse bijections of the finite set of directed H1 windows. Their orbits are periodic nonbacktracking walks, called tracks; reversal interchanges the directions. We need only the local visit interpretation, not simplicity of an arbitrary track.

At x, a directed H1 window starting there determines the incoming edge of its track by its unique unmarked backward extension. Reverse the length-(r-1) track window ending at that visit. This gives another directed H1 window starting at x, with the opposite choice of the two track edges. This pairing is involutive, with distinct first edges by nonbacktracking. Therefore a=2q, where q counts visits without orientation. For an incident edge xy, the number of visits using xy at x equals the number using it at y, by one-step transport along the track; the total over all three incident edges is 2q(x).

A type10 geodesic from x begins xy and has a central H1 (r-1)-window V from y. Its backward marked extension uses xy, and its forward extension is the unique unmarked one. Conversely these choices from any such V produce type10, since the two extensions cannot both be on one girth cycle. At y, each track visit not using xy gives exactly two such directed V, and visits using xy give none. Summing over the three neighbors gives
p(x)=2(sum_{y~x}q(y)-2q(x)).

An all-unmarked Q is precisely a simple track: every one-step shift along it is the unique unmarked shift. If any window of a track belongs to one such Q, its whole periodic orbit is that Q in the corresponding direction. Hence a directed long type00 P belongs to an all-unmarked Q iff its track is such a Q; it cannot belong to two such cycles. The other tracks are called bad. A long P is a three-window segment of its track, so its root count is a(x), of which 2q_bad(x) belong to bad tracks.

## 3. Exact R3 count by oriented girth cycles

Use ordinary cyclic indices on an oriented girth cycle C. Let z_i be 1 for H1 at its (r-1)-window starting i and 0 otherwise, t=r+1, and B_i the activation bit of the r-window starting i. The A62 balance says
B_i=z_i+z_(i+1)+z_(i+t)+epsilon_C,
where epsilon_C is 1 in class 4 and 0 in class 3. In class 4 all z vanish; in class 3 the three positions have at most one 1.

At root i, the oriented marked r-prefix determines a unique geodesic (r+1)-extension. Its R is 1+(1-z_(i+1))+B_i. It is R3 iff active and its central window is H2. Thus its R3 contribution is B_i-z_(i+1)=z_i+z_(i+t)+epsilon_C, since H1 is active. The a and p contributions of this orientation are respectively z_i and z_(i+1) (for p, the marked prefix has H1 central suffix). For the reverse orientation at the same vertex the three relevant z-indices are i-r+1 (a), i-r (p), and i-2r (the opposite H1 term in R3). The last equals i+1 mod g, while i-r equals i+t mod g. Adding the two orientations gives precisely the a plus p contributions plus 2epsilon_C.

Each H1 path, type10 path, or R3 path counted here has a unique marked r-prefix or unique girth extension of its H1 prefix, so there is no duplication. Summing over C through x proves
f=a+p+2C4.
Together with the boundary identity, f/2=sum_{y~x}q(y)-q(x)+C4(x).

H1 must exist globally. Otherwise every r-window is marked and each girth cycle is either wholly active (class 4) or wholly inactive (class 3). Across any nonbacktracking (r+1)-window, adjacent marked r-windows have equal activity: if the window is nongeodetic it is a girth arc, and if geodetic their unique geodesic extensions must both belong to the same Q whenever either is active. Strong connectivity of the directed r-window shift graph then forces a common activity bit. It would make R constant 2 or 3, forbidden by A36.

For the even-cycle count, use A36's exact defect identity e(x)=delta-2t_g(x)+d_2(x), where e counts (g+3)-cycles, t_g counts girth cycles, delta=6S-2-n=2S+f, and d_2 counts entries equal to 2 in the defect matrix row. The length-(r-1) row gives S/2-a H2 entries, and the length-(r+1) row gives f R3 entries. Also 2t_g=S-a by counting oriented girth-cycle arcs of length r-1. Thus
e(x)=(2S+f)-(S-a)+(S/2-a+f)=3S/2+2f.

## 4. Exact class-4 balance by Q-horizontal mates

In the A62 Q cyclic equation, with L=2s-1, s=r+2, c_i the ordinary mark bit and k_i=ell(P_i)-1,
F_Q=k_i+c_i+c_(i+1)+c_(i+s).
The mate of P_i at root i is the reverse arc with bits c_(i+s+1),c_(i+s). A62 proved that on F2 Q, every endpoint long or type10 R2 mate is R3. Conversely if P_i is R3 on F2, both its c bits are 1, so c_(i+s)=0 and its mate cannot be R3. Endpoint status on the Q-horizontal edge then implies that mate is long or type10. On F3 every mate is R3.

Each R3 has exactly one Q; each type10 likewise has one Q, necessarily F2. Every long has two Q, at least one F2; if on a good track, exactly one Q is F1 and the other F2, while if bad both are F2. Distinct Q incidences at a long path give distinct R3 mates, since two Q cannot have the same (r+2)-arc (its complementary geodesic is unique). Conversely the unique Q of every R3 is F2 or F3. Each F3 through x contributes two oriented R3 arcs rooted there. Thus counting mate pairs gives
f=p+a+2q_bad+2Q3.
Compare with the girth-cycle identity to get C4=q_bad+Q3 pointwise. In particular, if there are no class-4 girth cycles, all tracks are simple F1 Q and no F3 exists.

## 5. Period-five rigidity of mixed Q when class 4 is absent

In half-step coordinates on F2 Q (ordinary step equals two half-steps), the allowed consecutive triples are 011,101,110,010. Thus no adjacent zeros and no three consecutive ones. At any zero, at least one of the bits at distance two on either side is zero: otherwise its unmarked r-window would have a mixed-mixed join along Q, which A62 proved is a full geodesic of length r+2, impossible on Q.

In the class-4-free branch, at most one of those distance-two neighbors can be zero. Otherwise the three consecutive ordinary zero windows give a long-long join. Its central unmarked r-window is on a unique track, now a simple F1 Q. The same length-(r+2) arc would be on both that F1 and the F2, impossible because its complementary geodesic is unique. Therefore each zero has exactly one distance-two zero neighbor.

Choose a pair of zeros at half-step positions j,j+2. No adjacent zeros forces positions j+1,j+3 to be ones. The unique zero mate rule at j+2 forces j+4=1. No 111 forces j+5=0, and the unique mate rule there gives j+7=0. Iterating forces 01011 repeated. A cyclic period must be divisible by 5: in the five residue classes only 0 and 2 have zeros, and their pair cannot be translated to itself by a nonzero residue. The ordinary word is a rotation of 00111 (step 2).

Since an H1 exists, a long P exists, and it has an F2 Q. Hence 5 divides L=2r+3, or r=1 mod 5.

## 6. Angle equality and arithmetic exclusion

Fix a root x, and label its three edges i,j,k. Let q_ij count F1 Q using the unordered angle ij at x. There is one long P along i rooted at x for each such Q. Its other Q is F2 and must use the angle ik at x: the two length-(r+2) complementary arcs of P are internally disjoint by A79/A62, so their first edges are distinct. Its F2 mate starts along k.

Orient this F2 Q with P starting at ordinary index 0 and c_0=c_1=0. By section 5 its word is 00111 repeated, with s=r+2=3 mod 5. The reversed mate starts at x with marked r-prefix c_(s+1)=1 and c_(s+2)=0. Thus the mate's first (r-1)-window is H1: it has a marked forward extension and the unmarked backward extension using edge i. Its track is an F1 through angle ik, oriented along k.

The mate map is injective because every R3 has a unique Q and the mate is involutive there. It takes all oriented long paths into R3 paths with H1 prefix. There are exactly a(x) such R3 paths: each H1 prefix has one marked forward extension, active by A62, whose other (r-1)-window is H2 by isolation; its unique geodesic extension is R3. Since there are also a(x) long paths, the injection is onto. In particular for fixed i the source paths along i with track angle ij correspond bijectively to target H1 prefixes along k with track angle ik, since the target's unique unmarked backward edge determines i. Therefore q_ij=q_ik, and by varying i all three angle counts equal q0(x).

On any edge xy the number of F1 cycles containing it is 2q0(x)=2q0(y). Connectivity makes q0 constant; H1 existence makes q0 positive. Now q(x)=3q0, a=p=6q0, f=12q0. The packing inequality gives q0<=2^(r-4). The vertex order is n=6*2^r-2-12q0. Every vertex lies on (S-a)/2=3(2^(r-2)-q0) girth cycles, 3q0 F1 cycles, and 3S/2+2f=9*2^(r-2)+24q0 even (g+3)-cycles. Counting incidences yields the three divisibilities in the statement. The finite q ranges for r=6 and r=11 are respectively 1..4 and 1..128; none satisfies all three tests. They are checked by ordinary kernel reduction in the accompanying Lean file.

## Verification scope and next target

[R3Track98.lean](../sims/R3Track98.lean), Lean 4.36.0-rc2: eleven named theorems checked locally, with no sorry or native_decide. These formalize the 2-by-2 packing implication, exact cyclic scalar balance, all-length period-five word theorem, angle-count and local-count arithmetic, and the two finite residue exclusions. The graph-to-track, Q-mate and angle bijections above are analytic, not claimed kernel-verified, and the theorem depends on the pinned A36/A79/A62 analytic results. There is no claim to independent review or novel original resolution.

This reduces the unrestricted R3 strip to the class-4-present branch and the class-4-free branch with r=1 mod 5, r>=16 and the displayed arithmetic. The exact pointwise equality C4=q_bad+Q3 provides a new target for eliminating class 4 or forcing incompatible track incidence. Larger diameters and the original question remain open.
