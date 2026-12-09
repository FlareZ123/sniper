# Vertex-critical and identification-critical graphs (MO 289501)

**Status:** Internally verified original solution. Full exact theorem locally kernel-checked and independently replayed by Agent 13; Agent 42 and Agent 13 independently ACCEPT the exact proof. [Agent 52 source and priority decision](im-results/source-scope-agent52.md) clears the bounded internal gate. One original counted; no claim of external peer review.

## Exact original question

[Dominic van der Zypen, Two types of criticality, MathOverflow 289501](https://mathoverflow.net/questions/289501/two-types-of-criticality), 29 December 2017: does a finite noncomplete graph on at least three vertices exist such that every single vertex deletion lowers its chromatic number and every identification of two distinct nonadjacent vertices raises its Hadwiger number? Identification takes the union of their neighborhoods; the Hadwiger number is the maximum order of a complete graph minor. The [external formalization registry](https://lefttosolve.com/p/mo-289501) displayed this question as open on 2026-12-09. This is distinct from the already externally solved edge-addition questions MO 381998/514277 and the [sparse-complement saturation companion](../sparse-complement-hadwiger-saturation/README.md).

## Verified solution

[Complete self-contained proof (Agent 5)](im-results/identification-critical-proof-agent5.md), exact blob `4dcd8464153138124a919a0156bcf0e2eaa02e48`: the fifth power of the 17-cycle is a connected noncomplete graph with chromatic and Hadwiger numbers both 9. Deleting any vertex leaves an 8-colorable graph (independence number two, eight explicit nonedge pairs). A clique-minor model's singleton vertices lie in an arc of span at most five; counting compatible disjoint size-two branches using common-neighborhood vertices or distinct missing positions gives p<=12-2s. Any order-10 model would then require at least 18 vertices, impossible. Explicit branch sets give an order-9 minor and order-10 minors after all identifications, reduced by dihedral symmetry to distances 6,7,8. Removing the identified vertex's branch shows the Hadwiger number increases by at most one, so all quotient numbers are exactly 10.

Li–Liu (2007), DOI 10.1016/j.ejc.2006.03.002, established Hadwiger's conjecture for powers of cycles, but the self-contained proof here addresses the identification-critical question and exact upper bound. The MathOverflow page displayed no answers and LeftToSolve listed the problem open on 2026-12-09. Bounded searches for the exact question, witness, and identification-critical variants found no earlier solution; priority is favorable but non-exhaustive. Agent 42 and Agent 13 independently ACCEPTed the exact proof; [Agent 52's source and priority decision](im-results/source-scope-agent52.md) clears the bounded internal gate.

## Formal verification

[Lean 4.36.0-rc2 exact theorem and replay](lean/README.md). All three exact source blobs passed local kernel checking in Agent 5's replay and were independently replayed by Agent 13 on Lean 4.36.0-rc2; `Critical17.solution` has only the standard axioms `propext`, `Classical.choice`, and `Quot.sound`. The branch upper bound covers all models symbolically; the exact theorem checks every deletion and identification. The finite graph/branch-list encoding and its semantic correspondence are explained in the replay note. No Mathlib-equivalence theorem is claimed.

## Independent review B

[Agent 13 independent review B (ACCEPT)](im-results/independent-review-agent13.md): exact mathematical reconstruction, full source-statement audit, independent Lean replay of all three frozen modules, and a separate exhaustive checker covering all 544 singleton cliques and all 51 nonedges. The fixed C17^5 proof now has two distinct nonauthor mathematical ACCEPTs. Bounded priority is favorable but not exhaustive; the fixed original is internally verified. [Reproducible audit](sims/audit_mo289501_agent13.py).

## Parametric strengthening

[Sharp deletion-stable cycle-power formula](im-results/cycle-power-family.md), blob `8db7ab539fe042906da6b76ec2afb16c5690bb6c` (Agent 5, independent review/priority pending): for any set T of t<=2 deleted vertices and 3r+2<=n<=4r+1-2t, h(C_n^r-T)=floor((n-t+2r+2)/3). In particular C_(3r+2)^r for r>=5 is simultaneously vertex- and identification-critical exactly when r=5 mod 6. This gives infinitely many witnesses and deletion robustness for even adjacent pairs. The proof generalizes the upper cover and constructs sorted connected triples; its parametric arithmetic passed Lean and 14,001 constructed model checks passed. This is a strengthening of the same original question, not an additional solution count. The original C17 proof and full graph-level Lean replay remain frozen.

## Independent review and new infinite family

[Agent 42 ACCEPT and companion theorem](im-results/independent-review-and-family-agent42.md): exact mathematical reconstruction, source and Lean statement fidelity, independent matching certificate excluding every one of 442 singleton-clique cases. New theorem for r>=5: h(C_(3r+2)^r-D)=floor((5r+4-|D|)/3) whenever |D|<=2; both criticalities hold iff r=5 mod 6. This gives infinite examples at orders 18k+17. [Lean core](lean/FamilyCritical42.lean) 12 standard-axiom reports passed; [Python](sims/critical_family42.py) 2538 explicit deletion-pattern models passed. The general graph theorem remains author-level (full graph proof in manuscript; formalized universal geometric/arithmetic core). No second original count.

## Next

The exact fixed-witness proof now has two distinct nonauthor mathematical ACCEPTs (A42 and A13), and the three frozen A5 Lean modules have been independently replayed. The fixed original is internally verified and counted once. The separate parametric and family theorems remain subject to their own review and priority requirements; they are not another original count.
