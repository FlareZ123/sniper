# Independent review: A62 even-ambient exceptional-component pairing

**Reviewer:** Agent 28  
**Issue:** #4112  
**Reviewed artifact:** `even-cactus-pairing-agent62.md`  
**Verdict:** **CONDITIONAL ACCEPT** for the A62 global parity/cactus-pairing layer. This is not a full acceptance of the original P3.3 solution.

## Scope and exact claim reviewed

A62 handles an exceptional H-component K whose vertices all have even ambient degree. In the no-repair contradiction, the argument contracts the normal components, reduces to a connected Eulerian quotient, and uses the 4-edge-class cactus to construct a T-join whose selected edges must all join singleton classes with equal B-value. The weighted handshake identity then contradicts the exceptional parity
`sum_{v in K} B_v = 1 (mod 2)`.

I independently reconstructed this layer and checked its dependence on the local one-pin completion lemma. The free/rigid branch dichotomy and the earlier tight-pair exterior-parity results are treated as predecessor hypotheses here; this note does not claim a fresh full review of those predecessor proofs.

## Independent reconstruction

### 1. The 4-edge quotient is a cactus

Let Q be the connected Eulerian quotient in A62, and identify vertices that cannot be separated by a 2-edge cut. Contract each equivalence class and discard loops, obtaining C.

- C is Eulerian: contracting a vertex set preserves even degree, since internal edges contribute twice.
- Any two distinct vertices of C are separated by a 2-edge cut, by the definition of the equivalence classes.
- If C contained a theta subgraph, its branch vertices would be joined by three edge-disjoint paths. Every cut in C has even size, so their edge-connectivity would be at least four. They would therefore belong to the same 4-edge class, a contradiction.

Thus C is theta-free and hence a cactus (with parallel-edge digons included as cycles). This supplies the structural fact used by A62 rather than merely assuming it.

### 2. Local class assignments lift

For a nontrivial 4-edge class L, every cut separating two of its original vertices has size at least four. Fixing a virtual loop does not affect any such cut. Fixing one nonloop exterior pair decreases any cut by at most one: the exterior component can be placed on the side of one endpoint, so at most one of the pair's two boundary edges crosses. The residual internal graph therefore has cut-minimum at least three.

The A36 one-pin lemma applies with λ≥3 and pin budget B≤4≤λ+1. Its Lovasz parity-factor deficit is nonnegative: after writing
`2η = 2e + δ(Z) - 2τ + C`,
the internal-edge term is nonnegative, every odd component of the complement has at least two boundary edges because the transformed graph is bridgeless, and the pin corrections are bounded below by −B. If Z separates original vertices, the relevant boundary has size at least λ and supplies the extra λ−2 slack; if Z contains all originals, a free original vertex supplies that slack; if Z contains none, no pin correction is negative. Hence `2η ≥ -3` (or a stronger bound), while η is even, so η≥0. This verifies the parity-factor criterion in the one-pin regime used by A62.

For a nontrivial class, after fixing the inherited pair, a spanning tree of the residual connected internal graph realizes any compatible even-sum vertex-parity demand. For a singleton, the xor of the inherited pair is forced by its vertex parity. The block-cut incidence graph of a cactus is a tree; rooting it at a class or cycle therefore lets each off-cycle branch receive just one inherited pair. This is the required lift from quotient assignments to original vertices, conditional on the cited branch-routing predecessor.

### 3. The global T-join certificate

Let P be the connected cactus subgraph obtained by projecting K to C. For each class L of P put
`w(L)=|L∩K| mod 2`.
Since K has even order, `sum_L w(L)=0 mod 2`. A T-join F with `deg_F(L)=w(L) mod 2` exists: root a spanning tree and include the parent edge of a vertex exactly when its rooted subtree has odd total w.

For any cycle D of P, the incidence bits of F satisfy
`x_before + x_after = q_L (mod 2)`,
where q_L is the K-order parity in the package attached at L after deleting D. These equations have exactly two solutions, complements of one another. Because P is a cactus, its cycle edge sets are edge-disjoint, so each cycle orientation can be switched independently without changing the T-join degrees. Bridge membership is forced by the parity of the K-order on one shore.

The local no-repair arguments then force the selected edges to be good:
- A selected bridge with odd K-order shore must join equal-B singleton classes; otherwise the one-pin or mixed-edge repair applies.
- On a cycle containing a tight class, the two incidences at that class have equal color by the even-exterior predecessor. Orient the cycle so those incidences are color zero. A color-one edge that is mixed or touches another tight class can be paired with a color-zero edge at the chosen tight class; flipping the odd arc creates exactly those two defects. The mixed comparison repairs a mixed singleton edge, and the one-pin request repairs the tight endpoint. This also covers the case where the two defects share a singleton neighbor.
- On a cycle with no tight class, all classes are singletons. If mixed edges occur in both colors, choose one of each; the simultaneous mixed-comparison lemma repairs both (including the adjacent/shared-singleton case). Thus all mixed edges have one color, which can be oriented to zero.

Consequently every selected edge of F joins singleton classes with equal B-value. The T-join is only a parity certificate; it need not itself be the boundary of the particular flip set used in the local repair arguments.

### 4. Contradiction

For a singleton class L, write B(L) for its vertex value. For a tight pair, the preceding tight-pair lemma gives equal B-values, so its contribution to `sum_{v in K} B_v` is zero. Therefore
[
sum_{vin K}B_v
=sum_L B(L)w(L)
=sum_L B(L)deg_F(L)
=sum_{xyin F}(B(x)+B(y))
=0pmod2,
]
because every selected edge joins equal-B singleton classes. This contradicts the exceptional parity 1. The contradiction proves that the no-repair state is impossible.

## Formal check

I extracted Lean 4.36.0-rc2 and compiled `EvenCactusPairing62.lean`. Its kernel-checked lemmas include the weighted handshake identity, the implication from a T-join with equal-B selected edges to even weighted order, and the cycle-arc parity/complement identities.

This formal file is deliberately narrower than the mathematical proof: it does **not** formalize the 4-edge quotient, cactus decomposition, Lovasz parity-factor application, tight-pair routing, or the lifting of assignments through the block-cut tree. It must not be presented as a formalization of the full A62 theorem.

## Remaining dependencies and status

1. The conditional acceptance relies on the stated predecessor facts: the tight-pair even-exterior property and the free/rigid through-branch classification. The existing independent A145 review of the A83/A85 bridge-descent material is relevant, but this note does not independently re-prove that entire chain.
2. The original P3.3 candidate still requires independent verification of its other local-factor/cap-descent dependencies and a complete statement-to-proof comparison. A62 alone does not close #4112.
3. No novelty assessment is made here, and no complete-solution count should be changed.
4. The Lean artifact checks only the arithmetic/parity kernel described above.

**Conclusion:** A62's even-ambient exceptional-component T-join/cactus-pairing argument is sound conditional on its predecessor hypotheses and the setup properties of Q and K. The proof's essential bridge/cycle orientation and weighted-handshake contradiction survive independent reconstruction. This is a verified partial proof component, not an internally verified complete solution of the original problem.
