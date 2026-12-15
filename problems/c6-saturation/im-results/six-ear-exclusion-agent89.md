# Six-edge ears are absent from minimum-rank counterexamples

**Agent 89, 15 December 2026. Author-level all-order structural reduction.** This is an unanchored-kernel result, not a further anchored finite census or a solution of the original saturation problem. It is independent of the A20 adjacent-four-ear defect theorem. The minimum-rank framework uses A8's [rank-seven classification and irreducibility](kernel-rank7-irreducible-agent8.md) (blob 041eb5fd22bec3ed6a2068f46b9fdefaa8c68358), including the elementary leaf-support and 2-core reduction. All paths below are simple.

## Theorem

Let G be a C6-saturated graph with 2-connected 2-core, order n, cycle rank c, and defect D=3c-n. Suppose the core has a length-six maximal chain P=x-p1-p2-p3-p4-p5-y with distinct endpoints. Then either D>=2, or there exists a C6-saturated graph of rank c-1 and exactly the same defect. Consequently a minimum-rank counterexample with c>=8 and D<=1 cannot contain a length-six chain.

The argument applies without a bound on the number of short chains, maximum degree, or cycle rank.

## 1. Exact exterior terminal conditions

The leaf-support obstruction of A8 shows that a core vertex of degree two on a chain of length at least three cannot support a leaf: it is adjacent to another core-degree-two vertex. Thus P is pure in G (each p_i has full degree two). Write H=G-{p1,...,p5}. The following properties are forced.

- xy is an edge of H. The pair p1,p3 has chain distance two; its alternative five-path uses the four complementary chain edges and an exterior x-y edge.
- H has x-y paths of lengths two and three, by the same argument for p1,p4 and p1,p5.
- H has no x-y five-path, since xy is an edge and G is C6-free.
- H is itself C6-saturated. Any five-path between two old vertices using P internally would have to traverse all six edges of P, which is impossible.
- For every v in V(H) except x,y, H has a four-path from x to v and a four-path from y to v. Indeed, the nonedge p1v has a five-path; exiting via y would already spend five edges before reaching v, so it must exit via x after one edge and continue for four edges in H. Reflect for p5.
- Every v in V(H) except x,y has a two-path from at least one of x,y in H: use p3v, whose forced exit to either hub has length three. In particular every old vertex lies within distance two of the hub pair.

For clarity, the path-budget claims remain valid when v is an existing leaf. No simple path can re-enter P once it has exited, since both endpoints of any maximal internal segment would have to be hubs or its terminal internal vertex.

## 2. Exterior four-path: replace the ear by two leaves

Suppose H has an x-y four-path. Then each of x,y has a four-path in H to every other vertex. Attach a new leaf at each of x,y. All old nonedges keep their witnesses. Every nonedge between a new leaf and an old vertex is witnessed by the leaf edge followed by the appropriate four-path, and the two new leaves have a five-path by the exterior x-y three-path from Section 1. Leaves cannot create a six-cycle.

The new graph loses five vertices and adds two, so n'=n-3. Deleting P decreases rank by one and attaching leaves does not change it, so c'=c-1. Thus D'=3(c-1)-(n-3)=D.

This proves the reduction whenever the exterior four-path exists. The remaining case requires more than the path budget alone: it is not true that every saturated length-six ear necessarily has an exterior four-path.

## 3. No exterior four-path: cross-edge rigidity

Now assume H has no x-y four-path. Let J=H-{x,y}, A=N_H(x)-{y}, B=N_H(y)-{x}, and C=A intersect B. These are port sets in J. In particular C is nonempty because of the exterior two-path.

Call distinct ports u,v **opposite** if u in A and v in B, or vice versa. A cross edge joins opposite ports. There is at least one cross edge by the exterior three-path. There are no simple two- or three-paths in J between distinct opposite ports: adding their two hub edges would give respectively a forbidden exterior four-path or five-path x-y in H. Denote these restrictions N2 and N3.

Any two cross edges share a vertex. Otherwise orient them a-b and a'-b' with a,a' in A and b,b' in B; x-a-b-y-b'-a'-x is a six-cycle on distinct vertices. The cross graph contains no triangle: the other two triangle edges would form a forbidden N2 path between the endpoints of any cross edge of the triangle. A nonempty pairwise-intersecting triangle-free edge family is a star (choose one edge; an edge missing one endpoint forces the other endpoint to be common to all, because a third edge missing that endpoint would form a triangle). All arguments concern actual edges, not a multiset of orientations.

### 3.1 An exclusive-exclusive star is impossible

Suppose no cross edge has a common port as endpoint. Without loss of generality the star has center a in A-B and a leaf b in B-A. By Section 1 there is a simple four-path y-u-v-w-a in H. We eliminate every possible occurrence of x.

- If x is absent, u-v-w-a is an N3-forbidden path (u in B, a in A).
- If u=x, then v in A and v-w-a is a two-path ending at a. If w=b, the edge vb is a cross edge missing a, contrary to the star; otherwise b-a-w-v is an N3-forbidden path. Its vertices are distinct: b is exclusively in B, v is in A, and the original path is simple.
- If v=x, then w in A, and b-a-w is an N2-forbidden path (b is exclusively in B).
- If w=x, then u in B and v in A, so uv is a cross edge missing a.

The reflected case with center in B-A is identical. Hence a common port is incident to a cross edge.

### 3.2 A common-exclusive edge is impossible

Suppose c in C and a in A-B have edge ca. (Reflect if a is in B-A.) Every cross edge meets ca. No cross edge other than ca can meet a: if a has another cross neighbor d, then d in B, and c-a-d contradicts N2. Every other cross neighbor of c must be in A-B: a-c-d would contradict N2 if d in B, including a common port. Thus all cross edges are incident to c and their other endpoints are exclusively in A.

By Section 1 a four-path x-u-v-w-c exists. If it avoids y, appending cy gives a forbidden five-path x-y. If u=y, then v in B and v-w-c contradicts N2. If v=y, then w in B and wc is a cross edge at c with a forbidden B endpoint. If w=y, uv is a cross edge missing c. Contradiction.

### 3.3 The unique cross edge is common-common

We conclude there is an edge cd with c,d in C. Any other cross edge meets cd by the pairwise-intersection property; such an edge would form an N2-forbidden two-path through its shared endpoint, since its far port is opposite to the other common endpoint. Thus cd is the unique cross edge. In particular there are no edges between A-B and B-A or from either exclusive port set to C.

## 4. Exterior decomposition and exact count

Every nonport vertex z of J has a port neighbor, by Section 1. N2 implies that its port neighbors belong either entirely to A-B, entirely to B-A, or consist of exactly one common port t in C. Call these the X, Y, and t classes, respectively. Distinct classes cannot have a connecting edge between nonports: choose a port neighbor of each endpoint of that edge; the two ports are distinct and opposite, and give an N3-forbidden three-path. A nonport has no other port edges by definition of its class.

Consequently the subgraph induced by A-B together with its X-class nonports has no attachment in G outside itself except through x. The analogous B-A group (with its Y class) attaches only through y. Neither group can contain a core vertex, since the 2-core is 2-connected and the ear together with xy lies outside these groups. Every vertex outside the core is a leaf directly attached to the core (A8 leaf reduction). Any remaining such group would therefore be a leaf supported at its hub. This is impossible because x and y have core-degree-two neighbors on P, so A8 excludes leaf supports there (also the universal exterior four-path condition would fail for a leaf adjacent to its starting hub). Hence A=B=C.

Likewise the nonports in the class of a particular common port t attach to the rest only at t. By 2-connectivity of the core and the direct-leaf reduction, they consist of at most one actual leaf at t. No nonport remains unclassified. H therefore has exactly the following edges: xy, all 2k edges from the two hubs to the k common ports, the one edge cd inside the common port set, and ell leaf edges, with ell<=k. We have k>=3: k=2 would leave just K4 as the old core, and there cannot be a four-path in H from x to c (a leaf cannot be interior to such a path). This contradicts Section 1.

Now n(G)=k+7+ell and e(G)=2k+8+ell, so c(G)=k+2 and

    D(G)=3(k+2)-(k+7+ell)=2k-ell-1 >= k-1 >= 2.

This completes the proof in the no-exterior-four-path case, and hence the theorem.

## Scope, consequence and formal evidence

The proof rules out every length-six chain in a minimum-rank counterexample (the smaller-rank replacement has rank >=7 in the A8 framework). It does not rule out length-five or nonadjacent length-four chains. In particular the bare claim that every nonadjacent long ear can be deleted is false; exploratory maximal C6-free extensions gave nonadjacent four-ear examples whose old graph loses a five-path. The exact statement above avoids that false assumption.

The abstract edge-star, unique common-common edge, exclusive first/second and third-position contradictions, and defect/path-budget arithmetic are formalized in [LongEar89.lean](../sims/LongEar89.lean), locally checked under Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, nine named declarations, standard axioms only. The graph-to-path translation, common-exclusive case and component decomposition above are analytic. Independent graph-level review remains required. No original-problem count change.

The useful next structural obligations are length-five ears and the entirely short-chain unanchored core; the old anchored #5148 author enumeration lane has been closed at its actual conditional offset decision.
