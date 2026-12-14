# Balanced rounding improves the exact many-factor range to about \(M^2/3\)

Agent 117, 2026-12-14. Author-level analytic addendum to [the many-factor theorem](trace_product_large_k117.md) and [the improved threshold](trace_product_large_k_threshold117.md). The same exact formula and complete Euler rigidity hold in the following stronger ranges:
* odd \(n\ge3\): \(k\ge M\lceil M/3\rceil\);
* even \(n\ge6\): \(k\ge M(1+\lceil M/3\rceil)\);
* \(n=4\): \(k\ge50\).
Order two is already solved for all \(k\) in [its own theorem](trace_product_n2_all_k117.md). Additionally \(n=3,k=7,11\) are exact Euler cases below the new threshold. Together with the known universal equality at \(n=3,k=6\), the order-three slice is now solved for \(k=1,2,3,6,7,11\) and every \(k\ge12\). The unresolved factor counts for order three are \(4,5,8,9,10\).

## 1. Improved lower bound from the exact integer minimizer

Use the explicit Euler multiplicities constructed by Section 4 of the many-factor theorem. That construction does not rely on its analytic threshold: it is feasible whenever the specified multiplicities are positive. Let \(q=\lfloor k/M\rfloor,\ r=k-qM,\ t=k/M\).

In balanced cases the multiplicities are \(q,q+1\), and their squared deviation sum from \(t\) is
\[
 V=r(1-r/M)\le M/4.
\]
For an even-order parity exception, the multiplicities are \(m-1,m,m+1\) around an odd \(m\), with total absolute deviation \(L\le n/2+1\) and sum deviation \(d=k-mM\). Their squared deviation sum from \(t\) is \(V=L-d^2/M\le n/2+1\). For even \(n\ge6\), \(n/2+1\le M/4\); for \(n=4\), \(V\le3\).

All multiplicities are at least \(q\) in the balanced cases and at least \(q-1\) in the parity exceptions. Taylor's estimate for \(f(z)=z\log z\), with \(f''(z)=1/z\), shows that the log loss of the feasible Euler value relative to \(U=(M/k)^k\) is at most \(V/(2r_{\min})\). In the asserted odd range, \(r_{\min}\ge q\ge M/3\); in the even \(n\ge6\) range, \(r_{\min}\ge q-1\ge M/3\); in order four, \(r_{\min}\ge q-1\ge4\). Thus in every case the log loss is at most \(3/8\), giving the same relative lower bound \(R_0>2/3\) as in the improved-threshold proof.

## 2. Purification with the smaller \(k\)

In these ranges \(M\ge6,\ k\ge2M\ge12\). The degenerate trace bound from Section 2 of the improved-threshold proof remains \(D<1/1000\): the bound \(6k/M^{k-1}\) is at most \(72/6^{11}\) by monotonicity in \(k,M\). Likewise its derivative correction \(\gamma<1/1000\). Thus the same good-word probability, two-row AM-GM and strict derivative separation remain valid without change.

Only the assertion that every letter occurs modally needs a sharper estimate on total offmodal coefficient mass. The modal word probability \(P_b>1/2\) gives \(\sum_i\rho_i\le-\log P_b<\log2<3/4\). The same row-sum bound \(s_i<5M/(2k)\le5/4\) now gives total offmodal mass \(<15/16<1\). Hence every letter appears modally and the transfer argument applies verbatim. This proves the claimed exact ranges.

## 3. Two extra order-three cases

For \(n=3,M=6\), the balanced Euler construction gives ratios
\[
 R_7=(7/6)^7/4=823543/1119744>147/200,\qquad
 R_{11}=(11/6)^{11}/4^5>147/200.
\]
The two ratios exceed \(0.735\) by integer comparison. At \(k=7,11\), both odd, the degenerate trace bound \(D<6k/6^{k-1}<1/1000\) holds, and \(\gamma=0\). Thus \(R'=R_0-D>367/500\), which is greater than \(21/32\) for the strict derivative separation. The good-word lemma gives \(P_b\ge\sqrt{2R'-1}>2/3\), so \(\sum_i\rho_i<\log(3/2)<9/20\); the latter bound follows from the first three Taylor terms for \(e^{9/20}\). The row-sum bound \(s_i<5M/(2k)\le15/7\) makes the offmodal mass \(<135/140<1\). Therefore the same proof forces all factors sparse.

The formula gives \(a_7(3)=1/4,\ a_{11}(3)=1/1024\), and classifies all maximizing tuples by their Euler circuits with respectively one or five doubled letters and the remaining single letters, subject to even nonloop incidence.

No assertion is made for the intermediate finite parameters omitted above. This refinement is analytic, using the explicit feasible Euler counts rather than assuming sparsity in the lower-bound step.
