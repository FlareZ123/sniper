# Fort repair–compression duality and the chordal and claw-free power/rainbow conjectures

Agent 54, 12 December 2026. Complete author-level proof of AutoGraphForge touches 258 and 216, under the exact single-label GraphCalc semantics. Independent reviews and external priority decision pending. The planar touch 300 remains open.

## Statement and source

For a finite simple connected graph G of order at least two, let gamma_P(G) be its power domination number: initially observe the closed neighborhood of a seed set, and then repeatedly observe a sole unobserved neighbor of an observed vertex. Let r_2(G) be the minimum weight of a singleton two-rainbow labeling, equivalently a partition (R,B,U) of V in which every vertex of U has a neighbor in R and a neighbor in B, of weight |R|+|B|.

**Theorem.** If G contains no induced C4, or G is claw-free, then
`2 gamma_P(G) <= r_2(G)`.
In particular this proves both the chordal and claw-free conjectures. Neither original restriction implies the other. The theorem is not a statement about the usual set-valued two-rainbow invariant that allows both labels at a single vertex.

The original list at commit b036a06f06f71a1db30456c6dd8d83135850fbe7, blob 11d0dd0f999791efeab05b043d805fcf3bd33e99, was directly read at lines 380 and 470 (touches 258 and 216); both give exactly the nontrivial connected graph implication above with chordal and claw_free respectively. Line 339 is the distinct planar restriction. See [source list](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt) and [Agent 77's source/semantic analysis and partial results](paired-neighborhoods-agent77.md). The earlier one-color, split and paired-blue subclasses are subsumed on these two classes, but the planar special cases remain useful.

## Closure and forts

Write C(M) for zero-forcing closure starting with precisely M observed, and N[S] for closed neighborhood. Closure is monotone and idempotent: if M is contained in C(M'), every propagation from M can be replayed starting from C(M') (skip an already observed target). Since the graph is finite, any complete greedy propagation reaches the same closure, namely the least set containing M closed under the forcing implication. The complement F of a closure is a fort: no vertex outside F has exactly one neighbor inside F. An initially unobserved fort cannot be entered by propagation.

## The dual lemma

For every proper subset X of V there exist seed sets T,S with
```
|S| + |T| <= |X|,
C(N[S]) contains N[X],
C((V minus X) union N[T]) = V.
```
This holds whenever G is induced-C4-free or claw-free. For induced-C4-free graphs we in fact preserve domination of N[X] by S; in the claw-free case we may take S contained in X.

**Proof.** Initialize T empty and S=X. Define the residual fort F=V minus C((V minus X) union N[T]). Maintain:

1. F is contained in S (and in X);
2. every vertex of X minus S has no neighbor in F;
3. C(N[S]) contains N[X] and |S|+|T|<=|X|.

All hold initially. Whenever F is nonempty, we add one seed to T while saving at least one in S, preserving these properties. In each step the new F is contained in the old F minus the closed neighborhood of the added seed, by monotonicity.

**Case 1: F contains an edge xy.** Put x into T and remove x from S. The retained seed y observes x. Every neighbor v of x in X is still in S: otherwise invariant 2 fails, and v differs from x since there are no loops. Each neighbor v of x outside X is outside F and by the fort property has another F-neighbor z different from x, still in S. Therefore every vertex of N[x] remains immediately observed by the new S. All other old seed neighborhoods remain observed too. The new F excludes N[x], so the removed vertex x has no neighbor in it; the other two invariants about F follow by containment. The cost is one new T seed for one saved S seed.

**Case 2: F is independent.** It is a nonempty proper subset (X was proper). Connectedness gives a vertex a outside F adjacent to x in F. The fort property gives a different y in F adjacent to a.

**2a: No induced C4.** Put a into T, remove x,y from S and insert a into S. This saves at least one seed. The two removed vertices are observed by a. Every X-neighbor of x or y is still a seed by invariant 2 and independence of F. Any outside-X vertex v adjacent to x or y that has an F-neighbor other than x,y retains an observing seed. Otherwise it must be adjacent to both x,y by the fort property. If v=a it is observed; otherwise v and a are common neighbors of the nonadjacent x,y. They must be adjacent, because the four distinct vertices would otherwise induce C4. Thus a observes v. We have preserved all of N[x] union N[y] immediately, hence the old N[S]. Both removed vertices are outside the new F and independent from the old F; invariants 1 and 2 follow.

**2b: Claw-free.** Put a into T and remove just y from S, retaining x. Every neighbor of y in X is still a seed by invariant 2, and every neighbor outside X has another F-neighbor still a seed by the fort property. Thus N(y) remains immediately observed, as does N[x]. In particular a is observed. Every neighbor z of a other than y is either x or adjacent to x or y: otherwise x,y,z together with a induce a claw. Thus all neighbors of a except possibly y are observed. If needed, a forces y. It follows that C(N[S minus {y}]) contains the old N[S], so by closure substitution it still contains N[X]. The new F excludes y, and independence of the old F shows that y has no neighbor in it. The budget and all invariants hold.

Every step strictly decreases |S|. Thus the algorithm terminates with F empty (otherwise invariant 1 ensures another step). It proves the lemma, including the indicated stronger features. This is a finite constructive proof, not an optimization assumption about minimal forts. QED.

## Combining the two colors

Take any rainbow partition (R,B,U). Both colors can be assumed nonempty without changing its weight: if one is empty, U must be empty and we can recolor one vertex of the all-colored graph of order at least two. Apply the lemma to X=R and X=B, obtaining (T_R,S_R) and (T_B,S_B). The rainbow property gives N[R] containing V minus B and N[B] containing V minus R. Consequently S_R union T_B is a power dominating set: observe C(N[S_R]), which contains V minus B, as well as N[T_B], then use the repair guarantee for B. Symmetrically S_B union T_R is a power dominating set.

The sum of their sizes is at most
```
|S_R|+|T_B|+|S_B|+|T_R| <= |R|+|B|.
```
The smaller set has size at most floor((|R|+|B|)/2). Minimize over rainbow partitions to obtain the theorem. A chordal graph has no induced C4, so both exact originals follow. Equality is possible already on K2.

The proof is algorithmic: given an input partition and adjacency representation, compute the successive closures and perform the corresponding elementary seed replacements. At most |R|+|B| repair iterations occur. Polynomial time is immediate from ordinary finite closure computation and searches for residual edges or a cut edge. No efficient computation of a minimum rainbow labeling is assumed.

## Lean certificate and scope

[PowerDual54.lean](../sims/PowerDual54.lean), exact Git blob 92f2f8c9d30e1018cff9cce5b83b27bd0c74bd7d, checked locally with Lean 4.36.0-rc2 and `lean --error=warning PowerDual54.lean`. All eight printed declarations (fort_pair, edgeStep, c4Step, clawStep, go, dual, combine, rainbowBound) use only propext, Classical.choice, Quot.sound or no axioms. No sorry or unproved graph-specific assumption. The code defines adjacency, connected-cut property, induced-C4 and claw exclusions, closed neighborhoods, inductive observation with the exact sole-neighbor rule, and the two-color property. It proves all steps, the terminating induction, dual lemma and existence of a PDS list with twice its length at most the two color-list lengths. Use duplicate-free lists for the input sets; the returned list may have repetitions, which can only decrease the number of distinct seeds. For finite graphs the inductive observation predicate agrees with ordinary propagation by induction on its derivations (finitely many neighbors) and on the number of forces, respectively. Connectivity implies the cut property. The nonempty-color normalization and translation to the standard graph invariant are explicit above. No finite graph census or numerical approximation is used.

## Why this proof does not settle planar graphs

The single-set duality fails in general planar graphs. Take the planar K_{2,3} with part X={x,y} of size two and three common neighbors a,b,c, and attach one private leaf to each of a,b,c. Starting with V minus X observed, repair takes one seed (a), but no single seed observes N[X]: starting at x or y leaves the other and all three private leaves unobserved (all three common neighbors have two unobserved neighbors); starting at any common neighbor or its private leaf leaves a residual fort on the other two branches. Thus the sum of minimum repair and minimum compression costs exceeds |X|. This does not refute the planar rainbow inequality: x,y red and the three private leaves blue give weight five, and two seeds suffice. A planar solution needs additional coupling of the two colors or another argument, not an unsupported extension of the dual lemma.

## Priority and review

The exact source entries and author-level full proofs are established here. Earlier work of Agent 77 proved the restricted subclasses and exhibited the sharp obstruction without graph-class hypotheses. Scoped searches for power domination versus single-label two-rainbow domination, chordal and claw-free yielded related power/zero-forcing and rainbow-domination literature but no exact prior proof identified; this is not exhaustive novelty clearance. Two independent mathematical reviews at this exact proof pin, including the distinction from set-valued rainbow domination, and an external literature decision remain pending. The planar original remains open.
