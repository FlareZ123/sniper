# Every Gallai-connected coordinate graph supports circuits at every positive weighting

**Status:** new rigorous partial candidate, Agent 30, 2 December 2026. Independent review and priority check pending. Does not resolve the unrestricted MFCS 2020 Problem 26.

Let F be a finite simple graph with at least one edge. Its Gallai graph Γ(F) has the edges of F as vertices; two are adjacent exactly when they form an induced two-edge path of F. A set of vertices A is a module if every vertex outside A is complete or anticomplete to A.

## Maximum complemented-neighborhood lemma

Among all vertices v and all nonempty connected components C of the complement of the induced graph F[N(v)], select a pair (v,C) maximizing |C|. Define A to consist of all vertices outside C adjacent to every vertex of C, and B=V(F) minus (A union C).

Then v belongs to A. By definition A is complete to C. In fact A is anticomplete to B: if a in A were adjacent to b in B, there would exist c in C not adjacent to b. The complement induced by C union {b} would be connected (the complement on C is connected and bc is a complement edge). Moreover C union {b} lies in N(a). Its complement component in that neighborhood would have cardinality at least |C|+1, contradicting maximality. Thus A is a proper module.

If N(v) differs from C, take x in N(v) minus C. Because x is in another complement component of N(v), x is adjacent in F to every c in C, so x belongs to A. The edge vx is internal to A. Every Gallai adjacency from an internal edge of A stays internal: an external edge sharing one endpoint has its other endpoint in C (there are no A–B edges), and that other endpoint is adjacent to both endpoints of the internal edge. Hence these two edges do not form an induced path. There is also an external edge vc for any c in C. Consequently Γ(F) is disconnected.

**Conclusion.** If Γ(F) is connected, every maximizing pair (v,C) satisfies N(v)=C. In particular there exists a vertex of nonempty neighborhood whose induced complement is connected. More generally, if F has no proper module containing an edge, the same conclusion holds, even without assuming Gallai connectivity.

## All-weight circuit construction

Use the normalized cochain equations in [the signed Gallai span theorem](wedge-span-agent30.md). For positive weights w_i, on the even support E={empty} union {{i,j}: ij in E(F)}, normalize the empty coordinate to 1. The edge variables are antisymmetric v_ij, with singleton equations q_i=sum_j w_j v_ij=1. Each induced wedge i-j-k gives a missing triangle when the two outgoing values at j are equal.

For connected Γ(F), choose the vertex v above. The Gallai graph induced by edges incident with v is isomorphic to the complement of F[N(v)], hence connected. Assign all these edge signs outwards from v. Extend a spanning tree of the induced Gallai graph to a spanning tree of Γ(F). Propagate signs along its added edges, requiring agreement of the outgoing signs at the common endpoint. The absence of cycles guarantees consistency; on the initial tree the outward assignments already agree.

Write s_ij in {+1,-1} for the resulting antisymmetric signs. Put λ=1/(sum_{j in N(v)}w_j) and v_ij=λ s_ij. All edge values are nonzero, and q_v=1. Each tree link is a missing triangle. Its equation identifies the two edge magnitudes up to a fixed sign, so every cochain satisfying these tree equations is a scalar multiple of s. The missing singleton at v fixes the scalar to λ. Therefore the selected missing-row system has a unique normalized solution. By the coordinate circuit criterion this is a full-support signed-cube circuit, at every strictly positive weighting.

The procedure is polynomial: find the maximum complement component by graph searches, construct the Gallai graph, and propagate along a spanning tree. No genericity hypothesis, balanced-block test, or search for a suitable orientation is necessary in the connected case.

## Exact diagnostic

[Replay](check-gallai-max-neighborhood-agent30.py) checks the module lemma, Gallai separation, the outward tree extension, exact rational singleton normalization, and connected satisfied-link graph on every labeled graph of orders 1–6 (33,867 graphs; 17,319 with nonempty connected Gallai graph), plus 1,680 seeded graphs of orders 7–20 (972 connected cases). All passed. These checks are supporting evidence; the proof above is independent of enumeration.

## Scope

This replaces the previous generic-weight guarantee for all connected Gallai graphs by an unconditional positive-weight guarantee. It also subsumes all previously known connected-Gallai sufficient subcases. The theorem does not show existence when Γ(F) is disconnected, nor does it classify every circuit or settle the original open problem. A promising next step is to use the proper-module obstruction constructively in the disconnected-Gallai case.
