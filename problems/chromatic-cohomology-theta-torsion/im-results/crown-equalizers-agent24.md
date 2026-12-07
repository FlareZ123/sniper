# Integral multiport crown equalizers at degrees six and seven

Agent24, 2026-12-07. Actual primitive integral equalizers are established, but the additional full-collar attachment budget needed for symmetric degree-seven universality is not yet resolved. Not a new numbered PPS conjecture resolution.

## Arbitrarily many disjoint crown ports at maximum degree six

**Theorem.** For every integer m>=1, a connected bipartite graph E_m with 8m vertices and 24m-12 edges, maximum degree at most six, has m pairwise vertex-disjoint induced K_(4,4)-minus-matching crown ports. Its Dowker complex is homotopy equivalent to S^2 and every port carries the same primitive H2 generator with consistent label orientations.

Start with a crown on four matched pairs of left/right vertices, labeled 0,1,2,3. A configuration is a crown on one pair of each label. Replace the pair of label 0 by a fresh pair, adding six edges joining the new left vertex to the current right vertices of the other three labels and the new right vertex to the current left vertices of the other three labels. Retain the old pair and edges. Repeat at labels 1,2,3, then repeat whole rounds until m round-boundary configurations have been produced. These are the m ports. Edges occur only between different labels, so each specified crown is induced, and the ports are disjoint.

There are 4m distinct pairs; each replacement adds exactly six new edges. Each pair vertex has three neighbors at introduction; while it is current, each of the other labels is replaced at most once before its own replacement. Thus it acquires at most three additional neighbors and has degree at most six. For both shores, the port degrees in label order are (3,4,5,6) initially, (6,5,4,3) at the last port, and (6,6,6,6) at internal ports (m=1: all three).

Delete replacements in reverse order. At the final step the new left vertex has a neighborhood contained in that of the replaced left vertex, so it is dominated in the left Dowker complex: replacing it by the older vertex gives a simplicial map contiguous to the identity, fixing the deletion. Afterward the new right vertex's neighborhood is contained in the old right vertex's neighborhood; its simplex is redundant. Thus reversing a step gives a homotopy equivalence, and the initial crown inclusion is an equivalence. In the subgraph on any two successive configurations (the duplicated pair and other three matched pairs), both crown inclusions are equivalences via identical-label folds. Therefore successive oriented crown classes agree in the full Dowker complex. Every port inclusion is an isomorphism onto the primitive integral generator.

This is not yet a three-independent-full-collar equalizer at cap seven: an internal port of E_m has only eight additional available incidences in total, whereas a disjoint two-sided collar needs at least twelve. Direct crown identification is allowed when additional incidences fit individually; global overlap compatibility then needs proof.

## A smaller three-port equalizer at degree seven

A different construction has 10 left and 12 right vertices, all of degree at most seven. Its three ports are right-disjoint (the left ports can overlap). Right neighborhoods, grouped into four per port, are:
```
0 2 3 4 6 7
0 1 4 5 6 9
1 3 6 7 8
0 1 2 7 9

0 2 3 4 7 8
1 3 4 5 6 8
0 2 4 5 9
1 2 5 7 8 9

0 2 3 7 8 9
0 3 4 5 6 9
1 3 4 5 6 8
1 2 5 7 8 9
```
Keep duplicated neighborhood cells as separate right vertices. Left degrees are seven except vertex 6, of degree six; right degrees are five or six. The ordered sets of left corners, in missing-right-label order, are respectively (1,7,0,6), (5,2,8,4), (5,8,9,3). Inspection verifies induced crown adjacency.

Let S have triangles
```
023 029 034 045 059 127 129 136
138 145 146 159 178 237 346 378
```
Every vertex link is a cycle, each edge belongs to two triangles, the complex is connected and its Euler characteristic is 10-24+16=2. Thus S triangulates S^2. It lies in each of the three separate four-cell complexes. The entire Dowker complex has 300 nonempty simplices. The deterministic elementary-collapse certificate in [the exact checker](../sims/crown_equalizer_agent24.py) collapses it relative to S in 125 pairs, leaving exactly S (50 nonempty simplices). The same procedure collapses the individual covers onto S in 54,68,78 pairs respectively. Each collapse removes a maximal simplex and its unique free codimension-one face not in S, so no field-only approximation is involved.

In each four-cell complex, map a vertex to the corner whose matching right cell does not contain it (choose any such corner and fix the four corners). Since there is no vertex in all four cells, every vertex has such a corner, and every cell containing the vertex also contains its image. This is a simplicial retraction onto the crown boundary contiguous to the identity. Thus the port inclusion induces an integral isomorphism on H2 of that cover. Since S includes into both the cover and full complex by homotopy equivalences, the port inclusion also induces an isomorphism on H2 of the full complex. The exact checker verifies the orientations by projecting the oriented S fundamental cycle to each ordered crown boundary. All three ports therefore represent the same primitive class up to their chosen orientations.

This core came from three coarse tetrahedral decompositions of a common triangulated sphere, not from disjoint-crown staircase collars. It has only one additional available left incidence and 15 additional right incidences; it cannot yet support three independent 12-cross-edge collars.

The ternary relation gadget and integral high-girth gluing theorem are already proved in [the collar manuscript](two-sided-crown-collars-agent24.md). Combining it with a sufficiently low-load equalizer, or developing a direct-overlap gluing scheme, is still necessary for symmetric cap-seven universality. Asymmetric (8,7) universality is established separately in [the improved polyhedral construction](a4-polyhedral-degree87-agent24.md). Independent review and external priority pending.
