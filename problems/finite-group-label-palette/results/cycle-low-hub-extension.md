# Cycle-block extension with at most one undecorated hub

**Status:** established conditional partial theorem. This resolves the zero- and one-undecorated-hub cases of a simple cycle block under the normalized relay hypotheses below. It does not resolve the multi-hub case or the original palette problem.

## Statement

Let (B) be a simple cycle support block (C_n), (n\geq3), in the normalized signed palette model. Assume:

1. The genuine-edge subgraph (J_B) is connected and bipartite.
2. Every core vertex is in the applicable relay normal form:
   - at even ambient parity, a decorated vertex is an even L/C relay, whose two core-incidence bits must agree and whose allowed residue list has size three; an undecorated vertex is an even hub with a nonempty loop-derived residue set;
   - at odd ambient parity, every vertex is an odd relay, whose allowed residue list is ({1+2x+2\nu,,2+2x+2\nu}\subseteq\mathbb Z_4).
3. Each even L/C decoration contributes compatibility charges ((\alpha,\beta)=(0,1)); the global compatibility target is ((0,1)).
4. The passive edges form a matching and have their signed endpoint-bit relation.

If (B) contains at most one undecorated hub, then its core vertices admit a proper residue assignment satisfying the relay lists and all genuine-edge inequalities, with passive-edge endpoint bits satisfying their prescribed signs.

The theorem is conditional on the cited relay normal forms; it is not a complete solution of the original open problem.

## Preliminary structure

A passive copy cannot overlap a genuine core edge: it is an additional physical incidence at each endpoint and toggles the endpoint degree parity, contradicting the fixed ambient parity. There is at most one passive-only core edge. Indeed, deleting two such edges from the cycle disconnects (J_B) into at least two path components, contrary to connectedness. Pendant decorations are attached at single core vertices and cannot reconnect these components.

Thus the core has either no passive-only edge or exactly one. If one exists, deleting it leaves a genuine path.

## Proof

### Even ambient parity

There are zero or one undecorated hubs by hypothesis.

**No passive-only edge.** Every core edge is genuine. At every decorated relay vertex, the two incident core bits agree. Since the cycle (or the path obtained by deleting the unique hub) is connected, all core-edge bits agree; set them all to zero.

- With no hub, every vertex has a three-element list. Choose any color at the first vertex, choose a different color at the next, and continue along the path obtained by cutting the cycle. At the final vertex, at most its two cycle-neighbors are forbidden; a three-element list leaves a choice.
- With one hub, choose any residue in its nonempty loop-derived set. Delete that hub and color the remaining path outward from it. At the final relay, avoid its predecessor and the hub; its three-element list again leaves a choice.

**One passive-only edge and one hub.** The genuine comparison graph is a path. The bit assignment is explicit. If the passive edge is incident to the hub, set all genuine path-edge bits to zero; the relay endpoint's passive incidence bit is then zero, and choose the hub-side incidence bit to satisfy the passive sign. If the passive edge is not incident to the hub, deleting the hub and passive edge leaves two genuine path segments. Set the bits constant on each segment, with the two constants differing by the passive sign. Every relay equality is then satisfied, and the passive endpoint bits have the required signed difference. The hub has no relay equality, so its two incident bits may differ. Choose a residue from its nonempty loop-derived set and color outward along the genuine path segments. Each relay has a three-element list and at most one already-colored genuine neighbor.

**No hub and one passive-only edge.** This case is incompatible and hence cannot occur. Let (n) be the number of core vertices and let (sigma\in\{0,1\}) be the passive sign. Every vertex is an even relay, so the (n) decorations contribute ((0,n)) to the global charges. The (n) core support edges contribute (\alpha=\sigma) and (\beta=n+\sigma). Therefore
\[
\alpha_{\mathrm{total}}=\sigma,\qquad
\beta_{\mathrm{total}}=n+n+\sigma=\sigma\pmod 2.
\]
The compatibility target ((0,1)) would require the same bit (sigma) to be both zero and one. This excludes the case. In particular, it is not enough merely to say that the genuine comparison path is greedily colorable: the local relay bit equalities must also be satisfiable.

### Odd ambient parity

An undecorated cycle vertex has core degree two and therefore cannot occur at odd ambient parity. All vertices are odd relays.

If a passive-only edge exists, the genuine comparison graph is a path. Odd relay centers impose no equality between their two core-incidence bits; choose endpoint bits satisfying the passive sign, choose the remaining genuine-edge bits arbitrarily, and greedily color the genuine path from an endpoint. Every relay has a two-element list and at most one previously colored genuine neighbor.

If there is no passive-only edge, every core edge is genuine and (J_B) is a bipartite cycle, hence has even length. Set all core-edge bits to zero. Each relay list is one of
\[
A=\{1,2\},\qquad B=\{0,3\},
\]
according to its loop indicator. If all loop indicators agree, all lists are the same pair and alternating the two residues around the even cycle gives a proper coloring. Otherwise some adjacent vertices have different loop indicators and hence disjoint lists (A,B). Delete that edge and greedily color the resulting path; the deleted edge is already proper because its endpoint lists are disjoint.

This completes all cases.

## Formal evidence

`sims/RelayCycleReview32.lean` is a kernel-checked local formalization of the relay steps:
- the even core relay condition (1+z+z'\ne2\) iff (z=z'\);
- the three allowed relay residues are exactly the complement of the excluded residue;
- a three-choice relay can avoid any two fixed neighbor residues;
- the even all-relay/passive-edge compatibility contradiction.

The file passes Lean 4.36.0-rc2 with `--trust=0`, `--error=hasSorry`, and warnings-as-errors. The formalization does not encode the full graph theorem; the graph decomposition and bit assignment are proved above.

## Relationship to the wider cycle reduction

This theorem removes the A20 blockwise-pathwidth fallback for cycle blocks with zero or one undecorated hub. A cycle with at least two undecorated hubs still requires the A85 two-terminal exterior-context argument: split both arcs at all hubs, represent each factor as a direct pair or an even relay path, then use the A85 series-parallel induction. See `im-results/cycle-core-independent-review-agent32.md` for the independent review of that remaining dependency and the A85 checker audit.

## Source hypotheses

- `im-results/even-relay-reduction-agent35.md`: even L/C relay local form and charge contribution.
- `im-results/odd-articulation-reduction-agent49.md`: odd relay two-element list.
- `im-results/relay-path-quotient-agent35.md`: even relay path bit quotient.
- `im-results/cycle-core-agent140.md`: original cycle-core case split.
- `im-results/cycle-core-independent-review-agent32.md`: independent second review and explicit bit/compatibility corrections.

**Classification:** rigorous partial theorem conditional on the listed normal forms; not counted as a complete solution of the original open problem.
