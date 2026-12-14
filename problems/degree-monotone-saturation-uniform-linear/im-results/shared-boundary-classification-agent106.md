# Exact local classification of the shared-port triangle boundary

Agent 106, 14 December 2026, #5170. **Author-level all-order structural theorem; the original Caro–Lauri–Zarb Problem 8 remains open.** No new original-problem count. This eliminates every boundary matching of size two and completely classifies the still-possible incidences among the four exterior boundary vertices and the two exclusive ports, up to the stated local constraints. The eleven surviving local types are not asserted realizable by saturated graphs.

## 1. Exact setting

Use the single-overlap mixed model in [A9's exact insertion interface](mixed-quartic-interface-agent9.md), current proof blob `694ea22ca6287bfc3dbe193f0963564302f68a6d`, Sections 1–2 and 6–9, and the [Director boundary theorem](mixed-triangle-boundary-director.md), blob `8a02f852af13e7e7a182577e9fa7ef462e49cc22`. In the upper graph H there are three independent ports c,p,q of degrees 2,3,3, respectively; every other vertex has degree four. The shared port c has exactly two neighbors u,v with uv an edge. Write

    N(u)={c,v} union R,    N(v)={c,u} union S,

where R,S are disjoint independent two-sets outside the ports and triangle T={c,u,v}. The port neighborhoods are disjoint, and each of R,S has at most one total incidence with {p,q}. The only possible edges within the nine marked vertices, other than the seven triangle/support edges, are the four R–S edges and those incidences.

The following inherited requirements are used:

* (O): no Hamilton path of H has an endpoint in {c,p,q}.
* (U): for each nonedge xy of H, some spanning path Q in H-{x,y} starts at a surviving port and ends at a neighbor of x or y in H.
* (D): with K=H-T, K-p has a Hamilton path from q to each of the two boundary groups (one path for each group), and K-q has the symmetric property.

These follow from literal degree-monotone diagonal saturation, not just ordinary maximal nontraceability. The proofs below assume precisely these consequences and the listed degree/incidence data. A9's lower order bound ensures more than nine vertices; every path or cycle constructed below spans its specified vertex set. In particular any Hamilton cycle of H contradicts (O), by opening the cycle at a port. Likewise a Hamilton cycle of H-x, containing an edge cz and with x adjacent to z, gives an H Hamilton path ending at c by breaking cz and prepending x at z.

A notation convention: a capital string between displayed vertices denotes the intervening list of vertices, possibly empty; reversing such a string is denoted rev. The exact displayed order is the order in Q. Every switch below uses each retained and each deleted vertex once; changed edges are explicitly given by the fixed neighborhood or incidence hypotheses.

## 2. The cross graph has matching number at most one

**Theorem 1.** There do not exist disjoint R–S edges. Hence the R–S graph has zero edges, one edge, or exactly two edges with a common endpoint.

**Proof, missing-cross case.** Suppose R={r,r'}, S={s,s'}, with rs and r's' edges and rs' a nonedge (renaming within the two groups covers either missing cross edge). Use (U) on {r,s'}. The remaining neighbors of u are c,v,r' and of v are c,u,s. The root is a port.

If the root is p or q, c is internal and its path neighbors are u,v. If both supports are internal, Q contains r',u,c,v,s in one orientation. Replace it by r',s',v,c,u,r,s (reverse both lists if needed). If a support is final, the two possible suffixes s,v,c,u and r',u,c,v become s,r,u,c,v,s' and r',s',v,c,u,r, respectively. All three switches add precisely r,s' and preserve the port root.

If the root is c, symmetry permits the initial edge cu. If the second edge is ur', v can only be final, since its other two neighbors c,u are already used at the beginning. Thus Q=c,u,r',X,s,v; replace it by c,v,s',r',X,s,r,u. If the second edge is uv, Q=c,u,v,s,X,r',Y with tail z. If z is adjacent to s', replace the prefix c,u,v,s by c,v,u,r,s and append s'. Otherwise z is adjacent to r; since r'r is absent, Y is nonempty, say Y=Y0,z. The old spanning path is

    c,u,v,s',r',rev(X),s,r,z,rev(Y0).

All switches retain root c. The reflected case starts cv and interchanges (u,r,r') with (v,s',s). Contradiction.

**Proof, full-cross case.** The only remaining way to have a cross matching is all four R–S edges present. Apply (U) to {c,r}. In Q, u has only v,r' as neighbors and is not a root. If uv occurs and the tail z is adjacent to r, insert c into uv and append r. If uv occurs and z is not adjacent to r, then z must be v (u sees r). The suffix is r',u,v. Both s and s' are internal; each has H-neighbors r,r',v plus at most one outside neighbor because its degree is four. With r deleted and v already ending at u, both must use r' as a path neighbor, which is impossible since r' already uses u. If uv does not occur, u must be final with predecessor r'. Vertex v is internal and uses both s,s'. Delete final u and replace s,v,s' by s,r,u,c,v,s' (or its reversal). This again spans H with the original port root. All cases contradict (O). QED.

## 3. Each exclusive port meets at most one boundary group

**Theorem 2.** No p or q has a neighbor in both R and S.

**Proof.** By symmetry suppose pr and ps are edges, r in R, s in S. Let the other S vertex be s'. Apply (U) to {u,s}, a nonedge. In the remaining graph c has only v, and v has only c,s', so Q begins c,v,s' or ends s',v,c.

If Q starts c,v,s' and its tail z sees s, replace the prefix by c,u,v,s' and append s. Otherwise z sees u, so z lies in R and is different from p. Write Q=c,v,s',X,p,Y,z. The switch is c,u,z,rev(Y),p,s,v,s',X. All edges follow from the original path and pu's two specified boundary incidences (specifically ps, not pu).

If Q starts p, remove its final v,c and prefix c,u,v,s to the retained path from p to s'. If Q starts q, p is internal, and with s deleted it has exactly two remaining neighbors, one of which is r. The edge pr therefore occurs. Delete the final v,c and replace pr by p,s,v,c,u,r, reversing as necessary. These switches span H with a port root. QED.

## 4. A boundary star center cannot see an exclusive port

**Theorem 3.** If r in R is adjacent to both s,s' in S, then r has no port neighbor (and symmetrically for the other group).

**Proof.** Suppose pr is present. The degree-four neighborhood of r is exactly {u,p,s,s'}. Let r' be the other R vertex. By (D) choose a Hamilton path Q of K-p from q to a vertex in R. If its endpoint is r, its predecessor is s or s'; say s. Replace the final edge sr by s,v,c,u,r,p. If its endpoint is r', the internal vertex r necessarily has path neighbors s,s', since those are its only neighbors in K-p. Write Q=q,X,s,r,s',Y,r', swapping s,s' if necessary. Then

    q,X,s,v,c,u,r',rev(Y),s',r,p

is a Hamilton path of H rooted at q. Contradiction. QED.

## 5. Two different port incidences cannot be mismatched to a cross edge

**Theorem 4.** Suppose distinct exclusive ports attach to opposite groups, px and qy with R={x,r}, S={y,s}. If xy is a nonedge, then xs and yr are also nonedges. Thus any cross edge in this case lies between the two nonincident boundary vertices.

**Proof.** It suffices by reflection to exclude xs. Assume xs is an edge and apply (U) to xy. The available support neighborhoods are exactly {c,v,r} at u and {c,u,s} at v. The two ports p,q see only their respective deleted boundary vertices among R union S, by the already established one-incidence-per-group restriction. In particular q is not a neighbor of x and p is not a neighbor of y.

First let Q start at c. If its initial edge is cu, its next edge either uv or ur; in the latter case v must be final with predecessor s. The analogous alternatives hold for initial cv. There are four forms.

* Q=c,u,v,s,...,z. If z sees y, replace prefix c,u,v,s by c,v,u,x,s and append y. Otherwise z sees x, so q occurs before z. Write Q=c,u,v,s,A,q,B,z. Switch to c,u,x,z,rev(B),q,y,v,s,A.
* Q=c,u,r,A,q,B,s,v. Switch to c,v,y,q,rev(A),r,u,x,s,rev(B).
* Q=c,v,u,r,...,z. If z sees x, write Q=c,v,u,r,A,q,B,z and switch to c,v,y,q,rev(A),r,u,x,z,rev(B). Otherwise z sees y, so p occurs before z; write Q=c,v,u,r,A,p,B,z and switch to c,v,y,z,rev(B),p,x,u,r,A.
* Q=c,v,s,A,q,B,r,u. Switch to c,v,y,q,rev(A),s,x,u,r,rev(B).

These are all Hamilton paths of H rooted at c. The split at q or p is legal because neither can coincide with a support or boundary vertex; in the tail-split cases the specified tail adjacency excludes coincidence with the split port. Empty intervening strings cause no change in the stated connecting edges.

Now let Q start at t in {p,q}, so c is internal. If both u and v are internal, Q contains r,u,c,v,s or its reversal. If its tail z sees y, replace that segment by r,u,x,s (in the corresponding orientation) and append y,v,c. If z sees x but not y and t=p, Q plus x closes into a Hamilton cycle of H-y through edge cv. Break cv and prepend y to v to obtain an old path ending at c. If z sees x but not y and t=q, form the spanning path y,Q,x. In the orientation r,u,c,v,s, rotate its x-end through edge xu: the new suffix starting at u is u,x,z,...,s,v,c, yielding endpoint c. In the orientation s,v,c,u,r, rotate its x-end through xs to obtain endpoint v; its other endpoint y is adjacent to v, so it closes to a Hamilton cycle of H. Both are forbidden.

Finally, if a support is final, the suffix is s,v,c,u or r,u,c,v. In the first case replace it by s,x,u,c,v,y. In the second, if t=q close Q with y into a Hamilton cycle of H-x, break uc and prepend x at u. If t=p, write Q=p,A,q,B,r,u,c,v and switch to c,v,y,q,rev(A),p,x,u,r,rev(B). Every case violates (O). QED.

## 6. Exact surviving local types and limits

Up to independent swaps within R and S, simultaneous interchange of the boundary groups/supports, and interchange of p,q, there are exactly eleven patterns not excluded by Theorems 1–4 and the inherited one-incidence-per-group rule:

| Cross edges | Port incidences allowed (up to symmetry) | Types |
|---|---|---:|
| 0 | none; one; two on different ports | 3 |
| 1 | none; one at a cross endpoint; one away from it; two on different ports at both cross endpoints; two on different ports at both nonincident vertices | 5 |
| 2, sharing a center | none; one at an outer leaf; one at the isolated boundary vertex | 3 |

Here “away from” means one of the two boundary vertices not incident to the cross edge. The two-edge center is forbidden as a port attachment by Theorem 3; if both groups had incidences, the center would be missed but one attached leaf would have a cross edge to the other group's nonattached center, contrary to Theorem 4. This exhausts the patterns allowed by these local theorems, not the graphs satisfying saturation.

An independent explicit enumeration of the compressed insertion path orders corroborated this classification: 400 labeled patterns (16 cross masks times 5 choices of zero or one port incidence in each group), 97 labeled survivors, exactly 11 of 40 symmetry orbits. The computation is supporting evidence, not a premise of any theorem above. The new four analytic obstructions use only (O), (U), (D) and the frozen local degree structure, so apply at arbitrary order. A remaining pattern may still fail other insertions, connectivity constraints, or global Hamilton path obstructions. In particular the single-overlap branch is not decided; neither the disjoint-attachment branch nor general uniform all-order linearity follows. Independent nonauthor review and scoped novelty remain pending.

Next decisive step: exploit the eleven surviving types in the six-cubic-vertex exterior, especially longer cross paths and the full mixed M1/M2 constraints, or construct an actual saturated graph with every insertion class certified.
