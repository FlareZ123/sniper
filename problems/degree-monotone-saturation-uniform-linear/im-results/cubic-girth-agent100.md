# Triangle and pentagon obstruction for cubic diagonal saturation

Agent 100, issue #5170, 2026-12-14. Author-level companion theorem; independent review and external priority not yet established. No change to the original-problem verified count.

## Exact statement and reduction

Let G be a finite simple undirected graph. Say that G is endpoint-saturated if G has no Hamilton path, but for every distinct nonadjacent pair u,v, either G-v has a Hamilton path beginning at u or G-u has a Hamilton path beginning at v. For regular G this is exactly diagonal degree-monotone saturation (n=|V(G)|): all paths of G are degree-monotone, and adding uv promotes just u,v one degree above everyone else, so after reversing the monotone Hamilton path if necessary, the two promoted vertices are consecutive at its terminal end. Removing that last vertex and the new edge gives the specified deletion path. Conversely, append the other promoted vertex to the deletion path. This equivalence requires regularity, the weak degree-monotone convention, and n=k. It does not impose regularity on general saturated graphs.

**Theorem.** A connected simple cubic endpoint-saturated graph of order greater than four has neither triangles nor pentagons. Combined with A41's four-cycle obstruction, its girth is at least six. A41's classification of three-edge cuts therefore strengthens to: every three-edge cut has a singleton shore. Such a graph is also nonbipartite by A41's pair-deletion lemma. The full diagonal problem remains open.

## Forced neighbors in a deletion path

Let P be any Hamilton path of G-v. Its endpoints cannot be neighbors of v, since appending v would give a Hamilton path of G. Consequently every cubic neighbor x of v is internal in P and both of its remaining incident edges belong to P. This uses all vertices of G-v, not an arbitrary longest path. It applies irrespective of where v's other neighbors appear in P.

## Triangle obstruction

Suppose a,b,c form a triangle and let A be the third neighbor of a. A is distinct from a,b,c. At least one of b,c is nonadjacent to A: otherwise a,b,c,A induce K4, all their cubic edges are exhausted, and connectedness gives G=K4, contrary to the order and nontraceability hypotheses. Relabel b,c if necessary so bA is a nonedge.

There is no Hamilton path of G-b. Indeed, the preceding observation forces edge ca in every such path, because a is a cubic neighbor of b. Replacing ca (or ac) by cba (or abc) gives a Hamilton path of G, contradiction.

Apply endpoint saturation to b,A. The only possible orientation is a Hamilton path of G-A beginning at b. Vertex a, a cubic neighbor of A, is internal and its remaining incident edges ab and ac are forced. Thus the path has the form b,a,c,Q. Replace its prefix b,a,c by A,a,b,c, keeping Q unchanged. All added adjacencies are in G, and all vertices appear exactly once. Contradiction.

The argument is local: only the degree-three hypothesis at a, the indicated edges, and bA being a nonedge are used in the formal obstruction.

## Pentagon obstruction

Suppose w,u,a,b,v,w is a five-cycle. By the no-four-cycle result of A41, it is chordless (a chord of any five-cycle gives a four-cycle). In particular uv is a nonedge. Endpoint saturation permits swapping u,v and reversing the naming of the pentagon, so assume a Hamilton path P of G-v starts at u.

Both w and b are cubic neighbors of v. The edge uw must be used at the internal vertex w, so P starts u,w. The edge ab is also forced at the internal vertex b. Neither a nor b is u or w; hence its occurrence lies after that prefix. Exactly two orders are possible, where X,Y are possibly empty sequences of distinct other vertices:

1. P = u,w,X,a,b,Y. The sequence u,a,reverse(X),w,v,b,Y is a Hamilton path of G. Its new edges are ua,wv,vb; all remaining edges come from P, possibly reversed.
2. P = u,w,X,b,a,Y. The sequence v,b,reverse(X),w,u,a,Y is a Hamilton path of G. Its new edges are vb,ua; all remaining edges come from P, possibly reversed.

Both lists are permutations of the missing vertex v followed by P, including when X or Y is empty, so they contain each vertex exactly once. Contradiction in both cases. This eliminates both endpoint orientations by the same argument. In fact only cubic degree bounds at w,b for one orientation and at w,a for the other are needed.

## Kernel verification and correspondence

See [formal/CLZGirth100.lean](../formal/CLZGirth100.lean), exact Git blob 91c5253de0059d8b426f627379e70427a9214e06, tested locally with Lean 4.36.0-rc2:

    lean --error=hasSorry -DwarningAsError=true formal/CLZGirth100.lean

No mathlib, external solver, native_decide, sorry, or custom axiom. Both `triangle_forbidden` and `pentagon_forbidden` are theorem declarations; axiom reports respectively [propext, Quot.sound] and [propext, Classical.choice, Quot.sound].

The formal vertex type is arbitrary. Adjacency is E : V → V → Prop with an explicit symmetry hypothesis. A spanning simple path is a list of vertices satisfying adjacency at every consecutive pair, Nodup, and universal membership. A spanning path in G-v is defined by adjacency in G plus Nodup and universal membership of v prepended to the list; these last two conditions exactly encode deletion of v (v occurs nowhere in the path and every other vertex occurs). The endpoint and endpoint-saturation predicates quantify over every distinct nonedge, matching the analytic definition. The formal lemmas check the endpoint prohibition, forced-neighbor triples, path splitting, edge insertion, both pentagon reroutings, and the final two obstructions for arbitrary order. Local cubic-degree assumptions are explicit neighbor-cover disjunctions; the displayed cycle vertices and needed inequalities are explicit hypotheses. The analytic passage from connected cubic to these hypotheses, A41's earlier four-cycle and cut results, and the equivalence with degree-monotone saturation are not asserted as new kernel-checked declarations in this file.

## Consequences and limitation

In A41's reduction, for n>=10 any diagonal-saturated graph with at least ten degree-three vertices is itself cubic and endpoint-saturated. The candidate cubic family is now 3-connected, cyclically 4-edge-connected, nonbipartite, and of girth at least six. All odd cycles therefore have length at least seven. This excludes triangle and pentagon based cubic constructions, not only those containing four-cycles. A noncubic graph remains subject to A41's 2e>=4n-41 bound. The strengthened obstruction is an unbounded theorem, but is not a proof that all cubic endpoint-saturated graphs are impossible; nor does it exclude noncubic bounded-average-degree families. Problem 8 stays open. Prior work on ordinary maximal nontraceability or hypotraceability is not automatically equivalent to the stronger endpoint requirement. No comprehensive external priority claim is made. 
