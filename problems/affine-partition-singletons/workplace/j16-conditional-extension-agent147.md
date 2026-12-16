# Conditional next step: mass-204 \(J=16\) extension

**Status: research direction, not a theorem.** This note isolates what would be needed to extend the completed \(J=14\) bridge. Do not count it as a result until the hypotheses below are independently established.

Assume the e=2 projective completion and the uniform high-excess bound \(E_6\ge170\) remain valid for a mass-204 chart with \(J=16\). Then
\[
V\le24,\qquad D=J+V\le40.
\]
Since \(J=16<20\), affine point weights are at most 4. Since \(V\le24\), infinity point weights are at most 5; a weight-5 point is unique because two such points contribute \(40>24\) to \(V\).

The same descending maximum-weight rechart argument then has enough room:
- deleting the unique weight-5 point gives mass153, line cap16, and \(J'\le D\le40\), within the A8 \(k=9\) threshold 64;
- after weight5 is excluded, deleting a weight-4 point gives mass170, line cap16, and \(J'\le40\), within the A8 \(k=10\) threshold 56;
- after weights4 and5 are excluded, deleting a weight-3 point gives mass187, line cap15, and \(J'\le40\), within the A8 no-four threshold 66.

For the last chart, the rich-plane collision budget is
\[
S'=D-3\cdot2\le34.
\]
The A8 partner-normal lower bounds already used in the \(J=14\) case are at least 99 for the \(w=2,3\) cases and at least 105 for the \((5,6)\) case (the \((4,7)\) bound is 109). Thus, **if** the same zero-pencil/partner-normal classification is available, it still forces \(S'=0\), then \(J'\le6\), and A5 excludes the mass-187 chart. This would produce a double-valued mass-252 pair whose distinguished Q-chart has \(J_Q=16\).

The remaining mathematical task would then be to extend A70's global histogram and local-separator terminal from \(J_Q=14\) to \(J_Q=16\). A74's double-chart interface has a stated \(J\le20\) range, so it may supply the local input, but the \(J=14\) histograms \(H=(20,0,14,0,22,13)\), \(B=(0,0,0,0,1,13)\) must not be reused without deriving the \(J=16\) analogues.

**Critical caveat:** the uniform \(E_6\ge170\), e=2 completion, and zero-pencil/partner-normal hypotheses have not been proved here for \(J=16\). Establish those first; otherwise this is only a conditional reduction.
