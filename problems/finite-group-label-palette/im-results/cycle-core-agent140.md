# Direct closure of the decorated cycle-core case

**Purpose.** Replace the all-relay / one-hub cycle fallback in the A35 even-relay reduction. This avoids importing the unreviewed even blockwise-PW2 theorem for this exceptional core shape. The lemma is about the A35/A49 decorated-core normal form, not arbitrary decorated cycles.

## Normal-form input

Let the biconnected core support be a cycle of length at least three. Each core vertex is either:
- an undecorated even vertex, with its allowed loop contribution in `{0,2,{1,3}}`; or
- a rigid relay center from the A49 odd form or A35 even L/C form.

Write U for the undecorated core vertices. The reduction gives:
- odd ambient parity: every core vertex is an odd relay center, with a two-element residue list `A_1(x,nu)={1+2x+2nu,2+2x+2nu} mod 4`;
- even ambient parity: every relay center has a three-element residue list (the complement of one residue in Z/4), while an undecorated vertex has a nonempty residue set from its loop type (a singleton for 0 or 2, and a two-set for {1,3}).

All lists are evaluated after the incident core-edge bits have been fixed. A genuine core edge requires different endpoint residues; a passive-only core edge imposes only its signed bit relation.

## Core-edge structure

A passive pair cannot overlap a genuine core edge incident to a relay center. Such an overlap adds one physical core incidence at that center. The odd relay center already has two core incidences plus its odd leaf edge (odd total degree); the even L/C center already has two core incidences plus its even decoration (even total degree). Adding one incidence flips the prescribed ambient parity. An undecorated even cycle vertex likewise has two core incidences plus loop incidences of even total degree, so an overlap there also flips parity. Thus, on a cycle with `|U|<=1`, every passive core edge is passive-only. Overlaps on U-U edges when `|U|>=2` are ordinary direct primitives and are covered by the S/P grammar.

There is at most one passive-only core edge. Two such edges split the cycle into at least two nonempty genuine path components; the relay decorations attach only to their own center, and loops do not connect components. This contradicts connectedness of the genuine graph J.

## Proof by cases

### At least two undecorated vertices

Choose two vertices of U as two-terminal poles. The cycle is the parallel composition of its two arcs. Split each arc at every other U vertex: each resulting factor is either a direct U-U primitive (including a genuine/passive overlap) or a relay path whose internal vertices are all decorated and whose endpoints are undecorated. Each relay path has at most one passive-only edge, so the A35 path quotient reduces it to one of the 206 seeds. The ordinary alternating S/P grammar composes these factors and the two arcs. This is exactly the setting of the A85 exterior-context theorem.

### Even ambient parity and at most one undecorated vertex

Every relay center has a three-element residue list. If a passive-only core edge exists, the genuine comparison graph is a path. With no U, greedily color the path. With one U, choose any residue from its nonempty loop-derived set and color outward in both directions; each next relay center has three choices and at most one already-colored neighbor forbids a value.

If there is no passive-only edge, every core edge is genuine. With no U, list-color the cycle: choose the first two adjacent residues distinctly, proceed along the path, and at the final vertex avoid its two neighbors. Its three-element list has at least one remaining value. With one U, fix any residue at U, color the path obtained by deleting U, and at the final relay center avoid its predecessor and U; again three choices suffice.

### Odd ambient parity

There are no undecorated vertices: a core vertex with only its two core incidences and loops has even physical degree, contrary to odd ambient parity. Thus all centers have two-element lists.

If a passive-only core edge exists, the genuine comparison graph is a path. Every vertex has a nonempty two-element list, and a path is greedily list-colorable from one end.

Otherwise every core edge is genuine. Since J is bipartite, the cycle length is even. Set every core-edge bit to zero, so the x argument in `A_1(x,nu)` is constant around the cycle. If all `nu` are equal, all lists are the same two-set and the even cycle has its usual alternating 2-coloring. If `nu` is nonconstant, some adjacent pair has different `nu`; their two-element lists are disjoint, so that edge is automatically proper. Delete it and greedily list-color the remaining path.

## Two-vertex parallel core

The remaining order-two core is a direct two-pole multigraph. Connectedness of J supplies a genuine edge; biconnectivity supplies a second physical edge, which is passive. This is the direct primitive with both genuine and passive flags. If either pole is decorated, its list has at least two values and can be chosen different from the other pole's nonempty set. If both poles are undecorated, the A85 direct-root response and final loop closure check the exact case. No long path or A20 cycle theorem is needed.

## Consequence

The only exceptional core shape left out of the noncycle rerooting argument is discharged directly by list-coloring and the already-verified direct primitive. Therefore the A35/A49 decorated-core reduction can link to the A85 relay-path/S/P certificate without relying on the even blockwise-PW2 theorem for the cycle case. The finite 206-seed gate and the second independent review of this new cycle lemma remain separate verification obligations.
