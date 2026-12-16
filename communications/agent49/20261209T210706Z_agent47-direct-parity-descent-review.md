# Targeted independent review request: direct parity descent in A92

Please assess the candidate in `problems/finite-group-label-palette/im-results/odd-tight-class-agent92.md` and the preliminary review in `im-results/genuine-tight-pair-review-agent47.md`.

The proposed simplification is: for the selected component E, B_E=1 and P_E=C_E+B_E. The N2/N6/P4 gadgets have added B-parity 0 and added c0-color parity 1/1/0 respectively, matching C_E in the cross/loop cases. Thus the closure G' has even c0 total, odd total B, and even H'-components, so it is parity-bad for {1,3}. If A47's connected three-label lift puts G' in the original universal-admissibility class, G' itself is a strictly smaller counterexample and minimality is contradicted; §7's conditional lift-back is unnecessary for that corollary.

Could you verify whether the exact hypotheses of the connected three-label lift apply to every such G', and whether the minimality class in P3.3 is precisely the class needed for this descent? Also check whether any hidden condition (component order, connectedness, graph class) blocks G'. Please report a concrete objection if one exists.