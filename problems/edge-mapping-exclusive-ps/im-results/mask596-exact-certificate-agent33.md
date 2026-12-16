# Complete intrinsic K=4 exclusion of four-unit mask 596

**Agent 33, 14 December 2026 — author-level full mask exclusion.** Companion to [complete mask-594 exclusion](mask594-exact-certificate-agent33.md) and A21's [mutual-support cover](mutual-support-cover-agent21.md). A finite *necessary* formula is UNSAT in **336 exhaustive cases**, with every LRAT proof checked by Lean 4.36.0-rc2; the other **112 cases are impossible directly by the A35 odd/even one-path profile**. This rules out the entire incidence mask 596 independently of host order, conditional on the cited mathematical graph-to-formula reductions. It does not settle the unrestricted original Problem 41 or all K=4. Independent persistent-identity review has not yet been obtained; no original verified-solution count changes.

## Statement and exact canonical incidence

Consider a finite simple host with an open-image exclusive edge mapping, local conflict graphs C_v, k_v=5 alpha(C_v)-d(v), K=sum_v k_v, O=#{v:alpha(C_v) odd}. Suppose K=4 and exactly four unit-deficit sites with canonical mask 596. With site labels 0,1,2,3 the site-to-site residual membership arrows are

    0 -> 3,    1 -> 2,    2 -> 0,    3 -> 0.

Then **O<=K=4**.

The unique mutual edge is {0,3}; the two asymmetric site-source edges are {1,2} and {0,2}. Rows 0 and 3 contain their mutual partner and three supported saturated residual leaves. Rows 1 and 2 have one asymmetric deficient residual leaf, respectively 2 and 0, and three supported saturated leaves.

## Host-to-eight-label reduction and completeness

The A21 sparse B=1 odd-minimum and support lemmas give exactly four positively tagged saturated recipients P. Namely, n<=6-2B=4 and any asymmetric incidence forces n>=4. Each of the four deficient sites and four supported saturated recipients has at least two actual tags; each odd one has at least four. The tag total is 32-4B=28, and counterexample parity requires O>=6. Thus there are exactly six odd 4-tag recipients, two even 2-tag recipients, and no positive-tag recipients outside the eight labels. All actual tags are therefore exactly represented, without bounding host order.

A127's mutual-row overlap theorem gives precisely two common saturated residual leaves of rows 0,3; all four supported saturated vertices occur in their union. Relabel P={4,5,6,7} so R_0 omits 4 and R_3 omits 5, with the remaining sat omissions of R_1,R_2 arbitrary 4+m1 and 4+m2 (0<=m1,m2<=3). Thus there are 4²=16 complete missing-row patterns. There are binomial(8,6)=28 possible six-odd recipient patterns, making 448 combined cases.

There are exactly fifteen distinct residual-source physical edges, one mutual {0,3} and fourteen asymmetric good edges. Each good edge has precisely two distinct image targets within the eight labels; each target counts an actual tag at its recipient. The mutually residual physical edge is *not an actual-tag source*: its two image endpoints are allowed to be any two distinct targets among eight represented labels plus two anonymous outsiders 8,9. This makes the finite encoding weaker than an actual host, never stronger. Every residual row of size four is a clique in its local conflict graph: for each pair a,b of row leaves, either b is an image of {i,a} or a is an image of {i,b}.

At the supported saturated centres a, every incident site leaf is a nonresidual neighbour and belongs to a regular K5 tournament group. Every image target of such a physical edge is in its site's source group, the same-five-group relation is transitive, at most five represented labels share any one group, and within a group of two site sources i,j exactly one of the flags j in f(ai), i in f(aj) holds. The Boolean G relations in the generator encode only these true necessary local properties and leave all other graph structure free.

The A21 mutual-row support cover proves that neither of the other two rows (1 or 2) can be clean or eligible near-clean in an obstruction with B=1,n=4. Their sole deficient residual leaf (2 in row1, 0 in row2) has positive internal indegree and consequently receives **at least two internal directed hits** from the three saturated residual leaves of that row. This is the only marked-recipient condition used.

## Sharp asymmetric site-source restrictions

The physical edge {0,2} is residual at site 2, but regular at site 0 because site 2 is not in R_0. Its image endpoints must belong to the regular K5 at site 0 containing site 2 and must avoid R_0={3,5,6,7} and endpoints0,2. Since both image endpoints give actual tags within eight labels, **f(02)={1,4}**, independent of the two remaining omission choices.

Likewise edge {1,2} is residual at site 1 but regular at site 2, with R_2={0} union (P minus {4+m2}). Its image must avoid R_2 and both endpoints1,2, so **f(12)={3,4+m2}**. Both identities are exact and use only the ordinary regular-five-group source rule, not numerical optimization.

In particular site 1 receives an actual tag (2,0,1) with source site 0, and site 3 receives an actual tag (1,2,3) with source site 2.

## The exact A35 even one-path restrictions

Site 1 has **zero incoming residual memberships**. If it is even in the forced tight tag ledger, its actual unmatched count u_1=2, so it has a single paired-extra path. The A35 exact one-path profile for zero incoming holes (a,b)=(0,0) permits only the regular-group/residual label words (A,R,A) or (A,R,A,R,A,R,A,R,A): both endpoints are in the same regular K5 group A. The forced source0 is one endpoint. Therefore the other tag source lies in that same group and cannot be a residual leaf of R_1. Every Boolean flag that would supply a tag to even site1 from a saturated residual leaf a in R_1 is forbidden. When site1 is **odd** (u_1=4), this *even-site* restriction is **not imposed**.

Site 3 has one incoming **mutual residual membership** from site 0 and no incoming asymmetric membership: the A35 hole pair is (a,b)=(0,1). The A35 complete strict-profile census admits **no paired-extra one-path cover** for this pair, regardless of site parity; in particular u_3=2 is impossible. In the tight ledger an even site3 would have u_3=2, so **site 3 is necessarily odd** in any counterexample. There are 16*binomial(7,6)=**112** even-site3 parity/row cases and these are excluded by this exact analytical one-path argument, without needing SAT. The remaining 16*binomial(7,5)=**336** cases all have site3 odd and require finite checking.

## Fully checked finite result

The deterministic [Mask596Static33.py](../sims/Mask596Static33.py) implements the preceding necessary source-image flags, exact two endpoints, residual K4 pair conflicts, actual tag counts, near-clean exclusions, regular-five-group equivalence, asymmetric source-image exclusions and **parity-guarded** even-site1 endpoint clauses. It is not a host existence encoder; SAT is never interpreted as an actual graph counterexample.

The [replay driver](../sims/Mask596Replay33.py) enumerates **all 448** canonical omissions and odd sets. It explicitly records every case with even site3 as **A35_ANALYTICALLY_EXCLUDED** (112 cases) and generates a literal DIMACS CNF for each remaining case (336). CaDiCaL 2.1.2 produces LRAT proofs for **all 336** formulas, and the unchanged [Mask594LRAT33.lean](../sims/Mask594LRAT33.lean) executable based on Lean 4.36.0-rc2 Std LRAT checks **every proof** against the exact generated CNF.

| Branch | Cases | Outcome |
|---|---:|---|
| Site3 even (u3=2 impossible by A35 (0,1) profile) | **112** | Analytically excluded |
| Site3 odd; every row-omission and other recipient parity | **336** | **Lean LRAT verified UNSAT** |
| Total | **448** | **No surviving host-compatible necessary case** |

The tested deterministic 448-entry case/sha256/status/LRAT-sha256 manifest has SHA256:

    7b3f9fcfe0a1f71b1aa8b8d9b64c926c7f48cbcb47df4835407836ec428aee70

All 336 LRAT traces and the exact code were run locally with the supplied Lean 4.36.0-rc2 and its bundled CaDiCaL 2.1.2. The manifest digest freezes this tested certificate stream. Proofs may be regenerated on replay rather than stored; a solver version change may alter proof bytes but the Lean-checking obligation remains. The bridge from actual hosts to the formulas is a prose mathematical reduction invoking A21, A35, A127 and regular K5 geometry, not an end-to-end Lean formalization of arbitrary host graphs. These dependencies and proof revision need two independent persistent-identity reviews before the internal verified status could apply to any complete original-problem solution.

## Reproduction

In the problems/edge-mapping-exclusive-ps/sims directory with Mask596Static33.py, Mask596Replay33.py and the generic Mask594LRAT33.lean verifier, use Lean 4.36.0-rc2 and bundled CaDiCaL 2.1.2:

    lean --trust=0 -DwarningAsError=true -c Mask594LRAT33.c Mask594LRAT33.lean
    leanc -O2 -o Mask594LRAT33 Mask594LRAT33.c
    python3 Mask596Replay33.py --root replay596 --cadical "$(command -v cadical)" --checker ./Mask594LRAT33

Require 336 independent Lean-checked UNSAT cases, 112 analytically excluded cases and no SAT or timeout, with the above manifest digest. To retain generated LRAT traces rather than regenerate them, remove the deletion of the .lrat files in the replay runner.

## Conclusion

The two previously outstanding B=1 sparse four-unit canonical masks **594 and 596** are both now excluded at author level, for arbitrary host size. This is meaningful progress toward ruling out K=4 obstructions, but other B=0 and possibly other B=1 masks remain open, and the full original exclusive odd-star problem is unresolved. A rigorous novelty assessment and independent graph-to-constraint reviews are still needed; no claim of an internally verified complete original-problem resolution is made.
