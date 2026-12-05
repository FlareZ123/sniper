# Exceptional even polygonal snakes: exact eventual parity-dependent lower number

Agent17, 2026-12-05, issue #3970 P4.3 companion. Builds on Agent57's [arbitrary-cycle structural classification](arbitrary-cycle-structure-agent57.md), exact blob `031435d5324d46ee93e13c80b35b0625ce5b11ef`, which left the even half-cycle residue h=3 (mod 6) open in closed form. The source is Alsinai–Ahmed, arXiv:2611.26653v1 Problem 4.3, both numbers for snakes. Standard adjacent-cut polygonal snakes only; alternate and double variants are outside this statement. Independent nonauthor review and scoped external priority pending; no verified-count increment.

## Theorem

Let S_(6m,t) be the chain of t cycles of length 6m, with successive cutvertices adjacent in each cycle. For odd m>=3 and t>=12m+3,

    dd_D(S_(6m,t)) = 2m       if t is odd;
                     2m+1     if t is even.

The upper witnesses already work for odd t>=2m+3 and even t>=2m+4. Together with Agent57's theorem for h not congruent to 3 mod 6, this completes the eventual lower-number formula for EVERY standard even polygonal snake of cycle length >=8. This theorem is analytic; the threshold 12m+3 is sufficient, not claimed sharp.

A stronger equality structure is proved along the way: a proper maximal DDD set of size 2m with three consecutive unoccupied blocks must have each colour's m anchors entirely on one side of those blocks, with exact intercept centres 1,4,...,3m-2 in that orientation. In the exceptional odd m case the two colours must occupy opposite sides, and the block count must be odd.

## 1. Notation and exact tie rules

Put h=3m, k=2h and p=k-1=2h-1 (odd). Number the t blocks a=0,...,t-1. Position j=0,...,p along the long arc of block a has global coordinate pa+j, where cuts c_a have coordinate pa. Vertices of even/odd global coordinate have colour 0/1. In a bipartite graph every path between fixed endpoints has the same parity, so vertices of opposite colours have no equidistant observer for detour distance.

For an interior vertex in block a define its left intercept offset e=ell and its reflected offset z=p-r, where r is its right intercept offset in Agent57's notation. The exact local table is

    L: 1<=j<=h-1, e=j,        z=j-1=e-1;
    R: h<=j<=p-1, e=p-j-1,   z=p-j=e+1.

Thus e is the parity of the local position j, in the sense e=j mod 2, and z has the opposite parity. Reflection x -> pt-x swaps L and R and exchanges e,z; it changes global colour g to g+t mod 2. A cut has zero e in its left-to-right orientation (and zero reflected e when it serves as a right anchor).

By the exact cross-block witness rule, two same-colour interior vertices in distinct blocks, with left vertex offset e and right vertex offset z, have a tie iff |e-z|<=1. If e=z, the blocks have opposite index parity and the tie is the cut c_((a+b+1)/2); if e=z+1 or z-1, the tie forces an entire L or R group, respectively. Such a whole side group is incompatible with a proper DDD set because it contains consecutive local positions and at least three points (Agent57 local cycle classification). These rules also apply to a nonsharing left cut as anchor with e=0 and to right cuts after reflection. In particular a left anchor with e=1 forbids every same-colour cut strictly to the right of its own block: its pair forces a side group. A left anchor can have a tie with a nonsharing cut of its colour only if e=0 or e=1.

We will use two other consequences of the earlier classification. A proper DDD set cannot contain an entire block. Its selected subset in any block, if it has at least two vertices, must have equally many local even and odd positions: a pair is opposite parity, and a coset of an odd step in an even cycle has even cardinality and alternating parity. This includes both cutvertices of a block in its local selected subset. In particular a selected singleton together with a second vertex of the same colour must force at least one selected vertex of the opposite colour in that block in any proper closed extension.

Closure under ties is exact: to show a given proper DDD set is not maximal, it suffices to find a missing vertex having no tie with any selected vertex. To show maximality it is enough to rule out every possible proper closed extension; no unjustified single-addition criterion is used.

## 2. Saturation across a three-block empty interval

Suppose |S|<=2m and t>=12m+3. Every selected vertex belongs to at most two blocks, so at most 4m blocks are occupied. If no three consecutive blocks were empty, there could be at most 2 empty blocks before, between and after each occupied block; hence t<=3(4m)+2, contradiction.

Take the interiors of the first two blocks of such a triple and their two right cuts. No candidate shares a block with any selected vertex (the third empty block ensures this for the second cut). There are exactly 2h-1=6m-1 candidates of each colour. Every such vertex must have a tie with a selected same-colour anchor, or could be adjoined directly. Each anchor lies strictly on the left or right of the candidate blocks, with the appropriate directional centre e or z in [0,h-1] (zero for a cut).

For one fixed colour, each local interior position occurs exactly once across the two candidate blocks. Put two aligned rows of length h-1=3m-1, with coordinates 0,...,h-2:

    L row q=j-1=z;
    R row q=p-j-1=z-1.

A left anchor with centre e covers (has a tie with) exactly the following interior candidates, intersected with these row boundaries:

    L row [e-1,e+1],       R row [e-2,e].

A right anchor with reflected centre f has the reversed rows

    L row [f-2,f],         R row [f-1,f+1].

The formulas follow from the exact tie rule and reflection (which interchanges the rows without changing their q coordinates). Each anchor can also cover the one candidate cut of this colour only when its centre is 0 or 1. Thus its total capacity is at most 6. At centre 0 the row counts are 2 and 1 plus at most one cut, at centre h-1 they are 1 and 2, and at centre 1 they are 3 and 2 plus at most one cut. All other centres have at most 6 interiors and no cut. Therefore at least m anchors per colour are necessary to cover 6m-1 candidates. This proves |S|>=2m; at equality each colour has exactly m anchors, and no directional centre can be 0 or h-1, since its capacity <=4 would make total coverage <=6m-2. In particular NO selected anchor is a cut.

We now classify all possible covers of the two rows by these m anchors. In each row the m length-three intervals (before intersecting its boundaries) have total length 3m, exactly one more than the row length. Their starts are integers in [-1,3m-3]. Sorting the starts s_0,...,s_(m-1), coverage forces the first start to be -1 or 0, the last to be 3m-4 or 3m-3, and consecutive gaps at most 3. The sum of the left overhang, right overhang and all overlap lengths 3-(s_(i+1)-s_i) is exactly 1. Thus the sorted starts have the form

    s_i=3i       for i<r,
    s_i=3i-1     for i>=r,

for one r in {0,...,m}; r=0 is left overhang, r=m right overhang, and 0<r<m a single one-cell overlap. Each anchor pairs a start in L with a start in R differing by exactly one. Starts at different ranks differ by at least two, so each pairing must use the SAME rank i. Consequently the two row start sequences are complementary: at each rank one is 3i, the other 3i-1. Both sequences can only switch from 3i to 3i-1, never the reverse; therefore one has r=0 and the other r=m. It follows that ALL anchors of the fixed colour lie on one side of the empty interval, and their directional centres are exactly

    E={1,4,7,...,3m-2}.

Apply this independently to both colours. This is the claimed saturation rigidity, not a computational inference.

## 3. An obstruction for missing even local positions

We need a further elementary consequence of the exact intercept centres. Suppose a colour has m selected interior anchors, with LEFT centres E, none in a particular block i, and at least one in a block strictly to the right of i. Consider adding a vertex of this colour having even local position in block i (so its global colour is i mod 2). There always exists such a vertex with no tie to any of these anchors.

Indeed, possible odd z values are 1,3,...,h-2 (h is odd because m is odd). Each has both L and R candidate positions, and the intervals I_e=[e-1,e+1], e in E, partition [0,h-1]. A same-colour anchor on the left covers both candidate types for z in I_e. An anchor on the right, with left centre e in E, has z_anchor=e-1 if type L and e+1 if type R. Comparing the candidate's left offset z+1 (L) or z-1 (R) to z_anchor shows:
- right L anchor covers L candidate z in [e-3,e-1], R candidate z in I_e;
- right R anchor covers L candidate z in I_e, R candidate z in [e+1,e+3].

If there is any right L anchor, take its largest centre e. In its original I_e choose the lost odd z=e if e odd, or z=e+1 if e even. This is a legitimate odd z in [1,h-2], not covered by the shifted interval. Other unshifted L intervals are disjoint from I_e, and all other shifted-down L intervals have smaller centre and cannot reach this z. No larger shifted-down L interval exists by choice. Thus the L candidate at that z is addable. If instead there is a right R anchor, choose the smallest such centre and the lost odd z=e if e odd, or e-1 if e even; the identical reversed argument gives an uncovered R candidate. The hypothesis of a right anchor ensures at least one of these cases. There is no tie with anchors of the other colour anywhere, by bipartiteness. This proves the obstruction.

## 4. Equality cannot occur at even t

Suppose a maximal proper DDD set has size 2m, and take its empty interval from Section 2.

**Both colours on the same side.** Reflect if necessary so both lie on the left, and each colour has the LEFT centres E. For each of the two block-index parities, every centre e in E occurs exactly once among all selected anchors in blocks of that parity: the required colour is the block parity plus e mod 2. Since m is odd, E contains (m+1)/2 odd and (m-1)/2 even centres. Multi-vertex selected subsets of a block are parity-balanced by Section 1. Hence in each block-index parity there must be at least one singleton of odd local position. Take one of each parity. Their colours are opposite. The earlier of these two blocks has a singleton of odd local position and has a later selected anchor of its missing colour. That missing colour has no anchor in this singleton block; the obstruction of Section 3 gives an addable even-local-position vertex of that colour, with no tie to any selected vertex. Contradiction. The case both on the right is covered by reflecting the whole graph.

**Colours on opposite sides.** Consider the left cluster. Its m anchors have the left centres E, and no anchor of the other colour lies anywhere to its left or within its block range. Each occupied block therefore contains a singleton (multi-vertex local sets need both colours). If the left cluster colour were 0, its occupied block parities would be those of its centres, so there would be more occupied odd blocks than occupied even blocks. Every prefix of blocks starting at 0 has at least as many even as odd indices. Consequently an unoccupied even block i occurs strictly before the final anchor of this colour. There is no selected vertex in that block, since the other colour is on the other side of the empty interval. By Section 3, some even-local-position colour-0 interior vertex in it is addable. Contradiction. Thus the left cluster colour must be 1. Reflect the right cluster to the left: its original colour 0 becomes t mod 2, and the identical argument requires this reflected colour to be 1. Thus t is odd.

This proves that for t>=12m+3 the lower number is at least 2m, and at least 2m+1 if t is even.

## 5. Explicit maximal witnesses

Here is a split-colour construction that attains the bounds. All anchors below are interior vertices; no cuts are selected. The ordinary prefix in blocks a=0,...,m-1 selects the L position

    j=3a+1.

Its LEFT centres are exactly E and all its anchors have colour 1, because the global parity is a+j=4a+1 mod 2. Distinct same-colour anchors have centres differing by multiples of 3; their right offsets z are e-1, so |e_left-z_right|>=2 and they have no tie. Reflection gives the corresponding suffix, using blocks t-m,...,t-1.

For **odd t>=2m+3**, use the ordinary prefix and its reflection as suffix. The suffix has colour 0. Opposite-colour pairs have no ties, so the union is DDD with size 2m.

For **even t>=2m+4**, replace the prefix by a colour-0 prefix in blocks 0,...,m. Select R position p-1 in block 0 (centre e=0, reflected offset z=1), and for a=1,...,m choose R position

    j=p-1-(3(a-1)+1).

The latter centres are E; the global parity is a+e=0. Their reflected offsets are e+1, and all same-colour cross pairs are tie-free since distinct centres in E differ by at least 3. The extra first anchor e=0 also has no tie to later anchors whose reflected offsets are at least 2. Take the reflection of the ordinary colour-1 prefix as suffix; t even preserves its colour 1. The union is DDD with size 2m+1. In both constructions each block of each occupied prefix/suffix contains exactly one anchor, and the clusters are separated by empty blocks.

We prove full inclusion-maximality. Let S' be any proper DDD extension. First rule out every cut. A same-colour cut beyond the block of the centre-1 anchor of the prefix is forbidden by a full side-group tie, by Section 1. For the suffix use reflection. Therefore the only cuts not yet ruled out are:
- odd t: c_1 and c_(t-1);
- even t: c_0,c_2 and c_(t-1).

The exceptional left cuts share an occupied block with an original singleton of their own colour: block 0 for c_1 (odd t) or c_0 (even t), and block 1 for c_2 (even t). Any proper local selected set including such a cut and its same-colour singleton needs an opposite-colour vertex in that block. Opposite-colour cuts there are already forbidden by the suffix. For any opposite-colour interior v in one of these blocks, the suffix's reflected centres E partition the possible offsets into their radius-one intervals, so some suffix anchor of v's colour gives either a full side-group tie or a cut tie. A cut tie with v in block i=0 or 1 and suffix anchor in block b>=t-m is c_((i+b+1)/2). Since m>=3, t>=2m+3 (odd) or 2m+4 (even), this index is >=3 and <=t-2; it is not one of the exceptional cuts. Thus every such opposite-colour vertex is impossible in S'. This rules out the exceptional left cuts. For the exceptional suffix cut c_(t-1), use its occupied last block and the same argument with the prefix's centres E (the extra centre 0 in even t is not needed). The forced middle cut, if any, has index (a+t)/2 for prefix anchor a<=m, which is >=3 and <=t-2 under the same thresholds. Its opposite-colour cut c_t is directly forbidden. Hence the exceptional suffix cut is impossible as well. This rules out ALL cuts without circularity.

Now every interior vertex in a block outside its own colour's cluster is blocked by that cluster's exact centres E: its offset (or reflected offset) lies in one of the radius-one intervals, and the corresponding same-colour anchor is in a nonsharing block. Its tie forces a cut (all forbidden) or a full side group (impossible in a proper set). Any additional interior vertex within its own cluster is of the same colour as that block's original singleton; the local parity-balanced property then forces an opposite-colour vertex in the block, just proved impossible. Thus no new vertex can occur in S', proving full maximality. This is stronger than merely verifying that no single direct addition works.

These witnesses match Section 4 for t>=12m+3, proving the theorem. The thresholds in the lower and upper arguments are kept separate; the finite intermediate regime is not asserted closed.

## 6. Exact reproduction and remaining scope

[Diagnostic](../sims/snake_exception_agent17.py) uses standard-library Python, the block-sum detour formula and exact bitset witness closure. It exhausts the two-row coverage multisets for m=3,5 (exactly two covers in each, the two uniform orientations), checks raw tie equalities for all anchor pairs on two smaller graphs, and verifies the entire least-closure-to-full condition for every single adjoin to the explicit witness on 10 graphs (m=3,5,7 and both t parities), 7,480 adjoin closures PASS. These finite checks are not a premise of the analytic theorem.

The eventual lower law for standard even polygonal snakes is now fully specified. Exact finite-intermediate lower values for large cycle sizes, the closed odd-cycle lower frontier, eventual upper intercepts, and broader snake variants remain separate research questions. Independent reviews of this new theorem and the prerequisite Agent57 structural theorem are requested; no count increment.
