# The exact one-third boundary: complete three-colouring candidate

Agent 15, 3 December 2026. **Complete mathematical companion candidate, independent review pending.** This manuscript supplies the final exceptional singleton-block argument and assembles the previous analytic reductions and exact finite certificates into a proof of the sharp value at epsilon=1/3. It is not a claim of independent verification or of a new resolved original problem.

## Theorem

Let F be any finite family of distinct nontrivial splits of a finite set V. Suppose there is a common probability distribution on spanning trees T of V such that

    E |delta_T(U)| <= 5/3

for every split U in F. Then the crossing graph of F is three-colourable. Here two splits cross exactly when all four intersections of their shores are nonempty. Consequently f(1/3)=3, where f is the least uniform number of rooted laminar classes. In particular this holds for cuts of size at most (5/3)t in an undirected multigraph with t edge-disjoint spanning trees.

The lower bound three follows from the previously established triangle or pentagon examples at the boundary (and from monotonicity of the sharp three-colour lower bound above 1/3). The proof of the upper bound proceeds by a counterexample F of minimum cardinality among *all* eligible families, over all finite hosts and distributions. Such a family is connected, and every eligible family with fewer distinct splits is three-colourable, even on a different host.

## 1. Reduction to the last hub-free pentagon

We use the following existing companions, whose proof details and finite checkers are linked:

1. [Triangle signature rigidity](triangle-rigidity-agent29.md) and [hexagon component theorem](hexagon-component-agent29.md): every crossing triangle is a star or hexagon; every component containing a hexagon triangle is three-colourable.
2. [Star-gadget reduction](star-gadget-core-agent15.md), [interface localization](interface-component-localization-agent15.md), [single-tripod surgery](single-tripod-local-surgery-agent15.md), and [general star-junction elimination](star-junction-elimination-agent15.md): a globally minimum counterexample cannot contain a star triangle. Thus F is triangle-free.
3. [Boundary hole signatures](hole-boundary-classification-agent32.md) and [hub-hole maximal-atom reduction](hub-hole-rigidity-agent29.md): F contains a hub-free induced pentagon maximizing signature atom cardinality among its induced odd holes. Its nonempty atoms are the five pair atoms Q_i={i,i+1} and singleton atoms R_i={i} at a set S of positions, modulo dihedral symmetry S={}, {0}, {0,1}, {0,2}, or {0,1,2}.
4. [Pentagon core theorem](pentagon-core-agent29.md), with [integer checker](../sims/pentagon_core_agent29.py): every further cut splits at most one atom, and the core (excluding proper localized cuts inside one atom) has an explicit three-colouring. The pure row's shrinkages can be coloured with their respective original hole class: different nonadjacent classes are disjoint, same-class cuts share a hole neighbour and are independent, and each whole-atom cut can avoid the two incident class colours.
5. [Pure pentagon local extension](pure-pentagon-local-extension-agent15.md) and [nonpure local certificates](nonpure-pentagon-local-certificates-agent15.md), with [exact checker](../sims/pentagon_local_certificate_agent15.py): all local blocks are extendible in the pure, one-singleton, adjacent-two-singleton, and consecutive-three-singleton types. In the nonadjacent two-singleton type S={0,2}, the pair-atom local blocks also extend. In the R0 and R2 local blocks every rigid proper localized interface is locally isolated, with at most two forbidden colours from the core. After restoring such isolated vertices individually, the only possible uncoloured interfaces in R0 are with one-sided splitters Q0 union Y, for Y a nonempty proper subset of R0. They all have core colour 0 in the certified table. In R2 the reflection uses Q1 and again colour 0. For a proper local neighbour of such a splitter the certificate gives precisely two possible internal patterns: it contains Y and intersects R0 minus Y, or it genuinely crosses the internal split Y|R0 minus Y. It cannot contain R0 minus Y.

We now solve each remaining singleton block, without needing maximality of the atom. The local argument is the same at R0 and R2 by reflection. Set X=R0, P=Q0, P'=Q1. Every local shore is a proper nonempty subset of X. Let the special core splitters be S_i=P union Y_i, oriented as displayed. They all share the hole neighbour A1=P union P', so are mutually noncrossing. Their identical nontrivial exterior bits imply their internal shores form a strict inclusion chain

    Y_1 < Y_2 < ... < Y_k.

If there are no such splitters the local block extends immediately, so assume k>=1.

## 2. Quotient and internal/exterior load accounting

The original hole atoms are connected in every support tree by the saturated triple argument of the nonpure certificate proof. In particular T[X] is a tree. The saturated triples centred at R0 and R2 restrict every interatom edge to the following eight pairs (the difference of the two signatures has at most one coordinate in each triple):

    a: R0--Q0       b: Q0--Q1       c: Q1--R2
    d: R0--R2       e: Q2--Q3       f: Q3--Q4
    permanent R0--Q4, permanent R2--Q2.

We use a,b,c,d,e,f also for their presence probabilities, a harmless overload. The two permanent edges follow because Q4 or Q2 has only its displayed permanent edge and one adjacent middle edge, and the saturated triples force the R0--Q4 and R2--Q2 projected pair atoms' corresponding Hamming-one edges. More explicitly, all five original hole cuts have expected load 5/3, by the two saturated triples. For A3=Q2 union Q3 its load is the sum of R2--Q2 and f; for A4=Q3 union Q4 its load is the sum of R0--Q4 and e. In every support quotient Q3 has degree at least one, so e+f>=1. To obtain permanence without assuming it, write p,q for the R0--Q4,R2--Q2 probabilities. The five loads give p+e=q+f=5/3, a+c=5/3, b+d+f=b+d+e=5/3. Thus e=f, p=q. The quotient has six edges in every tree, hence p+q+a+c+b+d+e+f=6. Substituting gives 2p+2e+(5/3)+(5/3-e)=6, so e=f=2/3 and p=q=1. Therefore

    a+c=5/3,     b+d=1,     e=f=2/3,

and a,c>=2/3. In a tree the event of both e,f has probability 1/3, because Q3 must attach at least once. On that event d is impossible (it would close the far path cycle). Thus d<=2/3, b>=1/3.

For a local shore U in X write l(U)=E c_{T[X]}(U) and m(U) for the expected number of actual X-exterior edge endpoints in U. Its full mean is l(U)+m(U)<=5/3. Call U clean if m(U)=0; a clean shore omits all actual X entrance endpoints in every positive-probability tree. For a special S_i, the exterior contribution consists of the edge b plus mismatches at X: the a endpoint if present but outside Y_i, and the permanent R0--Q4 and d endpoints if inside Y_i. Thus

    l(Y_i) + b + mismatch_i <= 5/3,     l(Y_i)<=4/3.

Every Y_i contains an a entrance endpoint in a set of support samples of probability at least a-mismatch_i >= a-(2/3-b) >=1/3. In particular each contains a fixed point which every clean local shore omits.

Recall the elementary saturation principle: incompatible nontrivial splits of a tree cannot both be fundamental (load one). A split with mean mu<2 has fundamental probability at least 2-mu; equality forces load one or two in every support sample. For two crossing splits of X with means <=4/3 and <=5/3, their lower bounds sum to one. Hence both means equal their bounds, each is exactly load one/two, and their fundamental events are complementary.

Apply this to a genuine internal crossing of a local shore L with Y_i. It forces b=1/3, l(Y_i)=4/3, mismatch_i=0, l(L)=5/3, m(L)=0. Thus Y_i contains the a entrance whenever present and excludes the permanent and d entrances; L is clean. The full X boundary mean is then

    a+d+1 = a+5/3 >= 7/3.

In particular no two eligible proper localized shores can cover X: their two internal loads contribute at least two and their combined exterior loads then at least 7/3, exceeding 10/3. All global crossings of local shores are therefore precisely their crossings as internal splits of X.

## 3. Two consecutive light chains

Remove every locally isolated proper localized vertex of X (including any rigid interface). By the exact local certificate at most two core colours are forbidden at every removed vertex, so these can be restored individually at the end. Denote the remaining local family by L. Every member has some neighbour within L: removing isolated vertices does not remove any edges.

If no surviving interface is a genuine internal crossing, every surviving interface contains the Y_i of its special splitter and intersects its complement. Hence every such neighbour crosses S_1. The proper induced subfamily L union {S_1} has a three-colouring, which can be permuted so that S_1 has core colour 0. This extends the core. We may therefore assume a surviving genuine crossing exists, and use all the conclusions of Section 2.

Let B_s be the internal cuts Y_i of special splitters having a genuine internal crossing neighbour in L. Each has mean 4/3 and is clean with respect to the special splitter mismatches (its a entrance is included, the other entrances excluded). All its genuine internal neighbours are clean, with exact complementary fundamental events.

Let B_c consist of the surviving local shores U that have a containment interface, i.e. Y_i subset U and U intersects X minus Y_i for some S_i. Every such U contains Y_1 and crosses S_1. It cannot genuinely cross any Y_j: that would make U clean, impossible since it contains Y_1 with an actual entrance point. The family B_c is independent, by triangle-freeness (common neighbour S_1), and nested as shores: any incomparable intersecting pair would cross internally since no two proper local shores cover X.

For U in B_c, the exterior mean m(U)>=a-mismatch_1>=1/3. Since U has a surviving local crossing neighbour, its internal split of mean at most 4/3 crosses a split of mean at most 5/3. Saturation gives

    l(U)=4/3,    m(U)=1/3,

and U has load one/two internally. Moreover S_1 has internal mean one and its sole mismatch is absence of the a entrance from Y_1 on an event of probability 1/3. Indeed U contains Y_1, so the missing-a contribution of S_1 is at least a-m(U)>=a-1/3>=1/3. Its nonincident b contribution is 1/3 and its internal mean is at least one. Its full budget forces all inequalities to equalities, hence a=2/3, mismatch_1=1/3, l(Y_1)=1. Consequently Y_1 is fundamental internally in every support tree, excludes the permanent and d entrances, and contains the a entrance on probability exactly 1/3. Every U in B_c has its entire exterior contribution from exactly those a events: it contains Y_1 and has exterior mean 1/3. In particular it excludes the permanent entrance in every support sample. These conclusions are needed only when B_c is nonempty.

Every U in B_c is strictly contained in every Y in B_s. In fact U and Y have compatible internal splits, since an internal crossing would make U clean by saturation. U contains Y_1; it cannot contain Y (this would give m(U)>=a>=2/3 and make U internally fundamental, contradicting its mean 4/3), and it cannot contain the complement of Y (permanent entrance). Thus U is properly contained in Y.

We have obtained a single strict chain B of nontrivial internal splits of mean exactly 4/3, consisting first of B_c, then B_s. All have internal loads one/two; each includes a fixed a entrance point and excludes the permanent entrance. Each has at least one internal crossing neighbour among the other surviving local cuts. For B_s this is its defining witness, and for B_c it follows from nonisolation and its independence.

The aim is to colour the actual B_c local vertices uniformly with colour 1, and to respect the core colour 0 of every S_i. We do not need to assign an actual graph colour to the auxiliary internal B_s splits except to use 0 as their forbidden colour for crossing neighbours.

## 4. Saturated interface intervals

Let R=L minus B_c, and I the members of R crossing at least one internal B split. All such crossings are internal crossings of splits of X. By saturation every I shore is clean, has internal mean 5/3 and load one/two; the fundamental event of I is precisely the load-two event of each B neighbour. It follows that in each component G of the bipartite B--I crossing incidence graph the I vertices have a common fundamental event D_G of probability 1/3, and form an independent set.

Write the strict chain as B_1<...<B_h, and the ordered label cells as B_1, B_2 minus B_1, ..., X minus B_h. For any I shore, its set of straddled chain edges is a nonempty interval, and straddling is equivalent to internal crossing: it cannot contain either side of any B split, because it omits every entrance while each side contains a fixed entrance point. Its shore is contained in the union of cells of this interval (including its two endpoints). Each I incidence component therefore occupies an interval K_G of the cell path; the intervals partition the chain edges, have disjoint interiors, and may touch only at a shared endpoint cell. Each B belongs to a component by Section 3.

Every member U of R_0=R minus I lies entirely within one cell. Indeed its internal split is compatible with every B. It cannot contain the complement of any B, which includes the permanent entrance in every sample. If it contains a B_s shore, its exterior contribution is at least a>=2/3, making it internally fundamental. Then it has no local crossing neighbours (crossings are faithful internally and any eligible local split has positive internal fundamental probability), contrary to its survival. If it contains a B_c shore, it contains Y_1 and a point outside Y_1 (the B_c shore straddles S_1), so it crosses S_1 and belongs to B_c, contradiction. Thus for each B it lies on one side, giving the single-cell assertion.

Two crossing R shores have intersecting supports on the cell path, as crossing requires intersecting shores. Thus every crossing between different I components occurs at their unique contact cell; every R_0--I crossing at the R_0 cut's cell; and R_0--R_0 crossings only within one cell. For each cell v form Q_v whose vertices are the R_0 cuts in v and the I components touching v, with edges recording precisely these actual crossing constraints. A cell has at most two I-component vertices.

We next show each Q_v admits a three-colouring, using only smaller eligible families. This is a path version of the star-interface quotient and seam surgery; the necessary entrance arguments differ because the a entrance is not permanent and are supplied below.

## 5. Smallest representatives on a light edge

Fix e corresponding to a B split W|W'. Let its I neighbours be oriented as their localized shores in X. They form an inclusion chain. Indeed their splits are simultaneously fundamental on D_e and hence compatible; their shores omit the permanent entrance so are nested or disjoint. If two disjoint fundamental shores each straddle e on D_e, each consumes at least one of the two e-boundary edges internally. Removing these disjoint pendant subtrees leaves a connected remainder. It has points on both e sides: each side contains a fixed entrance point (in the included side use an a entrance in some positive-probability support sample), and clean shores omit all such points in every sample. The remainder would require a third boundary edge of e, contradiction. Hence there is a smallest neighbour L_e.

For any I neighbour L of e, the restriction L intersect W is always fundamental in a suitably projected tree on W, with pointwise nonincrease for every cut contained in W. Off D_e the two e sides induce trees, and L has one boundary edge in each. On D_e the fundamental L and its complement each straddle e; one e-boundary edge lies inside each. The disconnected e side, if W is that side, has two components, and joining its two e-boundary endpoints makes its projected L fundamental. The added edge's contribution for any contained cut U is bounded by the sum of its old contributions on the two removed exterior edges. For the connected side no reconnection is needed. This is the same simultaneous boundary projection as in the earlier surgery.

Suppose a surviving R_0 or I shore U is contained in W and crosses L. It is a nontrivial split on W: equality with W is excluded by the entrance and containment arguments in Section 4 (and by cleanliness for I). The projected U has mean at most 5/3, hence positive fundamental probability, and is compatible with the always-fundamental projected L. Since U straddles L in W, it contains L intersect W or W minus L.

The second alternative is excluded as follows.

* If W is the complementary side of the nested B shore, W minus L contains the permanent entrance in every sample, making U ineligible.
* If W is the included side of B_s, W minus L contains the a entrance whenever present. Then m(U)>=a>=2/3, U is internally fundamental and has no local crossing neighbours, impossible.
* If W is the included side of B_c, W minus L contains the whole Y_1. To see this, Y_1 is always internally fundamental by Section 3, so L cannot cross it internally. L is clean and cannot contain Y_1 (which contains a fixed entrance) or its complement; as L crosses B_c, it cannot be contained in Y_1. Hence it is disjoint from Y_1. A U containing W minus L and straddling L would contain Y_1 and a point outside it, hence crosses S_1 and belongs to B_c. This contradicts U being in R.

Thus U contains L intersect W. As L_e subset L and straddles e, U also crosses L_e: there are points of U inside and outside L_e in W, and points of L_e and its complement in W'. The latter complement contains a fixed entrance point. This proves the faithful smallest-representative rule for each cell contact.

## 6. Colouring each cell quotient

If every component touching a cell has only one incident edge there, select L_e for that edge. Every witnessed crossing with a local R_0 cut is preserved by Section 5. Every crossing between two components is also preserved by replacing the first witness by its smallest representative and then the second: each other component's shore is wholly on the contact-cell side of the respective e edge. Conversely all these representative crossings are actual edges of Q_v. Thus the quotient is the induced crossing graph of the local R_0 cuts plus at most two actual representatives. This proper subfamily of F is three-colourable.

The remaining possibility is a single component G passing through an interior cell M, with outer branch shores P=B_j and Q=X minus B_(j+1). Both incident B cuts have the same load-two event D=D_G. There is an I cut L* crossing both incident edges, since otherwise the incidence component cannot connect the left and right intervals through shared B edges. By Section 5 the two smallest representatives L_e,L_f suffice for all group adjacencies to R_0 cuts in M. An I shore crossing both edges cannot cross such a local cut, because the required trace containment on one edge would include a point in the opposite branch. If just one direction has local neighbours, use its actual representative and minimality as before. If neither does, use any group colour. Otherwise each minimum crosses just its own edge and omits the other branch. They are compatible on D and not nested, so their shores are disjoint. Their traces H=L_e intersect M and J=L_f intersect M are nonempty, disjoint, and both minima lie in L*.

Here is the complete middle-cell argument. Off D, both outer branch cuts are fundamental, so P,Q induce disjoint pendant subtrees of T[X]; deleting them leaves T[M] connected with one attachment to each branch. The two boundary edges of L* are inside P and Q, because L* crosses both branches. Thus its bit is constant on M, and since it contains H,J, the entire M lies in L*. On D, L* is fundamental and each branch cut has load two. Each side of L* straddles each branch, so exactly one branch boundary edge is internal to each side of L*. Within the tree on L*, the two outer portions are pendant; their deletion leaves T[M] connected with one attachment to each. In the complementary tree, M is absent and the two outer portions join by one edge. The unique L* boundary cannot touch M, since that would add a third boundary edge of an outer branch. Thus T[M] has exactly two attachments within X in every sample.

On D, L_e is fundamental; its trace H is a proper nonempty shore of the connected M tree, so its unique crossing edge is internal to M. The actual M endpoint p_H of the P--M attachment belongs to H by connectivity of L_e's shore. Similarly p_J belongs to J. Off D, L_e has two boundary edges, at least one in P and at least one in M; hence H is fundamental in M. Similarly J. Thus both H,J are fundamental in T[M] in every sample.

A local R_0 cut in M cannot be all M (the internal X boundary of M is always two). No two such proper shores cover M: their internal M loads sum to at least two and their combined attachment contributions at least two, exceeding their total 10/3 budget. Crossing is therefore faithful on M.

For a local U, crossing L_e is equivalent to containing H and a point outside H, by Section 5 and the nonempty exterior portions of L_e and its complement. In particular each U either is contained in H, contains H, or is disjoint from H. Likewise for J. Any U containing both H,J pays both attachments on D, giving internal M mean at most one, so is always fundamental internally and has no crossing neighbour among local cuts. Remove these degree-at-most-one vertices temporarily (the only possible neighbour in Q_v is G). Those remaining containing exactly one trace have internal mean at most 4/3, hence are pairwise compatible in M because any two have intersecting fundamental events. As no pair covers M, the local neighbours containing H form an inclusion chain, those containing J another, and the two chains are mutually disjoint. If only one chain is nonempty, its actual representative suffices. If both are empty, choose a group colour after colouring the local cuts. Restore the removed degree-at-most-one vertices by avoiding the group colour.

If both chains are nonempty, create the synthetic anchor A=H union J on host M. It crosses every neighbour from the first chain: their intersection contains H, U minus A is nonempty, A minus U contains J, and a point outside J in any neighbour of the disjoint second chain supplies the fourth quadrant. Similarly for the second chain. Every other retained local shore is disjoint from A or contained in a trace, so A has exactly the required adjacencies. The anchor is a proper nonempty split.

In each sample off D use the induced tree on M. On D delete the unique H-boundary edge of T[M] and add the edge p_H p_J between the two actual attachment endpoints. Because H,J are disjoint fundamental proper shores with nonempty complement, they are pendant and had no edge between them. The operation makes a tree on M in which A is fundamental, whereas off D it has load two. Hence its expected load is 5/3. For every retained U contained in M, the added edge contributes at most

    |1_U(p_H)-1_U(p_J)| <= 1_U(p_H)+1_U(p_J),

the two old attachment contributions in X. Removing the old edge cannot increase load. Thus every retained local cut is eligible in the new tree distribution. The new family has strictly fewer cuts than F; identify any duplicate complementary splits, which are nonadjacent and have identical crossing neighbourhoods. By global minimality it has a three-colouring. Pull the anchor colour back to G and restore the removed vertices. This proves three-colourability of Q_v in all cases.

## 7. Path gluing with two consecutive colour palettes

Order the I components by their intervals along the B path. Every cell with two component vertices is a contact of consecutive components. Choose any three-colouring of each Q_v and record only the equality or inequality of its two group colours when there are two. Any prescribed ordered pair with the same relation is achievable by a permutation of this local colouring. For cells with one group, any prescribed colour is achievable.

We must choose one colour per I component, avoiding colour 1 if it touches a B_c edge and colour 0 if it touches a B_s edge. The allowed palettes are therefore {0,2} for components wholly in B_c, {1,2} for those wholly in B_s, and {2} for a component spanning both. Because B_c precedes B_s in the chain, there is at most one mixed component, or one contact between components of the two different palettes.

All equality/inequality constraints along this path can be realized. If there is a mixed component set its colour to 2 and propagate in both directions, using the two choices of the homogeneous palette to meet the next relation. If there is a direct contact between palettes, assign both colour 2 for equality and choose different allowed colours for inequality; propagate outwards on either side. If the palettes never change, start anywhere and propagate. Thus permute each Q_v colouring to its selected group colours. Every R_0 cut occurs in exactly one cell, every I cut receives its component colour, and all their actual crossing edges are respected.

Give all actual B_c vertices colour 1. They are independent, and all their crossing neighbours in R belong to I components avoiding 1. Every surviving proper localized neighbour of a special S_i is either a containment interface in B_c, or a genuine internal crossing in I adjacent to B_s, hence avoids colour 0. Every other nonisolated core interface was excluded by the finite certificates. Restore locally isolated proper cuts with any colour avoiding their at most two forbidden core colours.

This extends the prescribed core colouring over the entire singleton block X. Reflection treats R2. The pair-atom blocks extend by the preceding certificate theorem. Together they colour F, contradicting minimum counterexample existence. This completes the upper bound and the exact boundary companion candidate.

## Status and review checklist

The final singleton proof is analytic; the only finite classifications used are the earlier exact hole/core and local-interface certificates. The proof uses global minimum cut cardinality essentially in the synthetic surgery. Key review obligations are: (i) prior star-junction elimination, especially successive-surgery invariants; (ii) maximal-atom hub-hole reduction and exact signature classifications; (iii) integer certificate coverage for all local patterns; (iv) the new two-chain light-load derivation and smallest-representative entrance exclusions; (v) the path gluing and synthetic anchor eligibility. The original source conjecture still has its separate primary-source/priority disposition pending. No new verified-original count is requested. This is a complete candidate at the boundary, not a second independent review by its author.
