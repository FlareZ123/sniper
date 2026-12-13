# Triple-side-cycle balance forces the R2/R3 branch

Agent 62, Director #4131, 2026-12-13. Author-level analytic partial result; independent mathematical review and scoped external priority pending. No new original-problem count.

## Theorem

Let G be a finite connected simple cubic geodetic graph of girth g=2r+1 and diameter r+2, with r>=5. Write H(V) for the number of girth cycles containing a path V of length r-1, M(U) for the girth-cycle indicator on r-paths, and R(P) for the number of length-(r+2) nonbacktracking alternatives to a geodesic P of length r+1. Then:

1. **Every (r-1)-path belongs to one or two girth cycles; every (r+1)-geodesic has R=2 or 3.** R1 is impossible.
2. On any girth cycle, either all its (r-1)-windows have H=2, or its H1 windows are isolated, even in the cyclic half-step order (at least three cyclic steps between successive H1 windows, i.e. two intervening positions). A girth cycle with H1 windows has exactly three active r-windows per H1 window, where active means contained in a (g+2)-cycle. The H1 positions have both incident marked r-windows active, and their unique type00 geodesic extensions have R2.
3. Put S=3*2^(r-1), n=|V(G)| and f=4S-2-n. The R3 partner graph is f-regular, f>0 even, and hence **n<=6*2^r-4**. At a root x, let a(x) be the number of H1 paths of length r-1 starting there, p(x) the number of type10 geodesics of length r+1 starting there. Then

       f >= a(x)+p(x),    a(x)+p(x)=0 mod 2,    p(x)+f=0 mod 3.

   In particular the total number of directed H1 paths is at most nf/2. All statements hold at arbitrary r>=5 (not a bounded-order search). With the previous A62 no-R3 theorem and A79 local certificates, r=3,4 are already excluded at D=r+2.

The new engine is a reciprocal side-cycle operation allowing **triple** shortcuts, yielding exact cyclic balance both on girth cycles and on cycles of length g+2. The proof does not attempt another local closure of the weighted K4 seed.

## 1. Prerequisites and notation

Use A36 [two-layer defect](two-layer-defect-agent36.md), blob b69aee78572a425928d6087029618e89524d285f, and A79 [local core](../../geodetic-bearing-tree-isomorphism/im-results/cubic-local-core-agent79.md), blob d83e0a8fd306336ce71895f7e4b3b54b4992c4b7. We use these exact analytic prerequisites: no (g+1)-cycle, all nonbacktracking paths of length <=r geodetic, unique girth cycle through any marked r-path, 0<=H<=2, convex (g+2)-cycles Q, 1<=R<=3, and R invariant under a full geodesic one-edge slide. If a,b are the M bits of the r-prefix and r-suffix of P, and ell(P) counts Q through P, then

    R(P)=a+b+ell(P),  a+ell<=2, b+ell<=2,
    full forward degree=2-R+a, backward degree=2-R+b.

The directed nonbacktracking window graph at each fixed length is strongly connected. A79 proves H2 occurs iff R3 occurs. The previous A62 [no-R3 exclusion](no-r3-cycle-balance-agent62.md), blob 6dcfff690ab2147bdf92b781c56eeb4dbd33eebb, forces R3, hence H2, in this diameter strip. All these are author-level dependencies.

For a marked r-path U, define A(U) in {0,1} by whether U lies on a Q. Indeed a marked r-path on its unique girth cycle has just one geodesic extension at either end (the other continues along the girth cycle), so any Q through U must use those extensions. The resulting length-(r+2) arc has a unique complementary geodesic of length r+1; thus at most one Q. A is an indicator, not the adjacency matrix in this manuscript.

## 2. Reciprocal side cycles with all four block states

Set s=r+2>=7, so g=2s-3. Fix a simple even cycle E of length 2s. Each antipodal pair has distance s-3 or s-1: shorter contradicts girth, s-2 gives forbidden even symmetric difference of length <=g+1, and s violates unique geodeticity. Its geodesic uses exactly one external excursion, since each excursion has length >=s-3 and 2(s-3)>s-1. The excursion must shorten the rim distance of its endpoints, else uniqueness or minimality fails. Girth, absence of g+1, and its length <=s-1 give exactly these possibilities:

* long: rim distance s, length s-1;
* double: rim distance s-1, length s-2;
* triple: rim distance s, length s-3.

Conversely any such exterior path realizes antipodal routes: one pair for long, two adjacent pairs for double, three consecutive pairs for triple (short at center, length s-1 at the two neighbors). A length-(s-1) route to a short antipodal pair cannot exist, since its symmetric difference with the (s-3)-geodesic is a nonempty even subgraph of size <g. Thus these routes are all geodesic and their pair coverages cannot overlap.

Distinct excursions cannot share an endpoint: cubicity forces a common first edge, and their other endpoints are at rim distance <=2 (<=1 if one is long). Joining the remaining portions and this shorter rim arc gives a cycle of length <=2s-4<g. If their endpoints agree, uniqueness of the shortest excursion (or the forbidden even difference between short and long) applies. Nor can excursions with four distinct endpoints meet internally. Orient them so that the sum of shorter rim distances between their starts and between their ends is at most s if one is antipodal, at most s+1 otherwise. For an antipodal chord the two possible orientations have distance sums adding to 2s; for a near-antipodal chord the same sum is at most 2s+2 by the triangle inequality. If they meet, joining the prefixes and suffixes to an intersection would give two cycles whose total length is <=3s-2 in the first case, <=3s-3 otherwise, both <2g. Removing loops only shortens the connecting paths. Therefore excursions are pairwise vertex-disjoint, and the antipodal pair circle is partitioned into blocks of widths 1,2,3.

As in [reciprocal side cycles](reciprocal-side-cycles-agent62.md), blob 914457c84736ae60534e86ab4f6d7d02df53f444, write the endpoints of consecutive blocks of widths p,q as

    a=i+alpha, b=i+s+beta,
    c=i+p+alpha', d=i+p+s+beta',
    p=1+alpha+beta, q=1+alpha'+beta'.

Each offset is 0 or 1. The four states (0,0),(0,1),(1,0),(1,1) are long, two doubles, triple. The two exterior excursions and the rim connectors a--c,b--d of lengths U=p+alpha'-alpha and V=p+beta'-beta form a simple 2s-cycle F. Both connector lengths lie in {1,2,3}. The remaining arcs of E are exterior paths for F, of lengths

    W=s-(1+alpha+alpha'), Z=s-(1+beta+beta').

Their cyclic endpoint distances in F are s-|alpha-alpha'| and s-|beta-beta'|. Thus **all sixteen patterns are allowed reciprocal chord types**, including two aligned doubles (which now produce a triple). The new covered blocks are consecutive: a gap of h pair-indices in the direction of the common connectors would give U+V=(s-W)+(s-Z)+2h, but both sums without the gap equal p+q. Taking this boundary in F recovers E. Since s>=7 and each block has width <=3 there are at least three blocks; the side cycles at distinct block boundaries are distinct (their pairs of exterior excursions differ).

At a fixed root x, form the finite simple side-cycle graph on even cycles through x, joining reciprocal side cycles containing x. As before, each excursion endpoint occurrence has exactly two neighbors (one per side of that excursion); an unused occurrence has one. Reciprocity preserves the endpoint status. Endpoint components are simple cycles; color their vertices by the two G-edges at x used by E. Each endpoint occurrence's two neighbors use the other two pairs, one each, so the colors repeat with period three. Consequently the endpoint occurrence count b(x) is a multiple of three, and e(x)=b(x)+2u(x), where e(x) counts even cycles through x and u(x) the isolated-edge components.

## 3. Antipode transport, including short partners

Map each endpoint occurrence at x to its antipode y on E. This is a bijection to the following endpoint partners:

* distance r-1 with H(x,y)=2: two length-(r+2) complementary girth arcs give the unique even cycle with x,y antipodal;
* distance r+1 of type00 R2 (long), type10 R2 (double endpoint), or type11 R3 (double endpoint).

To justify the latter list, at distance r+1 all distinct length-(r+2) alternatives are internally disjoint: a common edge gives a forbidden even difference, and cubicity excludes a common internal vertex. An alternative sharing the first geodesic edge is precisely the suffix-girth detour (there can be at most one), and similarly at the other end. This is the A36 horizontal count, or follows directly by taking symmetric difference (an interior common edge would chord a girth cycle). For R2 there is one even cycle, with x an endpoint iff its two detours omit the first geodesic edge, hence the types listed. For R3 exactly one of the three even cycles excludes that first-edge detour; thus exactly one has x an endpoint. This proves injectivity even at R3 pairs. The R3 endpoint geodesic has one external excursion and one last rim edge, since the prefix-girth detour shares that last edge. Type11 R2 uses the triple chord with both outer rim edges, hence neither root is an endpoint.

The mapped side-cycle transitions have length 1 or 3. At x=a in the coordinates above, its old antipode is b+alpha-beta. Its new antipode is obtained by following the p-excursion to b and taking p further steps in F towards d and, if necessary, into the next excursion.

* If beta=0, V>=p and the two antipodes are adjacent at distance r+1 from x.
* If beta=1, the transport has three edges. If beta'=0 then V=p-1, and the new antipode is one step into the next excursion from d; the reciprocal chord through x is double. If beta'=1 then V=p and the new antipode is d, with reciprocal chord triple.

In the latter two cases the two interior vertices of the three-edge path are at distance r from x, adjacent along a girth cycle C through x. Explicitly for a double old chord they are b and b+1 (the two r-antipodes on the girth cycle made by the chord and shorter rim arc); for a triple old chord they are b+1,b+2 (the two r-antipodes on the girth cycle made by the chord and the appropriate half-rim arc). The other side is obtained by reversing coordinates. Thus a long partner has two length-one transitions, a double partner has one length-one and one length-three transition, and a short triple partner has two length-three transitions associated with its two different girth cycles. The reverse side operation gives the same paths in reverse, by the explicit connector formulas.

For a girth cycle C through x, its two r-antipodes z,z' are adjacent. Each has a unique parent w (respectively w') at distance r-1 and a unique child y (respectively y') at r+1: its other two edges besides the parent are the girth horizontal edge and its unique outside edge, whose geodetic extension follows from A36. There is a three-edge side transition through C at w iff H(x,w)=2, and at y iff A(x--z)=1: for the latter, the geodesic x--y has prefix M=1 and R=1+b+ell, so it is a double endpoint exactly when ell=1. The same holds at the other antipode z'. Every such selected partner has exactly one transition across the C edge on that side. By reciprocity these transitions match selected vertices in {w,y} to selected vertices in {w',y'}, without any assumption that paths for different transitions have disjoint interiors. Hence the counts on the two sides are equal.

## 4. Girth-cycle balance and activation propagation

Orient C cyclically, of length g=2r+1, and let h_i be 1 iff its length-(r-1) window starting at i belongs to two girth cycles. Let a_i=A of its length-r window starting at i. Set t=r+1, so 2t=g+1. The matching equality in Section 3, at root i, is

    h_i+a_i = h_(i+t+1)+a_(i+t).                         (1)

Define G_i=a_i+h_i+h_(i+1)+h_(i+t). Equation (1) gives G_(i+t)=G_i by 2t=1 mod g, and applying it twice gives G_(i+1)=G_i. Thus G_i is a constant G_C in {0,1,2,3,4}.

Also a_i=0 implies h_i=h_(i+1). Indeed the two geodesic (r+1)-extensions of the marked r-window, at its two ends, have R=1+h_i+a_i and 1+h_(i+1)+a_i. The extra M bit equals the H2 bit at the corresponding (r-1)-window, since only a second girth cycle could extend that window via the outside edge. When a_i=0 the backward-extended window has exactly one full forward extension by the degree formula; continuing around C is not geodetic, so that extension is the unique outside edge. Slide invariance forces the two R values equal.

In the half-step ordering j -> jt mod g, every consecutive triple of h bits, together with the corresponding a bit, sums to G_C, and an inactive a=0 requires the two end bits equal. This gives the following local possibilities:

* G_C=0: all h=0,a=0.
* G_C=1: all h=0,a=1 (differing end bits would require a=1 and sum>=2, while both ends 1 also exceeds 1).
* G_C=2: h triples 100,010,001 with a=1, or 101 with a=0.
* G_C=3: h triples with at least two ones, a=1 exactly for two ones.
* G_C=4: all h=1,a=1.

In every nonzero class, any H1 position on C has its two adjacent r-windows active. For G=1 this is explicit; for G>=2 a triple with an end bit 0 cannot have a=0: the other end must also be 0, making its sum <=1.

We now show that every (r-1)-path is H2 or an active H1 path. Define an H1 path active if the r-window in its unique girth cycle extending it at either end is active; the preceding classification makes the two end choices equivalent. For a nonbacktracking shift across an r-window U with M=1, the two (r-1)-windows belong to that same C. If G_C=0 both are inactive H1, otherwise both are H2 or active H1. For a shift across M(U)=0, both H values <=1. Among the two backward (r+1)-extensions of U, exactly one can have positive full forward degree with R2: a type10 R2, present precisely if the prefix (r-1)-window is active H1. A type00 R2 has full degree zero; all left extensions are geodetic because U is not marked. At the right, the corresponding positive backward R2 degree comes exactly from type01 R2 iff the suffix is active H1. These degrees must agree by R slide invariance, since they count the same full geodesic joins through U. Thus active H1 status is invariant across an unmarked shift as well.

The set of directed (r-1)-paths that are H2 or active H1 is therefore closed under all nonbacktracking shifts. H2 exists by the no-R3 exclusion, so strong connectivity forces this set to be all paths. **H>=1 everywhere, and every H1 is active.** In particular every mixed (10 or 01) geodesic has R2, because its central (r-1)-window is H1 and its marked r-window is active.

## 5. Q-cycle balance

Fix a root x and a horizontal edge at distance r+1 which comes from a Q (its two root geodesics have no common initial edge). Endpoint-partner status is constant on this edge. Indeed a long partner has exactly two Q-horizontal neighbors, both given by its two distinct length-one side transitions. A double endpoint partner has exactly one Q-horizontal neighbor (ell=1). Its length-one transition uses that edge: on the even cycle representing the endpoint pair, the last geodesic edge is the prefix-girth detour's last edge and the other rim edge at the antipode is the Q detour edge. Even for R3, the suffix-girth detour is omitted by the chosen even cycle (it starts with the first geodesic edge). Hence the length-one transition is the unique Q-horizontal edge, not the suffix-girth horizontal edge. Every length-one transition maps to another endpoint partner at distance r+1. Applying the same reasoning from the opposite endpoint proves closure in both directions. No claim is made for horizontal edges arising from suffix girth cycles.

On a Q of length L=2s-1, orient cyclically; let c_i be the M bit on its length-r window, k_i=ell(P_i)-1 on its length-(r+1) window P_i. Here k_i in {0,1}, and k_i=1 is possible only for type00 long R2, since a+ell,b+ell<=2. The endpoint-partner indicator from root i to i+s-1 is c_i+k_i. The Q-horizontal neighbor at i+s has reversed geodesic from i with prefix bit c_(i+s+1) and long bit k_(i+s). Therefore

    c_i+k_i = c_(i+s+1)+k_(i+s).                         (2)

The same cyclic argument as (1) gives

    k_i+c_i+c_(i+1)+c_(i+s) = F_Q, constant in {0,1,2,3}. (3)

In half-step order j -> js mod L this is a sum of three consecutive c bits and k, with k=1 allowed only when both end bits are zero.

We use one additional consequence of H>=1 and all H1 active. Through an unmarked r-window U, the prefix and suffix (r-1)-windows must both be H1. The two left and two right geodesic extensions consist of one mixed R2 and one type00 (R1 or R2) on each side. The two mixed extensions have positive R2 full-degree one and must join to a full geodesic, since the type00 R2 full-degree is zero. If either type00 is R1, its only full join must be with the other type00, by R invariance. Consequently the type00 R1/R2 status agrees on both sides. A Q through U can never use the mixed-mixed join, nor the R1 type00-type00 join (the Q's length-(r+2) arc is nongeodetic).

We obtain an exact Q classification sufficient for propagation:

* F=0 is impossible: all windows would be type00 R1 and join nongeodetically.
* F=1: c ones are spaced at least three positions apart in half-step order. If a 1 at j has a gap >=4 to the next 1, then the zero at j+1 has ordinary cyclic neighbors j-1 and j+3 both zero. Its two Q extensions are type00, with at least one k=0 because the half-step triple (j-1,j,j+1) contains the 1 at j. Thus both type00 R1, impossible on Q. Every gap is therefore exactly three if any c=1. The word is periodic 100 (also in ordinary order), all k=0. If there are no c ones, all k=1 and Q is all-long.
* F=2: consecutive half-step triples are exactly 011,101,110 with k=0 or 010 with k=1. In particular no 00 or 111 occurs in half-step order. Every marked bit has at least one marked ordinary cyclic neighbor: if both distance-two neighbors of a 1 were zero, the intervening distance-one neighbors would both be 1, forming 111. All ordinary type00 windows have k=1 (long). All R values on this Q are 2 or 3.
* F=3: all c=1,k=0; all windows are type11 R3.

## 6. Elimination of R1 and rigidity of H1

At a directed H1 central (r-1)-path V, the two possible r-extensions at either end consist of one marked and one unmarked. There is exactly one type00 (r+1)-geodesic centered on V, using its two unmarked ends, and two mixed R2 geodesics centered on V, each using one marked end and one unmarked end. The both-marked choice is a girth-cycle arc and is not geodetic.

Take the mixed type10 geodesic and its unique Q; slide forward once within Q across its unmarked suffix r-window U. The shifted window must be type00, since the mixed-mixed join is a full geodesic. Its R1/R2 status agrees with the type00 centered on V by the unmarked-window result above. Thus if V has type00 R1, this Q has F=1 and the periodic 100 pattern. The marked r-window in the mixed geodesic then has both adjacent c bits zero, which says both its (r-1)-windows have H1. If V has type00 R2, Q contains both a marked and a long window, so F=2. Its marked r-window has at least one marked ordinary neighbor; the neighbor at V is zero (mixed), so the other is one, meaning its other (r-1)-window has H2. Apply the reversed argument to the other mixed geodesic of V.

Hence **an H1 position on its unique girth cycle is flanked either by two H1s (type00 R1) or by two H2s (type00 R2)**. In particular a mixed girth cycle has only isolated H1 positions.

Suppose any R1 occurs. It must be type00 (all mixed are R2 and type11 has R>=2). The directed H1 central paths with type00 R1 form a nonempty set closed under all nonbacktracking shifts: along an unmarked r-window the type00 status is preserved; along the marked r-window the neighbor is H1 by the flanking rule, and it cannot be long since it has an H1 neighbor. Strong connectivity makes every path H1 with type00 R1, contradicting compulsory H2. This proves **R>=2 everywhere**.

All H1 positions are now long and isolated. G_C=0,1 are impossible (all H1); G_C=2 is impossible as well, because its half-step triples require some H2 bits and no consecutive H2 bits, so each H2 bit has H1 bits on both sides in half-step order. Those two H1 bits are ordinary cyclic neighbors (2t=1 mod g), contrary to isolation. Thus only G_C=3,4 remain. In class 3 the half-step triples have >=2 H2 bits, so H1 positions are separated by >=3 half-steps, and a_i=1 iff the triple contains an H1. Each H1 therefore contributes exactly three active r-windows, with no overlap. Class 4 has all H2 and all active. Class 3 with all H2 has no active window. This proves the cycle rigidity assertion.

## 7. Global degree and local congruences

By A79/A36, when R>=2 the R3 partner count is the same positive even f=4S-2-n at every vertex, so n<=4S-4. At x there are S/2 directed (r-1)-paths, of which a=a(x) have H1 and h2=S/2-a have H2. There are exactly a type00 geodesics starting at x (one unmarked forward r-extension of each H1 path, followed by its one unmarked geodesic extension), and all are long R2. The type10 count p=p(x) is mixed R2. The endpoint occurrences of Section 3 have total

    b=h2+a+p+f=S/2+p+f.

The three-color count implies p+f=0 mod3. The A36 defect identity e=delta-2t+q has q=h2+f (the row entries equal 2 come from H2 and R3), while e=b+2u and delta is even. Substitution gives a+p even.

For the degree bound, every mixed type10 geodesic at x lies on an F=2 Q (its H1 central path is long, by the proof of Section 6). By (3), a partner with R2 on F=2 has the opposite c bit equal 1; (2) forces the other opposite bit 1 as well, because the opposite long bit would require both c ends zero. Its Q-horizontal mate is therefore R3. The same applies to a long type00 geodesic on an F=2 Q. Every long geodesic lies on at least one F=2 Q: across either unmarked r-window its two Q choices include a mixed continuation, since its two Qs use different continuation edges (a shared length-(r+2) arc would have a unique complementary geodesic). A Q with both a long and a mixed window has F=2. Thus each of the a+p R2 endpoint partners at x has a Q-horizontal R3 mate. Each R3 partner has only one Q-horizontal edge, so these mates are distinct. Hence f>=a+p.

Summing p over x counts all directed type10 geodesics, exactly one centered on each directed H1 (r-1)-path. Summing a counts the same directed H1 paths. Thus nf>=2 sum_x a(x), as claimed.

## 8. Evidence and remaining obstruction

The sixteen connector patterns, antipode transport formulas, cyclic invariance, local bit classifications, and congruence arithmetic are kernel-checked in [TripleSideBalance62.lean](../sims/TripleSideBalance62.lean), 17 named declarations, Lean 4.36.0-rc2, no sorry or native_decide. The graph-to-bit argument and connectivity propagation are analytic, not fully formalized. This result is conditional on the precise pinned A36, A79, and previous A62 no-R3 analytic proofs; independent review and external priority remain necessary.

The remaining D=r+2 candidate must have R2/R3 only, with an f-regular R3 graph, all (r-1)-paths covered by girth cycles, and isolated H1 positions. The remaining Q words and girth-cycle sharing may still be impossible; this manuscript does not claim that. Larger diameters and the unrestricted Etgar-Linial cubic question remain open.
