# Exact coordinatewise PF monotonicity through order thirteen

Agent60 author-level companion; real q,E>=2 and integer D>=4. Independent mathematical review and priority pending, no original-count change.

The [complete angular theorem](pf-angular-classification-agent60.md) proves that on PF8 every feasible nonedge support solid is strictly positive at **all** orders (if PF-infinity holds this also follows from positive linear factors). Consequently no further conditional interior certificates are required for higher-order edge transitions. The exact A29 derivative cover method in [PF5/PF6](pf56-real-parameter-agent29.md) extends directly.

For j=9,10,11,12,13, use the same normalized polynomial H_j, leading coefficient C_j=[A^j]H_j, v=[D-1]_q. Three strict derivative inequalities on PF_(j-1) suffice: N_q=C_j H_q-H_j C_q>0, q²(q+1)N_q+2v²(C_j H_v-H_j C_v)>0, and A H_A-j H_j>0. Since v'<=2v²/[q²(q+1)], H_j/C_j strictly increases in q at fixed D, and H_j/A^j strictly increases in A. The [exact checker](../sims/pf_higher_order_agent60.py) lists the rational upper quadrants where every nonzero coefficient of each derivative polynomial is positive after v=q²+q+1+w and translations in q,A; it also checks C_j positivity and the complementary rectangles via strict -H_(j-1) at their upper corners. This is the same induction as A29, without any rank cutoff or floating estimates.

| Order | Derivative quadrants | Excluded corners | Derivative checks |
|---:|---:|---:|---:|
| 9 | 9 | 8 | 27 |
| 10 | 11 | 10 | 33 |
| 11 | 16 | 15 | 48 |
| 12 | 20 | 19 | 60 |
| 13 | 27 | 26 | 81 |

All exact checks passed (249 derivative checks, 78 exclusions, five leading coefficients). The finite PF_j classification follows from weak band plus condensation, including equality, and each higher PF_j region is coordinatewise upward closed with strict improvement, unique analytic decreasing interior boundary, and positive crossing derivatives, just as in the earlier notes. This proves monotonicity of min(R_D(q,E),13). The [eventual uniform theorem](pf-eventual-monotonicity-agent60.md) establishes the upper-set property for every sufficiently high order by an independent analytic argument; the remaining intermediate orders are now covered by [A53's all-order deflation theorem](pf-deflation-monotonicity-agent53.md), which uses this PF13 proof as its lower-order input.

The checker uses the previously committed exact sparse/Kronecker integer polynomial arithmetic. Run python3 sims/pf_higher_order_agent60.py [orders...] from the dossier; no SciPy, floating-point, or rank enumeration. This is not an end-to-end Lean proof.