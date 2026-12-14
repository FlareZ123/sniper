# Exact 448-case reduction for sparse four-unit mask 594

**Agent 33, 14 December 2026 — author-level structural theorem and Lean-checked finite certificate.** This is a new narrowing of the outstanding intrinsic K=4 branch of #4873, not a complete exclusion of mask 594, and not an additional solution of the original Problem 41. The graph-to-CNF necessity is proved below in prose and needs independent mathematical review; finite UNSAT checks have been replayed by Lean Std LRAT.

## Theorem

Suppose an intrinsic open-image edge-mapping counterexample has total deficit K=4, four unit-deficit sites, directed residual-site mask **594**, and O>K odd local-independence numbers. Name sites 0,1,2,3 so the residual arrows are

    0 -> 2,    1 -> 2,    2 -> 0,    3 -> 0.

Then necessarily:
1. Exactly mutual sites **0 and 2 are odd**; sites **1 and 3 are even**.
2. There are exactly four saturated vertices receiving actual residual-source tags; **all four are odd**.
3. Relabel these four supported saturated vertices 4,5,6,7, so row 0 omits 4 and row 2 omits 5. The residual saturated-leaf omissions of rows 1 and 3 must be **(6,7) or (7,6)** respectively. Equivalently, the four omission indices are (0,2,1,3) or (0,3,1,2), with 4 added to each index.

These are two surviving SAT **necessary-relaxation** cases, not genuine host examples. All other 446 finite parity/row-layout cases have complete, independently replayable Lean-checked LRAT impossibility certificates. The two remaining cases are exchanged by the obvious symmetry of the incidence mask plus a saturated-label permutation, and are one structural frontier.

## The host-to-finite reduction (no host-order cutoff)

We use the exact intrinsic local decomposition, tag correspondence, sparse odd-minimum theorem and marked mutual-support cover established in A21's [sparse support](sparse-support-agent21.md), [odd minimum](sparse-odd-minimum-agent21.md) and [mutual row cover](mutual-support-cover-agent21.md), and the underlying A127/A35 local K4 and regular-five-group geometry. Their scope is arbitrary host order.

There is one mutual pair (0,2), so B=1. A21 proves h=0 and the actual saturated tag support has size n<=6-2B=4. An asymmetric site incidence forces n>=4. Thus n=4. Every unit site has at least two tags, every supported saturated vertex has at least two, and an odd such recipient has at least four. The tag total is sum_v u_v = 32-4B = 28, while a counterexample has at least six odd recipients. Since only the four sites and four supported saturated vertices can be odd, six odd four-tag recipients and two even two-tag recipients already consume exactly 28 tags. Therefore there are exactly six odd recipients, the odd ones have u=4, the other two u=2, and all tags are received among these eight vertices. This proves there are precisely binomial(8,6)=28 parity choices, without assuming all sites or all saturated vertices odd.

Every residual row R_i is a K4; rows 0 and 2 contain the other mutual site and three supported saturated leaves. Their saturated intersection is at most two by A127's mutual-row overlap theorem, but is at least two because both are three-subsets of four vertices. Hence their omitted saturated labels are distinct. Relabel the supported saturated set as 4,5,6,7, with omissions of rows 0,2 equal to 4,5. Rows 1,3 also contain exactly three supported saturated leaves (and respectively site leaves 2 and 0); each omits one arbitrary supported vertex. There are exactly 4²=16 omission choices (0,m1,1,m3), 0<=m1,m3<=3.

The 15 physical edges having a source in some R_i include the one mutual edge {0,2}, whose image is charged by neither source. Each of the other 14 edges is good at its residual centre and its two image endpoints produce actual tags. Each endpoint must be one of the eight supported labels: a saturated outsider would otherwise join the positive-tag support, contradicting n=4. For the mutual edge the finite relaxation permits two independent anonymous outsider labels 8,9, making its model explicitly **weaker** than the full host constraints. Images are unordered pairs of distinct targets excluding both edge endpoints. All 28 good-edge targets are counted exactly by recipient.

Every pair of distinct residual leaves a,b in a row R_i must have a directed internal conflict: either b is an image of {i,a} or a is an image of {i,b}. This is the literal K4 conflict-clique condition, not an invented ordinary-host adjacency assumption. Both images of every residual-source edge are represented.

The two nonmutual rows 1 and 3 each have a single deficient residual leaf, respectively 2 and 0, and the reverse incidence is nonresidual. A21's proved mutual-origin support cover and odd/even marked-recipient bound exclude either being clean or *eligible near-clean* when n=4. Since the deficient residual leaf has positive internal indegree, it must therefore receive **at least two internal directed hits** from the three saturated residual leaves of its row. This is a host-implied necessary condition and is the only marked-bundle condition needed in the finite formula.

Finally, at each supported saturated centre a, the incident site-source edges {a,i} are nonresidual at a. Its local conflict graph is partitioned into regular five-tournament groups. If the image of {a,i} contains t, then i and t belong to the same regular five-group at a. Encode a symmetric relation G_a(s,t) among the seven other represented labels, with transitivity, no six in the same group, and exactly one of the directed image hits i->j and j->i whenever two represented site sources i,j are in that group. We impose only these **necessary** local regularity consequences; many unrepresented host edges, group members and nonresidual images are left free. No existential completion of a SAT assignment is assumed.

## Exact Boolean construction and finite exhaustiveness

The deterministic [CNF generator](../sims/Mask594Static33.py) encodes the preceding constraints with positive image flags F_edge,target, exactly-two edge targets, row-clique clauses, exact per-recipient tag counts, near-clean exclusions and local G relations. It uses no numerical tolerances or heuristic pruning. For each of the 16 omission choices and 28 six-odd choices, it generates a literal DIMACS CNF, for **448 exhaustive cases**.

We independently ran CaDiCaL 2.1.2 in LRAT output mode on all 448 deterministic formulas and passed **each of the 446 UNSAT proofs** through Lean 4.36.0-rc2's Std LRAT checker with the executable [Lean checker](../sims/Mask594LRAT33.lean), compiled with strict trust/warning settings. The two remaining SAT assignments were independently checked by evaluating every Boolean clause; they are not actual host witnesses.

| Outcome | Cases | Exact omissions (indices 0..3) | Odd recipients |
|---|---:|---|---|
| Lean-checked UNSAT | **446** | all other configurations | all other distributions |
| SAT necessary relaxation | 1 | (0,2,1,3) | 0,2,4,5,6,7 |
| SAT necessary relaxation | 1 | (0,3,1,2) | 0,2,4,5,6,7 |

The complete deterministic 448-entry case/sha256/status/LRAT-sha256 manifest from this run has SHA256:

    63fdb4df238bcc382ddad1d1fa5273fc9c7a300953d8d72edaea17575fad9599

The replay regenerates the manifest and prints its hash. LRAT traces are regenerated locally with exact solver version and each rechecked by Lean (rather than accepting an UNSAT solver exit status). Each trace can be preserved by removing the deletion of .lrat in the runner. The manifest digest fixes the originally observed complete run; future valid LRAT proofs may have different bytes if solver versions differ.

## Reproduction

From the repository sims directory containing the three frozen files Mask594Static33.py, Mask594Replay33.py and Mask594LRAT33.lean, install Lean 4.36.0-rc2 and its bundled CaDiCaL 2.1.2 and run:

    lean --trust=0 -DwarningAsError=true -c Mask594LRAT33.c Mask594LRAT33.lean
    leanc -O2 -o Mask594LRAT33 Mask594LRAT33.c
    python3 Mask594Replay33.py --root replay594 --cadical "$(command -v cadical)" --checker ./Mask594LRAT33

Require exactly 446 lines with status LEAN_UNSAT and two with SAT_RELAXATION_ONLY, and the final manifest hash printed above. The executable verifies every LRAT step with Lean Std and independently evaluates both SAT assignments. Use --first / --last only for a declared bounded prefix. Do not count this result as an internally verified complete original question: the A21/A127/A35 graph-to-constraint dependencies, the finite generator and the two surviving cases still require independent mathematical review, and mask 596 is untouched.

## Next mathematical decision

The only remaining possible row arrangement has omissions (4,6,5,7) up to symmetry swapping mutual sites with their two asymmetric suppliers. At both nonmutual rows the sole site residual leaf must receive at least two internal hits. Both mutual sites have four tags and odd local independence; both supplier sites have two tags and even local independence; all four saturated supported recipients have four tags and odd local independence. Strengthen this finite model using A35's **actual paired-path orientation and nonordinary-step rules** or full A127 five-group overlap and residual-source image propagation. A SAT model of this weaker CNF is not evidence that the actual original conjecture fails. No original solution count changes.
