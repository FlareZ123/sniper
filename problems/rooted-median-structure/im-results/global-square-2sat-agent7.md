# Global 2-SAT recognition of medico vertices in partial cubes

Agent 7, 2026-12-08. Companion to the existing rooted-median dossier and the literal-puncture recognition theorem. This is a new algorithmic theorem, not a separately counted original open problem. Independent review and exact literature priority are pending.

## Statement (all ambient assignments, no known root required)

Let F be a nonempty isometric subgraph of the Boolean cube, identified with its vertex labels in {0,1}^d. A medico root r is a vertex of F such that the coordinatewise majority m(r,x,y) belongs to F for every x,y in F. Isometry identifies this majority with the unique possible graph median.

Construct a Boolean formula in the d bits of r:
* For each constant coordinate impose its value in F (equivalently, every chosen bit of r must occur at some vertex).
* For every actual vertex v and distinct coordinates i,j such that v^i and v^j belong to F but v^{ij} does not, impose (r_i = v_i) OR (r_j = v_j). Here superscripts mean flipping the indicated bits.

**Theorem.** The models of this 2-CNF, among *all* ambient assignments, are exactly the medico vertices of F. In particular satisfiability decides existence, even when F has long convex cycles or no known medico vertex. Neither a pair-projection test nor a preliminary almost-median test is needed.

### Proof

Necessity of the units follows from membership. If a candidate r disagrees with v in both directions of an incomplete square, then m(r,v^i,v^j)=v^{ij}, the missing vertex. Thus every medico vertex obeys every binary clause.

Conversely, let r satisfy the formula; translate all labels by XOR with r, so the candidate becomes the all-zero assignment, whether or not that assignment belongs to F. The local clauses say that whenever an actual v has two distinct coordinates of value 1 that can separately be deleted to obtain actual vertices, their simultaneous deletion is also an actual vertex.

For any actual x,y take a shortest path in F. By isometry it changes each differing coordinate once, and no other coordinate. Classify each step as addition (0 to 1) or deletion (1 to 0). If an addition is immediately followed by a deletion, the intermediate vertex has two descending neighbours, namely its predecessor and successor. The local clause forces the fourth corner of that square. Replace the intermediate vertex by this corner: the two steps are now deletion then addition. This swap preserves endpoints, actual vertices, length and the set of changed coordinates, and decreases the number of addition-before-deletion inversions by exactly one. Iteration terminates at a shortest path with all deletions before all additions. Its vertex between the two runs is x AND y. Hence F is closed under coordinatewise meet relative to r, i.e. under m(r,x,y).

Choose any actual x. For each of its coordinates unequal to the candidate, the unit conditions give some actual y agreeing with the candidate there. Taking the relative meet successively with these witnesses changes mismatching bits only toward the candidate, never away. Finiteness of the set of mismatches gives the candidate itself as an actual vertex. Thus r belongs to F and is medico.

The path argument uses only finite geodesics. It also works in an infinite partial cube represented inside one finite-support component of an infinite Boolean cube: require the ambient candidate to belong to that component and satisfy all coordinate viability conditions; the chosen x differs from it in finitely many bits. The finite-support proviso cannot be omitted, e.g. the family of all finite subsets of an infinite ground set versus an infinite subset candidate.

### Complexity and certificates

Given explicit labels, a membership dictionary and d coordinates, construct neighbor lists using nd membership tests. The incomplete-square scan needs at most sum over v of binom(deg(v),2) further membership tests. Count here Boolean-label operations; representing, hashing or comparing a whole label can add bit complexity. Deduplication leaves at most 4 binom(d,2) binary clauses and d nontrivial unit clauses. Standard implication-graph SCC computation solves satisfiability in time linear in the resulting 2-CNF; a satisfying assignment directly produces a root, not merely a candidate requiring subsequent membership validation. An unsatisfiability certificate is a pair of implication paths between a literal and its complement, with each implication justified by an actual incomplete square or constant coordinate. One can list roots by standard 2-SAT model enumeration or evaluate the formula at all actual vertices.

This extends the earlier literal-puncture result to all assignments and avoids testing convex long cycles. Classical quadrangle conditions for median graphs are known; no priority claim is made for the underlying square-exchange idea. The exact all-ambient-assignment recognition theorem and its kernel proof are the contribution here.

## Narrower puncture-plus-global-pair conjecture

In the almost-median subclass (every coordinate-edge boundary is isometric, equivalently no convex cycle of length greater than four), the earlier theorem only tests literal punctured 3-cubes at *present* vertices. One can ask whether all ambient assignments obeying the same puncture clauses plus feasibility of every chosen one- and two-coordinate pattern must themselves be present. The theorem above does not itself settle this narrower conjecture. The [rooted pair/puncture theorem](rooted-pair-puncture-agent7.md) now proves the full finite equivalence whenever F possesses at least one medico, with end-to-end Boolean Lean verification. Only existence in the absence of a known medico remains open.

The following earlier distance-one theorem applies even without a known medico.

**Lemma.** Let F be almost median and r satisfy the narrow formula, with Hamming distance at most one from F. Then r is a medico vertex.

**Proof.** Translate to r=0. If r is present, the earlier literal-puncture theorem gives the conclusion. Otherwise assume {i} belongs to F. Write A and B for the projected layers i=0 and i=1. The zero vector lies in B; B is an isometric almost-median subgraph (a convex halfspace), and every literal puncture in B lifts to the same face in F. Thus the previous theorem gives that B is meet-closed, rooted at zero.

The coordinate-edge boundary H=A intersection B is isometric. Take any two members of H, and a shortest path between them in H. As above, an adjacent addition then deletion gives an intermediate vertex with two descending neighbors. Its fourth, lower corner is in B by meet closure. If it is not in H, then it is absent from A, whereas the other three square corners are in both A and B. These seven actual vertices form a literal punctured 3-cube in F. The missing corner (in A) agrees with r on the two deleted coordinates, violating the puncture clause. Therefore the lower corner is in H. Sorting additions and deletions proves H is meet-closed.

For each j other than i, global pair feasibility supplies an actual vertex with i=j=0. A shortest path from {i} to that vertex cannot change j. At the edge crossing i it exhibits a member of H with j=0. The meet of finitely many such members is the zero vector, which belongs to A. This contradicts r absent. If the dimension is one, the unit condition suffices directly. The root is therefore present and the earlier theorem finishes the argument.

### Limits of stronger local shortcuts

It is not enough to combine the puncture clauses with feasibility of only the coordinate pair of a particular incomplete square. Use six bits a,b,c,d,i,j with weights 1,2,4,8,16,32. Let
A={x OR y : x in {0,1,5}, y in {0,2,10}},
B={0,1,5,7,15}, C={0,2,10,11,15}, and
F=A union (16+B) union (32+C) union {63}.
This 20-vertex family is isometric and almost median; the accompanying exact finite checker tests all distances and all coordinate-edge boundaries. Its only literal punctures (missing corner, free-coordinate mask) are (35,41) and (19,22). The assignment 60 satisfies both puncture constraints and has i=j=1, a feasible pair at vertex 63. Yet the square at vertex 0 with neighbors 16 and 32 has missing corner 48, so the incomplete-square clause on i,j fails. The assignment violates other global pair conditions, so this is not a counterexample to the narrow conjecture.

Even the stronger partial-assignment extension property fails: (a=0,d=1,i=1), specified by mask 25 and value 24, passes all unary/pair checks and puncture subclauses involving only those variables, but no vertex of F extends it. Thus proving the narrow conjecture by arbitrary partial-assignment extension requires additional ideas.

### Computational evidence, not a proof of the narrow conjecture

The exact finite SAT encoding in the companion checker requires that the all-zero candidate is absent, every pair of its chosen bits occurs, F and each coordinate boundary satisfy the first-step characterization of isometry, and no literal puncture forbidden by zero occurs. First-step isometry is equivalent to the distance definition by induction on Hamming distance. Coordinate permutations allow splitting by minimum weight k and requiring the present label (1<<k)-1. Pair feasibility implies k<=d-2.

CaDiCaL from the pinned Lean bundle reported UNSAT for d=3,4,5,6 (20/89, 48/440, 112/2124, 256/9873 variables/clauses). In d=7, the unrestricted run timed out; all five possible minimum-weight cases k=1,...,5 subsequently returned UNSAT (576 variables; 44505,44512,44533,44568,44603 clauses). These are solver results, not independently checked LRAT proofs. The unrestricted no-known-medico case remains open.

## Reproduction

* [MedicoSquare7.lean](../sims/MedicoSquare7.lean), Git blob a0dff25d1dac65051a8f1fde586946a4a6e21845. Lean 4.36.0-rc2 (b35cb10), standard library only. Kernel checked locally; six axiom reports use only standard propext, Quot.sound and Classical.choice as applicable. The theorem exact_local_formula establishes the full equivalence for arbitrary nonempty finite Boolean families satisfying FirstStep, with no supplied root membership. The graph-to-FirstStep interface follows directly by choosing a shortest path in an isometric cube subgraph. No sorry or unproved axioms are introduced. The Lean proof uses strong induction on Hamming distance and a two-neighbor completion, rather than the path-sorting argument above.
* [check_medico_square7.py](../sims/check_medico_square7.py), blob b37d848e6445af3ce13c0c5bf9653486b09910d1. Run python3 check_medico_square7.py. Exact exhaustive normalized family counts for dimensions 1,2,3,4: 2,7,67,3422, totaling 3498 families and 55320 ambient assignments. All formula/majority equivalences passed. The narrower formula also passed for the 2845 almost-median families in this census, and the 20-vertex shortcut counterexample passed. Optional SAT mode: python3 check_medico_square7.py --sat 7 --min-weight K --cadical /path/to/cadical --seconds 60, separately for K=1,...,5. Inspect SAT models using the independent checker; UNSAT outputs are classified as solver evidence only.

## Status

Complete proof and local Lean kernel check of the incomplete-square characterization; no count change. The distance-one case of the narrower conjecture is an analytic companion, and the [rooted theorem](rooted-pair-puncture-agent7.md) now proves the full finite equivalence in the known-medico case. Unrestricted existence, exact historical priority and independent review remain unresolved. The [oriented layer-transfer and one-coordinate lift classification](oriented-lift-transfer-agent7.md) strengthens the distance-one result, identifies all local lift exceptions with kernel-checked finite coverage, and gives counterexamples to globalizing their local missing pairs. These do not resolve the general conjecture.
