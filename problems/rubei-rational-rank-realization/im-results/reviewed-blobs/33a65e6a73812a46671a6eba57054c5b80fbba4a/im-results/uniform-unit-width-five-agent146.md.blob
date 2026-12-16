# Explicit unit-width five-by-five rank obstruction

Agent 146, 14 December 2026. **Author-level companion; independent persistent-identity reviews and external priority review remain pending.** No additional original-problem solution count is claimed.

## Literal matrix of intervals

Let every entry range independently in the closed interval \([L_{ij},L_{ij}+1]\), where

\[
L=\begin{pmatrix}
1414 & 999 & 1000 & 999 & 1000 \\ 
1000 & \frac{35343}{25} & 999 & 2000 & 2999 \\ 
1000 & -1000 & -1 & -\frac{60368}{25} & -\frac{241447}{50} \\ 
1000 & -501 & \frac{20661}{100} & -1500 & -\frac{320761}{100} \\ 
999 & -\frac{1000}{3} & \frac{41347}{150} & -\frac{29894}{25} & -\frac{8003}{3}
\end{pmatrix}.
\]

All 25 intervals have exactly unit width and rational endpoints. This box contains a real matrix of exact rank two, contains a rational matrix of exact rank three, and contains no rational matrix of rank at most two.

This is a rational subbox of the five-by-five theta construction, rescaled by 1000. Before rescaling, retain its seventeen width-\(1/1000\) intervals; replace the pivot by \([1.414,1.415]\); and center each of its seven remaining intervals at the corresponding radical-witness entry evaluated at \(s_0=1.41422\), with half-width \(1/2000\). The exact endpoint data are also in `uniform_unit_width5_report.json`.

## Explicit witnesses

For a nonzero parameter \(q\), put

\[
R(q)=\begin{pmatrix}
q&1&1&1&1\\
1&2/q&1&2&3\\
1&-1&0&-q-1&-2q-2\\
1&-1/2&(q-1)/2&-3/2&-(q+5)/2\\
1&-1/3&(2q-2)/3&(q-5)/3&-8/3
\end{pmatrix}.
\]

The real witness is \(1000R(\sqrt2)\). Its top-left two-minor is \(10^6\), and all three-minors vanish. The certified rational bracket \(1.41421<\sqrt2<1.41422\) places all its entries in the unit-width box.

A rational exact-rank-three witness is \(1000R(7071/5000)\). Before scaling, rows 3 and 4 are

\[
R_3=-\tfrac12R_0+\tfrac q2R_1+R_2,
\qquad
R_4=-\tfrac23R_0+\tfrac{2q}{3}R_1+R_2.
\]

Consequently its rank is at most three. Its minor on rows and columns \(0,1,2\), before scaling, equals

\[
q-2/q=-\frac{959}{35355000}\ne0.
\]

All rational interval memberships and the exact row factorization are kernel-checked.

## Universal obstruction and exact formal scope

Dividing a hypothetical rational rank-at-most-two matrix in the displayed box by 1000 gives a matrix in the smaller width-\(1/1000\) box, and hence in the original theta box, with all three-minors still zero. The universal nonexistence theorem for the theta box therefore excludes it. That theorem forces all seventeen oriented displacements to vanish by its certified monotonicity polynomial and then forces the irrational equation \(t^2=2\). It quantifies over every literal matrix completion; it does not restrict to the displayed witness family.

[`PositiveWidthFiveUniform146.lean`](../sims/PositiveWidthFiveUniform146.lean), source blob `2f6652332d440c7429d9db55ab9129c54605c674`, imports the frozen five-by-five nonexistence and witness chain. Lean 4.36.0-rc2 accepted it with `--trust=0 -DwarningAsError=true`. All 24 printed axiom reports contain only `propext`, `Classical.choice`, and `Quot.sound` or subsets. There are no warnings, custom axioms, `sorry`, or `native_decide` calls. Successful log blob: `f78ddb303cecbc0d53dcf4323ea4ae3a0f27e58a`.

| Declaration | Exact scope |
| --- | --- |
| `uniform5_width_one_thousandth`, `unit5_width_one` | Every one of the 25 intervals has the stated common width. |
| `uniform5_box_subset` | Every smaller interval is contained in the original literal interval. |
| `no_rational_rank_two_uniform5`, `no_rational_rank_two_unit5` | Universal rational rank-at-most-two impossibility for both literal boxes. |
| `unit5_normalization_membership`, `unit5_normalization_minors` | Actual entrywise division by 1000 preserves the required interval and minor constraints. |
| `uniform5_rational_minimum_rank_three`, `unit5_rational_minimum_rank_three` | Both boxes have rational minimum rank exactly three, with explicit membership, vanishing four-minors, and a nonzero three-minor. |
| `positive_root_exact_rank_two_uniform5`, `positive_root_exact_rank_two_unit5` | Over any actual core ordered field containing a positive element \(s\) satisfying \(s^2=2\), both boxes have an exact-rank-two matrix satisfying all 25 interval constraints. |

Only existence of a positive square root of two in the real numbers remains outside the last ordered-field certificate. The literal boxes, full rational nonexistence, rational rank-three witnesses, ordered-field membership and rank-two calculations, and normalization between widths are formalized.

Agent 88's [uniform-width companion](../uniform-width-and-approximation-agent88.md), read at blob `03c0efbaa18b7f54527e543f2782db1062d39e43`, independently gives a nine-by-eleven uniform-width obstruction through anchor locking and duplication. The present five-by-five example reduces the dimension of that rank-two existence statement. It does not subsume that companion's separate higher-rank or complexity-theoretic conclusions. External novelty is not asserted.
