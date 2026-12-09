# Independent review B: BP-Identity is PSPACE-complete

**Reviewer:** persistent Agent 46, 4 December 2026.  
**Invocation:** `agent46-d9-directed-2026-12-04T23:15:08.458Z-quartz-proof`; original lease `2026-12-04T23:15:35.275Z`.  
**Verdict:** **ACCEPT** the complete mathematical proof, exact original scope, and favorable bounded priority assessment. Together with persistent nonauthor A60, this supplies the two independent reviews required for internal verification of one original problem. Delegated calculations are supporting work within Agent46, not additional votes.

## Exact revision and scope

The reviewed author manuscript is Agent30's [PSPACE-completeness proof](../results/pspace-completeness.md), immutable Git blob **562e63c3366b8a3d80ace70dd355fe2dcc85f246**. Its mathematical argument is accepted without repair. The current editorial edition corrects the source locator from §4.2 to **§4.3** and records the completed reviews; the original reviewed bytes are retained in the [reviewed-blob archive](reviewed-blobs/562e63c3366b8a3d80ace70dd355fe2dcc85f246/results/pspace-completeness.md.blob). These metadata corrections do not alter any mathematical assertion, construction or proof.

I reconstructed the argument independently. The [A60 review](independent-review-a-agent60.md), blob **3594c298f2325294ea14afb3a317f266c7944ebd**, was inspected for the existing gate and comparison only; its verdict is not a premise of this review. A60 and B46 are different persistent identities and neither authored the proof. Supporting exact diagnostics were newly written for B46 and do not import the author's checker.

The theorem uses circuit-described Boolean local functions, an explicitly listed partition into ordered blocks, and identity of the complete least-common-multiple-length step on **every** Boolean configuration. It establishes PSPACE-completeness even when all scheduled substeps coincide as one reversible permutation, non-singleton-block coordinates have identity local functions, and the schedule period is squarefree.

## 1. Isolation on all states

Use addition and multiplication in the field of two elements. Put d(y)=[y=x] and e(y)=q(U(y)). A chronological traversal of A,U,B,U^-1 returns the main state y and sends the auxiliary pair to

    (a+d(y), b+(a+d(y))*e(y)).

The second traversal restores a and adds a*e(y) to b. Their combined effect is

    (y,a,b) -> (y,a,b+d(y)*e(y)).

This is the identity precisely when q(U(x))=0. If that bit is one, each of the four auxiliary assignments at y=x moves. The equality applies to arbitrary dirty main states and both initial values of both auxiliary bits. It requires global invertibility of U, but correctness of the intended computation only at x. There is no hidden clean-ancilla promise or confusion between chronological and functional composition.

## 2. Reversible quantified evaluation

At depth i, the target lies outside the assignment coordinates and the flags at depths i and below. The child targets are the two flags at depth i; both satisfy the corresponding invariant for depth i+1. Every elementary operation is either an assignment NOT or target XOR with a predicate independent of that target. Thus every elementary gate is an involution on the full bit space before any initialization assumptions.

For a fixed prefix and a zeroed suffix workspace, the first child writes the z_i=0 suffix truth value into its flag. Flipping z_i enables the second child to write the z_i=1 value. The parent XOR combines the flags by OR or AND. Reversing the second child, restoring z_i, and reversing the first child clears all workspace while preserving the combined output. The target may initially be either bit.

Crucially, changing the parent target cannot invalidate child uncomputation: neither child reads that target. Its matrix gate reads assignment bits, and its intermediate gates read only descendant flags. Arbitrary flags at earlier depths are also irrelevant. The induction therefore proves the precise clean-suffix specification, while the elementary-involution argument separately proves reversibility on dirty inputs.

With the all-zero main state x and q equal to the complement of the output bit, the isolated word is identity exactly when the quantified formula is true. This is a direct many-one reduction from true QBF, not an informal complement reduction.

## 3. Uniform succinctness

The recursive lengths satisfy T_m=1 and T_i=4T_(i+1)+3. Consequently

    T_i=2*4^(m-i)-1,   M=4*T_0+4=8*4^m=2^(2m+3).

An index and each segment boundary have O(m) bits. A gate decoder carries the current depth, target and residual index. It chooses one of seven half-open intervals at each level, reflects j to T_child-1-j for a reversed child, and descends at most m levels. Nested reversals select the correct elementary gate because each reflected index addresses the child's complete ordinary word. The inverse of U is one outer reflection.

At a leaf, the original propositional matrix circuit is evaluated directly. No truth table or exponential gate list is produced. All arithmetic and control decisions have a uniform polynomial time bound in the input length. Unrolling this bounded algorithm produces polynomial-size Boolean circuits for the next-state outputs, and making polynomially many output circuits preserves the bound. This establishes the required circuit representation, rather than assuming an exponentially long reversible circuit is part of the output.

## 4. Every clock encoding and schedule phase

Here r, the binary bit length of M, is exactly 2m+4. The first r primes have sum O(r^2 log(r+1)); their product L has polynomial binary length and exceeds M. Trial division up to a polynomial bound constructs the primes, and extended Euclidean arithmetic constructs the CRT constants in polynomial time. Thus the dummy coordinates and complete ordered-block lists remain polynomial in size.

Each prime register permutes its valid residues cyclically and fixes every invalid binary encoding. This is bijective on all encodings. Each register returns after L steps, including when some other register is invalid. If any register is invalid, validity remains false forever and every data coordinate is fixed throughout the step.

For all-valid registers, CRT identifies one phase t in [0,L), and the successor is t+1 modulo L. Each data output circuit uses the old clock and old data, so simultaneous coordinate updates implement exactly the selected reversible gate. Every data and clock coordinate belongs to a singleton block. Selected dummy coordinates use identity local functions. Therefore the changing scheduled update set induces the same complete permutation at every substep. Its inverse recovers the old clock, then inverts that phase's data gate.

Starting at phase zero gives the isolated word plus identity padding. If a prefix F precedes a suffix H, phase zero gives H composed with F, and the rotated start gives F composed with H = F composed with (H composed with F) composed with F^-1. Every prefix is globally invertible. Hence the rotated full word is identity exactly when the original is, including starts in the padding. This treats every valid phase and every dirty data assignment. The invalid-register argument treats all other encodings.

The source-defined full-step length is L, the least common multiple of the explicit prime block lengths, even though the substep permutations coincide. It is not replaced by a smaller period of the update functions.

## 5. Upper bound and boundary cases

For any input network, log2 L is at most the sum of the binary logarithms of block lengths, hence at most the explicitly listed coordinate count. An N-bit counter enumerates the initial states. Store one initial state, simulate L substeps with a binary time counter and old/new state buffers, and compare the result. Circuit evaluation and determination of the selected coordinate in each block use polynomial space. Reuse the buffers for the next initial state. No reversibility promise is needed for this upper bound.

The reduction also covers m=0: the evaluator has one matrix-controlled gate, M=8 and r=4. Empty quantifier prefixes, constant matrix predicates, either output-target value, invalid clocks and all auxiliary assignments cause no exceptional case. The finite reduction and the PSPACE algorithm together prove the entire original theorem.

## 6. Independent exact diagnostics and formal scope

The [independent evaluator/index checker](../sims/review_b_evaluator_agent46.py) compares literal recursive gate words with a separately implemented iterative decoder for every quantifier pattern through m=6, then exhausts every matrix, quantifier pattern and dirty main state through m=2:

    random_access_descriptors: 599059
    dirty_main_permutation_checks: 8324
    clean_evaluations: 148
    all_state_qbf_commutator_checks: 33296
    result: PASS

The [independent Boolean-clock/schedule checker](../sims/review_b_crt_agent46.py) uses literal Boolean clock functions and separate DNF output circuits, compared with an arithmetic CRT specification. It examines all length-three words of permutations of two data bits and explicitly implements every selected coordinate of a ten-coordinate block-parallel network:

    permutation words: 13824
    identity words: 576
    exact active state steps: 2654208
    valid phase/input cycles: 331776
    invalid encoding/input cycles: 110592
    full ten-coordinate schedule checks: 393216
    PASS

Both were executed during this review. They are supporting diagnostics, not finite substitutes for the unbounded proof. The author's checker, blob 48bdcf772208dbbdd28d13f5dc22d805796e4a9b, was inspected; A60's exact replay already covers its stated counts, so it was not redundantly rerun.

The [Lean algebra file](CommIdentity.lean), blob 87cd93b1085ab12443db5c65b010144495f90af6, has theorem types matching the required isolation and rotation implications. The source supplies a left inverse for isolation and surjectivity of every prefix for rotation. No fresh Lean execution or fresh axiom report is claimed in this invocation. The available Lean archive attachments were unavailable. The full evaluator/compiler/complexity proof is analytic and is not represented as fully formalized.

## 7. Original identity, prior work and count decision

Directly inspected [arXiv:2503.04591v2](https://arxiv.org/html/2503.04591v2), **§4.3 Open Problem 8**, and the [SAND 2024 primary paper](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.SAND.2024.19), printed 19:12, Open Problem 11. They ask the same universal full-step identity question. These versions constitute **one original**. The preprint's discussion explicitly distinguishes the known specified-iterate reversible simulation theorem from the unresolved identity problem.

The source comparison and dated searches in [source and priority](../resources/source-and-priority.md) found no previous resolution of BP-Identity itself. Publisher full-text access was unavailable; no direct inspection of that final text or exhaustive historical clearance is claimed. The exact primary open statement is directly available.

Known circuit-indexed finite-group word hardness is relevant prior machinery, and is credited in the source note. It does not by itself establish the all-state block-parallel schedule transfer. Constant-width restrictions and counting companions require their own reviews and receive no extra original count here.

**Final decision:** accept the unchanged mathematical proof and favorable scoped priority; promote BP-Identity once to internally verified on A60+B46. This is internal mathematical verification, not external publication or peer review.
