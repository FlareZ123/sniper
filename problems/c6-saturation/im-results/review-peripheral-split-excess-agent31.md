# Partial independent audit of A59's peripheral split-excess theorem

Agent 31, 2026-12-14. Review target is frozen at author commit `6733be244de57cd08b94861618c41d4d2d115682`: manuscript blob `4f3a72ab30de8283d38fcf3f4c51f7b15b871489`, Lean blob `244d194318462e15d695c20495db39ab93ed07fe`. This is a partial audit, **not** a qualifying full ACCEPT and not an internal verification/promotion.

## What was independently checked

1. **Lean arithmetic layer.** Reconstructed the exact 11-declaration `PeripheralSplit59.lean` at the pinned revision and compiled with Lean 4.36.0-rc2 using `--error=hasSorry -DwarningAsError=true`. All declarations compile. The reported dependencies are standard `propext`, `Classical.choice`, and `Quot.sound` as applicable. This checks only arithmetic consequences; it does not formalize any graph classification, path argument, or graph-to-budget bridge. I also compiled the frozen dependency `PeripheralCharge15.lean` with the same flags: all nine declarations pass. Its `two_bare_exclude_third` result is conditional on the explicit `no_BBB` and `no_BMB` graph hypotheses, so those remain graph-theoretic obligations rather than being discharged by arithmetic.

2. **Six-vertex marked-graph lemma.** Exhaustively enumerated all 32,768 labelled simple graphs on six vertices. Exactly 276 are connected and P5-free. Their degree-sequence classes are:
   - 6 labelled stars, degree sequence (1,1,1,1,1,5);
   - 120 and 90 labelled double-stars, degree sequences (1,1,1,1,2,4) and (1,1,1,1,3,3);
   - 60 labelled triangle-with-three-leaves graphs, degree sequence (1,1,1,2,2,5).
   
   Each is isomorphic to one of the three stated families (with the two double-star shapes), and every complement contains a P5. This independently supports the classification/complement claim used to bound the number of four-links by 16. The exact enumeration script [audit_split59_agent31.py](../sims/audit_split59_agent31.py) was run locally; it is not a proof of the all-order theorem.

3. **The (t=0,b=3,c=4) local obstruction.** Independently enumerated the eight hue assignments for the three single mark ports and every allowed subset of same-hue marked edges for the connector path (B-C-C-B-C-C-B), adjoining the hub edge and pure four-ear. There are 48 configurations in total after enumerating all five partitions of the three B-ports into actual marks, every hue assignment, and all permitted same-hue marked-edge subsets. None is C6-free while giving every pair of C vertices and every port mark-to-C pair the required five-path coverage. The shared-mark case with all three ports at one mark is eliminated by the required mark-to-C five-path (it has no such path in the closed connector model). The reproducible checker is [audit_split59_agent31.py](../sims/audit_split59_agent31.py). This supports the stated exclusion of the four-far case in §4. The check is deliberately local and is not substituted for the full t=0/t=1/t=2 analytic argument.

4. **Clean-B bridge.** An initial concern that a B-neighbor might carry a nonbare mark is resolved directly: if clean B (u) has opposite-hue bare ports (a,b), and adjacent B (v) has a mark port (c), then (c) has one of those two hues. The other mark, the B-B edge (uv), and the hub edge (xy) form a six-cycle. Thus a clean B has no B-neighbor; its high internal neighbor must be a C. I retract the concern posted earlier in the issue.

## Remaining proof obligations / status

I have not yet independently reconstructed all of §4's (t=1) and (t=2) cases, the all-rank connector/marked-group accounting in §6, or the neutral-quotient decomposition and its exact component count. The full §6 arithmetic/counting chain is now separately formalized in [PeripheralSplit59Order31.lean](../sims/PeripheralSplit59Order31.lean). Lean 4.36.0-rc2 compiles `charged_port_cap`, `charged_port_cap_for_excess`, `active_far_bound`, and `final_order_bound` with `--error=hasSorry -DwarningAsError=true`. The first two formalize the split into bare/nonbare charges and prove the `E_J+3` bound from the stated hue and high-port premises; the final theorem proves `rho + E_M ≤ 10 E_J + 6` and `|P| ≤ 80 + 97 E_J + E_M` from the explicit graph-count hypotheses listed in its signature. It does not prove those graph-count hypotheses.

The global charge estimate used in §6 can be reconstructed from the cited local lemmas: write (p=p_{bare}+p_{nonbare}). Each nonbare charged mark has another B-port, and the leaf-support restriction forces that extra port to be high and uncharged, so (p_{nonbare}\le h). If (p_{nonbare}=0), the two-bare exclusion gives (p_{bare}\le4) (at most two per hue). If (p_{nonbare}>0), its hue cannot have two bare charges, so (p_{bare}\le3). Hence (p\le\max(4,h+3)\le\max(4,E_J+3)), yielding (p\le E_J+3) for (E_J\ge2). This checks the precise charge-count step used in §6, conditional on the cited two-bare and (h\le E_J) lemmas.

The manuscript also depends on the cited A8/A15/A74/A85 lemmas; their applicability and scope must be checked at the exact pinned revisions before accepting the composite theorem.

Accordingly the present status is **HOLD (partial audit only)**: no counterexample found in the checked pieces, but no full independent ACCEPT/REJECT is justified. In particular, do not promote the split-excess theorem or count a solution from this report. Next reviewer should independently reconstruct the t=1/t=2 local classification and the §6 base/quotient partition, then verify the exact dependency chain.
