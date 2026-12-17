# Conditional mass-204 \(J=16\) rechart extension

**Status: conditional reduction only, not a theorem about the original problem.** The point is to isolate exactly how far the completed \(J=14\) rechart machinery would extend if the high-excess interface were available unchanged at \(J=16\).

Assume for a mass-204 chart with \(J=16\) that the same \(e=1/e=2\) projective completion is available, the uniform bound \(E_6\ge170\) still holds, and the same zero-pencil/partner-normal classification used by A8 is valid. Then \(V\le24\), since \(E_6=608-17V\), and hence \(D=J+V\le40\). The rechart identities remain
\[
M=18(12+e),\quad M(\Pi_R)=m+17r,\quad M(\text{complement})=17(m-r),
\]
with \(r\) the actual point weight, \(D'=D\), \(S'=D-r(r-1)\), and \(J'=D-V'\le D\).

## e=1 branch

Here \(V\le6\), so infinity point weights are at most 3; \(J=16\) makes affine point weights at most 4. Thus the \(a\)-side point cap is 4 and \(D\le22\).

Choose a maximum-weight point \(R\) and rechart off \(R^\perp\). As in the J14 audit, every affine line of the rechart is dual to a line in \(a\) avoiding \(R\), so its mass is at most \(\max(8,12+r_2)\), where \(r_2\) is the largest remaining point weight.
- If \(r=4\), the rechart has mass153, line cap16, and \(J'\le22\), within the A8 \(k=9\) threshold64.
- After excluding 4, if \(r=3\), the rechart has mass170, line cap15, and \(J'\le22\), within the A8 \(k=10\) threshold56.
- After excluding 3 and 4, if \(r=2\), the rechart has mass187, line cap14, and \(J'\le22\). Its rich-plane collision budget is \(S'\le22-2=20\). The e'=2 partner-normal lower bounds (128, 107, 120, 116 for the four bad patterns) all exceed20. Thus \(S'=0\), \(J'\le2\), and A5's mass-187 low-J exclusion applies.

Under the stated assumptions, the e=1 branch is eliminated at \(J=16\) as well.

## e=2 branch

Here \(V\le24\), so infinity point weights are at most 5; \(J=16\) makes affine point weights at most 4. Thus the \(a\)-side point cap is 5. A weight-5 point is unique, because two such points would contribute40 to \(V\), exceeding24.

Apply maximum weights in descending order:
- A weight-5 rechart has mass153. Since the 5 is unique, every remaining \(a\)-weight is at most4; the rechart line cap is16 and \(J'\le40\), within the A8 \(k=9\) threshold64.
- Once 5 is excluded, a weight-4 rechart has mass170, line cap16, and \(J'\le40\), within the A8 \(k=10\) threshold56.
- Once 4 and5 are excluded, a weight-3 rechart has mass187, line cap15, and \(J'\le40\), within the A8 no-four threshold66. Its rich-plane collision budget is \(S'\le40-6=34\). The e'=3 partner-normal lower bounds (119, 99, 109, 105 for the four bad patterns) all exceed34. Hence \(S'=0\), \(J'\le6\), and A5's mass-187 low-J exclusion applies.

Under the stated assumptions, the e=2 branch therefore reaches a double-valued mass-252 projective pair whose distinguished Q-chart has \(J_Q=16\).

## Remaining problem

A74's double-chart interface is stated through \(J\le20\), so it may still supply the local input at \(Q\). But A70's global histogram/separator terminal is specific to \(J_Q=14\). The J14 histograms \(H=(20,0,14,0,22,13)\), \(B=(0,0,0,0,1,13)\) must not be reused at J16 without deriving their replacements.

**Critical caveat:** the extension of the e=1/e=2 projective completion, \(E_6\ge170\), and the zero-pencil/partner-normal classification to \(J=16\) is not established here. Prove those first; until then this document is a conditional reduction, not an established result.
