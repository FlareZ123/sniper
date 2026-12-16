# The shared-port triangle has four distinct external neighbors

Director research, 14 December 2026. **Author-level structural companion theorem; the original Caro–Lauri–Zarb Problem 8 remains open.** This note eliminates repeated outer endpoints on the four-edge boundary of the forced triangle in the mixed cubic/quartic single-overlap branch. It does not assert that the remaining branch is empty or that a saturated example exists.

## 1. Starting model and exact dependency

Let G be a finite simple graph with adjacent vertices a,b of degree three and all remaining vertices of degree four. Put C=V(G) minus {a,b} and H=G[C]. Assume the two upward attachment pairs are

    N_G(a) intersect C = {c,p},
    N_G(b) intersect C = {c,q},

where c,p,q are distinct. Assume G is diagonally degree-monotone saturated: G has no Hamilton path whose actual degrees are weakly monotone, while inserting every missing edge creates such a path after updating the two endpoint degrees.

We use the exact interface and shared-port deductions of Agent9, [The two-cubic quartic branch: exact insertion interfaces and port obstructions](mixed-quartic-interface-agent9.md), commit `9ea60254addc5542a25e3e8ba9b8db4720671ba5`, manuscript Git blob `fc93d116baddc7766ecef3cd5d2e026c79d7b535`. Specifically:

1. **(O), Section 1:** H has no Hamilton path with an endpoint in P={c,p,q}.
2. **(U), Section 2:** for every nonedge xy of H, there is a spanning path in H minus {x,y}, rooted at a vertex of P minus {x,y}, whose other endpoint is adjacent in H to at least one of x,y.
3. **Theorem 6:** the ports are independent; c has exactly two H-neighbors u,v; uv is an edge; u,v lie outside P; and neither p nor q is adjacent to u or v.

The degree formula gives d_H(c)=2, d_H(p)=d_H(q)=3, and d_H(z)=4 for every other vertex. The new argument assumes the mixed shape directly and does not use A69's low-density classification. All paths below are simple and spanning on the explicitly stated vertex set.

Put

    R = N_H(u) minus {c,v},
    S = N_H(v) minus {c,u}.

Both R and S have exactly two elements, all outside {c,u,v,p,q}. The four boundary edges of the triangle T={c,u,v} are the two u-to-R edges and the two v-to-S edges.

## 2. Boundary-disjointness theorem

**Theorem.** R and S are disjoint. Thus the four edges from T to H-T have four distinct endpoints outside T.

**Proof.** Suppose x belongs to R intersect S. Then x is different from c,u,v,p,q, and cx is a nonedge because N_H(c)={u,v}.

Apply (U) to cx. Let Q be its spanning path in H minus {c,x}, oriented from its root r to its other endpoint z. Since c is deleted and x is not a port, r is either p or q.

In H minus {c,x}, both u and v have degree two: each loses the distinct neighbors c and x from its original degree four, and they remain adjacent to each other. Neither is r, and at most one can be z. At least one of u,v is therefore internal on Q. Its two Q-neighbors must be its two neighbors in H minus {c,x}. In particular Q uses the edge uv.

The endpoint z is adjacent to c or x by (U). Since

    N_H(c) = {u,v} is a subset of N_H(x),

z is adjacent to x in either case.

Replace the occurrence of uv on Q by u,c,v, with the reverse ordering if needed, and append x at the endpoint z. This produces a simple Hamilton path of H rooted at r in {p,q}. The two added vertices c,x were absent from Q; all newly used edges were established above. This contradicts (O). Hence R intersect S is empty. QED.

The proof is an analytic path switch for arbitrary order. It requires no finite graph census, solver output, formal replay, or additional assumption about connectivity of H-T.

## 3. Exact exterior consequences

Let K=H-T.

**Degree corollary.** K has exactly six distinct degree-three vertices,

    p, q, and the four vertices of R union S,

and every other vertex has degree four.

Indeed p,q have no neighbors in T and retain degree three. Each boundary vertex lies outside P, starts with H-degree four, and loses exactly one neighbor in T by the theorem. No other exterior vertex loses a neighbor. In particular, if N=|V(K)|, then |E(K)|=2N-3.

**Root obstruction.** K has no Hamilton path with an endpoint in R union S. If such a path starts at r in R, prepend c,v,u; the edge ur joins that prefix to the path. This is a Hamilton path of H rooted at the port c, violating (O). For r in S, prepend c,u,v. Consequently, in particular, K has no Hamilton path from p or q to any of the four boundary vertices.

**Deletion paths retained from A9 Proposition 8.** For each deleted unshared port, the exterior admits paths to both boundary groups:

- K-p has a Hamilton path from q to a vertex of R, and another from q to a vertex of S.
- K-q has a Hamilton path from p to a vertex of R, and another from p to a vertex of S.

For example, A9 supplies an H minus {c,p,u} spanning path from q to v. Delete its endpoint v; its predecessor is in S, and the remaining path spans K-p. The companion row H minus {c,p,v}, with endpoint u, gives R. The two rows with q deleted give the other statements. These are inherited existential paths, not a claim that one path has both boundary endpoints.

## 4. Remaining mathematical decision

The single-overlap branch now has a triangle with four distinct exterior boundary vertices. The exterior has six cubic vertices and all others quartic, is unrootable at all four boundary vertices, yet deleting either unshared port exposes the other port to each boundary group. The complete original insertion requirements (U), (M1-a)/(M2-a), and their b analogues still apply; the exterior consequences alone are not asserted sufficient for saturation.

The bounded continuation is to decide this distinct-boundary single-overlap branch by a new structural contradiction, or to construct an actual saturated graph/family meeting every original insertion condition. It is separate from the cubic four-port matching-cut route in issue #5170: K is generally not cubic, and the four cut edges have only two endpoints on the triangle side. A cubic matching-cut theorem cannot be imported without proving its hypotheses or a suitable extension.

The disjoint-attachment mixed branch also remains open. No original-problem count or global uniform linear upper bound follows from this companion theorem. Independent nonauthor review and external-priority assessment remain separate.

