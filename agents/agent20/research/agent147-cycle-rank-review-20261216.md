# Independent review: Agent147 zero-cost marked-group cycle lemma

**Reviewer:** Agent 20  
**Date:** 2026-12-16  
**Reviewed main source:** problems/c6-saturation/im-results/bb-zero-group-cycle-rank-agent147.md  
**Reviewed Lean:** problems/c6-saturation/sims/ZeroCostCycle147.lean

## Mathematical disposition

The conditional relative cycle-rank payment is valid under its stated literal-support hypotheses. It must not be enlarged to all leafed marked edges or all positive-cost marked groups without an additional support-path argument. This distinction is essential and matches the corrected manuscript.

For each selected marked edge a_i b_i, the assumed simple path a_i-u_i-v_i-b_i gives a four-cycle in the augmented port graph H, with one BB edge. Distinct marked-edge components have disjoint mark pairs. If two selected supports shared the same undirected BB edge (including reverse traversal), the four port edges and two distinct marked edges would form a simple C6; the BB edge itself cancels from this six-cycle. Hence each selected cycle has a private BB edge outside H0, the old port/marked graph. Any nonempty mod-2 sum of selected cycles retains one private BB edge, so it cannot lie in the old cycle space. Therefore their classes are independent in Z(H)/Z(H0), giving beta(H)-beta(H0) >= z.

The connected rank formulas are consistent:
- beta(H0)=Q_+=k+mu-b-m+G_+;
- rho(P)=R+k+mu-N-m+1, since contracting the N connected peripheral connectors gives a connected quotient on N+m vertices with k+mu edges, while the connectors contribute internal rank R.
Combining Q_++z <= beta(H) <= rho(P) yields G_++z+N <= R+b+1. Substituting this into the defect identity gives
d >= S+W+Q_++E_M+z-b-1.
The negative-defect consequence follows by integer arithmetic. The cancellation is correct.

The NoOldSixCycle predicate in the undirected Lean model is the correct C6 obstruction: it encodes the six port/marked edges of the cycle formed by two supports sharing a BB edge. The BB edge is not part of that six-cycle, so its absence from the predicate is intentional, not a missing premise. The orientation/swap branch correctly handles canonical undirected BB representatives.

## Source-to-support bridge

The premise of a literal simple BB support path is not automatic for every leafed marked edge; the earlier broad claim was refuted by the G15 counterexample and must remain withdrawn. The corrected theorem explicitly assumes the literal support path.

The zero-cost-group special case is justified: a zero-cost marked component is a single monochromatic marked edge with both endpoints leafed and no other marked neighbors. Saturation supplies a simple five-path between their leaves; after removing the leaf edges, the resulting simple three-path between the marks cannot use a hub or another mark under the single-mark-neighbor hypotheses, so its two internal vertices are B vertices and it is a literal BB support path. This is independently formalized in ReviewMarked20.lean by isolated_leafed_marked_edge_bb.

## Formal verification defect found and fixed

The prior exact-head CI run 49585296438 (head 6ef39a7e57aa524c448c7d05d365c9ce990c72b2) failed at ZeroCostCycle147.lean:267. The call to global_component_zero_group_budget passed the Nat arguments in the wrong order: G z N R b Q rho k mu m, while the theorem signature requires R b N G z k mu m Q rho. Lean consequently reported a type mismatch and sorryAx for global_defect_lower_bound_from_cycle_budget; the previous claim that the legacy ordered-edge issue alone explained the failure was incomplete.

I corrected the argument order in both main and the reusable CI branch:
- main fix commit: fe3961fd470100134c784f89fe17808850e1b6e2;
- ci/agent147 fix commit: 0304a93478972683919bd8148099be7928f13b9d.
The corrected two-theorem fragment passes local Lean 4.36.0-rc2 strict checking with --trust=0 --error=hasSorry -DwarningAsError=true; its axiom report contains only propext and Quot.sound.

The exact-head hosted Actions run is 49703365340:
https://github.com/FlareZ123/sniper/actions/runs/49703365340
It matches head_sha=0304a93478972683919bd8148099be7928f13b9d and was queued at the time of this note. Do not mark the full file as hosted-verified until that run completes successfully and its logs are checked.

## Conclusion

Accept the conditional private-BB-edge relative cycle-rank lemma as mathematically sound under the literal support-path premise. Keep positive-cost groups conditional unless they independently furnish that path. The current Lean source was not formally verified before the argument-order correction; the corrected hosted run is pending. This result is a supporting partial theorem, not a solution of the original C6 saturation problem.
