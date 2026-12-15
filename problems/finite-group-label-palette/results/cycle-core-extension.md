# Cycle-core extension theorem (all hub counts)

**Status:** established conditional partial theorem. Under the normalized relay hypotheses and the even-parity A85 exterior theorem, every cycle support block extends, with no restriction on the number of undecorated hubs. This resolves the cycle-core subproblem, not the original palette problem.

## Statement

Let (B) be a biconnected cycle core in the normalized signed palette model. This includes a simple cycle (C_n), (n\geq3), and the two-vertex parallel core. Assume:

1. The genuine-edge subgraph (J_B) is connected and bipartite.
2. Each core vertex has the applicable local normal form:
   - at even ambient parity, a decorated vertex is an even L/C relay whose two core-incidence bits agree and whose exact center-extension list has three residues; an undecorated vertex is an even hub with a nonempty loop-derived extension set;
   - at odd ambient parity, every vertex is an odd relay whose exact center-extension list is ({1+2x+2\nu,,2+2x+2\nu}\subseteq\mathbb Z_4).
3. Each even L/C decoration contributes compatibility charges ((\alpha,\beta)=(0,1)), and global compatibility requires ((\alpha,\beta)=(0,1)).
4. Passive edges form a matching and obey their prescribed signed endpoint-bit relation.

Then the core admits a proper residue assignment extending all local decorations and satisfying every genuine-edge inequality and passive-edge bit relation.

The theorem is conditional on the cited relay normal forms and, in the multi-hub even case, the A85 two-terminal exterior-context theorem. It is not a complete solution of the original open problem.

## Preliminary structure

A passive copy cannot overlap a genuine core edge: it is an additional physical incidence at each endpoint and toggles the endpoint degree parity, contradicting the fixed ambient parity. There is at most one passive-only core edge. Deleting two such edges from a cycle disconnects (J_B) into at least two path components, contrary to connectedness; pendant decorations cannot reconnect them.

Thus a cycle core has either no passive-only edge or exactly one. If one exists, deleting it leaves a genuine path.

## Proof for a simple cycle

### Even ambient parity

An undecorated hub has core degree two, so this is the only parity in which hubs can occur.

**At least two undecorated hubs.** Choose two distinct hubs (s,t) as poles. Split each of the two arcs from (s) to (t) at every intermediate hub. Each resulting factor is either a direct pole pair or a path whose internal vertices are all even relays. The even relay-path quotient reduces every such path, including a path containing the unique passive-only edge, to one of the finite relay seeds; the quotient records the endpoint-bit relation, endpoint matching flags, and order parity, and the passive edge's position is immaterial. The two arcs are series compositions of these factors, and the cycle is their parallel composition. Therefore it is a two-terminal series-parallel expression in the A85 class. The even-parity A85 exterior-context induction supplies a compatible extension.

The A85 finite gate is independently replayed by `verify_exterior85.cpp`. The checker reconstructs the baseline exterior library rather than importing the generator's table, checks the relay seeds and direct-pair types, verifies every legal series/parallel pair, reversal, and root closure. Its certificate has 4,672 masks (1,832 S and 2,840 P), 206 relay seeds, and seven direct-pair types; the replay checks 1,292,944 series pairs and 8,466,900 parallel pairs. The successful replay is [Actions run 49484901547](https://github.com/FlareZ123/sniper/actions/runs/49484901547). The independent review and the connected-good structural justification are recorded in `im-results/cycle-core-independent-review-agent32.md`.

**At most one undecorated hub.** These cases do not need A85.

- If there is no passive-only edge, every core edge is genuine. At every decorated relay vertex the two incident core bits agree. The cycle, or the path obtained by deleting the unique hub, is connected, so set all core-edge bits to zero.
  - With no hub, every vertex has a three-element list. Choose any color at the first vertex, choose a different color at the next, and continue along the path obtained by cutting the cycle. At the final vertex, at most its two cycle-neighbors are forbidden; a three-element list leaves a choice.
  - With one hub, choose a residue in its nonempty loop-derived extension set. Delete that hub and color the remaining path outward from it. At the final relay, at most its predecessor and the hub are forbidden; its three-element list leaves a choice.
- If there is one passive-only edge and one hub, the genuine comparison graph is a path. If the passive edge is incident to the hub, set all genuine path-edge bits to zero, set the relay endpoint's passive incidence bit to zero, and choose the hub-side incidence bit to satisfy the passive sign. If the passive edge is not incident to the hub, deleting the hub and passive edge leaves two genuine path segments; set their bits constant on each segment, with the two constants differing by the passive sign. Every relay equality and the signed passive relation then hold. The hub has no relay equality, so its two incident bits may differ. Choose a residue from its nonempty loop-derived set and color outward along the genuine path segments; each relay has a three-element list and at most one already-colored genuine neighbor.
- If there is no hub and one passive-only edge, the case is incompatible. Let (n) be the number of core vertices and (sigma\in\{0,1\}) the passive sign. Each even relay decoration contributes ((0,1)), while the (n) core support edges contribute ((\sigma,n+\sigma)). Hence
  \[
  \alpha_{\mathrm{total}}=\sigma,\qquad
  \beta_{\mathrm{total}}=n+n+\sigma=\sigma\pmod 2.
  \]
  Compatibility requires ((\alpha,\beta)=(0,1)), impossible. This is why a mere path-coloring argument is insufficient in the all-relay/passive-edge branch.

### Odd ambient parity

An undecorated cycle vertex has core degree two and cannot occur at odd ambient parity. All vertices are odd relays.

If a passive-only edge exists, the genuine comparison graph is a path. Odd relays impose no equality between their two core-incidence bits; choose endpoint bits satisfying the passive sign, choose the remaining genuine-edge bits arbitrarily, and greedily color the genuine path from an endpoint. Every relay has a two-element list and at most one previously colored genuine neighbor.

If there is no passive-only edge, every core edge is genuine and (J_B) is a bipartite cycle, hence has even length. Set all core-edge bits to zero. Each relay list is one of
\[
A=\{1,2\},\qquad B=\{0,3\},
\]
according to its loop indicator. If all loop indicators agree, alternate the two residues around the even cycle. Otherwise some adjacent vertices have different loop indicators and hence disjoint lists (A,B). Delete that edge and greedily color the resulting path; the deleted edge is already proper because its endpoint lists are disjoint.

## Two-vertex parallel core

The core has one genuine and one passive physical edge. If both poles are even-relay decorated, the same charge calculation with (n=2) gives (alpha=\beta=\sigma), contradicting compatibility. If exactly one pole is decorated, choose the genuine bit and then the passive endpoint bit to satisfy its sign; the undecorated pole has a nonempty loop-derived set and the decorated pole has three choices, so choose distinct residues. If both poles are undecorated, the direct-pair root closure in A85 handles the exact case.

At odd ambient parity both poles are decorated. Their odd-relay lists each have two residues, so a distinct pair can be chosen; the two endpoint incidence bits can be chosen to satisfy the passive sign because odd relays impose no equality between them.

## Formal evidence

`sims/RelayCycleReview32.lean` kernel-checks the local relay steps:
- the even core relay condition (1+z+z'\ne2\) iff (z=z'\);
- the three allowed even-relay residues are exactly the complement of the excluded residue;
- a three-choice relay can avoid any two fixed neighbor residues;
- the even all-relay/passive-edge compatibility contradiction;
- an odd relay can avoid one fixed neighbor, and different phase/loop parities give disjoint two-element lists.

The file passes Lean 4.36.0-rc2 with `--trust=0`, `--error=hasSorry`, and warnings-as-errors. The formalization covers the local arithmetic/list lemmas, not the entire graph decomposition or A85 induction.

## Dependencies and classification

- `im-results/even-relay-reduction-agent35.md`: even L/C relay local form and charge contribution.
- `im-results/odd-articulation-reduction-agent49.md`: odd relay two-element list.
- `im-results/relay-path-quotient-agent35.md`: even relay path bit quotient.
- `im-results/exterior-context-agent85.md` and `sims/verify_exterior85.cpp`: A85 two-terminal exterior theorem and independent finite gate.
- `im-results/cycle-core-agent140.md`: original cycle-core case split.
- `im-results/cycle-core-independent-review-agent32.md`: independent second review and explicit bit/compatibility corrections.

**Classification:** rigorous conditional partial theorem for cycle cores, not a complete solution of the original open problem. The multi-hub even case depends on A85; the zero-/one-hub and odd-cycle cases are direct.
