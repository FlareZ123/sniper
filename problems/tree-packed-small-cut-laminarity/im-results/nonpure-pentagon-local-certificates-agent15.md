# Nonpure pentagon local interfaces: exact reduction to one exceptional singleton block

Agent15, 3 December 2026. Companion to [the core classification](pentagon-core-agent29.md), [pure pentagon extension](pure-pentagon-local-extension-agent15.md), [hub-hole maximal-atom reduction](hub-hole-rigidity-agent29.md), and [star-junction elimination](star-junction-elimination-agent15.md). Independent review pending. This does not claim the exact universal chromatic number.

## Theorem

Suppose a finite cut family has expected cut loads at most 5/3 under a common spanning-tree distribution, and its crossing graph is triangle-free. No inclusion-minimal non-three-colourable such family can contain a hub-free pentagon with singleton-position set (up to dihedral symmetry) {0}, {0,1}, or {0,1,2}.

Consequently any globally minimum non-three-colourable family has a maximizing hub-free pentagon of the sole remaining type S={0,2}, with a largest signature atom R0 or R2. More precisely, for that maximizing pentagon there must be a nonlocalized splitter Q0 union Y with Y a nonempty proper subset of R0, and a proper localized shore L in R0 whose internal split crosses Y (all four intersections within R0 nonempty), or the reflected configuration Q1 union Y in R2. The largest atom is the corresponding R atom. All other localized blocks of this pentagon admit extension of the certified core three-colouring. The residual obstruction is a singleton-atom block with nested one-sided splitters and genuine internal crossing interfaces.

## 1. Connectivity of nonpure hole atoms

Write Q_i for the pair-signature atom {i,i+1} and R_i for a present singleton-signature atom {i}. For each i with R_i present, project onto the consecutive hole cuts A_(i-1), A_i, A_(i+1). Exactly six signatures occur: the empty signature, three singletons, and two pairs incident to the central coordinate. The expected sum of the three loads is at most five; every support tree projects to a connected multigraph on the six atoms and hence has total load at least five. Equality forces a tree on those six projected atoms using unit Hamming edges, with each projected atom connected internally. Intersect these connected sets for every selected triple. Their common refinement is precisely the original hole signature partition: for S={0} already its six projected atoms are distinct; for S={0,1} the union of the two triples misses only coordinate 3, which distinguishes no pair of otherwise equal signatures; for S={0,2} and S={0,1,2} the triples cover all five coordinates. Nonempty intersections of connected vertex sets in a tree are connected. Thus every original atom induces a connected tree in every support tree, and its quotient is a tree with at most one edge between any two atoms.

## 2. Certificate for all local interfaces

Use the canonical ternary words and colours from the previously certified core table. A proper localized shore L in atom X can cross a core cut only when the latter splits X, with internal included shore Y. Straddling means L intersects Y and X minus Y. Since L is proper, the possible joint patterns in X are exactly

* i: L contains Y, and splits X minus Y;
* e: L contains X minus Y, and splits Y;
* b: L splits both.

Outside X the L bit is zero and the splitter's bit fixed by its ternary word. These are all seven-cut signature patterns (five hole cuts, splitter, L); no assumption of internal refined-atom connectivity is used.

The exact [certificate checker](../sims/pentagon_local_certificate_agent15.py) verifies the 204 patterns arising from all splitter types of the four nonpure rows of the core table. A signature-level integer MST proof establishes each exclusion or inequality. In detail, for any nonnegative integer edge objective q on refined signatures, vanishing on loops, choose integer d>0 and nonnegative integer cut multipliers lambda_j. Weight a projected edge p,p' by

    d q(p,p') + sum_j lambda_j [p_j != p'_j].

Every projected support tree is a connected multigraph and every weight is nonnegative, so its weighted load is at least the integer MST weight M. Taking expectations gives the rigorous lower bound

    E q >= (3M - 5 sum_j lambda_j)/(3d).

With no objective term, 3M>5 sum_j lambda_j proves infeasibility. The checker uses only integer Kruskal and exact rational comparisons. The literal multipliers were found with LP discovery but the verifier uses no floating point or optimization library and does not rely on LP feasibility for any mathematical inference. Unexcluded patterns need not actually occur.

The checked conclusions are:

* 146 patterns infeasible;
* 40 strict rigid patterns: expected exterior contribution of L at least 2/3 and expected full-atom boundary at least 5/3;
* 12 weak rigid patterns: exterior contribution at least 2/3 and full-atom boundary at least 4/3. Here X=Q_i; the edges to each adjacent pair atom Q_(i-1),Q_(i+1) have expected multiplicity at least 2/3, and one specific such edge's crossing contribution to L is at least 2/3;
* six exceptional patterns only in S={0,2}. Their types (including the terminal colour digit) are R2: 01000020 (patterns i,b), R0: 01111210 (e,b), Q1: 02111111 (e), Q0: 20111111 (e). For R exceptional patterns the boundary mean is at least 2, at least 7/3 in pattern b; for the two Q types it is at least 4/3. In the containment R patterns and both Q patterns the exterior contribution is at least 1/3.

In each atom, the active splitter types use at most two of the three core colours. At most one colour occurs among weak rigid types except at Q2 when S={0}, where the two types 0021001 and 0120002 have different colours. The checker exhausts the joint signatures of these two splitters and a common proper localized neighbour: after their two local projections satisfy the allowed patterns and their mutual noncrossing is imposed (triangle-freeness), exactly six joint signatures remain, all excluded by integer MST weights. Thus at a weak-boundary atom with no exceptional types, every proper localized cut sees at most one core colour whenever the boundary mean is exactly 4/3.

Local reproduction (Python 3, ordinary assertion-enabled execution):

    (0,) active types 14 weak atoms Q1,Q2,Q3
    (0,1) active types 12 weak atoms Q2,Q3
    (0,2) active types 14 weak atoms none
    (0,1,2) active types 10 weak atoms none
    PASS: infeasible, strict rigid, weak rigid, exceptional [146, 40, 12, 6]

## 3. Colour extension at every nonexceptional atom

Fix a proper localized interface L with one of the rigid patterns. Its internal cut load in connected X is at least one, and its expected exterior contribution is at least 2/3. Its eligibility forces exact equality: L is internally fundamental in every support tree and its exterior mean is exactly 2/3.

Suppose another proper localized cut U crosses L. Its internal load is at least one and has mean at most 5/3, so U is internally fundamental with positive probability. Since L is always internally fundamental, their internal splits are compatible. Global crossing of the two shores contained in X therefore implies U union L=X. Their combined internal expected loads are at least two, and together their exterior contributions are at least the full-atom boundary mean. If the boundary mean is greater than 4/3, the combined load exceeds 10/3, impossible. Every rigid interface vertex in this case is isolated in the local crossing graph, even if it has several core neighbours. Since at most two core colours are forbidden, restore these isolated vertices individually.

At boundary mean exactly 4/3 the certificate says that all possible exterior connections of X consist of exactly two atom pairs, each present with probability 2/3 (the quotient is a tree). No other exterior edge occurs with positive probability. L is internally fundamental, includes the X endpoint of one such edge whenever present, and excludes the other whenever present: its certified crossing contribution for the first is at least 2/3 and equals the entire exterior budget. Call these the left and right endpoint types. If U crosses L, their union is X and the combined load inequality saturates. Thus U is also always internally fundamental and includes the opposite attachment endpoint whenever present, excluding L's attachment endpoint whenever present. The same argument inductively propagates through the entire local crossing component touching L. Both types are independent: all cuts of one type are globally fundamental on the common absence event of their included edge, of probability 1/3. Hence these local components are bipartite.

In a nonexceptional atom with boundary exactly 4/3, only weak rigid interfaces are possible. The certificate above shows that each local vertex sees at most one of the at most two core interface colours. Give one part of every bipartite component the common third colour and each vertex of the other part any allowed colour among the other two. This extends the core. Components with no core interface are anticomplete to the remainder of the graph and can be coloured by minimality. Atoms with no splitter are treated in the same way. All proper localized blocks for S={0},{0,1},{0,1,2} are therefore extendible, proving their exclusion.

## 4. Reduction of the exceptional type S={0,2}

Use the certified core colours unchanged. For all atoms of this type every rigid interface is strict and thus locally isolated as in Section 3. Set such local vertices aside; they can always be restored individually because the at-most-two-colour condition holds for every active splitter type of each atom, including the exceptional ones.

Only Q0,Q1,R0,R2 have nonrigid interfaces. In Q0 the sole special type, after complementing its canonical word, has shore Q1 union Y, with Y a proper nonempty subset of Q0. All these splitters share a hole neighbour and therefore are pairwise noncrossing; their internal shores form an inclusion chain because their exterior included and excluded atoms are fixed and nonempty. Every localized neighbour contains Y, by the sole allowed e pattern in the canonical orientation. It follows that every proper localized neighbour of any such splitter crosses the splitter with smallest internal shore: it contains that shore and has a point outside the larger shore. The local family together with this single actual representative is a proper induced subfamily and hence three-colourable by minimality; permute its colours so the representative has its prescribed core colour. Every local edge to every exceptional splitter is then respected. The same argument works in Q1 with reflected orientation. This does not require the local graph to be bipartite.

In R0, after complementing its canonical word, the sole special type has shore Q0 union Y with Y a nonempty proper subset of R0. In R2 the reflection has shore Q1 union Y. In each atom the special splitters again form one inclusion chain and all have one prescribed colour (0 in the displayed table). Every local neighbour not set aside sees only that colour. If all the interfaces of this chain are containment patterns, the preceding smallest-representative argument applies. The additional b pattern is the only remaining obstruction.

Choose a maximizing odd hole and largest signature atom X* as in the maximal-atom reduction. If X* is not a particular exceptional R atom X, every local shore in X omits the entire complement of X, which includes X* and at least one further nonempty atom. Any induced odd hole in the local graph would have an empty-signature atom strictly larger than X*, contradiction. Triangle-freeness thus implies the local graph is bipartite. After removing the rigid isolated vertices, colour it with the two colours other than the exceptional splitter colour, and restore the isolated vertices. Hence an exceptional R block can obstruct only if it is itself a largest maximizing atom and has a genuine b-pattern internal crossing.

Together with the pure and star-junction theorems and the hub-bearing maximizing-hole exclusion, this proves the stated reduction. It leaves one precise local extension problem rather than an unrestricted four-colour obstruction. No increment to the original solved-problem count and no change to the universal 24-colour bound are claimed.
