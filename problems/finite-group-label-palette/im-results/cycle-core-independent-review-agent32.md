# Independent cycle-core review (Agent 32)

**Status:** the cycle reduction is sound after the two local clarifications below. This is a proof audit of a reduction used by the current palette investigation, not a claim that the overarching open problem is solved.

## Scope and dependencies

Reviewed the cycle-core argument in `cycle-core-agent140.md` against the even relay normal forms in `even-relay-reduction-agent35.md`, the odd relay normal form in `odd-articulation-reduction-agent49.md`, the even path quotient in `relay-path-quotient-agent35.md`, and the A85 two-terminal exterior certificate and independent checker (`exterior-context-agent85.md`, `verify_exterior85.cpp`).

A passive copy cannot overlap a genuine core edge: it is an additional physical incidence at each endpoint and toggles both endpoint degree parities, contrary to the fixed ambient parity. There is at most one passive-only core edge: two such edges disconnect the genuine restriction of the cycle into at least two components, while the genuine restriction of a block is connected. Leaf decorations cannot reconnect those components.

For even relay centers, the two core-incidence bits must agree and the allowed center-residue list is the complement of one residue (three choices). For odd relay centers, the allowed list has two residues, one of each parity. An undecorated even hub has a nonempty loop-derived residue set.

## Cycle cases

### Even ambient parity

- **At least two undecorated hubs.** Choose two as poles and split both arcs at every other undecorated hub. Each factor is either a direct pole pair or an even relay path. The path quotient records the endpoint-bit relation, endpoint matching flags, and order parity; the location of its unique passive-only edge is immaterial. The resulting two-terminal series-parallel expression is covered by the A85 exterior-context induction. This is the only cycle case here that needs A85.
- **No passive-only core edge, with zero or one undecorated hub.** Every core edge is genuine. The even relay equality forces all core-edge bits to agree (the cycle, or the path after deleting the single hub, is connected), so set them all to zero. With zero hubs, every vertex has a three-element list and a cycle is list-colorable: choose two adjacent colors, color along the path, then choose the final color avoiding its two neighbors. With one hub, choose any color in its nonempty loop-derived set, color around the resulting path, and use the three choices at the final relay to avoid both already-colored neighbors.
- **One undecorated hub and one passive-only core edge.** The genuine comparison graph is a path. The bit assignment must be stated as well as the coloring: on each genuine segment, relay equalities make its edge bits constant; choose the constants on the two sides to differ by the passive sign. If the passive edge is incident to the hub, choose its hub-side bit from that sign after setting the genuine path bits constant. The hub has no relay equality, so this is always possible. Choose a residue from the hub's nonempty loop set and color outward on the genuine path(s); each relay has a three-element list and at most one previously colored genuine neighbor.
- **Zero undecorated hubs and one passive-only core edge.** This case is not merely a path-coloring case: the local even-relay bit equalities can conflict with the passive sign. In fact no compatible instance exists. If the cycle has (n) vertices, each even relay decoration contributes ((\alpha,\beta)=(0,1)). The (n) core support edges consist of (n-1) genuine edges and one passive-only edge of sign \(\sigma\), contributing \((\sigma,n+\sigma)\) to the two global charges. Thus
  \[
  \alpha_{\rm total}=\sigma,\qquad
  \beta_{\rm total}=n+n+\sigma=\sigma\pmod 2.
  \]
  Compatibility requires \((\alpha,\beta)=(0,1)\), impossible. The same charge argument handles a two-vertex parallel core when both poles are even-relay decorated.

### Odd ambient parity

There can be no undecorated vertex in a cycle core, since its core degree is two. If there is a passive-only core edge, the genuine comparison graph is a path; choose incidence bits satisfying the passive sign and greedily color this path from an endpoint, using the two-element list at each relay. If there is no passive-only edge, all core edges are genuine and the cycle is even because the genuine graph is bipartite. Set all core-edge bits to zero. Each relay list is one of the two disjoint pairs \(\{1,2\}\) and \(\{0,3\}\). If all loop indicators agree, alternate around the even cycle. Otherwise an adjacent pair of differing loop indicators has disjoint lists; cut that edge and greedily color the resulting path.

### Two-vertex parallel core

The core has one genuine and one passive physical edge. If both poles are even-relay decorated, the preceding charge calculation with (n=2) gives \(\alpha=\beta=\sigma\), contradicting compatibility. If exactly one pole is decorated, choose the genuine bit and then the passive endpoint bit to satisfy its sign; the undecorated pole has a nonempty loop set and the decorated pole has at least two choices, so choose distinct residues. In odd parity both poles must be decorated; their two-element lists always admit a distinct pair. If both poles are undecorated, the direct-pair root closure in A85 is the applicable case.

## A85 exterior gate audit

The baseline component equation is
\[
x+y\equiv b_D+h k_D-\frac{p_D+q_D+\pi k_D}{2}\pmod 2.
\]
It follows by summing the interior low-bit equations; the connected interior incidence matrix has image exactly the even-sum subspace. The degree categories (d=1,2,\geq3) give respectively (I(1)=\{0,1\}), (I(2)=\{1,2,3\}), and (I(d)=\mathbb Z_4), so the verifier's representatives (d\leq4) are complete. Parallel closure combines any number of complementary components; the seven direct-pair types cover the possible direct pole pair, and forgetting non-direct flags only enlarges the tested context family.

The connected-good discharge is used only for a P operand of a series operation. Its complement consists of the other nonempty series factors together with the parent exterior; after deleting the operand's poles, the shared series junction(s) connect the complementary interior components. Hence this is a single connected interior component touching both poles, with no direct pole pair, exactly the connected-good scope.

I inspected the independent checker rather than relying on the generator: it reconstructs the connected-component baseline library, closes it under parallel addition, adds direct-pair types, independently enumerates the relay seeds, and checks seed coverage, all legal series/parallel pairs, reversal, and root closure. The induction does not require every certificate entry to be realized: a mask selected by seed/operation coverage is explicitly a subset of that exact response, and monotonicity carries that lower bound forward. The successful A85 Actions replay includes both parity certificate checks; the cycle's multi-hub case uses only the even-parity branch.

## Formal check and remaining work

`RelayCycleReview32.lean` kernel-checks:
- the core relay condition (1+z+z'\ne2\) iff (z=z'\);
- the three relay offsets are exactly the complement of the excluded residue;
- a three-choice relay can avoid any two fixed neighbor residues;
- the even all-relay/passive-edge compatibility contradiction above.

The local Lean file passes with `--trust=0`, `--error=hasSorry`, and warnings-as-errors. The A85 independent replay succeeded on run [49484901547](https://github.com/FlareZ123/sniper/actions/runs/49484901547). The separate A20 full blockwise replay was launched on `ci/agent32` as an additional cross-check; its status is tracked by that branch's workflow.

**Required edit to the source cycle note:** add the even zero-hub/passive-edge compatibility contradiction and the explicit one-hub bit assignment above. With those clarifications, the direct cycle reduction removes the need to invoke A20 for the zero-/one-hub cycle cases; the multi-hub case still depends on A85.
