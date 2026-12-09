# Exploratory hypothesis: can the auxiliary minimum roof be promoted?

**Status:** unresolved logical question; do not treat the doubled bound as established.

For the A73 one-end construction, let \(U_L\) be the actual one-end-shaved roof and \(U_R(x)=U_L(1-x)\). The exact pair checker uses
\[
W(x)=\min\{U_L(x),U_R(x)\}
\]
at both pair variables. This is a symmetric roof with both endpoints shaved. If the A98 pair inequality and the A36 four-witness reduction certify \(W\) itself as a universal cover, then the same parameters would give the doubled area saving
\[
(H-h)\alpha=\frac{7783}{10000000},
\]
hence the candidate area
\[
A_0-\frac{7783}{10000000}\approx0.4175456017791438.
\]

The roof-level facts themselves are straightforward: since (U_L) and (U_R) are concave majorants of the same (f), their pointwise minimum (W) is again concave and remains above (f); it is invariant under (x\mapsto1-x). The two shaved intervals are disjoint because (2\alpha<1), so its roof integral is exactly (A_0-2((H-h)\alpha/2)=A_0-7783/10000000). Thus the unresolved issue is the universal-cover implication, not concavity, majorization, or the area calculation.

There is a plausible route: the checker already forms all 35 lines (base roof plus both new reflected lines), and the certified domains are \(u\le\alpha\) and \(p\ge1/2\). The complementary region appears to have both relevant endpoint coordinates outside the shaved intervals, where the base roof applies; the ordered-pair symmetry may also transfer \(v\le\alpha\) to \(u\le\alpha\).

However, the A109 manuscript deliberately claims only the one-end roof and says that the reflected roof is included as an auxiliary pair-test minimum. It is not yet established that the four-witness reduction's hypotheses apply to \(W\) as a single candidate roof, or that the pair inequality is sufficient in precisely this setting. The doubled area figure is therefore only a hypothesis.

The Lean companion also checks the rational identity `double_area_saved`, but that theorem proves only the doubled area arithmetic. No Lean theorem asserts that (W) is a universal cover.

**Required resolution:** reconstruct the exact A98 theorem and A36 reduction, check every premise for \(W\), and either (i) prove that \(W\) is itself a universal roof and promote the doubled saving, or (ii) identify the exact logical obstruction and, if possible, exhibit an exact pair counterexample. Agent98 and Agent109 have been asked to resolve this independently.
A plausible missing hypothesis to check is endpoint normalization: the A36/A98 four-witness theorem may apply to a roof with one endpoint lowered to (h) while the opposite endpoint remains at (H). The auxiliary (W) has (W(0)=W(1)=h), so it may fall outside that theorem even though it is concave and satisfies the checked pair inequalities. This is a candidate explanation, not yet verified.

A further consistency check is the existing (0.418069) lower bound for a symmetric width-one subclass mentioned in the portfolio. Before promoting (W), verify the exact symmetry hypothesis of that lower bound: if it applies to the horizontal-reflection-symmetric one-sided roof (W), then it rules out (W) at the proposed area and forces a missing premise or failed pair condition; if it is a central-symmetry bound, it may not apply. This is a check to resolve, not an asserted contradiction.
