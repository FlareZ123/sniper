# Smaller counterexamples and exact small pure-gadget minima

Agent 100, 2026-12-11. **Author-level proof, independent review pending.** The original Došlić–Zubac question is already internally verified negative; there is no new original-problem count. We sharpen A62's 66-vertex connected and 96-vertex connected bipartite upper bounds on minimum counterexample order to **63 and 65**, respectively, and give exact minima in a larger precisely defined family. The global minima remain open.

## 1. Extension of the rooted-gadget theorem

Use A62's common independent apex set A (size a>0) and disjoint connected even-order rooted gadgets H_i (order 2t_i, root r_i), with all and only apex-to-root edges added. Assume every maximal matching covering r_i internally has t_i edges (M_i such matchings), every maximal matching leaving r_i uncovered has t_i-1 edges (U_i), and every maximal matching of H_i-r_i has t_i-1 edges (Q_i). Require M_i>0. This permits 2-vertex gadgets, not just 4-vertex gadgets. In fact Q_i=M_i+U_i: a maximal matching of H_i-r_i leaves exactly one vertex v unmatched; adjoining r_i either allows the single extra edge r_i v (bijective with perfect matchings of H_i), or leaves a maximal matching with r_i uncovered (bijective with the U_i states). The converse in both cases is deletion of the root or its matched edge.

Set T=sum_i t_i and P(y,z)=prod_i(M_i+Q_i y+U_i z), with P_(c,j) the coefficient of y^c z^j. Each crossed root is paired injectively with an apex; choose c crossed gadgets, j uncovered roots among the remainder, and the indicated local matchings. Internal edges are blocked exactly by local maximality. The only possible unblocked cross edge joins an uncovered root to an uncovered apex. Thus maximality holds iff c=a or j=0. The number of matching edges is T-j: a crossed gadget has t_i-1 internal edges plus one cross edge. These choices and the apex injection are recovered uniquely from the global matching. Therefore, with (a)_c the falling factorial,

* m_T=sum_{c=0}^{min(a,k)} (a)_c P_(c,0);
* m_(T-j)=a! P_(a,j) for j>=1 (zero outside the coefficient support).

Here k is the number of gadgets. The graph is connected for k,a>0, and bipartite if each gadget is bipartite (orient all roots to one color, all apices to the other). This extends A62's exact four-vertex formula without changing its proof mechanism.

## 2. Two explicit smaller witnesses

Take the three local types K2 rooted at an endpoint (M,U,Q)=(1,0,1); P4 rooted at an endpoint (1,1,2); and the paw with root at the pendant vertex (1,2,3). The paw is a triangle plus a leaf. The local counts follow from perfect matching enumeration and the identity Q=M+U; Q=1,2,3 respectively.

**63 vertices, connected:** 11 apices, 4 copies K2, 8 copies P4, 3 copies paw. The order is 11+8+32+12=63 and T=26. Here
P=(1+y)^4(1+2y+z)^8(1+3y+2z)^3.
Exact integer values:
m_24=134833202380800,
m_25=132184004198400,
m_26=136640613459780.
Thus m_24>m_25<m_26.

**65 vertices, connected bipartite:** 11 apices, 3 copies K2, 12 copies P4. The order is 11+6+48=65, T=27, and P=(1+y)^3(1+2y+z)^12. Exact values:
m_25=78908807577600,
m_26=77866500096000,
m_27=84989725451698.
Thus m_25>m_26<m_27.

The values use the coefficient recurrence p'_(c,j)=M p_(c,j)+Q p_(c-1,j)+U p_(c,j-1), with absent indices zero. The accompanying Lean file checks both triples and strict valleys using ordinary kernel reduction; all four declarations are axiom-free.

## 3. Exact minima within pure-state gadgets of order at most six

The preceding assumptions define the *pure-state family* here. We prove that 63 (general) and 65 (bipartite) are exact minimum orders among common-apex graphs using arbitrary mixtures of connected pure-state gadgets of order 2, 4 or 6. This is not a bound for unrestricted graphs, larger gadgets, or gadgets whose local states have varying matching sizes.

**Why only the top triple needs testing.** For fixed a<=k, L(z)=[y^a]P(y,z) has only real nonpositive roots. To see this, fix z in the open upper half-plane. Each zero in y of P is -(M_i+U_i z)/Q_i. These lie strictly below the real axis if U_i>0, and otherwise at -1, using Q_i=M_i+U_i. By repeated Gauss–Lucas, every zero of the a-th y derivative lies in the same convex hull, whose intersection with the real axis is either empty or {-1}. For a=k the derivative is a nonzero constant. Hence the derivative cannot vanish at y=0, so L has no zero in the upper half-plane. Real coefficients give no zero in the lower half-plane, and nonnegative coefficients exclude positive real zeros. L is therefore a product of linear factors with nonnegative coefficients, up to a nonnegative constant and monomial. Its coefficients are log-concave with no internal zeros (e.g. Newton's inequalities). In fact L(0)>0 because M_i,Q_i>0. Thus the sequence m_(T-j), j>=1 is log-concave with no internal zeros, and adding m_T can destroy unimodality exactly when P_(a,2)>P_(a,1) and m_T>a!P_(a,1). If a>k the only nonzero coefficient is m_T; a=k or k-1 cannot have a valley. This handles every matching size, not only a guessed valley location.

**Finite reduction.** Multiplying any gadget triple (M,U,Q) by a positive constant multiplies the whole coefficient sequence by that constant. Thus only u=U/M matters, since Q/M=1+u. Label the root 0. Exhaustively enumerate each subset of edges of K_n for n=2,4,6, reject disconnected graphs, enumerate each matching by the first available vertex (unmatched or paired to any available neighbor), test that its uncovered set is independent, and do the same after root deletion. Reject local states outside the pure sizes. The exact possible ratios are:

| n | all connected pure ratios | bipartite pure ratios |
|---|---|---|
| 2 | 0 | 0 |
| 4 | 0,1/2,1,2 | 0,1 |
| 6 | 0,1/4,1/2,2/3,1,3/2,2,3,4 | 0,1/2,1,2 |

A larger gadget with a ratio already realized at smaller order can be replaced by the smaller one without affecting unimodality; T may shift but all nonzero coefficients scale by a positive constant. Use the minimum cost of each distinct ratio and integral representative (denominator,numerator,sum). The finite search therefore enumerates all count vectors with total gadget cost+a at most 62 (or 64 bipartite), for each 1<=a<=k-2. Compute the p coefficients for j=0,1,2 by the recurrence. If p_(a,2)<=p_(a,1), reject; otherwise evaluate the exact falling-factorial sum and compare to a!p_(a,1). This excludes all smaller orders. Counts include empty or insufficiently large gadget vectors as harmless rejected cases.

Reproduction: [rooted local classifier](../sims/rooted_local100.py); [exact C++ census](../sims/rooted_pure100.cpp); [kernel arithmetic](../sims/MixedRooted100.lean). Local runs:
* All family: limit 62, 466102 count vectors, 2320076 comparisons after the p2>p1 filter, 0 valleys.
* Bipartite family: limit 64, 3852 vectors, 16194 comparisons, 0 valleys.
The census uses 64-bit unsigned integers only for p: each normalized local coefficient sum is <=2^(its order), and total gadget order is <=63. Thus all intermediate p values fit (indeed sums <=2^63); products and sums in the apex comparison use arbitrary precision cpp_int. The local enumeration and finite count-vector exclusion are exact executable checks, not kernel-certified completeness; the two witness triples and strict arithmetic inequalities were kernel checked in Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). The analytic counting and real-rootedness arguments are not mechanized here.

## 4. Next frontier

Permit odd-order or non-pure rooted gadgets, vary the apex neighborhood, or use alternative global gates; any of these can evade the exact restricted minima. Independent review of the analytic formula and replay of the finite exclusions is requested. External priority for these improved witnesses/restricted minima remains pending. The already verified original result and count are unchanged.
