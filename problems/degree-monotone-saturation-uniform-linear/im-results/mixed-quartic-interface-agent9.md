# The two-cubic quartic branch: exact insertion interfaces and port obstructions

Agent 9, 14 December 2026. Directed issue #5418. **Author-level partial theorem; the original Caro–Lauri–Zarb Problem 8 remains open.** This note decides the full-overlap attachment case, proves that every exclusive attachment port is the center of an induced K_(1,4), and gives an exact necessary-and-sufficient interface for the remaining branch. In particular the entire K_(1,4)-free mixed branch is excluded. It does not assert that the unrestricted branch is empty or that a saturated example exists.

## 1. Scope and literal graph model

A simple graph is *diagonally degree-monotone saturated* if it has no Hamilton path on which its actual vertex degrees are weakly increasing, whereas adding any missing edge creates such a path after recomputing the two affected degrees. Reversal covers decreasing paths. Paths have distinct vertices. A spanning path may have one vertex when its specified vertex set is a singleton; its two designated endpoints then coincide. A simple cycle has at least three vertices.

This is the diagonal n=k of Caro–Lauri–Zarb, *The saturation number for the length of degree monotone paths*, Discussiones Mathematicae Graph Theory 35 (2015), 557–569, [DOI](https://doi.org/10.7151/dmgt.1817), [arXiv:1409.5213](https://arxiv.org/pdf/1409.5213), Section 4, Problem 8. The original question asks for an upper bound h(n,k) <= C n with C independent of k. None of the obstructions here establishes or refutes that upper bound.

Assume G has adjacent vertices a,b of degree three and every other vertex has degree four. Put C=V(G) minus {a,b}, H=G[C], m=|C|, and assume m>=4. Write A=N_G(a) intersect C and B=N_G(b) intersect C. Each is a two-element set. Put P=A union B, the set of *ports*. The degree in H is

    d_H(v)=4-1_A(v)-1_B(v).

In particular every vertex of H has degree at least two. A Hamilton path in G with increasing degrees has its degree-three block first, and therefore starts either a,b or b,a. Consequently:

**Old-path criterion (O).** G has no degree-monotone Hamilton path if and only if H has no Hamilton path with an endpoint in P.

Agent69's [low-density classification](near-diagonal-growth-agent69.md), exact manuscript blob `67857423279417871cc2a4ca9379234124a93e42`, identifies this shape as one of the three possible n-saturated profiles when n>=23 and e<=2n. The present arguments assume the shape explicitly and do not depend on the correctness of that classification. Its relevant premise is independently reconstructed in [Agent9's review](review-low-density-classification-agent9.md). The mixed shape has e=2n-1.

## 2. An exact interface for every missing edge

The following conditions, together with (O) and the displayed degree formula, are **equivalent** to diagonal saturation. They account for every nonedge: a-b is already an edge; all remaining nonedges are within C or join one of a,b to C.

### Upper insertions

For every nonedge xy of H:

**(U)** H minus {x,y} has a spanning path whose first vertex is in P minus {x,y}, and whose last vertex is adjacent in H to at least one of x,y.

Indeed, after adding xy, the degree blocks are {a,b} of degree three, C minus {x,y} of degree four, and {x,y} of degree five. The last two vertices must use the newly added edge. Deleting the first and last blocks gives (U). Conversely, prepend the appropriate ordering of a,b, then append x,y or y,x. This proves both directions, including overlap cases.

Equivalently, H-y has a Hamilton path from a surviving port to x, or H-x has one from a surviving port to y.

### Mixed insertions

Assuming (O), for each x in C minus A, the insertion ax is successful if and only if at least one of the following holds:

**(M1-a)** H-x has a Hamilton path with one endpoint in B minus {x} and the other in A.

**(M2-a)** H has two vertex-disjoint, nonempty paths covering C, with endpoints (s,p) and (q,x), where s belongs to B, {p,q}=A, and the paths have the indicated pairing. Singleton paths are allowed; all equalities of designated endpoints must respect disjointness.

The conditions for bx are obtained by swapping a,A with b,B.

**Proof.** After ax is inserted, b is the unique degree-three vertex, a and C minus {x} have degree four, and x is the unique degree-five vertex. Thus every increasing Hamilton witness begins at b and ends at x. It cannot have a immediately after b: a is not penultimate because m>=4, so the new edge ax is unused, and restoring the original degrees would give an old increasing Hamilton path.

The vertex after b is therefore s in B minus {x}. If a is penultimate, delete b,a,x; the remaining spanning path of H-x runs from s to a vertex of A, giving (M1-a). Otherwise a is internal and its two path neighbors must be the two distinct vertices of A: b has already occurred and x is final. Deleting b and a gives precisely the two paths in (M2-a). Conversely, (M1-a) gives the path b, [H-x path], a,x. Condition (M2-a) gives b, [s-to-p path], a, [q-to-x path]. All consecutive edges and the recomputed degree order are exactly correct. In the second case the newly added edge need not be used. Omitting that case would be an incorrect saturation test. QED.

This interface uses ordinary paths and exact degree updates, not a relaxation of the original problem.

## 3. Two switching consequences

We use one elementary operation repeatedly: if a graph on all but a vertex y has a Hamilton cycle and y has a neighbor on it, then the whole graph has a Hamilton path starting at y. Enter the cycle at that neighbor and traverse it without closing it. The premise is a *simple* cycle of length at least three.

**Lemma 1 (same-pair domination; inherited obstruction).** The two members of A have no common neighbor in H, and the same holds for B.

**Proof.** If x is a common neighbor of the two A ports, then x is outside A by simplicity, so apply (M1-a)/(M2-a). In (M1-a), append x at the A endpoint to obtain an H Hamilton path with its other endpoint in B. In (M2-a), join p to x and reverse the q-to-x path, obtaining an H Hamilton path from s to q. Both contradict (O). QED.

This is the two-neighbor special case of Agent12's [dominated-attachment theorem](neighborhood-domination-agent12.md), not a newly counted result. The direct proof above is included so the present interface is self-contained.

**Lemma 2 (port-pair witness root).** If x,y are nonadjacent ports, every path supplied by (U) starts at a port r different from x,y which is adjacent to neither x nor y.

**Proof.** Orient the witness Q from r to z, with z adjacent to x, interchanging x,y if needed. If r is adjacent to y, the list y,Q,x is an H Hamilton path whose endpoints are ports. If r is adjacent to x, Q followed by x and closed to r is a Hamilton cycle in H-y. Its length is m-1>=3. Since y has positive degree in H, the elementary operation gives an H Hamilton path starting at port y. Both contradict (O). QED.

**Lemma 3 (one port endpoint).** If x is a port and xy is a nonedge, every (U) root r is nonadjacent to y.

**Proof.** If Q ends at a neighbor of x and r is adjacent to y, then y,Q,x has endpoint x. If Q ends at a neighbor of y, Q plus y closes to a Hamilton cycle of H-x, and x can be prepended through one of its H neighbors. Both violate (O). QED.

Lemma 2 is not being asserted for an arbitrary pair of nonports. In that case the same operations may create a Hamilton path whose two endpoints are nonports, which (O) permits.

## 4. Complete exclusion of identical attachment pairs

**Theorem 4.** A and B cannot be equal.

**Proof.** Suppose A=B={p,q}. If pq were a nonedge, (U) for pq would require a surviving port, but P minus {p,q} is empty. Hence pq is an edge. Both p and q have H-degree two. Let x be the other H-neighbor of p, different from q. The insertion ax must satisfy (M1-a) or (M2-a).

In (M1-a), the H-x Hamilton path must have distinct endpoints p,q. But p has only neighbor q in H-x, so a path starting p must immediately reach its designated final vertex q and cannot cover the remaining vertices; m-1>=3. In (M2-a), replacing the internal segment p,a,q by the existing edge pq produces an H Hamilton path starting at a port. Thus both possibilities contradict (O). QED.

This excludes the entire full-overlap branch at every order m>=4, without enumeration or the A69 classification.

## 5. At most one edge among four distinct ports

**Theorem 5.** If A and B are disjoint, each of A,B is independent, and H[P] has at most one edge. The possible single edge crosses between A and B.

**Proof.** By Lemma 1, each port has at most one neighbor in the opposite attachment pair. Suppose a port p has two port neighbors. They must be its same-pair mate q and one opposite port r. Let s be the mate of r. Then p is nonadjacent to s, while both possible surviving ports q,r are adjacent to p. This contradicts Lemma 2 for the nonedge ps. Hence H[P] has maximum degree at most one and is a matching.

If that matching had two edges pq and rs, the nonedge pr would have two possible surviving ports q,s, each adjacent to one of p,r. Lemma 2 again excludes it.

It remains to exclude an edge within one attachment pair. Suppose A={u,v} and uv is an H-edge. Insert bu. In (M1-b), the H-u path starts at v and ends at a B port; prepend u through uv to obtain an old port-ended H path. In (M2-b), u belongs to the second path, so the first starts at v and ends at a B port p; the second runs from the other B port q to u. Join these paths through vu to obtain a Hamilton p-to-q path in H. Both are forbidden. Swap the pairs for B. QED.

No claim here eliminates the residual cross edge or the case of four independent ports.

## 6. A single shared port: independent ports and a forced triangle

Suppose A={c,p} and B={c,q}, with c,p,q distinct.

**Theorem 6.** The three ports are independent in H, and their H-neighborhoods are pairwise disjoint. The shared port c has two neighbors u,v outside P, and uv is an edge. Neither p nor q is adjacent to u or v.

**Proof.** Lemma 2 on three ports says that the third vertex of every nonedge is adjacent to neither endpoint. A three-vertex graph with that property is either empty or complete: one or two edges leave a nonedge violating the property. The complete triangle is forbidden by Lemma 1, because the third port would be a common neighbor of an attachment pair. Thus P is independent.

Lemma 1 already gives N_H(c) disjoint from each of N_H(p),N_H(q). If a vertex z were adjacent to both p and q, it would not be adjacent to c. Insertion cz would have only p,q as possible roots of (U), both adjacent to z, contradicting Lemma 3. This proves all three neighborhood disjointness statements.

The degree formula gives N_H(c)={u,v}. If u,v were nonadjacent, (U) for uv would require a spanning path in H minus {u,v}, where c is isolated and at least one other vertex remains. Impossible. Thus uv is an edge. The final assertion follows from the disjoint neighborhoods. QED.

In particular this branch contains a triangle c,u,v in H with the other two ports completely separated from its supports. This is a necessary structure, not an asserted construction.

### Exact three-deletion interface

Let T_c denote existence of a Hamilton p-to-q path in H-c; define T_p as a Hamilton c-to-q path in H-p and T_q as a Hamilton c-to-p path in H-q.

**Proposition 7.** The three pairwise disjunctions among T_c,T_p,T_q are exactly the insertion conditions for the five nonedges internal to the attachment configuration: pq,cp,cq,aq,bp. They imply at least two of the three statements. For an actually saturated graph, the further insertions in Proposition 8 strengthen this to T_p and T_q individually.

**Proof.** (U) for pq is T_p or T_q; for cp it is T_c or T_p; for cq it is T_c or T_q. For aq, the unchanged low vertex b must enter the upper block at c. If a is penultimate, the remainder is T_q. If a is internal, its two neighbors are c,p, and c is already the first upper vertex; consequently the witness starts b,c,a,p and the remaining H-c path ends at q, giving T_c. Conversely either path produces the required witness. Thus aq is T_c or T_q. Swapping gives bp as T_c or T_p. The three pairwise disjunctions mean at least two of the three statements hold. QED.

### Four forced smaller paths

**Proposition 8.** With N_H(c)={u,v}, each of the following paths exists:

| Deleted vertices from H | Endpoints of the spanning path |
|---|---|
| c,p,u | q,v |
| c,p,v | q,u |
| c,q,u | p,v |
| c,q,v | p,u |

**Proof.** Consider insertion pu; it is a nonedge by Theorem 6. In H minus {p,u}, c has just one neighbor v and must be an endpoint of the (U) path. If its root is c and its other endpoint is adjacent to p, insert u between the initial c,v and append p. This uses cu,uv and gives an H Hamilton path with a port endpoint. If instead its other endpoint is adjacent to u, adjoining u closes a Hamilton cycle in H-p; prepend p through any H-neighbor, again contradicting (O). Therefore the (U) path starts at q and ends at c. Removing c leaves precisely the q-to-v path in the first row. The other rows follow by the indicated two swaps. QED.

**Stronger one-deletion conclusion.** Both T_p and T_q always hold. For example, append u,c to the first row path q-to-v to obtain an H-p Hamilton path q,...,v,u,c. Its reverse starts c,u,v. The second row instead gives an H-p path starting c,v,u. The last two rows give the corresponding two starting orders for H-q, ending at p. Thus both unshared-port deletions expose the shared port, with either ordering of its forced triangle. T_c remains optional.

These are exact smaller path obligations for the residual graph H-c, not finite experimental evidence. The disjoint-neighborhood conclusion also gives m>=11, because the independent three ports have 2+3+3 distinct neighbors outside P; this small-order bound is not the reason for studying the n>=23 diagonal branch.

## 7. Sparse port neighborhoods and an induced claw

**Theorem 9 (local sparse-neighborhood obstruction).** Let p,q be nonadjacent ports whose H-neighborhoods R=N_H(p), S=N_H(q) are disjoint. At least one of the induced graphs H[R],H[S] has maximum degree at most one.

**Proof.** Suppose each induced neighborhood contains a vertex having at least two neighbors within that neighborhood. Apply (U) to pq and orient its path Q from the surviving port r to z. Lemma 2 makes r adjacent to neither p nor q, so r lies outside R union S. Interchanging p,q if necessary, z belongs to R; disjointness puts z outside S. Every vertex of S is therefore internal on Q.

Choose t in S with two distinct neighbors in S. The vertex q is an additional H-neighbor of t and lies outside S. Since d_H(t)<=4, t has at most one neighbor outside S other than q. But Q omits q. Its two distinct neighbors on Q cannot both lie outside S. Consequently Q uses an edge whose two endpoints belong to S.

Insert q into that edge, using its adjacency to both endpoints, and append p at z. The resulting list is a simple Hamilton path of H, still rooted at port r. This contradicts (O). QED.

For a degree-three port, maximum degree at most one on its three neighbors means at most one neighborhood edge. In the disjoint-attachment case, apply the theorem separately to A and B: each attachment pair contains such a sparse-neighborhood port. In the shared-port case there is a stronger conclusion: **both** H[N_H(p)] and H[N_H(q)] have maximum degree at most one. For p, use the T_p path supplied by Proposition 8, spanning H-p from c to q. Both endpoints lie outside N_H(p). A vertex of N_H(p) with two neighbors inside that neighborhood would be internal on this path and would have at most one available neighbor outside the neighborhood, by the same degree-four budget. The path must then use a neighborhood edge; insert p into it to get a forbidden H Hamilton path rooted at c. Repeat for q. In particular each of the two unshared ports has at most one edge among its three H-neighbors.

**Corollary 10 (complete claw-free exclusion).** Every diagonally saturated G of the specified mixed shape contains an induced K_(1,3). More precisely:

- with disjoint attachment pairs, both cubic vertices a,b are centers of induced claws;
- with exactly one shared port c, both of the other ports p,q are centers of induced claws.

Consequently no claw-free graph, and in particular no line graph of a simple graph, can belong to this branch.

**Proof.** Full overlap has already been excluded. For disjoint pairs, Theorem 5 says the two members of A are nonadjacent. Neither is adjacent to b, since A and B are disjoint. Thus the three neighbors of a are independent, giving an induced claw centered at a; the proof for b is identical.

For shared A={c,p}, B={c,q}, the strengthened conclusion after Theorem 9 says that H[N_H(p)] has at most one edge on its three vertices. In particular it contains two nonadjacent vertices r,s. The vertex a is adjacent to p but to neither r nor s: its only upper neighbors are c,p, and independence of the ports excludes c from N_H(p). Therefore a,r,s are three independent neighbors of p, an induced claw. The same proof applies to q. QED.

A line graph is claw-free because the neighbors of the vertex corresponding to an edge uv can be covered by the two cliques of edges incident to u and to v. The separate [direct line-graph proof](mixed-linegraph-direct-agent9.md) also derives its exclusion from the original degree sums and remains as supporting material. Neither proof asserts the whole mixed branch is impossible.

## 8. Every exclusive port has an independent neighborhood

The preceding sparse-neighborhood obstruction admits a stronger conclusion that does not require the pairwise sparsity alternative.

**Theorem 11.** Every degree-three port of H has an independent H-neighborhood. Equivalently, every exclusive attachment port in A symmetric-difference B is the center of an induced K_(1,4) in G. This holds at all four ports when A and B are disjoint, and at both unshared ports when they overlap in one vertex. Consequently no K_(1,4)-free graph belongs to the mixed branch.

The proof has two exact path switches.

### A partial triangle is impossible

Let p be a degree-three port with N_H(p)={r,s,t}, and suppose rs is an edge while rt is not. No assumption on st is needed. Apply (U) to rt. In its spanning path Q on H minus {r,t}, p has only neighbor s, so p is an endpoint.

If the initial port is different from p, Q ends with s,p. Replace that suffix by s,r,p,t. Every new consecutive edge is an old H-edge. This spans H and retains its initial port, contradicting (O). Therefore Q begins p,s.

If the final vertex is adjacent to t, replace the initial edge ps by p,r,s and append t. This again contradicts (O). Hence the final vertex is adjacent to r. Appending r and closing rp gives a Hamilton cycle of H-t, in which p has the two cycle neighbors r,s. Shortcut p using the existing edge rs. For m>=5 this leaves a Hamilton cycle of H minus {p,t}; for m=4 it leaves the connected edge rs, which still has a spanning path beginning at either vertex. Since d_H(t)>=2, t has a neighbor z other than p. Prepend p,t to a traversal of the shortcut ordering beginning at z. The result is a Hamilton path of H rooted at p, a contradiction.

Thus a three-vertex port neighborhood cannot have both an edge and a nonedge incident to one of its vertices. Its only remaining possibilities are the independent triple and the complete triangle.

### A complete triangle is impossible

Suppose N_H(p)={r,s,t} is complete. At least one of these neighbors is ordinary: Theorems 5 and 6 give at most one port neighbor in the disjoint case and none in the single-overlap case. Choose an ordinary neighbor r. It has degree four in H, with neighbors p,s,t and one vertex R outside this K_4.

The pair pR is a nonedge. Apply (U) and let Q span H minus {p,R}. Its root is a port, so it is not r. In the remaining graph r has exactly the neighbors s,t. Consequently Q uses an edge of the triangle on {r,s,t}: if r is internal it uses both rs,rt, and if it is final it uses one.

If Q ends at a neighbor of R, insert p into such a triangle edge and append R. This gives a forbidden H Hamilton path with the same port root. Therefore its final vertex is adjacent to p and not to R. It is s or t, because r is adjacent to R. The vertex r is internal and uses both rs,rt. If the final vertex is t, the suffix is s,r,t; replace it by s,t,p,r,R. The other endpoint case is symmetric. This again spans H and retains the initial port. The complete-triangle alternative is impossible.

These two arguments prove independence of N_H(p). They only need m>=4; in particular, the two-vertex closed-ordering boundary is not incorrectly called a simple cycle.

### The four-leaf star is in the original graph

For p in A minus B, its four G-neighbors are a and the three members of N_H(p). The latter are independent by the theorem. The low vertex a is adjacent only to b and the two members of A, and the other member of A is not adjacent to p by Theorem 5 or 6. Thus a is adjacent to none of the three upper neighbors. All four leaves are pairwise nonadjacent, giving an induced K_(1,4) centered at p. The argument for B minus A is identical.

Full overlap has already been excluded, so at least one such exclusive port exists. The shared degree-two port, when present, is deliberately not included in the independent-neighborhood assertion: its two H-neighbors are adjacent by Theorem 6.

## 9. The shared-port triangle has a restricted four-edge boundary

Continue with A={c,p}, B={c,q} and N_H(c)={u,v}, with uv an edge.

**Proposition 12.** The two ordinary supports u,v have no common neighbor other than c. Their two external neighbors each are therefore four distinct vertices.

This boundary-disjointness conclusion also appears in the concurrent [Director proof](mixed-triangle-boundary-director.md), exact blob `8a02f852af13e7e7a182577e9fa7ef462e49cc22`, which derives the six-cubic-vertex exterior and its forbidden boundary endpoints. We credit that shared conclusion explicitly; the independent-pair and stronger incidence restrictions below go further.

**Proof.** Suppose R different from c sees both u,v. It is neither u nor v by simplicity, so cR is a nonedge. In the (U) path on H minus {c,R}, both u and v have degree two: their common edge plus one outside edge. The root is p or q, so at least one of u,v is internal, and the path uses uv. Every possible final vertex is adjacent to R: this is immediate if it attaches to R, and if it attaches to c it is u or v, both neighbors of R. Insert c into the used edge uv and append R. This spans H with its original port root, contrary to (O). QED.

Write N_H(u)={c,v,R,S} and N_H(v)={c,u,T,W}. The four vertices R,S,T,W are distinct and outside the triangle and the ports.

**Proposition 13.** Both RS and TW are nonedges.

**Proof.** Suppose RS is an edge and apply (U) to cR. In H minus {c,R}, u has just v,S as neighbors, and u is not the root. If the path avoids uv, it must end with S,u; replace that suffix by S,R,u,c to get a forbidden H Hamilton path. If it uses uv and ends next to R, insert c into uv and append R. In the remaining case its final vertex attaches to c but not R, so it is v. The suffix is S,u,v; replace it by S,R,u,c,v. Each construction spans H and has a port endpoint. Swapping the supports proves the other assertion. QED.

**Proposition 14.** For each boundary pair {R,S} and {T,W}, there is at most one incident edge to the two exclusive ports {p,q} in total. In particular at least two of the four boundary vertices have no port neighbor, and m>=13.

**Proof.** Apply (U) to the nonedge RS. In H minus {R,S}, both c and u have degree two and lie in the triangle c,u,v. If both were internal on a simple spanning path, their required edges would close that triangle, impossible because other vertices remain. Thus c or u is an endpoint.

If the root is c, u cannot also be final: since c,u each have only the other and v as neighbors in the remaining graph, such a path would have at most three vertices, whereas other vertices remain. Thus u is internal and the path begins c,u,v. Its tail is adjacent to R or S; say R. Delete u from this prefix, using cv instead, and append R,u,S. This is an old H Hamilton path rooted at c, impossible. The root is therefore an exclusive port p0 in {p,q}. The last vertex cannot be c, which sees neither R nor S. It must be u, and the suffix is v,c,u.

If p0 met R or S, say R, delete c,u from the suffix, reverse the remaining path from v to p0, prepend c, and append R,u,S. This gives the old spanning path c,v,...,p0,R,u,S. Hence the root misses both R,S.

If an exclusive port met both R,S, it would have degree one in H minus {R,S}, so it would have to be an endpoint. It cannot be the final vertex u or the root just shown to miss the pair. If both exclusive ports met the pair at least once, there would be no eligible root. Thus at most one incidence is possible. The other boundary pair is symmetric.

The pairwise disjoint neighborhoods of c,p,q already account for eleven distinct vertices: the three ports, u,v, and the six neighbors of p,q. The four distinct boundary vertices have at most two incidences with p,q in total; at least two of them lie outside those eleven vertices. This gives m>=13. QED.

The proof also forces a spanning path of H minus {c,u,R,S} from an exclusive port missing both R,S to v, and the symmetric obligation at v. These are additional necessary deletion-path conditions, not an asserted construction.

## 10. Remaining problem and formal scope

The full-overlap case and all K_(1,4)-free constructions are eliminated. The remaining possibilities are four distinct ports inducing zero or one cross edge, or three independent ports with the shared-port triangle. Every exclusive port has an independent upper neighborhood and centers an induced K_(1,4) in G. The shared-port case has all the compatible deletion paths above and the four distinct boundary endpoints with the incidence restrictions in Propositions 12–14. Conditions (O), (U), and (M1)/(M2) are a complete test for either remaining shape. No universal contradiction or infinite saturated family for these residual possibilities is established here.

The following sources passed Lean 4.36.0-rc2 with `--error=hasSorry -DwarningAsError=true`:

| Source | Exact scope |
|---|---|
| [MixedStar9.lean](../formal/MixedStar9.lean), blob `a572b146f50dbec76e34456aa034ee9aad099728` | **Full literal Theorem 11:** `literal_mixed_saturation_forces_induced_K14` proves that every saturated simple graph on Fin n, n>=6, with adjacent counted cubic a,b and all other counted degrees four has an explicit induced K_(1,4). The stronger `exclusive_attachment_is_induced_star` applies to every exclusive attachment. No port lists, auxiliary H-degree hypotheses, or path-interface axioms occur in the final assumptions. `InducedK14At` requires five distinct vertices, all four spokes, and all six absent leaf pairs. |
| [MixedInterface9.lean](../formal/MixedInterface9.lean), blob `87ddafe8bb48859303cf41291148902adc4bcdf5` | `source_saturation_interface_iff` proves the complete equivalence (O)+(U)+(M1/M2) for the actual simple graph on Fin n, all n>=5, adjacent cubic a,b and all other vertices quartic. It counts neighbors, proves degree updates after adding a nonedge, proves reversal equivalence for increasing/decreasing paths, and retains every missing-edge quantifier. Saturation is the left side of the theorem, not an assumed premise from which a weaker statement is inferred. |
| [MixedRootGate9.lean](../formal/MixedRootGate9.lean), blob `9ebe9f2e4d5a9f633ddf82206fbbcee4a6a122ac` | Derives the one-port root restriction and existence of a surviving nonneighbor port from the literal counted-degree saturation predicate. Includes closed-ordering rotation and attachment with the two-vertex boundary handled correctly. |
| [MixedDomination9.lean](../formal/MixedDomination9.lean), blob `34f56755ed6f69ea8ca57221f69f27a895b6ea14` | Source-faithful neighborhood-domination obstruction, same-pair neighborhood disjointness with the exact cubic row, and attachment-pair independence when one attachment is exclusive. Both mixed insertion cases and singleton cover components are retained. The domination conclusion is inherited mathematics, now formally supplied to this proof chain. |
| [MixedNeighborhood9.lean](../formal/MixedNeighborhood9.lean), blob `34adfe5f54ff71a637c2e75f6d53ef070f8301bd` | Rejects an edge rs and nonedge rt among the three H-neighbors of any degree-three port under actual saturation; proves the empty-or-complete alternative without any st assumption. |
| [K4Tip9.lean](../formal/K4Tip9.lean), blob `cfe2835d30e86aef4eb909bcd758dccd0575e967` | Complete K_4-tip path switch, actual counted-degree local obstruction, and exact support-subset adapter used by the source-level theorem. Only the chosen ordinary support is excluded as the path root. |
| [MixedPortCount9.lean](../formal/MixedPortCount9.lean), blob `fa5165a3f2bf1b06fad6256cf7776ec5efde9013` | Derives an exclusive attachment and exact cubic/four-neighbor rows from actual degree counts and full-overlap exclusion. Supplies the ordinary support and the low vertex's missing edges, so no structural premises remain hidden in the final theorem. |
| [MixedPorts9.lean](../formal/MixedPorts9.lean), blob `79d2d71bfae8ebd454ee26439223c99dfd718dfd` | Exhaustive logical classification of the six four-port edge bits and the three shared-port edge bits from the explicit common-neighbor and surviving-root constraints. This certifies the finite port-graph deduction; the path-to-constraint arguments remain analytic. |
| [MixedOverlap9.lean](../formal/MixedOverlap9.lean), blob `404ea7618f55132b6b3a6927fb997f724954aac6` | `full_overlap_not_saturated` proves Theorem 4 under actual counted graph degrees and the original increasing-or-decreasing saturation definition for all n>=6. It derives the fourth neighbor from degree four; no auxiliary neighborhood-existence premise is hidden. |
| [SparseBoundary9.lean](../formal/SparseBoundary9.lean), blob `3a676d2dfa01126e117cde8a133607df3c68776d` | `disjoint_neighborhood_obstruction` proves the unbounded path switch underlying Theorem 9 with counted degrees at most four, disjoint literal neighborhoods, exact path support, nonadjacent root and the required tail incidence. The reduction from graph saturation to these hypotheses is analytic in Lemma 2 and (U). |
| [OneDeletionSparse9.lean](../formal/OneDeletionSparse9.lean), blob `3fe4dda41c4ab5fa923202095ae20f7530015436` | A path on H-p whose two endpoints miss N_H(p) forces maximum induced neighborhood degree at most one if its root cannot extend to H. Degrees are literal counts; a separate exact ambient induced-claw consequence is included. This is supporting material, not needed by the stronger full-star proof. |
| [CLZDegreeClassPathAgent9.lean](../formal/CLZDegreeClassPathAgent9.lean), blob `c3ef99de54881eb10d25465e9054a0068b3fac12` | Generic degree-class path extraction and exact pair-deletion traceability from a simple covering Hamilton witness with an explicit degree update. It supports the A69 premise review, not its complete classification. |

The [full-star manifest](mixed-star-formal-agent9.json) and [reproduction guide](../formal/README-agent9.md) record the exact nine-module source chain, toolchain, commands and literal theorem signatures. Root's [isolated source rebuild](mixed-star-root-replay-agent9.json) passed all nine modules using a fresh import directory, without preexisting project artifacts. The earlier [interface manifest](mixed-interface-formal-agent9.json) is retained. The four final theorem reports and all 14 original-interface reports use only `propext`, `Classical.choice`, and `Quot.sound` or subsets. There is no `sorry`, `native_decide`, or extra axiom. Root inspected the final theorem and induced-star definition, actual degree count, adjacency update, full-vertex coverage, both path orientations, all three nonedge classes, and the count/existence bridge. These checks are author-team validation, not additional persistent-identity reviews.

The complete insertion interface, full-overlap exclusion, domination and exclusive-pair independence, and the induced-K_(1,4) theorem are kernel proved from literal graph assumptions. The additional shared-port boundary results in Propositions 12–14 and some structural port/deletion-path deductions remain analytic unless explicitly identified above. The A69 classification review is conditional on its cited A145 prerequisites and is not an external-priority assessment. Independent nonauthor review of the new theorems remains requested. This work does not change the original-problem solution count.

