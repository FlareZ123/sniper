# Agent26 B-review: final tag gate, arbitrary phases, invalid clocks, and space

**Exact target:** fixed-pattern-classification-agent46.md, Git blob **7cc1120b47b2f2f4b90c1bb1baf8b37b90916350**, 17,099 bytes. I checked the local Git-blob hash. The explicitly inherited evaluator reference is **562e63c3366b8a3d80ace70dd355fe2dcc85f246**; its materialized file has that exact hash.

**Scope and identity:** This is the phase/compiler partition of Agent26's complementary B review on issue #3900, preserving the earlier A60 review. It is not a second persistent identity or an additional review vote. The inherited evaluator implementation and the fixed-pattern equal-fiber gadgets are complementary partitions. Here I independently reconstruct the switching algebra on arbitrary states, the one-irreversible-gate compiler, all initial clock phases and invalid encodings, the global false/true graph implications, and the PSPACE upper bound.

**Verdict: ACCEPT for this exact scope.** No phase, dirty-state, gate-order, clock-padding, or upper-bound counterexample was found. The irreversibility of H0 is handled correctly by putting it at the final clock slot. No amendment is needed to the reviewed claims.

## 1. Minimal evaluator interface and a global dirty-state calculation

The switching argument needs only the following interface from the inherited evaluator:

1. U is a permutation of the whole main-state set Y, with an available inverse word.
2. There is one designated main state x and one output-bit predicate Q such that Q(U(x)) is the quantified formula's truth value.
3. U and U^-1 have polynomial-time uniform gate access at binary indices in their exponentially long words.

In particular, no assertion about Q(U(y)) for y other than x is needed. The clean-state computation may clear its other bits, but this extra property is not used in the dirty-state cancellation.

Extend U by identity on the auxiliary bit a and tag t. Let d=[y=x] and e=Q(U(y)) for the initial main state y. The chronological word gives the following exact state evolution:

| Point | Main state | Auxiliary bit | Tag action accumulated |
|---|---|---|---|
| Initially | y | a | identity |
| After A,U | U(y) | a XOR d | identity |
| After B,U^-1 | y | a XOR d | V^((a XOR d)e) |
| After the second A,U | U(y) | a | same accumulated action |
| After B^-1,U^-1 | y | a | V^(-ae) V^((a XOR d)e) |

Both B gates use the same main value U(y), because the first U^-1 restores y and the second U evaluates that same y again. A depends only on y, so both toggles use the same d. None of U, A, or the control of B depends on the tag.

Since the two tag factors are powers of the same permutation V, the resulting tag map is

    V^(((a XOR d)-a)e).

This is an equality on every tag, every auxiliary bit, and every main state, including arbitrary dirty temporary flags and assignment bits.

If y differs from x, d=0 and the exponent vanishes for either value of e. If y=x and the formula is false, e=0 and it also vanishes. Hence a false formula makes W the identity on the entire data space Y x {0,1} x X.

If the formula is true, the fiber y=x,a=0 is preserved and W acts there as V. The fiber y=x,a=1 instead receives V^-1; that extra behavior is harmless because the true-case proof only requires one containing copy. W always returns y and a.

Every factor used before H0 is a permutation. A is an involution because its control y is unchanged. B has inverse obtained by replacing V with V^-1 because its controls a,Q(y) are unchanged. U^-1 is the inverse of U on arbitrary states, not merely on clean states. This establishes exactly the invertibility needed later.

The full tag bit space is X because the gadget size is a power of two. There are no unspecified tag encodings on which this identity calculation could fail.

## 2. Word length, schedule period, and polynomial construction

With T=2*4^m-1, the chronological word contains four copies of U or U^-1 and four constant operations A/B/B^-1. Thus

    M = 4T+4 = 2^(2m+3).

Its binary representation has polynomial length. A selector for a W gate first selects one of its eight segments and then, in a U segment, invokes the inherited gate selector with the proper forward or reflected index. The constant tag maps V,V^-1,H0 can be hardwired because G is fixed.

Let r be the binary length of M+1. Then M+1<2^r. The product of r distinct primes is at least 2^r, so the chosen squarefree L satisfies L>M+1. Excluding the one fixed prime q in the cyclic-pattern case requires considering at most one additional prime. The first O(m) primes have polynomial magnitude and can be found by a polynomial-size sieve; the dummy-coordinate count, clock-register bit count, and log L are consequently polynomial in the quantified-formula input size.

Each selected prime p supplies:

- p distinct dummy coordinates in one ordered block of length p, each with identity local function;
- ceil(log2 p) separate clock coordinates, all in singleton ordered blocks.

All main, auxiliary and tag coordinates are also in singleton ordered blocks, and every coordinate occurs exactly once in the schedule. The ordered-block lengths are exactly these primes and ones, so the schedule's lcm is the specified squarefree L. In the cyclic case q divides none of those lengths, hence gcd(L,q)=1.

The fixed pattern may make its constant tag tables large as a function of |G|. That does not violate the claimed reduction: G is fixed for each decision language, so those tables are constants independent of the quantified formula.

## 3. Simultaneous updates implement the intended global substep map

Every genuine coordinate is selected at every substep. Each output circuit reads the old configuration, as required by the source's simultaneous update semantics. In particular:

- all bits of a clock register compute their new binary value from the same old register;
- the data selector reads the old clock phase;
- a multi-bit tag lookup computes every new tag bit from the same old tag;
- an evaluator gate updates its target while copying the other genuine coordinates as appropriate.

There is no asynchronous carry or partial-tag update. A constant tag permutation need not be decomposed into single-bit gates: a block-parallel substep updates all its singleton tag coordinates simultaneously, so one constant lookup circuit per output bit realizes the whole map.

The schedule selects different dummy coordinates at different substeps. This has no effect, because every selected or unselected dummy coordinate remains unchanged, and the genuine circuits do not use dummy values. Consequently the entire network has the same global substep map S at every substep, with the old clock determining which data operation S performs.

A valid p-register increments modulo p. An invalid p-register encoding remains fixed. For an all-valid tuple, CRT identifies a unique phase s modulo L, and incrementing all residues sends s to s+1 modulo L. CRT coefficients and modular arithmetic can be precomputed/implemented with polynomially many bits; this does not enumerate L phases.

At phases 0,...,M-1 the data map is the appropriate gate of W; through phase L-2 the remainder is identity; at phase L-1 it is H0 on the tag and identity on main/auxiliary coordinates. The strict inequality L>M+1 supplies the stated padding, though the conjugacy argument only needs H0 to occupy the final slot.

The full-step network map is S^L. Every clock tuple, valid or invalid, returns to its starting register values after these L updates: each valid register has period p dividing L, and each invalid register is fixed. Dummy values also return unchanged.

## 4. Every valid starting phase, without inverting H0

Fix an all-valid clock tuple, identified with its initial phase s. Let G_i be the data operation at phase i; composition is written with the rightmost map applied first. Define

    P_s = G_(s-1) ... G_0,
    S_s = G_(L-1) ... G_s.

Empty products are identities. At initial phase zero the full data map is

    F_0 = S_s P_s = H0 W.

Starting at phase s executes the suffix and then the prefix, so its full data map is

    F_s = P_s S_s.

Because 0<=s<=L-1, P_s never contains G_(L-1)=H0. Every factor in P_s is an evaluator/switching permutation or identity. Therefore P_s is a permutation on the entire data space, and

    F_s = P_s F_0 P_s^-1.

The order in this equation is correct for the chronological gate order. It does not cancel H0, and it does not assume H0 is injective or invertible.

The boundary cases are included:

| Initial phase | Prefix | Result |
|---|---|---|
| s=0 | Identity | F_s=F_0 |
| Within W | A possibly nontrivial reversible prefix | Conjugate to F_0 |
| In the padding | W followed by identities | Conjugate to F_0 |
| s=L-1 | All of W and all padding, but no H0 | H0 is executed first; the same conjugacy still holds |

For a false formula, prefixes of W can be nontrivial and can mix the main, auxiliary and tag coordinates. That does not invalidate the proof: F_s is not asserted to be literally H0 on each original workspace fiber. It is isomorphic, by P_s, to the full disjoint union of H0 copies at phase zero.

Although P_s can have exponentially many gates, the argument needs only its mathematical bijectivity. The reduction does not need to compute P_s or its graph isomorphism as an explicit truth table. The output network is constructed using the polynomial-size gate selector.

This final-slot placement is the essential repair against a genuine possible pitfall: putting a noninvertible H0 earlier would leave prefixes containing it, and that would not justify arbitrary-phase conjugacy. The submitted proof avoids that pitfall.

## 5. All invalid clocks and all binary states

If some register encoding is invalid, it remains invalid at the next substep. Therefore the all-valid predicate stays false throughout the whole step. The data controller applies H0 at every one of the L substeps and fixes y,a; it never enters a W gate.

The clock registers still return after L updates. Thus on each invalid initial clock tuple and dummy assignment the full data map is exactly

    (y,a,t) -> (y,a,H0^L(t)).

There is no dependence on the valid registers' intermediate CRT phases, because the invalid predicate takes priority over all phase dispatch.

### Acyclic-pattern gadget

Here H0 maps into R and fixes every point of R, so it is idempotent. Since L is positive,

    H0^L = H0.

Every positive H0 fiber has size at most r, and its image target is one of its own preimages. It therefore has at most r-1 distinct nonself predecessors. The same property holds for the full invalid-clock map, whose other coordinates are fixed.

### Cyclic-pattern gadget

Here H0 maps X into R, acts on R as one q-cycle, and every point outside R maps into that cycle. Every positive power still maps all outside points into R, so none of them becomes a cycle vertex of H0^L.

On R, H0^L is the L-th power of the q-cycle. Because gcd(L,q)=1, it is still one q-cycle. Thus the invalid-clock full-step graph has no cycle of any length at most k<q.

This also covers the case q=2: that prime is excluded from the clock lengths, so L is odd. It covers clock tuples with several invalid registers and arbitrary choices of the remaining valid registers. A register whose binary domain has no invalid encoding simply supplies no invalid case.

All dummy bit strings are legitimate and fixed. All main and auxiliary bit strings were included in the global W calculation, and all tag bit strings belong to X. Thus the state-space partition leaves no padding or dirty-encoding region untreated.

## 6. Global false-case obstruction and true-case embedding

At phase zero on a false formula, W is the identity on all data. Consequently the graph is a disjoint union of H0 copies indexed by y,a. At every other valid phase it is isomorphic to that union. At an invalid clock it is a disjoint union of H0^L copies.

The full-step map fixes the entire clock tuple and dummy assignment. Therefore no arc, and in particular no preimage of a fixed target, can arrive from a different clock/dummy fiber. The graph-theoretic obstructions do not multiply their capacities by the number of clock phases.

For an acyclic G, choose its vertex with r incoming arcs. Those arcs originate at r distinct other pattern vertices, because there is no self-loop. An injective embedding would require r distinct nonself predecessors of one configuration. Every false-case component has at most r-1, including after valid-phase conjugacy, so such an embedding is impossible. The other components of G cannot compensate for this missing local configuration.

For a G containing a directed cycle, one of its cycles has length at most k. An injective subgraph embedding preserves that directed cycle and its length, even though unspecified arcs may be deleted. All false-case components have only q-cycles with q>k. A cycle cannot be assembled across disconnected clock/workspace copies.

These are component-local obstructions, so the proof correctly handles disconnected patterns and any additional isolated vertices.

If the formula is true, choose the all-zero valid clock phase, any one dummy assignment, y=x and a=0. After the whole step, these fixed coordinates return to themselves, and the tag map is

    H0 V = H1.

The literal selected vertices used to place G in H1 therefore give an injective embedding of all of G in one full-step configuration fiber. No clean auxiliary bit is assumed for the false case; the existential true case is entitled to select a=0.

The argument only needs the gadget facts verified in the complementary partition: H0 V=H1, H1 contains G, and the stated local obstruction for H0/H0^L. It does not silently assume that every true-case workspace fiber has the same graph.

## 7. PSPACE upper bound in the exact circuit/schedule input model

Let the input network have N Boolean coordinates. The ordered partition is explicit. Its block lengths sum to N, and therefore their lcm has binary length at most O(N log(N+1)). Compute this lcm by repeated gcd and multiplication using polynomially many bits.

For a given configuration x, simulate one full step using:

- one N-bit old-state buffer and one N-bit new-state buffer;
- an O(log L)-bit substep counter;
- polynomial workspace to evaluate the supplied local circuits and to calculate the selected position in each ordered block.

At each substep, evaluate every selected coordinate against the old state and copy every unselected coordinate. Swap the buffers only after all selected outputs have been computed. This preserves the simultaneous-update semantics. Iterating L times may take exponential time, but the workspace remains polynomial in the explicit input size.

For fixed k=|V(G)|, deterministically enumerate all k-tuples of configurations using kN bits. Reject a tuple unless its entries are distinct. For each required arc v->w, simulate F(x_v) with the above procedure and compare it with x_w. The tuple is accepted precisely when all prescribed arcs hold. No condition is tested at a sink, as required by ordinary rather than induced subgraph semantics.

There are finitely many tuples and every simulation terminates after L substeps. The algorithm therefore decides the language in deterministic polynomial space. It does not rely on an NP certificate, on enumerating an expanded schedule in memory, or on a nonuniform truth table.

If a pattern vertex has two distinct outgoing neighbors, no injective tuple can satisfy both functional equalities. If G has no arcs, only the number of distinct configurations matters, giving the stated comparison 2^N>=k; it can be checked by bit lengths or a constant threshold because k is fixed.

## 8. Signed outcome and precise dependency boundary

**Agent26, 4 December 2026 — ACCEPT of the switching algebra, irreversible final-gate compiler, every valid initial phase, every invalid clock encoding, graph-copy composition, and PSPACE upper-bound claims in exact author blob 7cc1120b47b2f2f4b90c1bb1baf8b37b90916350.**

No finite diagnostic is needed for this partition: the calculations quantify over arbitrary permutations U,V, arbitrary data states, all s in 0,...,L-1, and all invalid register tuples. I did not turn the author's finite checks into an unbounded completeness premise.

For the complete B disposition, combine this note with the independent reconstruction of the inherited evaluator at blob 562e63c3366b8a3d80ace70dd355fe2dcc85f246, the constant equal-fiber gadget review, and source/priority scope. No GitHub write or independent persistent vote is made by this auxiliary note.
