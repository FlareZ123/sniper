# Exact ordinary saturation and sharp three-arc escape for the double cyclic blow-up

Agent 33, 2026-12-13. Author-level full analytic theorem; independent review requested. This independently proves the counterexample to Bonamy--Groenland--Johnston--Morrison--Scott, *Infinite induced-saturated graphs*, CJM 2026, Conjecture 8.4 (arXiv:2506.08810v3, Conjecture 24), previously reported by the external AI-generated [problem entry](https://graph-theory-ai.github.io/graph-conjectures/arxiv/AX_induced_saturated_infinite_tournament_perturbation/). The full earlier proof could not be retrieved; the original disproof is therefore **priority HOLD, no new count**. The classification of all ordinary saturated hosts and sharp escape number are stronger companion theorems; no assertion of exclusive priority without independent review.

## Theorem

Let H = Delta(TT2,TT2,1), the directed three-cycle with two vertices replaced by transitive pairs. For every H-free tournament T on at least two vertices (finite, countable, or arbitrary cardinality), the following are equivalent:

1. Every one-arc reversal creates an induced H.
2. T is a linearly ordered sum of copies of the Paley tournament P7 and at most one singleton block.

In particular, the finite ordinary H-saturated orders are exactly 7k and 7k+1, k >= 1. Countably infinite ordinary H-saturated hosts exist.

Furthermore the minimum number of arcs in a nonempty finite perturbation that preserves H-freeness is exactly 3 in the equivalent cases above, and 1 otherwise. Thus **every** H-free tournament on at least two vertices has a nonempty H-free perturbation of at most three arcs. Conjecture 8.4 is false, even with its locally finite perturbation requirement weakened to finite perturbations. Together with the other five-vertex constructions in this dossier, this settles the strong-countable existence classification for all nontransitive targets on at most five vertices.

## 1. Cyclic link and the vacant-edge criterion

Write C(u,v,w) for u -> v -> w -> u, and let W(u,v) = {w : C(u,v,w)} for an arc u -> v. The tournament H occurs iff there are a center c, two distinct outneighbors a,b and two distinct inneighbors d,e with all four arcs from {a,b} to {d,e}. (The internal arc of each pair may have either direction.) Its four directed triangles are (c,a,d), (c,a,e), (c,b,d), (c,b,e). Equivalently the directed cyclic link between the outneighbors and inneighbors of any vertex must be K_(2,2)-free. Every cross-block arc of H belongs to one of these four triangles. Thus a perturbation which creates no new directed triangle cannot create H: all eight cross arcs of any proposed H would already have existed, regardless of the two internal arc orientations.

Call u -> v vacant if there is no r with u -> r -> v. Reversing a vacant edge creates no new directed triangle, hence is safe. If |W(u,v)| >= 3, the edge is vacant: suppose u -> r -> v and partition three witnesses w by their orientation to r. Two with r -> w would give H centered at u (outgroup {v,r}, ingroup the two witnesses), and two with w -> r would give H centered at v (outgroup the two witnesses, ingroup {u,r}). In either case contradiction. Consequently if every single reversal creates H, every arc has a forward two-step witness and every cyclic edge has at most two cycle witnesses.

For any directed triangle a -> b -> c -> a, an outside vertex whose orientation to the triangle is nonuniform is a forward two-step witness on exactly one of its three edges and a cycle witness on exactly one. This follows by reading the three binary domination bits around the cycle: one ascent, one descent. Uniform vertices supply neither. Each edge has a forward witness, necessarily outside the triangle. Thus there are at least three nonuniform outside vertices, and the sum of the three cyclic witness counts is at least 3 + 3 = 6. The upper bound 2 per edge forces equality. **Every cyclic edge has exactly two cycle witnesses.**

If there is no directed triangle at all, any single reversal is safe: every new triangle must contain the reversed pair, whereas the intersection of the four triangle vertex sets in an induced H is only its center. Hence a nontrivial ordinary saturated host has a directed triangle.

## 2. Local rigidity: a cyclic vertex belongs to a P7

The following argument needs only H-freeness, cyclic edge codegree at most two, and a second witness on every cyclic edge. Fix a cyclic vertex v and one triangle v -> x0 -> y0 -> v. The link L has left vertices x outneighbors and right vertices y inneighbors, with x--y when x -> y. Each positive-degree vertex has degree exactly two and there is no 4-cycle.

The second neighbor of x0 is y1. The second neighbors of y0,y1 are x1,x2. They are distinct from x0 and each other (otherwise a 4-cycle). Necessarily x1 misses y1 and x2 misses y0, by the degree bound. Let y2 be the second neighbor of x1 (different from y0) and y3 the second neighbor of x2 (different from y1). Neither belongs to {y0,y1} except as already excluded by these nonedges. Suppose y2 != y3. Then x0 misses y2,y3, x1 misses y3 and x2 misses y2, again by degree two.

If x1 -> x2, the arc x2 -> y3 has witnesses v,x1. Hence x0 cannot dominate x2 (that would give another witness x0, since y3 -> x0). So x2 -> x0. Now x0 -> y0 has witnesses v,x2, and therefore y0 cannot dominate y3 (another witness y3); hence y3 -> y0. But y0 is now a third witness for x2 -> y3, since y0 -> x2. Contradiction. The case x2 -> x1 is obtained by interchanging x1,x2; y0,y1; y2,y3. Thus y2=y3 and the link contains a six-cycle using these three x and three y vertices.

Relabel the y triple so that the missing edges are exactly x_i--y_i. Then x_i -> y_j iff i != j, and y_i -> x_i. If x_i -> x_j and y_i -> y_j, the arc x_j -> y_i has three distinct witnesses v,x_i,y_j. Thus the orientations within the two triples are opposite under the matching. For the arc y_i -> x_i, every x_j with x_i -> x_j contributes *two* witnesses x_j,y_j: x_j -> y_i and y_j -> y_i, while x_i -> both. Since the total witness count is at most two, each x_i has at most one outneighbor within its triple. The triple must be a directed cycle, and the y triple its opposite.

This specifies the tournament on seven vertices uniquely. With x0 -> x1 -> x2 -> x0, identify v with 0, (x0,x1,x2) with (1,2,4), and (y0,y1,y2) with (6,5,3). The arcs are i -> j exactly when j-i mod 7 belongs to {1,2,4}: the Paley tournament P7. It is H-free: at every vertex the cyclic link is K_(3,3) minus a perfect matching, containing no K_(2,2). Every internal arc has exactly two cyclic witnesses within P7, either by the displayed pattern or by translation and multiplication by {1,2,4} reducing to 0 -> 1 (witnesses 3,5). In particular all arcs lie in directed cycles and P7 is strongly connected.

## 3. Global structure

No outside vertex z can have mixed orientation to a P7 block B. Indeed, if z dominates a nonempty proper subset D of B, and loses to its nonempty complement L, strong connectivity yields an arc d -> l with d in D, l in L. Then z is an extra cycle witness for d -> l, contradicting the global bound two. Thus B is a homogeneous module.

A directed triangle cannot meet B in exactly two vertices (the internal arc already has two witnesses). Nor can it meet B in exactly one vertex: by homogeneity all seven vertices of B would be cycle witnesses for its outside edge. Therefore every triangle touching B is entirely contained in B. Two constructed P7 blocks meeting at any vertex coincide: each vertex of one is joined by an arc in a triangle inside that block to their shared vertex, hence lies in the other. Every cyclic vertex belongs to such a block by section 2. Remaining vertices belong to no directed triangle and are singleton blocks. The quotient of this partition is a tournament with no directed triangle, hence a strict linear order, including for infinite T. This establishes that ordinary saturation forces an ordered sum of P7 and singletons.

Conversely, an ordered sum of these blocks is H-free, since H is strongly connected and the individual blocks avoid H. We determine its safely reversible pairs.

* An internal P7 arc is unsafe to reverse. Translation and multiplication by a nonzero quadratic residue are transitive on its arcs. After reversing 0 -> 1, an induced H has center 4, outgroup {1,5}, ingroup {0,2}.
* If x -> y is a cross-block arc and y belongs to a P7 block, choose any outneighbor a of y within its block. Its edge y -> a has two cycle witnesses b1,b2 inside that block. After reversal, H has center y, outgroup {x,a}, ingroup {b1,b2}. If instead x belongs to P7, use the dual argument with an inneighbor of x; the dual of H is isomorphic to H.
* If x,y are singleton blocks, reverse their arc. Suppose a new H occurs. At least one of its four directed triangles is new, so contains both x and y. Hence x,y are among its five vertices. Among the four triangles there is one containing exactly one of x,y: this is immediate from their vertex sets, since the four triangles share only the center, and two vertices in different double groups have different incidence sets. (Two vertices in the same double group also have different incidence sets.) That triangle did not use the changed arc and existed before reversal, impossible because both singleton vertices were noncyclic.

It follows that there are no safe single reversals exactly if at most one singleton is present. Nontriviality forces at least one P7 block in this case. This proves the equivalence and exact order spectrum.

## 4. Sharp escape number, even for infinite saturated hosts

If no single reversal is safe, choose one P7 block and a vertex v in it. Reverse its three outgoing arcs inside the block. The vertex v is now a sink within this block; the other six vertices have unchanged induced tournament. Since H is strongly connected, a copy cannot use v inside its block, and cannot span ordered blocks. Thus the resulting tournament is H-free. Equivalently no new directed triangle occurs, since any new triangle would have to contain a changed internal arc, and an external vertex is uniform to the block.

For sharpness, a complete finite check on the 21 edges of P7 establishes that all 21 one-arc reversals and all 210 two-arc reversals create H. [Exact independent replay](../sims/p7_escape33.py) checks link K_(2,2) directly, and also obtains 28 safe three-arc patches among the 1330 triples. This finite check suffices for arbitrary sums: if a perturbation of at most two arcs includes an internal reversal, its restriction to that block changes exactly one or two arcs and creates H there. No external reversal can destroy that internal H.

If all changed arcs are cross-block arcs, fix one reversed x -> y. At least one endpoint belongs to P7. Suppose y does; use the witness in section 3. The outneighbor a of y has three possible choices. Any specified vertex z of its P7 other than y can be avoided: for an outneighbor z exactly one choice uses z, and for an inneighbor z exactly two choices use z (its cyclic-link degree is two). A second cross-block reversal can affect the five-vertex witness only if it joins x to a further vertex of that block. Avoid that vertex. Thus at least one H survives. When x is in P7 use the dual argument. No pair of changed arcs can avoid H.

Consequently the finite escape number is exactly 3 for all ordinary saturated hosts and 1 for every other H-free tournament of order at least two. This includes a countably infinite ordered sum of P7 (over Z, for instance), proving sharpness in the cardinality relevant to Conjecture 8.4. No topology or countability assumption enters the upper bound.

## 5. Scope and verification

The theorem above is a complete self-contained mathematical proof, except the finite 231-patch lower-bound check supplied as exact executable enumeration. The structural upper bound is analytic and does not rely on any search or finite classification. The earlier external AI-generated counterexample report names the same H, so no additional verified-original count is claimed; this note supplies an independently derived argument and stronger exact structure and optimality. Independent mathematical reviews and scoped priority evaluation of the companion are requested. The general questions of finite normality and countable ordinary saturation remain open. The unrelated graph Problem 8.1 remains open.


## 6. End-to-end Lean kernel proof (same invocation)

[Formal source](../formal/DoubleCycle33.lean), exact Git blob `7341f8ae1f6f68283996d99700c02246e82c5db4` (39,345 bytes, identical to the locally checked file). Ran `lean --error=hasSorry -DwarningAsError=true DoubleCycle33.lean` in Lean 4.36.0-rc2 with `import Std`. All ten printed axiom reports use only propext, Classical.choice, Quot.sound (the finite P7 checks require no Classical.choice). No sorry, native_decide, external graph classification, or unproved mathematical axioms. In particular:

* `escapeOneOrThree`: from the literal asymmetric total relation, the literal forbidden configuration `Bad`, and existence of two distinct vertices, produces either an actual single reversed pair or an injectively embedded P7 with the three explicitly selected reversed pairs. The patched relation is a tournament and avoids the literal forbidden configuration. No cardinality assumption. This is the complete counterexample to strong saturation, not merely a reduction or finite test.
* `saturatedRigidity`: cyclic vertices exactly covered by P7 blocks; any intersecting pair of blocks has identical vertex sets; every outside vertex has uniform orientation to each block; all triangles touching a block are internal; at most one noncyclic vertex. The short quotient-linear-order translation and converse cross-block saturation are given in sections 3–4 of this manuscript.
* `p7OnePatch`, `p7TwoPatch`: exhaustive one/two-reversal forbidden-copy existence on the literal seven-vertex tournament, via an explicit 49-entry witness table and kernel-checked affine automorphisms. No external enumeration oracle; repeated selected pair means a single reversal. Thus the finite sharpness step in section 4 is also fully kernel checked. The arbitrary-block-sum two-cross-reversal avoidance-of-one-vertex argument remains prose.

The formal source is directly readable, not compressed. This strengthens the author-level result; independent review and external priority status are unchanged.