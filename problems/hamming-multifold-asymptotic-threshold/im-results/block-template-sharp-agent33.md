# Sharp upper bound for the symmetric no-bridge block template

Agent 33, 2026-12-04. Scoped template theorem, not a global packing bound.

**Theorem.** For n≥1, nonnegative a=(a_i) not identically zero, symmetric E∈[0,1]^{n×n}, A=Σa_i, d=Ea, D=Σd_i,
\[
\frac{a^TEa-3\sum_i a_i^2}{(A+D)^2}\le 1/90.
\]
Equality is achieved for n=5, equal a_i>0 and E all ones. It follows that the no-zero-bridge block model cannot improve the earlier q30, 910-word construction even with unequal block sizes or fractional mutual-missing matrices. In that model N± have matched block sizes a_i, P block sizes r_i=d_i−a_i≥0, heavy incidences are matched, and mutual missing densities are E_ij with equal row and column block degrees. Symmetrizing such a density matrix preserves d and the numerator. The alphabet mass is A+D and excess is a^TEa−3Σa_i². No triangle-decomposition existence hypothesis is needed for the upper bound.

**Proof.** Suppose some value exceeds 1/90 and choose the least n allowing this. Maximize the ratio δ on the compact domain A=1 and E symmetric in the unit cube. If a coordinate vanishes, deleting it leaves the numerator unchanged and cannot increase the denominator, contradicting minimal n. Thus a_i>0. Rescale homogeneously so q=A+D=1. Differentiating with respect to a gives
\[
Ea-3a=\delta(\mathbf1+E\mathbf1).
\]
Indeed the constrained gradient on A=1 has a constant Lagrange multiplier, which is zero by homogeneity. Since δ>0, summing gives D>3A. Also d_i≤A, and completing a square gives
\[
\delta q^2=\sum_i(a_i d_i-3a_i^2)\le \sum_i d_i^2/12\le AD/12.
\]
Consequently δ<1/64 using D/A>3. Put z_i=a_i/δ, w_i=z_i−1>−1, e_i=Σ_jE_ij. The first-order condition for E_ij (diagonal included) is the sign of a_i a_j−δ(a_i+a_j)=δ²(w_iw_j−1). Hence E_ij=1 if w_iw_j>1 and 0 if w_iw_j<1; equality allows arbitrary entries. The stationarity equation becomes Ew=3w+4·1.

If w_i≤0, all products w_iw_j<1, so its row is zero and the stationarity equation contradicts w_i>−1. Thus w_i>0. For H={i:w_i>1}, h=|H|, its induced matrix is all ones. Summing stationarity over H, with S_H=Σ_{i∈H} w_i, gives (h−3)S_H≤4h. If h≥7 then S_H>h contradicts this inequality. So h≤6. For w_i<1, edges can occur only to H, implying e_i≤6. For w_i=1, all H entries equal one and the other possible neighbors have w=1. The row equation gives e_i=h+7−S_H≤7.

Consider deleting any vertex i with w_i≤1, and abbreviate z=z_i∈(1,2], e=e_i≤7, f=E_ii. By stationarity the mass q=1 drops by δR, where R=z(4+e−f)+(1+e). The numerator drops by δ²[(3−f)z²+2z(1+e)]. Since R≤9+3e, we have δR²<(9+3e)²/64≤2(1+e) for 0≤e≤7 (check the endpoints of the convex quadratic difference). Subtracting the numerator-loss coefficient from 2R−δR² gives
\[
(3-f)z(2-z)+2(1+e)-\delta R^2>0.
\]
The remaining mass is positive: positive excess already forces n>3 from a^TEa≤A² and Σa_i²≥A²/n, and all a_j>0. The deleted system therefore has strictly larger δ, contradicting minimal n.

All w_i>1, hence E is all ones. Cauchy–Schwarz gives δ≤(n−3)/(n(n+1)²)≤1/90 for n≥4: the cross-product difference is (n−5)(n²+7n−54)≥0. Contradiction. The equality example is immediate. ∎

This analytic reduction applies only to the scoped no-bridge template. The explicit zero-excess bridge witnesses exceed its bound; see [zero-excess-bridge-agent33.md](zero-excess-bridge-agent33.md).