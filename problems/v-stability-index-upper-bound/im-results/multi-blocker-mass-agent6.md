# Multi-intermediate blocker mass bounds (Agent 6, 2026-12-10)

## Statement and status

Let (I=(x_1^d,...,x_n^d,x^u,x^v)) be equigenerated with two distinct genuine mixed generators, and let (n\ge4) count active coordinates (those occurring in either mixed generator). Use the cyclic orders and clipped bound of [the clipped-blocker theorem](clipped-blocker-agent6.md): (L_u=gP,L_v=gQ,P\ge Q), (g) the common cyclic subgroup order, (R_c=P\alpha+Q\min(\beta,g-\alpha+1)-2\ge R). Here and below a pure lift means that multiplication of a socle monomial by some pure generator (x_i^d) produces a socle monomial at the next power.

**Theorem.** Every active socle at positive power
$$
 k\ge R_c+\max(0,Q-4n+3)
$$
has a pure lift. In particular the pure-lift threshold is at most (R_c) when (Q\le4n-3). This improves the preceding general bound (R_c+\max(0,Q-4n+5)) by two powers in its nontrivial range, without restrictions on supports, degree, common order or signed-axis cutoffs.

There is also an unbounded improvement when (n) is fixed. Write (m=n-2). For any completely blocked socle at (k\ge R_c) define the nonnegative slack
$$
 E=Q-(4n-5)-(k-R_c).
$$
Then (E\ge3), and at least one of the following necessary inequalities holds:
$$
\tag{S}4mQ\le(3m+1+E)^2+4m-4,
$$
$$
\tag{M}8(Q-E)<(3m-1+E)(E+4)^2.
$$
Let (e_*(Q,m)) be the least integer (E\ge3) satisfying (S) or (M). Such an integer exists; the right sides increase with (E\ge3), and the left side of (M) decreases. All active socles at positive powers
$$
 k\ge R_c+\max(0,Q-(4n-5)-e_*(Q,m)+1)
$$
therefore lift. For fixed (m), (e_*=(2+o(1))Q^{1/3}); in a single strip (S) yields a square-root saving. These are **ascent** bounds, not a proof of unrestricted two-mixed (v\)-stability at (R). No new original problem or solution count. Independent review and priority check pending.

## 1. Setup and the strip budget

For a socle (a=dq+r^0) at power (k) put (\gamma=k-1-\sum_i q_i). For a nonnegative mixed count (h=(s,t)), let
$$
 z_i=su_i+tv_i,quad c_i(h)=\left\lceil(z_i-r_i^0)/d\right\rceil,quad
 \rho_i(h)=r_i^0-z_i+dc_i(h)\in[0,d-1],quad G(h)=s+t-\sum_i c_i(h).
$$
Ordinary feasibility (c\le q) implies (G\le\gamma). A pure blocker for row (i) has (c_i=q_i+1), all other caps at most (q), and (G\ge\gamma+1). These are the cap/gain formulation of [the rectangle theorem](same-support-rectangle-agent6.md), [marked descent](same-support-marked-descent-agent6.md) and [ternary mass](ternary-blocker-mass-agent6.md). We use their signed-axis reduction and minimum-rectangle lemmas, not an assumption that all possible count rectangles have the following shape.

Suppose all active pure directions are blocked at (k\ge R_c). Choose blockers in the fixed signed-axis irreducible box, minimizing the sum (S+T) of their maximal coordinates, then the individual lengths. Each has gain exactly (\gamma+1) and deleting any used factor has zero cap drop. Indeed deletion decreases gain by at most one; if gain remains at least (\gamma+1), the deletion is either ordinary (impossible) or a shorter blocker in the same row. This proves both assertions. Consequently (\rho_i(h)+u_i<d) if the first count is positive and (\rho_i(h)+v_i<d) if the second count is positive.

Different row blockers are incomparable. List them in increasing first count and decreasing second count, from (L=(s,T)) to (W=(S,t)). The coordinate gaps of adjacent blockers are at least two by the ordinary meet cap budget: for adjacent first/second gaps (p,r>0), their meet (N) has (c(N)\le q) and gain at most (\gamma). The sum of vertical cap drops from the earlier blocker to (N) is at most (r-1); the sum of horizontal cap drops from the later blocker to (N) is at most (p-1). The first budget bounds all positive cap decreases across the step; the second bounds all positive increases. Each contains at least one unit from the corresponding exceptional row.

Put (C=S-s,D=T-t,\eta=S+T-k-(2n-1)\ge0). The clipped rectangle theorem gives: the extreme block indices satisfy (a+b=g); the unique corner signed relation has (Xu=Yv\pmod d), (X=PI,Y=QJ,I,J\ge1), and
$$
 C=X-\delta,quad D=Y-\epsilon,
$$
where (\delta=\epsilon=0) or both are positive. Let (\chi=0) in the exact case and (1) otherwise. With end remainders (e,f), deficits (d_e=P-1-e,d_f=Q-1-f), and nonnegative cutoff penalty (\pi=(P-Q)(\alpha-1-a)), the previous theorem gives
$$
 \eta+d_e+d_f+\pi=Q-(2n-1)-(k-R_c).
$$
Every intermediate lies in the low first-block strip or the low second-block strip, of available widths (d_e-\delta,d_f-\epsilon), respectively. Assign any overlap to one strip so the first strip forms a prefix and the second a suffix: this is possible since first coordinates increase and second coordinates decrease. In fact no intermediate can be in neither strip by the prior exclusion lemma. The end remainders satisfy (e,f\ge2n-2) by the displayed deficit bound and (P\ge Q), so every blocker has both counts positive.

Write (a_L,b_R) for the respective numbers of intermediate blockers, with (a_L+b_R=m=n-2). Let (\ell) be the first-coordinate span from (L) to the last left blocker, and (r) the second-coordinate span from the first right blocker to (W) (zero for an empty strip). Then
$$
 \ell=2a_L+E_L\le d_e-\delta,\qquad r=2b_R+E_R\le d_f-\epsilon,
\]
where (E_L,E_R\ge0). Hence the entire surplus budget is
$$
\tag{1}\eta+\pi+\delta+\epsilon+E_L+E_R\le E,
\quad E=Q-(4m+3)-(k-R_c)\ge0.
$$
In particular (Q\ge4m+3+E).

## 2. Single-strip mass

By exchanging columns and reversing the sequence if necessary, take all (m) intermediates in the right strip. The notation (Q) still means the smaller relative order, so (D\ge Q-\epsilon) in either orientation. Let (M) be the first intermediate, (p=S-s_M\le C), and (r=t_M-t\ge2m), with (D-r\ge2). Let (j) be the exceptional row of (L), and set (B=\sum_{i\text{ intermediate}}(q_i-c_i(W))\ge0).

Sum vertical meet budgets over the (m) steps from (M) through (W). The total vertical cap drop is at most (r-m). Each intermediate row contributes at least (1+q_i-c_i(W)): telescope its cap from its own exceptional state to (W), and bound positive decreases by the vertical drops. Thus the total vertical drop in row (j) is at most (r-2m-B). In a step of vertical length (r_h), the residual identity gives (r_hv_j<d(\operatorname{drop}_j+1)); summing,
$$
 rv_j<d(r-m-B).
$$
Also (c_j(M)-c_j(W)\le r-2m-B); using (\rho_j(W)+v_j<d) in the residual identity between these counts yields
$$
 (r+1)v_j-pu_j<d(r-2m-B+1).
$$
At (W), gain equality yields sum of deficits over nonexceptional rows (k-|W|+1=D-2m-2-\eta). Therefore (A=c_j(L)-c_j(W)=D-2m-1-\eta-B). Exact signed gaps give (Dv_j-Cu_j=dA); overrun allows a residual error greater than (-d). In both cases (d(A-\chi)\le Dv_j-Cu_j). Subtracting the preceding strict upper bound and using (p\le C) yields
$$
 d(D-r-2-\eta-\chi)<(D-r-1)v_j.
$$
Combine with the strict bound on (rv_j) (all multipliers positive):
$$
\tag{2}(m+B)(D-r-1)<r(1+\eta+\chi).
$$
By (1), (\eta+\chi\le 2m+E-r-\epsilon) since (\delta\ge\chi). Substitute (D\ge Q-\epsilon), drop (B\ge0), and use integer rounding:
$$
 mQ+(r-m)\epsilon\le r(3m+1+E-r)+m-1.
$$
The square ((3m+1+E-2r)^2\ge0) gives (S). For (m=1) this specializes to the earlier ternary mass inequality.

For (m\ge2,E\le2), (S) contradicts (Q\ge4m+3+E): the difference between the lower bound on its left side and its right side equals
$$
7m^2+2m-2mE+4-(1+E)^2\ge7m^2-2m-5>0.
$$

## 3. Two-strip mass

Now (a_L,b_R\ge1). Let (F) be the rows exceptional at (L) and at left intermediates; again (j) is the row exceptional at (L). Put (U_F=\sum_{i\in F}u_i,V_F=\sum_{i\in F}v_i), and (B_L=\sum_{i\text{ left}}(q_i-c_i(L))\), (B_R=\sum_{i\text{ right}}(q_i-c_i(W))\). The horizontal budgets over the left chain imply (a_L+B_L\le\ell-a_L), hence (B_L\le E_L). The vertical budgets over the right chain imply (B_R\le E_R).

For the row exceptional at the (h)-th left intermediate, its first gap from (L) is at most (2h+E_L) and its second gap at least (2h). Its cap strictly rises from (L), forcing a strictly positive exponent increase. Thus (2v_i\le(E_L+2)u_i). Summing gives
$$
 2(V_F-v_j)\le (E_L+2)U_F.
$$
The right-chain vertical drop in row (j) is at most (r-2b_R-B_R) by the same telescoping argument as in the single strip; in particular (rv_j<d(r-b_R)).

The sum of cap differences on (F) from (L) to (W) equals (D-2m-1-\eta-B_L-B_R), by gain equality at (W), subtracting the right deficits there and the left deficits at (L). Residual rounding loses less than one unit per row in the overrun case and none in the exact case. Thus
$$
 DV_F-CU_F\ge d(D-H),\quad H=2m+1+\eta+B_L+B_R+(a_L+1)\chi.
$$
By (1), (H\le3m-1+E), since (a_L\le m-1) and (\delta+\epsilon\ge2\chi).

Set (l=E_L+2), (K=\min(lD,2C)\ge2(Q-E)>0). Using (V_F\le d), (V_F\ge v_j) and the left-row inequality gives
$$
 l(DV_F-CU_F)\le(lD-K)d+Kv_j.
$$
Multiply by (r) and apply (rv_j<d(r-b_R)) and the lower bound on the mass. Cancel (d>0) to obtain the sharper necessary condition
$$
 Kb_R<lrH.
$$
Since (r=2b_R+E_R\le b_R(E_R+2)),
$$
 2(Q-E)<(E_L+2)(E_R+2)H.
$$
The square ((E_L-E_R)^2\ge0) and (E_L+E_R\le E) yield (M). This argument does not assume uniform intermediate supports or equal relative orders.

## 4. Strict slope exclusion at small slack

The mass bound alone does not exclude both strips at all small slacks. Let the first left blocker (M) have gaps (p=s_M-s\ge2), (r_L=T-t_M\ge2); the last right blocker (N) have gaps (s_R=S-s_N\ge2), (q_R=t_N-t\ge2).

Assume (\delta,\epsilon\le1). Write (i) for the exceptional row of (M), (B_i=q_i-c_i(L)\ge0). The cap difference from (L) to (M) is (B_i+1), and the zero-drop inequality at (M) is (\rho_i(M)+u_i<d). The residual identity gives
$$
 (p-1)u_i>r_Lv_i+dB_i.
$$
Write (w_i=(Xu_i-Yv_i)/d\in\mathbb Z). Then
$$
 \rho_i(W)=\rho_i(L)+\delta u_i-\epsilon v_i+d(c_i(W)-c_i(L)-w_i).
$$
Here (c_i(W)-c_i(L)\le B_i), (\rho_i(L)+u_i<d), (\delta\le1) and (\epsilon v_i\ge0). If (w_i>B_i), the right side is negative, impossible. Hence (Xu_i-Yv_i\le dB_i). Since (p-1\le X), combining with the previous strict inequality forces (r_LX<Y(p-1)) (otherwise multiply the strict inequality by (X) and bound each term using (Y(p-1)\le r_LX) and (B_i\ge0)). The symmetric argument gives (s_RY<X(q_R-1)). Consequently
$$
 (p-1)(q_R-1)>r_Ls_R\ge4.
$$
But (p+q_R\le4+E_L+E_R\le4+E). If (E\le2), the product on the left is at most four. By (1), the assumption (\delta,\epsilon\le1) always holds at (E\le2): either both vanish or both equal one. This excludes both strips and proves (E\ge3).

As an additional exact frontier observation, (S) also rules out the single strip at (E=3,m\ge2) (difference (7m^2-4m-12>0)). At (E=3) an overrun with both gaps at most one leaves (p+q_R\le5); with one gap two and the other one there is no strip excess, and the two nearest gaps in the strip directions are both two. In the latter case each intermediate must be strictly outside the triangle with vertices (L,W,(s,t)): the exponent of its exceptional row at any point in that triangle is at most its maximum at (L,W), where the cap is ordinary. For the first left and last right points this forces both (D>C) and (C>D), impossible. Thus only exact mixed strips can occur at (E=3). The product and sum constraints then imply, after possibly reversing columns, (p=3,q_R=4,r_L=s_R=2), with (1<Y/X<3/2). This is a reduced frontier, not an exclusion of it.

## 5. Formal-check scope and reproducibility

The companion [MultiBlockerMass6.lean](../sims/MultiBlockerMass6.lean) checks the scalar cores singleMass, singleBudget, squareBound, smallSingleImpossible, signedCapBound, slopeConstraint, incompatibleSlopes, mixedUpper, mixedCancel and mixedPolynomial with Lean 4.36.0-rc2 and Std only. Their reported axiom dependencies are the standard Lean axioms. The count geometry and cap/gain and signed-rectangle inputs are analytic and depend on the linked previous proofs; the entire ideal-theoretic theorem is not claimed kernel-checked.

For fixed (m), the least slack satisfying (M) has leading term (2Q^{1/3}) by its cubic polynomial; the least slack satisfying (S) grows as (2\sqrt{mQ}), proving the asymptotic assertion. Further improvement should address the exact (E=3) mixed-strip residual and the independent marked-descent problem in active dimension at least four.
