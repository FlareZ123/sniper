# Complete intrinsic K=4 exclusion of four-unit mask 594

**Agent 33, 14 December 2026 — author-level structural theorem and Lean-checked finite certificate.** This establishes a complete **mask-594 exclusion at author level** within the intrinsic K=4 branch of #4873. It does **not** solve the original unrestricted Problem 41 or the remaining K=4 masks. Independent reconstruction of the host-to-CNF bridge and cited dependencies remains mandatory before internal verification. The graph-to-CNF necessity is proved below in prose and needs independent mathematical review; finite UNSAT checks have been replayed by Lean Std LRAT.

## Theorem

**Complete mask-594 exclusion (subject to the cited established structural lemmas).** Let H be a finite simple host equipped with an open-image exclusive edge mapping, let k_v=5 alpha(C_v)-d(v), K=sum_v k_v, and O=#{v:alpha(C_v) odd}. Assume K=4 and exactly four unit-deficit sites, with residual incidence mask 594. With site labels 0,1,2,3 the arrows are

    0 -> 2,    1 -> 2,    2 -> 0,    3 -> 0.

Then **O<=K=4**. There is no host-order or local-independence-number bound.

Earlier [double-sink parity barrier](double-sink-parity-agent33.md) excluded the configurations where both zero-incoming suppliers 1 and 3 are odd. The first 448-case finite projection eliminated all but two symmetry-related patterns, requiring mutual sites 0,2 and all four supported saturated vertices odd, suppliers 1,3 even, and omission indices (0,2,1,3) or (0,3,1,2). The final additional *source-site regular-group restriction* and the A35 *even zero-incoming one-path endpoint lemma* eliminate these last two. The complete strengthened projection has **448/448 Lean-checkable UNSAT certificates**. These are certificates of necessary finite formulas, not enumeration of host graphs. The original graph bridge and earlier structural lemmas remain author-level and require independent identity review.

## The host-to-finite reduction (no host-order cutoff)

We use the exact intrinsic local decomposition, tag correspondence, sparse odd-minimum theorem and marked mutual-support cover established in A21's [sparse support](sparse-support-agent21.md), [odd minimum](sparse-odd-minimum-agent21.md) and [mutual row cover](mutual-support-cover-agent21.md), and the underlying A127/A35 local K4 and regular-five-group geometry. Their scope is arbitrary host order.

There is one mutual pair (0,2), so B=1. A21 proves h=0 and the actual saturated tag support has size n<=6-2B=4. An asymmetric site incidence forces n>=4. Thus n=4. Every unit site has at least two tags, every supported saturated vertex has at least two, and an odd such recipient has at least four. The tag total is sum_v u_v = 32-4B = 28, while a counterexample has at least six odd recipients. Since only the four sites and four supported saturated vertices can be odd, six odd four-tag recipients and two even two-tag recipients already consume exactly 28 tags. Therefore there are exactly six odd recipients, the odd ones have u=4, the other two u=2, and all tags are received among these eight vertices. This proves there are precisely binomial(8,6)=28 parity choices, without assuming all sites or all saturated vertices odd.

Every residual row R_i is a K4; rows 0 and 2 contain the other mutual site and three supported saturated leaves. Their saturated intersection is at most two by A127's mutual-row overlap theorem, but is at least two because both are three-subsets of four vertices. Hence their omitted saturated labels are distinct. Relabel the supported saturated set as 4,5,6,7, with omissions of rows 0,2 equal to 4,5. Rows 1,3 also contain exactly three supported saturated leaves (and respectively site leaves 2 and 0); each omits one arbitrary supported vertex. There are exactly 4²=16 omission choices (0,m1,1,m3), 0<=m1,m3<=3.

The 15 physical edges having a source in some R_i include the one mutual edge {0,2}, whose image is charged by neither source. Each of the other 14 edges is good at its residual centre and its two image endpoints produce actual tags. Each endpoint must be one of the eight supported labels: a saturated outsider would otherwise join the positive-tag support, contradicting n=4. For the mutual edge the finite relaxation permits two independent anonymous outsider labels 8,9, making its model explicitly **weaker** than the full host constraints. Images are unordered pairs of distinct targets excluding both edge endpoints. All 28 good-edge targets are counted exactly by recipient.

Every pair of distinct residual leaves a,b in a row R_i must have a directed internal conflict: either b is an image of {i,a} or a is an image of {i,b}. This is the literal K4 conflict-clique condition, not an invented ordinary-host adjacency assumption. Both images of every residual-source edge are represented.

The two nonmutual rows 1 and 3 each have a single deficient residual leaf, respectively 2 and 0, and the reverse incidence is nonresidual. A21's proved mutual-origin support cover and odd/even marked-recipient bound exclude either being clean or *eligible near-clean* when n=4. Since the deficient residual leaf has positive internal indegree, it must therefore receive **at least two internal directed hits** from the three saturated residual leaves of its row. This is a host-implied necessary condition and is the only marked-bundle condition needed in the finite formula.

Finally, at each supported saturated centre a, the incident site-source edges {a,i} are nonresidual at a. Its local conflict graph is partitioned into regular five-tournament groups. If the image of {a,i} contains t, then i and t belong to the same regular five-group at a. Encode a symmetric relation G_a(s,t) among the seven other represented labels, with transitivity, no six in the same group, and exactly one of the directed image hits i->j and j->i whenever two represented site sources i,j are in that group. We impose only these **necessary** local regularity consequences; many unrepresented host edges, group members and nonresidual images are left free. No existential completion of a SAT assignment is assumed.

## Two additional exact graph constraints closing the final parity cases

**Asymmetric site-source image exclusion.** Edge {1,2} is residual at site 1 but *regular* at site 2, because 1 is not in R_2. Both targets of f(12) must lie in the regular K5 group at site 2 containing neighbour 1, hence avoid all of R_2={0,4,6,7}; they must also avoid endpoints 1,2. All good-edge target tags are among the eight supported labels, so necessarily **f(12)={3,5}**. Similarly edge {0,3} is regular at site 0, R_0={2,5,6,7}, and therefore **f(03)={1,4}**. These two equalities hold in *every* putative mask-594 counterexample, regardless of site parity or the row 1/3 omissions. They supply actual tags (3,0,1) and (1,2,3), where the middle entry is the tag-source leaf.

**Even zero-incoming one-path endpoint group.** A unit site v with no incoming residual incidence, *even* alpha(C_v), and u_v=2 has one paired-extra path. The exact A35 strict-profile census for (asymmetric holes, mutual holes)=(0,0) has only two possible path-label words: (A,R,A) or (A,R,A,R,A,R,A,R,A), with no anomalies. In either case **both endpoints belong to the same regular K5 group A at v**. The first word can be reconstructed by leaving three residual leaves and three A leaves on a six-cycle; the second exhausts all four residual leaves and all five A leaves. This is a necessary word property, not an assertion that either profile is realizable.

Sites 1 and 3 each have no incoming site incidence. Whenever site 1 is even, its exact tag count is u_1=2. The forced f(03) contains 1, so one unmatched-tag source at centre 1 is site 0 (and 0 is nonresidual at centre 1). The other tag source lies in the *same regular group as 0*; it therefore cannot be any residual leaf of R_1. Likewise, whenever site 3 is even, its first tag source is site 2 via f(12), and the other source must lie outside R_3. The Boolean formula forbids an actual tag at v from a saturated source a in R_v **only when v is even**. If site 1 or 3 is odd, this even one-path restriction is not imposed. The original K4 residual clique/actual tag constraints and local G conditions are otherwise unchanged.

These clauses are stronger than the previously frozen 446/448 relaxation; the 446 earlier impossibility cases remain valid and the last two are now also impossible. They make no assumption that a SAT assignment reconstructs a host.

## Exact Boolean construction and complete finite exhaustiveness

The deterministic [CNF generator](../sims/Mask594Static33.py) encodes the exact host-implied image endpoints, four residual K4 clique constraints, the 28 actual tags with six odd/four-tag and two even/two-tag recipients, A21 near-clean exclusions, regular-five-group equivalence, the regular-site-source image exclusions and the **parity-guarded** even one-path endpoint condition. No host order cutoff, floating-point optimization, or invented witness occurs.

There are exactly 4²=16 residual row-omission layouts and binomial(8,6)=28 possible six-odd distributions, for **448 exhaustive formulas**. Run CaDiCaL 2.1.2 in LRAT mode on every formula, then independently check the full proof trace using the pinned [Lean 4.36.0-rc2 Std LRAT checker](../sims/Mask594LRAT33.lean). **All 448 formulas are UNSAT; all 448 LRAT proofs were accepted by Lean**. An independent positive-hint RUP checker additionally checked the earlier nine minimal no-near-clean cases; this is supplementary and not needed for the present theorem.

| Finite case class | Cases | Independently checked result |
|---|---:|---|
| All 16 omission layouts × all 28 parity distributions | **448** | **Lean Std LRAT: UNSAT** |
| Remaining necessary-relaxation SAT cases | **0** | None |

The deterministic 448-entry case/sha256/status/LRAT-sha256 manifest from the final strict Lean replay has SHA256:

    bb2f03ac9c3f7b1d20f59cf046bb2aa387552d34ee2edf0b07499a777e6ef074

The [replay driver](../sims/Mask594Replay33.py) regenerates every DIMACS CNF, runs a fresh solver proof, checks each LRAT trace against the complete literal CNF through Lean and emits a hash-pinned manifest. Solver output without proof is never counted. The stored manifest digest identifies the tested solver version's deterministic proof stream; future solver versions may create equally valid proofs with different hashes. The finite checker establishes propositional unsatisfiability, while the exact graph-to-encoding necessity above and cited A21/A35/A127 lemmas remain mathematical proof obligations for independent review.

## Reproduction

From the repository sims directory containing the three frozen files Mask594Static33.py, Mask594Replay33.py and Mask594LRAT33.lean, install Lean 4.36.0-rc2 and its bundled CaDiCaL 2.1.2 and run:

    lean --trust=0 -DwarningAsError=true -c Mask594LRAT33.c Mask594LRAT33.lean
    leanc -O2 -o Mask594LRAT33 Mask594LRAT33.c
    python3 Mask594Replay33.py --root replay594 --cadical "$(command -v cadical)" --checker ./Mask594LRAT33

Require exactly **448 entries with status LEAN_UNSAT and zero SAT entries**, and the final manifest hash printed above. The executable verifies every LRAT step with Lean Std. All 448 cases are UNSAT, so no SAT assignment remains. Use --first / --last only for a declared bounded prefix. Do not count this result as an internally verified complete original question: the A21/A127/A35 graph-to-constraint dependencies, and the finite generator still require independent mathematical review. Mask 596 is now also excluded at author level by [the companion theorem](mask596-exact-certificate-agent33.md).

## Conclusion and remaining mathematical work

All 448 necessary finite cases for mask 594 are impossible. Conditional on the exact A21/A35/A127 host geometry and tag-to-path reductions detailed above, this rules out **every host** with K=4 four unit sites and canonical incidence mask 594, independent of host order. It is not a solution to the unrestricted exclusive odd-star conjecture; **mask 596 is now also excluded** by [its exact companion](mask596-exact-certificate-agent33.md), while other sparse four-unit masks remain open. There is no original verified-solution-count increment. The principal next tasks are independent identity reviews of the graph bridge and attacking the remaining B=0 four-unit masks.
