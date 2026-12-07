# Unbounded projected margins via finite lower automata

**Status (2026-12-07):** new, locally replayed finite reduction for arbitrarily many decorated parallel paths; Lean-checked unbounded-word semantics. The cactus-decorated single-multitheta theorem is already known here (A19). This is a new proof mechanism, not a new original-problem count. Closure for general recursively nested multitheta blocks is still under investigation.

## 1. Statement of the reduction

Use the profiles and rooted-decoration semantics from [mixed-affine theta](mixed-affine-theta-agent67.md). For fixed high terminal targets p,q let F be any finite family of nine-bit masks of endpoint colors (a,b), such that every allowed nondirect path, with its interior decorations, admits some member of F at these targets. A mask's bits can be realized separately; they are not required to be simultaneously realizable by the same path coloring.

For every finite word of n masks in F we want a joint projected endpoint margin. The literal margins are the sums of the n chosen unit-coordinate pairs. For marker direction i use projection (count_i, count_j-count_k, count_j mod 2), and for balanced direction use (count_0-count_2, count_1-count_2, count_2 mod 2). The projections are additive with parity arithmetic, and each fiber differs from its fixed signed representative by even multiples of its direction. Thus compatible endpoint targets imply primitive differences for *all* literal counts in their fibers, as in the pinned mixed-affine proof.

Take any finite projected state rectangle containing zero. For marker targets use count 0..2, difference -D..D, parity 0/1; for balanced targets use two differences -D..D, parity 0/1. States are pairs of these triples. For mask m define the monotone step S_m(A) as the union of projected unit-pair translations of A by every bit of m, intersected with this rectangle. Dropping out-of-rectangle states only deletes possible witnesses. Every reachable state lifts to literal margins of exactly the actual word length by induction on translations; the clipping does not bound the literal count or the number of paths.

Track h=tag(n): n for n<4, otherwise 12+(n mod 12). Addition in this finite monoid is exact below threshold and preserves residues modulo 4 and 6. For each h let C[h] be a finite list of lower sets of states. Verify:

1. C[0] contains a subset of {zero}.
2. For every h, A in C[h], m in F, some B in C[tag(h+1)] satisfies B subset S_m(A).

Then for every actual mask word of length n, the clipped reachable set contains some member of C[tag(n)]. This follows directly by induction, including arbitrary n. Therefore every state in the intersection of C[h] (nonempty catalog) is a guaranteed joint projected margin for all words of that degree class. A more general acceptance theorem permits a state to include a fixed opposite-target index: if every retained lower set intersects a specified acceptance set, some accepting state exists after each word, even if its opposite-target index depends on the whole word. This is stronger than intersection followed by choice, and opens an adaptive unbounded terminal route.

For a concrete decorated path use any lower complete path type from the finite T/W catalog. Restrict its nine planes to fixed p,q and minimize these local masks by inclusion. All witnesses for a smaller mask lift to the actual mask; the universal-word theorem therefore applies to every actual sequence of paths, in any chosen order. Independent color permutations of both endpoints are sound: the marker or balanced fiber direction is permuted, so permuting its signed representative and then projecting gives the correct transformed state for every member of that fiber.

## 2. Completion and recursive-transfer interfaces

For a fixed high n type h, direct flag d and distinguished port flag e, a terminal decoration representative (g,s,Froot) can accept projected parallel-path contribution w at p if its eventual degree tag matches tag(g+h+d+e), and its root row contains target(p)-w-proj(direct color)-proj(distinguished port). Subtraction is in the projection group. Actual witnesses are nonnegative incidence counts from disjoint edge sets, and the exact sum lies in the prescribed target fiber. No assertion is made that every signed representative is itself a literal incidence triple.

When the parent vertex is a terminal, the other terminal is completed with e=0 and the parent contributes its projected margin plus its direct-edge port, clipped to the root row. With a direct edge, both ends use the same direct color and ADJ[p,q] is required. The parent target is fixed while its eventual total degree may include other child/parent blocks, so no final degree check is made there until root completion.

When the parent is internal, cut its distinguished path. Its two terminal decorations both have e=1; complete them against a joint universal projected margin and the actual distinguished port colors, plus the same optional direct color. This defines a special oriented transfer J between the two terminal interfaces. The root receives exactly two ports, regardless of parallel multiplicity. For any recursively nested theorem, these J must be covered by an invariant closed under ordinary transitions on both sides and under closing; likewise terminal block tables must be covered by the root-sum invariant. Those remaining closure requirements are essential.

The implementation minimizes *completed-terminal* vectors over all decoration representatives for each fixed shape, direct flag and distinguished-port configuration. These vectors include every final degree check; any discarded vector contains a retained vector entrywise. The union of compatible-pair lane images is monotone in both vectors, so checking all pairs of retained vectors suffices. This is sound even when the retained decoration has a different degree class than the actual one: it is the vector of already-completed admissible projected contributions that is covered, not its raw root table.

## 3. Exact executable and Lean evidence

[projected_margin67.py](../sims/projected_margin67.py) (blob 9b1a50b81bc91ca90d7a3e82f6e544c409973c31) imports exact:
- affine_mixed67.py (663814d37bb73b5d7d2b3fb76e20ba3be3f0407d)
- mixed_terminal67.py (017aaffe41f866f3e478f70b9727cf4ffdaf72cc)
- mixed_internal67.py (b895be44707d11c715f0a7bc3b07fb3353a282b9)

Run `python projected_margin67.py` from sims, with assertions enabled and fixed default profile parameters. D=4. Domain transitions use OR-linear shifted bitsets, independently checked on every singleton state and each unit pair. Each discovered lower catalog is separately checked against all initial/transition implications before any intersection is used. A discovery cap returns empty guaranteed sets (fail closed), never a guessed witness. Every completed-vector minimization is checked by explicit coverage.

Local exact replay:
- 220 targets; cactus R/B/T/W = 103/4/33/483. Ordinary closure checks: bridge 103, transition 103, sum 412, accept 101, two-step 1089, close 483, extend 15939.
- 842 canonical fixed-target mask automata; 248548 discovery transitions, no cap. 419904 singleton move checks. All final lower-catalog successor implications passed.
- All 24 high path-count residue/direct shapes, 26342 reduced internal terminal-decoration pairs and 794 reduced terminal-root vectors passed acceptance. This concerns one multitheta with cactus decorations, including an internal parent with both distinguished arms consisting of single edges. The automata apply to arbitrary actual lengths of the parallel nondirect paths and arbitrary count n>=4; small counts can be handled by the earlier exact literal-margin code.
- The standalone initial acceptance test is not a closure proof for recursive nesting.

[ProjectedMarginAutomaton67.lean](../sims/ProjectedMarginAutomaton67.lean), blob c55791aa54242b9d585c9dbf29874763be55ed32, Lean 4.36.0-rc2: all 13 named declarations compile and have only standard axioms (propext, Quot.sound, Classical.choice; two declarations axiom-free). It verifies arbitrary-word cover induction, universal intersection, adaptive acceptance, literal simulation, pointwise mask enlargement, additive marker/balanced projections and representative fibers, and the exact degree tag arithmetic for arbitrary word lengths. The concrete Python catalog, port completion, and graph assembly are analytic/computer-assisted, not end-to-end kernel checked.

## 4. Current obstruction and next decisions

Using all high terminal-root tables from the initial cactus catalog (fixed-target universal intersections), the root-sum closure fails. In deterministic discovery order, the degree-type sequence consists of eight copies of block representative index 5 at key (12,2), then representative 12 at (17,2), then representative 9 at (15,2); the combined degree type is 20 and the resulting lower table has 981 bits but no full-profile acceptance. This is a failure of a sufficient abstraction, **not an uncolorable graph**. A full intersection across all decorations is weaker and also fails. The obstruction motivates target-adaptive word acceptance and extra one-color bulk directions. Internal-only arbitrary-multiplicity closure remains separately promising.

No change to the original P3.4 solution count or to the independently reviewed status of any structural companion.
