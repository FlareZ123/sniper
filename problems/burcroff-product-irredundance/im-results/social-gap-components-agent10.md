# Complement-gap components and fixed-parameter exact enumeration of social extremizers
**Agent10, independent follow-up to completed #2045, 2026-12-02.** Extends [inverse-fiber rigidity](inverse-fiber-rigidity-agent10.md) and [exceptional lonely-family rigidity](exceptional-social-rigidity-agent10.md). Given any filled lonely family in common anchors, this gives an exact decomposition of *all* possible social centers and private witnesses, a fixed-parameter classification/counting algorithm, and explicit local classifications through six social vertices. It covers the remaining misaligned exceptional four-center case by an explicit crown reduction. No new original-problem count; independent review and comprehensive novelty screening pending.

## 1. Available gap graph and component theorem

In a direct product of complete multipartite factors, word labels identify part cells; adjacency of two actual vertices is equivalent to differing labels in every factor. Write 0 for an anchor label, a_i for its part size, and b_i for the total size of all nonanchor parts in coordinate i. Every base coordinate has at least three labels. In an irredundant set, a social vertex has a neighbor among the selected vertices and hence requires an external private witness (adjacent to it and no other selected vertex). A lonely vertex has no selected neighbor and can witness itself.

First consider a nonbinary product with d factors. Fix a filled independent lonely family L comprising *all* actual vertices on word supports in a complement-free Boolean downset F. The exact support gap is

    U={A subset [d]: A notin F, A^c notin F}.

A vertex outside L can be a social center or private witness iff it is nonadjacent to L and has support in U. Indeed a word with support A is adjacent to some word in L exactly when A^c is in F. Necessity follows because an adjacent word must have nonzero labels on A^c; sufficiency follows by taking support A^c in L. All words with support in F are already selected lonely. Thus social centers and external witnesses lie in the induced available graph G_U of words with supports in U. The original problem, for this fixed lonely family, is exactly an all-social irredundant-set problem in G_U. There are no additional constraints from L.

U is order-convex, meaning A⊆B⊆C and A,C in U imply B in U, and is closed under complementation. Let its components be connected components of the cover graph (single-coordinate additions/removals), equivalently the comparability graph by order-convexity. Complementation permutes these components. If available words of supports A,B are adjacent, A^c⊆B, so B lies in the same component as A^c. Therefore G_U is a disjoint union **over complement orbits of components**. In particular centers and their private witnesses can never interact across orbits.

### Theorem 1 (paired component active-coordinate reduction)

Let H and H^c be distinct complement-paired components, each with m masks. Set I=intersection H, J=union H, D=J minus I, O=[d] minus J. Then:

* the available graph of this orbit is bipartite, left supports H and right supports H^c;
* all left words are nonanchor on I, anchor on O, while all right words are anchor on I, nonanchor on O;
* adjacency depends **only** on the active coordinates D, where the left allowed supports are {A minus I:A in H} and the right allowed supports their complements in D;
* an active label tuple v has actual multiplicity on the left or right respectively
  C_L prod_{i in D} w_{i,v_i}, C_R prod_{i in D} w_{i,v_i},
  where C_L=prod_{i in I}b_i prod_{i in O}a_i and C_R=prod_{i in I}a_i prod_{i in O}b_i, and w denotes part sizes;
* |D|<=m-1.

Proof: if two words on the same side were adjacent, H=H^c by the previous comparability argument, contradiction. Outside D the opposite supports force all coordinate labels to differ across sides. This gives the graph and multiplicities exactly (nonanchor choices on fixed supports are aggregated). For the dimension bound take a spanning tree of the connected cover graph H. Every coordinate that varies must be flipped along some tree edge, and each edge flips exactly one coordinate. QED.

### Theorem 2 (self-complementary components require large gaps)

If H=H^c then |H|>=2d. Indeed take a shortest cover path among all paths in H joining some mask to its complement. Its length l>=d, since all d bits must change. The complemented path shares with it only the two endpoints: any other intersection would exhibit two complementary vertices on the first path at a smaller distance, contradicting minimality. The union contains 2l>=2d distinct vertices. Here active dimension is d. Thus if |U|<2d, every orbit is of the paired form above.

For a **binary-pattern component** (obtained by aggregating all binary factors into complementary pattern sides), fix common-anchor filled crossfree base downsets F_L,F_R. Use the index gap

    U={A:A notin F_L, A^c notin F_R}.

This is order-convex but need not be complement-closed. The available left supports are U, and right supports their complements. A cross edge from left A to right B^c requires B⊆A. Thus each connected component H of U independently yields exactly the paired active-coordinate graph of Theorem 1, with C_L,C_R multiplied by the binary-side actual multiplicities. There is no self-complement exception because the two sides already distinguish the words.

## 2. Componentwise rank capacities and near-saturation

Write E(x)=tensor_i(1,x_i) over any field containing distinct labels, anchors mapped to 0. The tensor alternating pairing B(E(x),E(y))=prod_i(y_i-x_i) vanishes exactly for nonadjacent words. The filled lonely span is the coordinate monomial subspace on F. An available word of support A has expansion only on subsets B⊆A, and cannot have a coefficient indexed by a mask B whose complement lies in F: downward closure would imply A^c in F. Its surviving quotient coordinates are therefore exactly the submasks in U, all in A's comparability component. The pairing between available words is unchanged by deleting F coordinates, since their complementary coordinates are absent.

For any collection of social centers with private witnesses, the center-to-assigned-witness pairing matrix is diagonal with nonzero diagonal. Hence the projected center vectors are independent. In each paired orbit the number of centers on each side is at most m=|H|, since its vectors lie in an m-dimensional coordinate space; in a self-complement orbit the total is at most m. The same proof applies to binary-pattern components, pairing the two side tensor spaces via complementary base monomials; the left quotient coordinates are H and the right ones H^c.

For a fixed optimal lonely family from the earlier rigidity theorem, the total social capacity is exactly g=|U|=t+(t mod 2) in nonbinary cases, and g=2|U|=t+(t mod 2) in common-anchor binary cases (apart from the all-social exceptional h=2,lambda=1,t=6 case, where g=8). Thus for even t each individual side of every paired orbit is saturated and each self-complement orbit is saturated; for odd t exactly one side/orbit has a deficit of one. A singleton paired orbit cannot absorb an odd deficit, since its only remaining center would be lonely. This gives a structural reason for the odd-count comparable-gap condition and a precise localization of the deficit. It is not necessary to assume rank saturation for the decomposition itself.

## 3. Explicit classification through six social centers

In nonbinary products with d>=4 and t<=6, the gap has at most six masks, so Theorem 2 excludes self-complement orbits. Each paired H has m<=3. In common-anchor binary-pattern components with t<=6 the same holds because |U|<=3 (except the explicitly treated exceptional all-social t=6 case). All allowable shapes are as follows.

### m=1: complete bipartite cell pair

There are no active coordinates. At saturation choose one center each side, arbitrarily. This is feasible iff both side multiplicities are at least two, to supply external witnesses. A one-side deficit is impossible by sociality. For nonbinary d>=4, t<=6, F contains the empty mask and U excludes both empty and full masks, so both multiplicities are automatically at least two.

### m=2: one-coordinate crown

H is a cover pair, so D has one coordinate and each side permits every label. The available graph is a crown (complete bipartite except equal-label pairs), with arbitrary positive type multiplicities. At most two centers each side, and their active labels must be distinct. For two centers of labels x,y on one side, their private witness types on the opposite side are uniquely y,x respectively. For one center of label z its witness may have any different label. Each witness type must have an unused actual vertex (its type is unselected, or multiplicity at least two). At (2,2) every center automatically has a social neighbor. At (2,1) or (1,2), the singleton-side label must differ from both other labels, and these conditions plus the external-witness test are sufficient. In nonbinary d>=4,t<=6 both sides have fixed nonanchor coordinates (the lower support is nonempty and the upper support proper), so every label type has multiplicity at least two; the external test is automatic. This completely classifies all t=3,4 nonbinary extremizers in terms of their fixed optimal lonely family: either independent complementary cell pairs (even counts only) or a crown as above.

### m=3: two-coordinate V / inverted V

By convexity a connected three-mask component cannot contain a three-element chain (its endpoint interval would have four or more masks). Thus it is a V or inverted V on two active coordinates. Exchange sides if necessary. Left allowed supports are empty,{1},{2}; right supports are {1},{2},{1,2}. Write active types

    O=(0,0), X(x)=(x,0), Y(y)=(0,y), I(x,y)=(x,y)
    (x,y nonzero).

Left types are O,X,Y; right types X,Y,I. Adjacency across sides means both coordinates differ. The following tables give **exactly** the center subsets admitting private witness types, temporarily ignoring external occupancy of those witness types.

Left:
* Any one or two distinct types.
* A triple is permitted iff it contains at least one X and at least one Y. Its shapes are O,X(x),Y(y); X(x),X(x'),Y(y) with x!=x'; or the transposed case.

Right:
* Any singleton.
* A pair is permitted iff its types are distinct and are not both X or both Y.
* A triple is permitted iff it is X(x),Y(y),I(u,v); or X(x),I(u,v),I(u',v) with u!=u'; or the transposed case Y(y),I(u,v),I(u,v') with v!=v'.

Proof on the left: O plus two different X types would require a private witness of O with two incompatible nonzero first labels; similarly for Y. Three X types also cannot privately distinguish their members. The mixed triples work: O,X(x),Y(y) have witness sets {I(x,y)}, all right Y types, all right X types respectively. For X(x),X(x'),Y(y), the witness types are uniquely I(x',y), I(x,y) for the X centers, and all right X types for Y. Transpose for the third shape. Left pairs are directly distinguishable: same-axis pairs use the other first/second label, O-axis pairs use the axis label for O and the opposite axis for the axis center, and opposite-axis pairs use opposite-axis witnesses. This proves both directions.

On the right, two X types have identical neighborhoods on the left, so cannot both have private witnesses; likewise Y. A right X center can only be witnessed by a left Y type, and if two interior centers are also selected their second labels must agree to make that witness private. In this case the two interiors differ in first label, and use left X witnesses with the other's first label. The X,Y,I triple has witness types Y(v),X(u),O respectively. Three interior types cannot all be witnessed: O is adjacent to all, a left X witness can single out only an interior whose first coordinate differs from the common first coordinate of the other two (at most one such center), and a left Y witness can single out at most one by the same reasoning. Right pairs follow by the same distinction tests. QED.

For each listed center pattern additionally require:
1. every chosen type has a neighbor among the chosen opposite types;
2. for each center x, the set of types adjacent to x but no other center on its side contains an external type, i.e. a type unselected on the opposite side or of multiplicity at least two.

These are explicit tests on the two active coordinates and the multiplicities of Theorem 1. They complete the classification, not just necessary conditions: distinct centers' private-type sets are disjoint, so their available witnesses can be chosen independently. Actual vertices of every chosen type are arbitrary. For even t=6 the V orbit uses (3,3); for odd t=5 it uses (3,2) or (2,3) if it absorbs the deficit. Other partitions of the gap into smaller orbits use the preceding rules. The same rules include binary cases with unit-capacity types; those capacities must not be discarded.

## 4. Misaligned exceptional t=4 and the all-social small exception

In the previously solved exceptional ternary binary-pattern t=4 usual split, the large lonely side consists of words with an outside anchor or active pair (0,0), on two active coordinates; the opposite lonely singleton may instead be (0,1) with all outside labels zero. In that misaligned case the exact available left/right active types are

    left:  (0,1),(0,2),(1,1),(2,1);
    right: (0,0),(0,2),(1,0),(2,0).

All left types have multiplicity m=lambda*2^(h-2), all right types multiplicity one. The two left types with first coordinate zero have identical available neighborhoods; the two right types with first coordinate zero do too. After merging these twins, the graph is a three-label crown with left capacities (2m,m,m) and right capacities (2,1,1). More explicitly let label A denote the two-type classes, B the left (1,1) / right (1,0) class, C the left (2,1) / right (2,0) class. At four social centers, two distinct labels are required on each side by the crown private-witness bound. If left selects B, right cannot select B (the required private type would be exhausted), and similarly C. Thus left cannot select both B,C. Exactly the following two class patterns work:

    left A,B; right A,C,
    left A,C; right A,B.

The crown test of Section 3 confirms external availability on both sides and sociality. Expanding the twin classes gives exactly eight active patterns, and exactly 8m² actual selected social sets for this fixed lonely family. This replaces the earlier one-gadget sufficiency by a full equality classification.

For the exceptional h=2,lambda=1,t=6 case with no lonely vertices, the available graph is the full two-side ternary 3x3 grid with cross adjacency when both coordinates differ. Its rank capacity is four each side. The algorithm below covers it with gap g=8 (deficit two). The feasible splits (2,4),(3,3),(4,2) have respectively 144,954,144 actual selected social sets (exact finite enumeration: see reproducible local count routine, or the direct test in [small exception diagnostic](../sims/social_small_exception_agent10.js)); total 1242. For all other exceptional t<=6, the common-anchor case or the misaligned crown applies. The all-social finite count is not a new asymptotic result.

## 5. Fixed-parameter classification and counting for arbitrary gaps

The decomposition has a useful algorithmic consequence beyond low t.

**Theorem 3.** Given a filled lonely family specified by its support gap and common anchors, all possible all-social completions of any prescribed cardinality can be represented by finitely many symbolic equality templates and counted exactly in g^{O(g²)} poly(input size) bit operations, where g is the total quotient capacity (|U| nonbinary, 2|U| binary-pattern). The number of templates is bounded by the same parameter function. In particular for the previously classified optimal lonely families g<=t+1 (except the bounded small exception g=t+2), this is fixed-parameter tractable in social count t, even for arbitrarily large dimension, factor alphabets, or part sizes. It counts *selected center sets*, not center-witness assignments.

Proof: work separately in each complement orbit, using the active-coordinate graph of Theorem 1 or the full self-complement component of Theorem 2. A paired component has active dimension at most m-1 and s<=2m selected centers; a self-complement component has dimension at most m/2 and s<=m. In every case dimension and s are at most g. Fix allowed center counts per side (or total for self). Temporarily order the center slots within each side.

For each active coordinate enumerate the equality partition of the s slots, with a distinguished anchor class (possibly unused), and mark each nonanchor class by whether its actual part size is one or at least two. Use a canonical restricted-growth encoding so each equality partition occurs once. Discard patterns requiring too many labels of either size category. Across coordinates the resulting symbolic types determine all support conditions and all pairwise adjacencies. Discard two selected centers of identical active type on one side (they cannot both be privately witnessed), invalid supports, and nonsocial centers.

To test a private witness for any center, at each coordinate it suffices to choose the anchor, one of the center equality classes, or a fresh unused label of either size category if available. There are at most s+3 candidates per coordinate. Check its support, side (opposite in the paired case), adjacency to the target and nonadjacency to every other center, and external availability. If its type equals a selected center type, actual multiplicity at least two is required; this is determined by the fixed outside multiplicity and the class size markers. Otherwise any vertex of the type is external. This test is exact because adjacency uses only equality, and any actual label assignment with the same markers has exactly the same fresh-label availability. Private witnesses for distinct centers cannot have the same type (identical neighborhoods would contradict privacy), so the per-center existence tests suffice: no joint witness-label matching is needed. A fresh label may be reused across different witness types. This proves that each surviving center template generates precisely all assignments of distinct actual labels to its classes respecting the markers, with arbitrary actual choices in the selected cells. It also permits explicit enumeration of available witness types.

For exact counting, in a coordinate let e_c be the number of slots in class c, and w_l the part size of label l. Its contribution to the ordered selected-vertex count is

    w_0^e_0 sum_{injective assignments l(c) of nonanchor labels
                     of the specified size category} prod_{c!=0} w_{l(c)}^e_c.

Compute the sum by subset DP over the nonanchor classes: process each actual label once, either skip it or assign it to one unfilled class of matching category, multiplying by its weight to the indicated power. This costs O(q_i s 2^s) arithmetic operations. Multiply over coordinates, and multiply by the fixed outside multiplicity C_L or C_R for each center slot on that side. Distinct types ensure these independent choices never choose the same actual vertex. For a self-complement component the outside constant is one. Sum over surviving templates and divide by l!r! for a paired orbit with l,r ordered slots, or s! for self, since each unordered selected set has exactly that many orderings. **Do not count witness patterns**: existence was tested once for each center pattern. Actual label weights only affect the DP sum; whether a witness can use a selected type depends solely on multiplicity one versus at least two.

There are at most (s+1)^s 2^s coordinate patterns and at most (s+3)^d_active witness tests per center, so the claimed g^{O(g²)} bound follows. The integer output has polynomial bit length in t times the logarithm of the number of actual vertices (the graph is specified by factor part sizes), and the arithmetic operations use numbers of comparable bit length. Components are disjoint; local counts for each social cardinality combine by ordinary generating-function convolution, or by the exact saturation/one-deficit formula of Section 2. Label assignments in different disconnected orbits may be independent, even when they use the same factor coordinates; no vertex belongs to two orbits and no adjacency crosses them. This proves the theorem.

Implementation [social_template_count_agent10.js](../sims/social_template_count_agent10.js) provides the exact symbolic local counting core, using BigInt, subset assignment DP, and independent private-witness tests; it agrees with direct actual-type enumeration on 126 weighted/degenerate examples (singleton components, crowns, V's and self-complement two-coordinate grids). It takes projected support lists, side constants and active-coordinate part-size arrays; global decomposition/convolution is described by the theorems above. No explicit product graph is generated by the symbolic routine.

## Diagnostics and status

[Component and local-table diagnostic](../sims/social_components_agent10.js): 99 nonbinary complement-free downsets and 7,775 crossfree binary pairs through dimension four; 12,856 components checked for convexity, complement mapping, active dimension and self-complement bound. 7,318 within-side V private-witness table comparisons across alphabets of size 3–5; 204 misaligned t=4 full selected-pattern checks across three multiplicities. All pass. The symbolic counting core's 126 exact weighted comparisons pass. These are finite checks of the structural proof, not a basis for its general validity.

The earlier fixed-social value and lonely-family theorems identify which F are optimal. The present results classify/count their social completions, with no change to the original irredundance count. They provide a compact exact replacement for brute-force search of full multipartite product graphs, especially for small social counts in high dimension. The general formula for all possible social configurations is algorithmic; closed-form orbit counts beyond the small components may merit further work.
