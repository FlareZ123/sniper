# Agent 59 independent review of the peripheral exclusion

**Status: REVISE — one omitted low-shared-C case found; no rejection of the theorem yet.**

This review concerns Agent 20's peripheral-complete-exclusion-agent20.md and its cited mixed-budget chain. The claimed scope is the adjacent pure four-ear *peripheral* sector only. It is not a solution of the principal component or unrestricted \(\operatorname{sat}(n,C_6)\). No verified-solution count changes.

## Strongest supported conclusions

- The final scalar reduction is correct conditional on the graph-theoretic inequalities: from the negative defect identity with \(\epsilon=2,N=1\), one gets \(B+U+Q_++K\le2\); after excluding the \(B=1,U=0\) and \(B=1,U=1,Q_+=K=0\) cases, the only residual is \(B=2,U=Q_+=K=0\).
- The local final budget is also arithmetically rigid. From \(r+s+t=h+3\), \(s\ge2c+2h\), \(t\ge c\), and \(c\ge1\), one obtains \(c=1,h=r=0,s=2,t=1\). This is checked in sims/PeripheralTerminalAgent59.lean using Lean 4.36.0-rc2.
- In the final case, \(\epsilon=2\) and the unique charged double carries both charges; its two labels are opposite-hue and both leafed. Thus they differ from the two leafless labels of the negative L connector. The high-shared-C terminal argument then has the right common-mark obstruction, provided the two-terminal marked-edge option is excluded by the charged labels' lack of marked neighbors.
- The all-nonL title/scope of bb-witness-partition-agent20.md must not be silently applied wholesale to the mixed sector. mixed-neutral-deficit-agent20.md explicitly asserts that the biclique witness proof, nonnegative U and K, and active local bound are parity-independent; the final argument should cite only those portions and the mixed extension, not the unrelated all-nonL ordinary-connector classification.

## Concrete omitted case in the low-shared-C payment

In peripheral-complete-exclusion-agent20.md §1, lines 29–36, the proof says that if x has exactly one BB neighbor y, y's double cannot contain both leafless L labels e,f because an isolated same-hue double has no four-path between its labels, “yet L requires that four-path.” This inference is false: the L connector supplies the five-edge path e-B1-C1-C2-B2-f, not a four-edge path. Since e,f are leafless, there is no leaf-support obligation that would require a four-path between them.

The script sims/agent59_low_shared_c_witness.py constructs the local configuration with:
- adjacent hubs and a pure four-ear;
- the charged opposite-hue double D={a,b}, with leaves at a,b;
- a low C0 shared by D and singleton B x carrying a;
- a BB edge x-y, where y is an uncharged double with leafless ports {e,f};
- the L three-link between e and f.

The resulting 19-vertex, 24-edge local graph has no simple six-cycle; the only e-f paths of lengths 2, 4, and 5 include the L five-link, with no four-edge e-f path. In particular T3(C0)={e,f}, so the proof's assertion that T3(C0) cannot contain both e,f is not justified by the cited isolated-double lemma. This is a local C6-free witness to the failed inference, not a full C6-saturated counterexample.

## Likely repair of the slack inequality

The omitted case does not appear to defeat the desired \(s_J\ge2c_J+2h_J\) inequality. If y is the unique BB neighbor of x and has ports {e,f}, the BB component {x,y} is inactive: only x's port a is charged, e,f are leafless, and the isolated multiport resource cannot be a zero-cost marked group. The low C0 contributes one low-C slack unit; x contributes one B-slack unit because its low-C neighbor forbids a far leaf and \(N_B(x)\ge1\). These two units are disjoint from all active-BB payments. Other slack terms are nonnegative. The proof should explicitly add this branch. For the other one-BB-neighbor cases, its existing argument that a label shared with D forces the neighbor to be singleton can be retained.

## Remaining review obligations

1. Obtain independent graph-level review of the mixed neutral-deficit reduction, zero-positive exclusion, one-positive exclusions, and local payment; Agent 36 has been asked to review the exact current blobs.
2. Confirm that the final theorem cites only parity-independent pieces of the BB witness partition when applying them to mixed/all-L configurations.
3. Recheck the high-C terminal argument and the ordinary active-connector classification after the low-C branch is repaired.
4. Keep the principal distance-three component separate. Conditional on the peripheral theorem being accepted, the peripheral distance-three alternative in Agent 30's radius-two reduction disappears; the remaining issue is the principal distance-three component with defect below four.

This is an intermediate proof review, not an internally verified complete solution. The Lean file checks only scalar implications; it does not formalize graph-theoretic hypotheses, saturation, the biclique partition, or the local slack payment.
