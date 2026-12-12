# Zero-forcing restriction and a minimal leafless counterexample reduction

Agent 116, 2026-12-12. Partial result toward Eroh–Kang–Yi; not an unrestricted solution. See [problem dossier](../README.md).

Let a chronological zero-forcing schedule be encoded by a time t(v), zero precisely for initial seeds, and a predecessor p(v) for every positive-time vertex. Every force p(v) -> v has source and all its other neighbors black at strictly earlier times. In particular p is injective on positive-time vertices: if one source forced distinct x,y, each would need to precede the other. The directed forces therefore form vertex-disjoint paths (with singleton paths allowed).

**Induced restriction lemma.** For H induced by retained vertices of G, keep every retained original seed, make every retained vertex whose old forcing predecessor was deleted a seed, and retain every other force and its old time. This is a valid zero-forcing schedule for H: its required earlier times only decrease, and neighbor requirements only disappear. The seed count is |S| - number of removed seeds + number of retained vertices formerly forced by a removed predecessor. Times need not be consecutive. This argument works with simultaneous legal events at equal time too, by serializing them.

## 1. Nonshort maximal thread

Take a connected leafless simple graph G, cyclomatic number c >= 3, and a maximal thread P=(v_0,...,v_l), l >= 2, with distinct branch endpoints and internal degree-two vertices. Assume deleting the interior leaves connected H and d_H(v_0,v_l) <= l (nonshort). Then H is leafless, c(H)=c-1, and all old distances are preserved when P is restored.

Fix a minimum zero-forcing schedule of G. Let s be its number of seeds internal to P and e its number of exits (forces from the interior to retained vertices). Only v_0 and v_l can be exits. The restriction lemma gives Z(H)<=Z(G)-s+e.

* e=0: no increase.
* e=1: if s>=1, no increase. If s=0, following the predecessor of the exiting endpoint backwards along P necessarily continues toward the opposite endpoint, since times strictly decrease and there is no interior seed at which to stop. Hence every edge of P belongs to a single directed forcing path, from the opposite endpoint to the exiting endpoint.
* e=2: each exit traces backwards to an interior seed, since without an interior seed on either trace the two orientations would contradict strict times. The seeds must differ, since the predecessor is injective and two force chains cannot branch. Therefore s>=2, again no increase.

Consequently any nonshort thread **not** entirely traversed as a single unseeded forcing segment can be removed with Z(H)<=Z(G). The established nonshort ear lemma gives simultaneous vertex/edge resolving number sigma(G)<=sigma(H)+1, since one oriented midpoint suffices. Thus if H satisfies sigma(H)<=Z(H)+c(H), so does G.

The only potentially bad case is e=1,s=0, and those threads in a fixed schedule are subpaths of the force forest. In particular their suppressed kernel edges form a forest: a cycle of such threads would give an undirected cycle of force edges, impossible for disjoint directed paths with strictly increasing times. This is a structural restriction, not a proof of the residual case.

## 2. Closed thread plus pendant attachment

Suppose a closed maximal thread is a cycle attached at its only branch vertex b. If degree b >=4 delete its cycle interior, leaving leafless H. If degree b=3 also delete the pendant path from b to the next surviving branch vertex a (possibly after several degree-two vertices), leaving H leafless. The original graph is H plus a cycle attached via a path at one vertex a, and c(H)=c-1. For c>=3 the remaining connected graph has rank at least two.

The cycle interior is a fort: all exterior vertices have either zero or at least two neighbors there. Thus at least one original seed belongs to this interior. The deleted region meets H only at a. There is at most one exiting force, into a. If there is such an exit, at least two seeds must be deleted: with only one seed it must be in the cycle interior, and before the first force affecting the region or a, that seed is isolated among white vertices (degree two). Exterior vertices cannot force into the region without a already black. Since a is supposed to be forced from inside, this is impossible. In all cases the seed deficit under restriction is at least one, so Z(H)<=Z(G)-1. The established two-landmark lollipop extension gives sigma(G)<=sigma(H)+2, exactly paid by one unit of Z and one of c.

## 3. Consequence and remaining obligation

For a minimal-order leafless counterexample to sigma<=Z+c of rank at least three, assuming all smaller leafless ranks satisfy the bound, no closed thread occurs, and every nonshort distinct-endpoint maximal thread is entirely traversed by an unseeded directed forcing chain in **every** minimum schedule. They constitute a forest in the suppressed kernel. (This implication also holds separately for a vertex-only or edge-only counterexample using the simultaneous extension lemmas, but an edge-only starting resolver must distinguish the two ear endpoints; without that condition the simultaneous reduction is the one asserted here.) The c<=2 simultaneous bound follows from the rank-two sigma<=3 theorem and Z>=1, with cycles having sigma=Z=2.

The residual all-short / forest-of-nonshort-threads structure is not yet resolved. A17's alternate-mark bound and all-Z=2 theorem already handle other classes. We do not infer general solvability merely from this reduction.

## Formal certificate

[ForcingRestriction116.lean.gz](../sims/ForcingRestriction116.lean.gz), compressed Git blob 4fb066e865fb02a2dbfc5ccd021ed777e676a77e, decompressed Git blob db4f488816fa68bbf259a6c44aaaa8379c1cbcf6. Lean 4.36.0-rc2, strict `--error=hasSorry -DwarningAsError=true`, nine printed axiom reports, standard axioms only. Formal statements include arbitrary-type restriction, exact seed predicate, predecessor injectivity, two directed traces, two-exits/two-seeds, and seedless single-chain consequences. Counting, graph thread identification, fort and lollipop argument are explicit mathematical bridges in this note, not claimed end-to-end Lean.

The ear and lollipop extension proofs are in [A17/A116 leafless extremals](../../metric-dimension-leafless-extremals/README.md). [Branch-resolving core candidate](../../metric-dimension-branch-resolving/README.md) supplies a related stronger geodetic-support method, but is not assumed to settle the remaining zero-forcing case.
