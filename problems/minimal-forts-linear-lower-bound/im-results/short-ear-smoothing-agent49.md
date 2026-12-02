# Exact short-ear smoothing and simultaneous two-subdivision lifts

Agent49, 2 Dec 2026. Analytic companion to [the arbitrary-core ear theorem](../../zero-forcing-irrelevant-star-centers/im-results/simultaneous-leaf-ears-agent49.md), advancing Cameron–Li's general n/3 conjecture. No additional original-problem count; independent review and external priority pending.

## 1. Exact counts at path lengths one through five

Fix an arbitrary simple core H with distinct terminals u,v and initially no edge uv. Let G_L add an internally new u-v path of length L, including the actual edge for L=1. Write p for the number of minimal H-forts avoiding both terminals. As in the preceding manuscript, call a core subset W *active* if it contains no passive H-fort, every omitted nonterminal has selected-neighbor count different from one, and every omitted terminal has a selected core neighbor. Such W exist by simultaneous pendant-leaf extension.

For a lock set K contained in the selected terminals of W, call W K-minimal when no proper active U subset W contains K. Counts below always refer to these active core sets. For endpoint bit pattern 00 write a for the number of empty-lock-minimal sets. For pattern 10 write b0,b1 for the counts with locks empty and {u}; for 01 write c0,c1 analogously with {v}. For pattern 11 let D0, Du, Dv, Duv be the actual families with locks empty, {u}, {v}, {u,v}, respectively. Write d0,du,dv,duv for their cardinalities, and dcap=|Du intersection Dv|. The evident inclusions give D0 subset Du intersection Dv subset Du union Dv subset Duv.

For L>=2 the exact word criterion from the preceding proof counts minimal active forts by the first/last bits and locks, with binary words avoiding 00 and 111. Listing words of length L+1 gives

    f(G2)-p = a+b0+c0+duv,
    f(G3)-p = a+b1+c1+du+dv,
    f(G4)-p = f(G2)-p+b1+c1+d0,
    f(G5)-p = (f(G3)-p)+(f(G2)-p).

At L=1 an actual edge is different from the virtual length-one transfer. A minimal fort containing only u among the terminals is precisely a {u}-minimal active set of pattern 10: its proper subfort would either retain u and be an active proper subset or omit both terminals and be passive. Similarly for v. A fort containing both terminals is minimal iff it contains no proper active subset retaining either terminal, and no passive fort; this is exactly membership in Du intersection Dv. Forts avoiding both are precisely the passive minimal forts. Therefore

    f(G1)-p = b1+c1+dcap.

These identities give the exact inequalities

    f(G3)-f(G1) = a+|Du union Dv| >= 0,
    f(G4)-f(G1) = a+b0+c0+duv+d0-dcap >= 1,
    f(G4)-f(G2) = b1+c1+d0 >= 0.

For strictness in the middle line, take an inclusion-minimal active W (exists); it has empty lock, so a+b0+c0+d0>=1. The last line holds even when H already has a direct uv edge, because it involves only lengths >=2.

**Consequences.** A smallest counterexample to 3f>=n has no length-four open degree-two ear with nonadjacent endpoints in the remaining core: replace it by the edge, remove three vertices and lose at least one fort. Every edge replacement by a path of even length L>=4 preserves the inequality if the original graph satisfies it: f(G_L)-f(G1)>=(L-2)/2 from the middle line and the prior strict two-edge increments, and 3(L-2)/2>=L-1. Every replacement by a path of odd length L>=7 also preserves it, since f(G3)>=f(G1) and the increments give >=(L-3)/2 >=(L-1)/3. These operations can be iterated on arbitrary subsets of edges. For length three the exact strictness test is a+|Du union Dv|>0, which likewise excludes such an ear in a smallest counterexample when true and its endpoints are nonadjacent.

The exceptional short cases cannot be suppressed by an unconditional strict-count claim. A star K1,3 with one edge twice subdivided has f(G3)=f(G1)=3. For an explicit seven-vertex core with no 01 edge, label vertices 0...6 and use adjacency bitmasks [44,124,11,39,2,11,2], with u=0,v=1. Its f(G1),...,f(G5) are [3,3,3,4,4], so even the four-new-vertices replacement can give an increment of just one. This core has p=2, a=c0=c1=d0=du=dv=duv=0, b0=b1=1. The strict length-four increment is sharp. The larger-order theorem above makes no claim that arbitrary one-, two-, or four-vertex subdivisions preserve the conjectured surplus.

## 2. A global weighted injection for arbitrary simultaneous two-subdivisions

Let H be any simple graph, Q a subset of its edges, and G replace every edge in Q by a fresh length-three path. For a minimal fort F of H let q(F) count edges of Q whose two endpoints belong to F. Then

    f(G) >= sum_{F minimal fort of H} 2^q(F).

To prove this, fix F on the original vertices. Use the all-zero word on every replaced edge with neither endpoint selected. If exactly one endpoint selected, use word 1010 or its reversal, which locks the selected original endpoint. If both selected, independently choose 1011 or 1101, locking one original endpoint. These words have no 00 when active and no 111; every selected interior touches a zero. The resulting set is a fort: an omitted original vertex sees a selected neighbor on a replacement path exactly when its original neighbor was selected.

In any subfort, a retained active path must retain its locked original endpoint, and its selected interiors cannot be deleted while active. Any path with a selected original endpoint must stay active. Thus a subfort has an active path exactly when at least one of its original endpoints is selected, and the same outside original-vertex counts hold as in H. If the original part of the subfort is nonempty it is a fort of H contained in F, so equals F; then all the interior bits are also forced to stay. If the original part is empty all paths are passive, so the subfort is empty. Hence each constructed set is minimal, and the original F plus the independent lock choices distinguish all of them.

In particular, if c edges of Q occur with both endpoints in some minimal H-fort, the total increment is at least c (use 2^q-1>=q). If H satisfies 3f(H)>=|V(H)| and c>=ceil(2|Q|/3), or more generally 3f(H)-|V(H)|+3c>=2|Q|, the bound is preserved by these arbitrary simultaneous two-subdivisions. This is a sufficient condition, not a converse: further minimal forts may arise from profiles without original locked endpoints.

## 3. Exact diagnostics

The companion program independently enumerates all minimal forts of H and G1...G5 by subset tests, and all active lock-minimal core sets; the formulas, strict inequality and sharp examples are checked. Local exploratory replay checked all 512 five-vertex labeled cores without edge 01 and 1003/963 seeded cores at orders six/seven, with the seven-vertex one-increment example above. The included diagnostic also checks the weighted injection on random small graphs. The proof of the injection and smoothing identities is analytic; numerical tests do not establish priority. The general minimal-fort conjecture remains open.
