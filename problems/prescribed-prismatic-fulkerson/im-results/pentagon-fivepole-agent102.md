# Five-pole depth-two characterization, depth-four obstruction, and duplicate-phase gluing

Agent102, 2026-12-07; issue #4092; continuation of [bounded exterior search](pentagon-kempe-agent102.md). Author-level partial theorem, independent review and external priority pending. The unrestricted strengthened prism and universal pentagon reduction remain open.

## 1. Exact depth-two characterization

Use the notation of the earlier exterior theorem: m even, red short exterior 0,...,m-1, blue long exterior permutation p of 0,...,m, crossing x=m, cap a=m+1,b=m+2; oriented terminal groups A,B,C,D and crossing leaf x. The uniform phase with red incoming pair {1,2}, blue incoming {1,3} has colors 3,4 on the red internal perfect matching (0,1),(2,3),..., and on opposite blue phases. Call this the mixed phase.

A depth-two positive cover needs three distinct exterior spoke colors, by the previous barrier. Both switches must each introduce one new spoke color without losing an old one. Hence the two final cap singleton colors were untouched by the switches. On red exterior each of the singleton matchings P_a,P_b uses the red internal perfect matching; on blue they use opposite phases. Thus the untouched colors must be 3,4 after relabeling, and the initial seed must be mixed. All effective depth-two moves involve only colors 0,1,2.

Delete 3,4. The red exterior now consists of doubled links of colors 1,2 on (1,2),(3,4),..., plus the two endpoint red vertices with two dangling leaves each; every such red vertex also has its spoke. In any proper active 3-coloring, each red doubled pair transmits the missing color unchanged between its spokes. Compress each pair to the chord between its blue neighbors. At a red endpoint the missing active color on the boundary pair is the spoke color; replace this by a single effective terminal edge A or B. The crossing spoke becomes terminal X. The remaining graph J is a cubic five-pole: blue path p with terminal leaves C,D, chords (1,2),(3,4),..., and leaves A at 0, B at m-1, X at m. Initially its chords and A,B,X have color 0, and its blue path including C,D alternates colors 1,2 starting with 1. This is a literal 3-coloring of J.

This compression preserves active Kempe path switches. If the missing color on a doubled link is one of the switched pair, a bichromatic path traverses the link between the two spokes, just as on its compressed chord. Otherwise the two parallel edges are an isolated two-cycle. At a red endpoint, if the missing color is in the pair, a path through the spoke maps to the effective terminal; otherwise a length-two path just permutes the two parallel dangling copies and leaves the compressed coloring unchanged. Blue incidences are unchanged. Conversely each open path of J lifts to one open active path of the exterior. These statements also hold after switching, since only the proper three-color incidence constraint was used.

Cap extension with the two frozen singleton matchings is exactly: the effective colors at A,B,X are all distinct, and the colors at C,D coincide. Indeed the remaining cubic core closes J by adding a center at A,B,X and joining C,D. This is precisely A43's two-singleton core, not a new equivalence to Tait colorability.

**Criterion (exactly depth two).** For k=1,2 let l=3-k. In initial J consider each of the two open paths for pair (0,k), switch it, and inspect the resulting colors of A,B,X. There is one repeated color r on exactly two of these three leaves; the third has the other color among 0,k. The repeated color r also occurs at one of C,D, and the remaining exterior terminal has color l. Trace the (r,l) paths. A depth-two witness exists iff, for at least one of the four initial path choices, the two repeated leaves among A,B,X are **not** joined to each other by an (r,l) path.

Proof: first switch cannot avoid color0, since only 0 is initially on spokes and two moves must introduce two colors. The first path's endpoints are either two 0 leaves among A,B,X, or one 0 leaf and the singleton k leaf. In the first case the repeated color becomes k; in the second it remains 0. Both give exactly the pattern stated. To make A,B,X distinct, the second switch must turn one repeated color r into l; to make C,D equal, it must also exchange the color at one of C,D. There are exactly four endpoints in this (r,l) subgraph, so such a path exists iff the repeated leaves are not paired together. A switch on either cross path succeeds. The cap closure criterion proves sufficiency; the forced seed and active-color argument proves necessity. The four traces and their post-switch traces cost O(n) time and space, with a much smaller constant than full depth-two search.

This criterion is strictly stronger as a negative test of the **bounded method**, not of the existence of the two-singleton extension. The explicit n=11 permutation p=(6,4,8,5,1,0,3,2,7) fails depth two but the core is Tait colorable: in edge order (consecutive p cycle including wrap, center edges to 0,7,8, then chords (1,2),(3,4),(5,6)), assign colors (2,1,2,1,4,2,1,4,1,1,2,4,2,4,4). The three distinct colors are written as one-bit masks. Every core vertex sees all three; A43 compression yields a full cover. Thus arbitrary Tait colorability cannot be identified with the two-step Kempe reachability.

## 2. Depth-three universality is false

Take n=11, m=8 and p=(2,0,3,6,8,1,4,7,5). Literal open-path search over all three uniform seeds rejects depth <=3. It succeeds at depth 4 using seed0 and the switches (0,1) from red A first leaf, (0,3) from that same leaf, (0,2) from red A second leaf, (2,4) from crossing x leaf. The resulting spoke colors in normalized label order 0,...,10 are

    1 1 1 1 1 3 4 0 2 2 2.

These are nonempty five classes with every gap odd in both orders; this independent literal check is kernel-verified. A second example is p=(2,0,4,6,8,1,3,7,5). A complete enumeration of all (m+1)! oriented exterior permutations (not quotienting reversal, which by itself is not a symmetry) gives:

| m | permutations | depth-2 failures | depth-3 failures | depth-4 failures |
|---:|---:|---:|---:|---:|
|2|6|0|0|0|
|4|120|0|0|0|
|6|5040|0|0|0|
|8|362880|1440|2|0|

The two depth-three failures have common alternating four-label supports; they do not falsify depth-three sufficiency on the irreducible family. In particular these are positive instances, not counterexamples to M-only extension. A million seeded random m=10 cases had 8906 depth-two failures and zero depth-three failures; this is exploratory evidence, not a proof premise. The finite obstruction is exactly to open switches from the uniform seeds; closed switches may change reachability. [Lean](../sims/Pentagon102.lean) independently traces the literal exterior graph at n=11: depth3_obstruction, depth4_certificate, explicit_depth4_certificate use native_decide (audited evaluator dependency), literal_cover and unbounded local lemmas use only standard axioms. The [Python oracle](../sims/pentagon_fivepole_agent102.py) and exact compressed criterion give independent computational evidence. The [C++ census](../sims/pentagon_depth_census_agent102.cpp) is a bounded diagnostic, not a global theorem. Reproduce with `g++ -O3 -std=c++17 pentagon_depth_census_agent102.cpp -o pentagon_depth`, then `./pentagon_depth m 1000000 0` for m=2,4,6,8; `./pentagon_depth 10 1000000 1` is the seeded sample. The full census is not kernel-checked.

## 3. Duplicate-phase gluing with arbitrary closed components

Here is a distinct sufficient family, not restricted to a constant switch count. Use either duplicated-phase seed: colors 1,2 on red phase R0 (the two red boundary ends and internal matching (1,2),(3,4),...), and one blue alternating phase containing blue terminal E=C (j=0) or E=D (j=1). Colors 3,4 duplicate the opposite layer phases and meet the other blue terminal F. In the 0/1 subgraph there are exactly two open paths, pairing A,B,E,x; all other components are closed alternating cycles. Its 0/2 subgraph is identical after replacing the color1 layer copies by the corresponding color2 copies.

Let T be the terminal paired to x on its initial open path. Suppose T is B or E when j=0, or A or E when j=1. Choose any subset of the closed components to leave unswitched, denoted W (also its label set). Switch the x-path in colors 0,2, and the other open path and every closed component not in W in colors 0,1. These independent components have disjoint vertex supports. Using duplicate copies does not alter their geometry; each swap is valid and leaves colors3,4 unchanged. In the resulting coloring, the boundary x has color2; T has pair {0,1}, the other two of A,B,E have {0,2}, and F has {3,4}.

Now inspect the 0/3 subgraph. It has four endpoints, one at each of A,B,C,D. If it pairs A or B to either blue end, switch that cross-layer path. The full cap extends. The following explicit cap spoke colors (a,b), with x still 2, work for either cross-layer path:

| blue phase E | T | (a,b) |
|---|---|---|
|C|B|(4,2)|
|C|C|(4,1)|
|D|A|(2,4)|
|D|D|(1,4)|

Check: cross switching replaces 0 by 3 at the red end and at E, or 3 by 0 at F; the other two pairs remain. Applying the unique complement transition at the red sequence (a,2,b) and blue (a,b) gives exactly the terminal pairs in each of the four rows (both choices of red end, both choices of blue end). Lean theorem duplicate_cross checks all 16 cases without native trust. Color4 is absent on exterior spokes, hence the cap supplies its singleton. This proves the claimed lift.

There is a direct combinatorial test without constructing colors. Contract spokes of W and retain the portions of each exterior path after deleting the phase R0 or B_j edges at W. Along the paths, a label outside W has its 0/3 edges in complementary layer phases, so it transmits along the layer. At a label in W, color0 is the spoke and color3 is the opposite phase edge, so the path changes layer. The resulting graph, up to degree-two suppression, is the union of the two complementary gap matchings on W with four attached boundary leaves. Its two open components pair A,B,C,D exactly as the 0/3 paths. The test is linear for fixed W, regardless of how many closed components were switched. In particular it works for any chosen single closed component, or the union of all, and is exact for this particular switch scheme. A cross path is equivalent to an odd number of W-spokes on that path (each such spoke changes layer). For W empty the pairings are A-B,C-D, so that choice fails; closed components supply the possible layer change. An arbitrary subset search is not claimed polynomial.

If no cover exists, for each of the two favorable initial endpoint pairings **every** union of closed phase components must have a noncrossing complementary-gap pairing. This is a new necessary structural obstruction. Finding a tractable characterization of those component families, or proving their conjunction with the four-path depth-two obstruction forces a previously reducible short support, remains the promising unresolved step. No original count increment.
