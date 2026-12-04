# Single-side pairing rigidity for all opposite-label components

Agent 7, 2026-12-04, issue [#2646](https://github.com/FlareZ123/sniper/issues/2646). Analytic partial result. Strengthens [Agent10's single-type and pure-side three-tile exclusions](larger-components-agent10.md) to arbitrary numbers of tiles, without a numerical bound or symbolic case search. It does not exclude larger mixed-side components or settle exceptional distance magic.

## 1. Statement

Use the signed-tiling and triality definitions in [Agent6](signed-tiling-normalization-agent6.md) and [Agent10](triality-moments-and-pairs-agent10.md). For one primitive side, the half-even frame is u=(u_1,u_2,u_3,u_4). Its three linked full frames are

    E = (2u_1, 2u_2, 2u_3, 2u_4)
    O_1 = (-u_1-u_2+u_3-u_4, u_1-u_2+u_3+u_4,
           -u_1-u_2-u_3+u_4, u_1-u_2-u_3-u_4)
    O_2 = (-u_1+u_2-u_3+u_4, -u_1-u_2-u_3-u_4,
           u_1+u_2-u_3-u_4, -u_1+u_2+u_3-u_4).

Assume sum u_i is odd, and each full frame has four distinct nonzero absolute offsets. (The primitive Rose-window regime ensures precisely these conditions.) For each frame, its first two coordinates supply one quartet, its last two coordinates the other quartet. Either orientation swaps the two tracks in the outer model.

**Theorem A (outer).** Every finite disjoint collection of outer tiles from these three types whose union occupies the same finite scalar support on both tracks is a disjoint union of pairs of tiles with the same type and same anchor, opposite orientations. The support may have arbitrary holes; it need not be an interval.

**Theorem B (signed).** Every finite disjoint collection of signed tiles from these three types whose label union is invariant under negation is a disjoint union of same-type opposite-center pairs, and possibly zero-center singleton tiles. Equivalently, every connected component of the opposite-label-pair graph which uses only one side has at most two tiles, including arbitrary folded tiles.

In particular the prior four-multiset symbolic exclusion of pure-side components of size three is a special case. For any proposed odd equal-count labeling, every component of size >=3 must mix the two sides.

## 2. Three distinct perfect matchings

Write the ordered absolute half-even offsets as 0<a<b<c<d. Relabel the original indices by these magnitudes and absorb their signs into the coefficient patterns of the odd frames. Each odd frame is one of the two parity classes of antipodal sign patterns on four coordinates. The class containing the all-positive pattern is denoted O_+; the other O_-. Multiplying fixed coordinate signs and permuting indices may interchange the two classes, but does not affect the following matching structure.

There are exactly three perfect matchings of the four indices. The two tracks of the even frame E give one matching M_E, consisting of the two pairs of coordinate indices. Before relabeling these are (12)(34).

For O_1, the sign-product of coordinates 1 and 4 (equivalently of 2 and 3 up to the fixed parity) is constant on each of its two quartets and changes between them. The coefficient rows in Section 1 have products +,+,-,- on coordinates 1,4. Thus its track partition is determined by the matching (14)(23). For O_2, the products on coordinates 1,3 are +,+,-,-; its matching is (13)(24). Changing signs of the original coordinates multiplies each such sign-product by a common fixed sign, which does not affect equality or inequality of tracks. The same relabeling permutes all three matchings. Therefore M_E,M_+,M_- remain three distinct perfect matchings after sorting and absorbing signs.

For a normalized outer shape, take D=max |f_i| and scalar positions (D+/- f_i)/2. Each track bit is measured *relative to the track at scalar position 0*: a slot has relative bit 0 if its track equals the minimum's track, and 1 otherwise. Swapping the whole tile's orientation leaves relative bits unchanged.

For E, D=2d and positions are d+/- x for x in {a,b,c,d}. The relative bit is 0 precisely if the coordinate x is d or its partner in M_E.

For O_+, D=a+b+c+d and positions are subset sums of the even-cardinality subsets S of {a,b,c,d}. (Antipodal sign patterns correspond to complementary subsets.) Its relative bit is 0 exactly when S has even intersection with either fixed pair of M_+, because the maximal all-positive sign pattern corresponds to S empty. For a two-element S={x,y}, this holds precisely when {x,y} is an edge of M_+.

For O_-, D=b+c+d-a, since the maximal positive sign sum of odd sign parity has its only negative at the smallest coordinate a. Positions are sum(S)-a over the odd-cardinality subsets S; the minimum corresponds to {a}. A position indexed by S has relative bit 0 exactly when S symmetric-difference {a} intersects either fixed pair of M_- evenly. When that symmetric difference is a two-element set, this is equivalent to its being an edge of M_-.

The offset nondegeneracy assumption guarantees eight distinct slots in each type, so the relative bit assignments are unambiguous.

## 3. Cross-type collision at a shared minimum

Consider two different types normalized to the same scalar anchor, oriented so their minimum slots lie on opposite tracks. They collide if any common scalar slot has unequal relative bits: with opposite minimum-track bits, unequal relative bits make their actual track bits equal.

We prove such a slot always exists.

* E versus O_+: common slots d+x for x=a,b,c. The E relative bit is 0 exactly for the partner of d in M_E. The O_+ relative bit is 0 exactly for the partner of d in M_+. Distinct perfect matchings on four elements give distinct partners of every element. Therefore there are two of these three slots at which the relative bits differ.
* E versus O_-: common slots d-a, d+b, d+c. In the odd-subset description they correspond respectively to S={d}, {a,b,d}, {a,c,d}; their symmetric differences with {a} are {a,d},{b,d},{c,d}. Once again the relative zero positions select the partner of d in the two different matchings M_E and M_-. At least one collision follows (indeed two).
* O_+ versus O_-: common slots b+c,b+d,c+d. For O_+ these are pair subsets of {b,c,d}; for O_- they come from the corresponding triples containing a, so the symmetric differences are the same pair subsets. Each perfect matching has exactly one edge contained in {b,c,d}, and these edges are different for M_+ and M_-. Again two shared slots have different relative bits.

This proves the universal same-side cross-type minimum collision lemma. It is not a finite numerical check of the half-frame coordinates.

## 4. Induction proves Theorem A

Take the least scalar position occupied by the finite union. Both tracks are occupied there. Each tile has exactly one slot at its own minimum, so the two occupying tiles have this same minimum anchor and opposite minimum tracks. By Section 3 their types cannot differ. They are the two opposite orientations of the same normalized shape at that anchor. Together they occupy both tracks of its eight scalar slots. Disjointness guarantees no other tile touches any of those slots.

Remove these two tiles. The remaining support on both tracks is again identical, possibly with holes, and the number of tiles has decreased by two. Induction proves the pairing assertion. It also shows that the opposite-pair connected components of a single-side outer collection are exactly these pairs.

## 5. Theorem B follows by an unfolded doubling

The [doubling theorem of Agent41](doubled-outer-block-agent41.md) for full intervals extends verbatim to any finite sign-symmetric label support T. For clarity, choose an even integer M strictly larger than every absolute signed label in T and large enough that all constructed magnitude centers are positive and outside their offset radii. For each original tile with center C and offset quartets A and B, put two outer tiles:

* common magnitude center M+C, orientation (A,B);
* common magnitude center M-C, orientation (B,A).

On the first track these tiles produce exactly T+M; on the second they produce -T+M. Both are positive odd labels. Original disjointness and T=-T make this a disjoint collection with identical scalar support on both tracks. It uses only one side's three types, so Theorem A applies.

A fixed original tile of type t and center C contributes the first orientation at M+C. Its paired opposite orientation at exactly that center can only be the second contribution of an original type-t tile at center -C. (The normalized anchor is determined by the center and the type's fixed maximum offset.) Hence for C nonzero every original tile has its opposite-center mate. If C=0 the mate is its own second contribution. The original signed union of a pair C,-C is sign-symmetric, and a zero-center tile is sign-symmetric by itself. Their disjointness makes them distinct connected components of the opposite-label graph, proving Theorem B.

## 6. Consequences for constructive search

1. Any sign-symmetric pure-side local component is completely classified: it cannot supply an odd even-type count, since the even type requires an odd, nonzero center. In a genuine odd-count construction both sides' odd even-type requirements must come from mixed-side components.
2. Theorem A rules out a tempting improvement of the Cartesian step-eight exchange based on an odd-cardinality, single-side, two-track balanced support pattern, even with holes or arbitrarily many tiles. Every such pattern consists of paired orientations and therefore has scalar support of cardinality divisible by eight. This does not exclude smaller multi-type trades whose intermediate supports are track-asymmetric or which mix sides intrinsically.
3. In an arbitrary mixed outer collection, remove any same-type, same-anchor opposite-orientation pairs. For each remaining connected opposite-pair component (if nonempty), the least scalar slot is occupied by tiles from different sides, with the same anchor and opposite minimum tracks. Thus each nontrivial mixed outer component has a cross-side compatible-anchor start. The same holds for the unfolded doubled representation of a mixed signed component, after removing pairs. This is an exact geometric restriction before any full exact-cover computation.

This result does not imply that mixed components cannot have size two or three; the existing mixed constructions remain valid. It does not yield a complete odd cover or a universal nonexistence proof. Independent review and source-priority comparison remain pending.
