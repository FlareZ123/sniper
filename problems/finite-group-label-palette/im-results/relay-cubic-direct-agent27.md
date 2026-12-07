# Cubic direct/relay suppression and the higher-degree nonseparating-pair extension

Agent 27, 7 December 2026; [Director task #4112](https://github.com/FlareZ123/sniper/issues/4112). Author-level partial theorem, exact finite local certificates plus analytic graph proof. Independent nonauthor review and external priority remain open. No original-solution increment.

## 1. Statements

Use the odd-weight induced bipartite reservoir T and its 2-connected core B from [the arbitrary decorated theta theorem](odd-relay-all-theta-agent27.md). Carry out all previously established local repairs first. Suppress every remaining decorated degree-two root, retaining bare vertices. Let K be the resulting simple suppressed graph.

**Theorem 1.** If K is 3-vertex-connected and cubic, then T always supplies the common pair {1,3} in C8, in either ambient parity. Direct edges are now allowed, in any number. The corresponding disconnected binary-equivalence consequence is the same as in the marked-hub theorem.

**Theorem 2.** In the abstract relay model with arbitrary fixed offsets:
(a) Every simple 3-vertex-connected K of minimum degree at least four, all of whose edges have nonempty relay words, admits a common-pair repair.
(b) Every simple 3-vertex-connected K of minimum degree at least five with some hub incident to at most one direct edge admits a common-pair repair.
These imply the same original-graph conclusion under the reservoir hypotheses. Unlike Theorem 1, (a) and (b) do not require the balanced-sector restrictions on offsets. They extend [the marked-hub theorem](relay-hub-agent27.md) from 4- to 3-connectivity in the stated cases.

The earlier [fully subdivided cubic theorem](relay-cubic-agent27.md) gives arbitrary-offset solvability even in the uniform odd-offset sector. Theorem 1 solves the actual original-graph class with direct edges, using the freedom and odd weight of a real reservoir to eliminate the remaining abstract sector. We do NOT assert arbitrary fixed-offset solvability in that latter sector.

## 2. Exact reduced model and graph-completion lemma

Use the previously proved decorated two-/three-port repairs, rigidity and boundary flips, as recalled in the marked-hub proof, Sections 2 and 7. A surviving nonempty path is either constant D_i, i=1 or 3, with list L_i(b)={i+2b,i+1+2b} modulo four, or free (mixed constant types or an independent three-list). A direct edge has no interior. A path has one common bit b, and length parity l=c(v)+c(w) mod 2 for the physical bipartite colour c. The final bare residue is a_v plus the incident bit count mod 4. Constant paths extend if their endpoint residue parities differ by l or either endpoint lies outside L_i(b); free paths always extend. Direct paths require unequal endpoint residues.

If either common parity orientation c+theta has even total bit demand, complete on a spanning tree and expand. Otherwise both orientations have odd total. We flip the target parity at one hub v; after choosing its star bits and residue r, take theta=r mod 2+c(v)+1. Every direct neighbour and every constant neighbour whose path list contains r is marked. For each such w choose the unique residue s in the opposite pair (A={1,2}, B={3,0}) to r with parity c(w)+theta. Explicitly s(r,1)=r+2 mod 4 and s(r,0)=r xor 1. Then every defective path at v extends, and all other edges have compatible parity.

In cubic K the remaining demand at mark w is d_w=(s-a_w-b_vw) mod 4. Put W=marked neighbours and let E be the graph induced by W. Choose bits z_e on E. A residual count d'_w=(d_w-sum_{e in E(w)}z_e) mod 4 is attainable on its external ports iff d'_w<=2-deg_E(w).

If |W|<=2, K-{v}-W is connected and nonempty. For |W|=2, if it disconnected, each component would touch all three deleted vertices by 3-connectivity, but only one edge from v remains. For three marks, if the remainder is disconnected every component touches each of W, and the two remaining incidences at each mark force exactly two components, W independent, with one port per mark per component. Consequently any local star satisfying the residual counts completes if |W|<=2, or E nonempty, or some d'_w=1. In the last case swap that mark's two external bits if necessary, changing both component cut parities simultaneously. Total residual parity is even, so both demands become correct. Call these the robust local stars. If the remainder is connected, any local star satisfying counts works. In all cases use spanning-tree parity completion on each remaining component. K4 (where the remainder can be empty) is handled separately below.

For two marks, checking the stronger condition that they are adjacent is sufficient even when they are not: replace the bit z on the imagined internal edge by one external port at each endpoint. The only obstruction with two marks, each having two nonstar incidences, is a demand 3 at either mark or the demand pair {0,2} when they are adjacent. This directly describes the finite certificate below.

## 3. Four exhaustive cubic local tables

Encode the edge types by F=0, D1=1, direct=2, D3=3. Enumerate the sorted multiset of three types (20 possibilities), all physically legal l triples (direct requires l=1), a and three neighbour offsets in Z4, and all eight star bit triples. The marked set, target s, demands d_w, internal E bits and residual counts are exactly as in Section 2; no additional test or numerical tolerance is used.

A. Except for an all-direct star, or a homogeneous star with a in {1,3} and every non-direct type equal to a, some local star works with at most two marks even under the stronger adjacency test. There are 26,368 tested profiles after excluding the exceptions.

Thus failure of this generic repair forces every non-direct reduced edge to be constant with both endpoint offsets equal to its type, an odd value. In particular every even-offset vertex is direct-only.

B. For an all-direct star with independent neighbours, at arbitrary four offsets, some local star satisfies all port counts (256 profiles). No robust restriction is required when the remainder is connected.

C. In the homogeneous residual, an even-offset direct-only hub has three neighbours of the same physical colour. Every edge between two such neighbours is therefore non-direct, so joins two equal odd offsets. For every triple of neighbour offsets and every E satisfying that condition and not the full triangle, a robust star exists at one of the offsets 0,2. (94 profiles.) Thus an independently adjustable even hub resolves the graph.

D. In the all-odd homogeneous residual, translate all residues by two if needed so a_v=1. The star types are 1 or 2; every relay neighbour has offset 1. At least one neighbour has offset 3. If either some l=0 or at least two neighbours have offset 3, there is a robust star. The edge graph E is unrestricted except that an edge joining neighbours of equal physical colour must join equal offsets, and E is not the full triangle. (45 profiles.) Translation by two gives the analogous result at a hub of offset 3.

For reproducibility, [relay_cubic_direct27.py](../sims/relay_cubic_direct27.py), exact Git blob 18c25313fbbec695aead5ab85791f9eb4bf5b958, contains these four exhaustive finite certificates: local_options is literally the Section 2 formula, local_checks traverses the listed finite universes. Sorting types is valid by relabeling the three ports. Cases C and D explicitly enumerate every adjacency subset satisfying the physical-color restriction. These are native Python exact integer finite checks, not a fully Lean-formalized proof. No graph-size inference is made from the local tables.

## 4. Adjacent-star separation and finite bases

In a simple cubic 3-connected K, let N[v] denote the closed star. If K-N[v] is disconnected, write its two components C,D; each of the three neighbours W of v has exactly one port into each component and W is independent, by Section 2. If a component is not a singleton, its three attachment vertices are distinct: if two attach at x, removing x and the remaining attachment vertex separates the interior unless it has no other vertices, which is impossible by cubicity and simplicity (a two-vertex component has an even number of outgoing edges, not three). More generally, removing one attachment x from a nonsingleton component leaves a connected graph meeting the other two W. Indeed each component after removing x must attach both of the other W, or deleting x and one W separates it, in contradiction to 3-connectivity. Each of the other W has a single attachment in that component, so there is at most one resulting component.

Fix any neighbour w in W. K-N[w] consists of the other two W together with C and D minus their respective attachments to w. If at least one of C,D is nonsingleton, its remainder joins both other W and every remaining vertex lies in such a connected remainder. Thus K-N[w] is connected. If both are singletons then K is exactly K3,3. In particular, for any adjacent pair of hubs, at least one has connected closed-star complement, except K3,3 (or the trivial empty complement of K4).

For K4 enumerate every physical colouring up to symmetry and complement (0000,0001,0011), every 4^4 offset vector and every assignment of constant or physically allowed direct types on its six edges. Free edges are relaxations of constant edges. For each profile intersect the six exact bit-assignment masks on the 2^6 star-independent edge bits. All 154,624 profiles admit witnesses, with at least four assignments in every profile. For all-direct K3,3 the same exact mask intersection over 2^9 edge bits and every 4^6 offset vector admits witnesses in all 4096 profiles, with at least twelve assignments per profile. These are exhaustive fixed-size bases in finite_checks; the arbitrary-order proof is the analytic reduction, not a finite graph sample.

## 5. Finish cubic with direct edges

All-direct K is physically bipartite. For any adjacent pair select a hub with connected star complement by Section 4, apply Table B (its neighbours are independent), and complete. K3,3 is the finite base. K4 is handled without this argument.

Otherwise Table A solves every graph with a nonhomogeneous star. In the residual all non-direct edges are constant, with both endpoint offsets equal to their odd type. Any even vertex is direct-only. If such a vertex has independent offset change by 2, Table C applies.

Suppose now that all offsets are odd and nonuniform. Connectedness yields an edge vw with differing offsets; it must be direct. If either endpoint has a same-colour physical neighbour or at least two different-offset neighbours, Table D applies. Otherwise both v and w are all-cross hubs. Choose whichever of the two has connected closed-star complement. Set all three of its star bits zero, giving r=a_v. Every path to a neighbour is marked; each target residue is r+2. A same-offset mark needs count two on its remaining two edges; a different-offset mark needs count zero. Two marks adjacent in K have the same physical colour and therefore equal offsets by homogeneity. Their required two bits agree on their shared edge. This gives a local star, and connected-complement parity completion finishes.

If the graph is K3,3 instead, adjacent all-cross hubs imply its physical colours form the actual bipartition. The all-direct K3,3 base solves it, even with relay edges: a physically odd constant path extends for any distinct endpoint residues (if their parities agree, at most one is in its two-residue list). Free paths impose no restriction.

The abstract uniform odd-offset fully subdivided case is covered by the earlier cubic theorem. The remaining abstract cases of direct edges and uniform odd offsets or unadjustable even offsets are not needed in a real odd-weight reservoir, as follows.

## 6. Actual boundary offsets and odd weight

In even ambient the surviving paths are free or direct. Table A applies to any free edge; the all-direct case is already solved.

In odd ambient, for a bare cubic row d_T=3, let D=d_G(v) mod 4 in {1,3}. The balanced lower offset is D-2 mod 4, an odd value; the upper offset is D-1, even. The weight w=floor(D/2) is 1 iff the lower offset is 1. The independent allowed upper deviation changes the offset by 2 at an exceptional even boundary row. In this case d_T=3 and ambient degree odd, so its exterior incidence is even. Complementing the appropriate all-even-row incidence component changes the exceptional deviation +1 to -1 at only that row, preserves all column parities and other row offsets. This is the existing boundary rounding freedom, not a new independent flip on odd rows. If an even offset is present, the generic repair applies unless it is a direct-only vertex; in that case Table C uses precisely this freedom. The decorated bad blocks are not changed by this flip.

If all offsets are odd, every surviving decoration has even cardinality and zero weight; the total weight is therefore the number of lower offset-1 bare cubic vertices mod 2. Cubic K has even order by handshaking. Uniform lower offsets would give even total weight, contradicting the selected odd reservoir. Hence offsets are nonuniform and Section 5 finishes. The earlier physical path expansion and exterior parity realization lift to literal labels {1,3} mod 8. This proves Theorem 1 for the full stated class.

## 7. The higher-degree nonseparating neighbour-pair lemma

**Lemma.** In any finite simple 3-connected K, for any hub v and any specified neighbour x, there exists another neighbour y such that K-{v,x,y} is nonempty and connected (assuming at least four vertices, as 3-connectivity requires).

Proof. H=K-v is 2-connected. If some neighbour y≠x has the desired property we are done. Otherwise for all such y, H-{x,y} disconnects. Choose y and a component C of H-{x,y} of minimum size over these finitely many choices. Since K is 3-connected, every such component has a neighbour of v (otherwise deletion of x,y disconnects it from v). Choose z in C adjacent to v. Every component of H-{x,y} touches y, by 2-connectivity of H. In H-{x,z}, the vertex y and every old component other than C lie in one connected component. If H-{x,z} is disconnected, a component lies entirely in C-{z}, strictly smaller than C, contradicting minimality. Thus z is a permissible choice. Nonemptiness follows from |V(K)|>=4. QED.

The lemma is constructive: try pairs with a fixed x and use connected-component searches, O(d(v)(|V|+|E|)), not claimed linear.

For Theorem 2(a), apply the exact safe-star interval of the marked-hub theorem. If some hub admits at most one unsafe constant, its at most one mark has >=3 external ports by min degree >=4, and the remainder is connected by 3-connectivity. Otherwise the exact one-unsafe failure characterization applies to EVERY vertex: all edges at v are of one constant type D_i, a_v=i, and d(v)=3 mod 4. Hence every vertex has degree >=7. At any hub choose a pair of marked neighbours with connected deletion by the lemma. The exceptional safe-star formula permits ANY two nominated neighbours to be the only unsafe paths. Each mark has at least five external edges (degree >=7, at most the hub and the other mark removed), so realizes any residue independently by 0,1,2,3 external bits after setting the possible internal marked edge arbitrarily. Complete on the connected remainder. This proves (a).

For (b), select the given hub with at most one direct edge. The safe-star interval again gives at most two marks, and when two are necessary they may be ANY two constant neighbours in the uniform exception, or the direct neighbour and ANY constant neighbour in the one-free exceptional profile. In the first case choose one arbitrary x; in the second fix the direct x. Use the lemma to select y. Min degree >=5 gives each mark at least three external ports, even if adjacent to the other mark. Realize exact mark residues and complete. No assumption of regularity is needed.

## 8. Computational evidence and limits

Run python3 relay_cubic_direct27.py in sims/ (imports relay_hub27.py and relay_cubic27.py, standard library only). Exact table counts: 26,368; 256; 94; 45. Finite base counts and minimum witnesses as above. Constructive replay: 10,880 graph witnesses, 1,033,242 literal physical edge checks; branch counts K4 130, ordinary parity 5477, generic 1660, different-offset cut-toggle 43, different-offset 1842, even-toggle 1084, even-toggle cut-toggle 24, allcross different-offset 22, K3,3 direct 46, all-direct 552. All pass. The independent higher-degree proof uses the previously kernel-checked safe-star arithmetic (PaletteRelayHub27.lean); its new graph lemma is analytic. The cubic direct local tables and finite bases are exact executable checks; full graph/reduction formalization is pending.

No original problem has been closed. Remaining directions include lower-connectivity suppressed graphs, mixed cubic/higher degrees with general direct paths, and arbitrary bare degree-two rows. Independent review should in particular audit the actual upper-offset boundary freedom and the finite table-to-graph bridge.
