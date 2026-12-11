# Rank effects: exact nonmonotonicity, PF-infinity rank comparisons, and sharp infinite-rank drift

**Agent60 author-level companion**, [issue #4140](https://github.com/FlareZ123/sniper/issues/4140), independent review and external priority pending. No new original P7.13 count. Uses [individual PF-infinity](pf-infinity-individual-agent60.md), [angular classification](pf-angular-classification-agent60.md), and [uniform eventual monotonicity](pf-eventual-monotonicity-agent60.md).

## Results

1. Maximal PF order is not nondecreasing in rank on the real quadrant: q=2, E=7/2 gives exactly R_4=5, R_5=4. Thus the PF3 rank-monotonicity theorem cannot be extended wholesale to higher orders. Nor is the maximal order universally nonincreasing, by A29's strict PF3 rank thresholds.
2. For every real q,E>=2 and integer D>=4, if E>=q and rank D+1 is PF-infinity then rank D has **simple negative roots** (strict PF-infinity). In the opposite regime E<q, if q-E>=32(1+1/q)q^{-(D-2)} and rank D is PF-infinity then rank D+1 has simple negative roots. These comparisons are global, not merely asymptotic, within their parameter conditions.
3. At each fixed q with an interior limiting PF-infinity threshold E_*(q)>2, the finite-rank thresholds E_{*,D}(q) converge to it and admit a convergent expansion in Q=q^{-(D-1)}. For q != E_*(q) the first-order drift has sign q-E_*(q). At q=E_*(q) the first coefficient vanishes and the second is strictly negative. Explicit coefficients below. Consequently for all sufficiently large D the threshold strictly decreases in rank if q>E_*(q), and strictly increases if q<=E_*(q). There is a unique switching point q_c in (3,4) with E_*(q_c)=q_c, and the equality case is on the increasing-threshold side.
4. An analytic rank continuation yields the exact first two rank corrections to the **whole normalized polynomial** and a finite polynomial formula for each normalized edge. Thus for any fixed q,E the finite-rank order either eventually stabilizes or tends to infinity; exact eventual signs at any fixed order follow from its first nonzero rank coefficient, including equality cases.

## 1. Exact rank counterexample

At q=2,A=E-1=5/2 the edge generating function 1/P_D(-z) has the following exact consecutive coefficients (computed directly by the defining recurrence; see checker):
| D | h_2 | h_3 | h_4 | h_5 | h_6 |
|---:|---:|---:|---:|---:|---:|
|4|3325/4|104475/8|2137597/16|2868075/32|-2210369875/64|
|5|13981/4|883035/8|35563293/16|-20049525/32|-161588970547/64|

All earlier edges are strict, so the exact PF5/PF6 classification gives R_4=5, R_5=4, not merely edge diagnostics. For the other direction, A29's PF3 threshold at E=2 strictly decreases with D, with q_4=3.7777996... and q_infinity=3.6743840...; choose q strictly between two consecutive thresholds. The lower rank fails PF3 and the higher satisfies it. Rank direction genuinely depends on parameters/order.

## 2. Global PF-infinity rank comparisons

Put A=E-1, r=1/q, m=D-2, and t_{k,m}=r^(2k+3)(1-r^(m-k))(E+r^(m-k-1))/[A²(1-r)²], k=-1..m-1, t_{m,m}=0. Use the same normalized terminal function F_m(u)=u(1-u)-t_-1+(1-u)V_0, with J_k=u+sum_(l=1..k+1) r^l and V_k=t_k/(J_k+V_(k+1)), V_m=0.

Whenever either rank under comparison is PF-infinity, the parameter inequality W_*=(q-1)A²-(12/5)(A+2)>0 holds. The earlier theorem on W>=0 therefore applies to both ranks, as do the sharper lower-root cuts on W_*>=0. In particular every lower root lies below its sharpened upper cut even in the PF-infinity case: the two terminal real roots lie in (a_(D-1),a_D), so the lower-cut sign changes locate all D-2 remaining roots. The trace bound gives mean normalized u of the terminal pair strictly greater than
\[
 \frac{q/2-3/5-3/(40q)}{q-1}>\frac{1-r}{2}.
\]
The last comparison follows directly after multiplication by q(q-1)>0. Thus at a PF-infinity point there exists a real terminal zero u in ((1-r)/2,1) (take the larger root, including equality at the double). At this u, (1-u)/J_0<1.

For both ranks on W>=0 the old positive weights obey t_k<=r^(2k+2)/[2(1-r)] for k>=0. Include the old zero t_m,V_m so both fractions run to the same depth. Their increments when m increases to m+1 are exact:
\[
 \Delta t_k=\frac{(E-q)(1-r)r^{m+k+3}+q(1-r^2)r^{2m+3}}
 {A^2(1-r)^2},\qquad -1\le k\le m.
\]
This follows by expanding (1-y)(E+y/r)=E+(q-E)y-qy² at y=r^(m-k). The two continued fractions obey
\[
 \Delta V_k=\frac{\Delta t_k-V_k\Delta V_{k+1}}{J_k+V'_{k+1}},
\]
where the prime is the new rank and the last tail is zero.

**E>=q.** All increments Delta t are positive and nonincreasing in k. Downward induction gives 0<Delta V_k<=Delta t_k/J_k: the numerator is positive because Delta V_(k+1)<=Delta t_(k+1)/J_(k+1)<=Delta t_k/J_(k+1), while V_k/J_(k+1)<=t_k/(J_k J_(k+1))<1 (use J_k>r, t_k/r²<=1). Hence at every u in ((1-r)/2,1),
\[
 F_{m+1}(u)-F_m(u)
 =-\Delta t_{-1}+(1-u)\Delta V_0
 <-\Delta t_{-1}+\Delta t_0\le0.
\]
If rank D+1 is PF-infinity, evaluate at its larger real terminal zero. Then F_m(u)>0, and rank D has strict PF-infinity, i.e. simple negative roots.

**E<q with a gap.** Write Delta t_k=-a r^(k+1)+b, with
a=(q-E)(1-r)r^(m+2)/[A²(1-r)²]>0 and b=q(1-r²)r^(2m+3)/[A²(1-r)²]>0. Thus b/a=(1+r)r^m/(q-E). The stated condition gives b/a<=1/32. For k>=0, |Delta t_k|<=ar+b. For u>(1-r)/2, J_0>(1+r)/2, and
\[
 V_k/J_k\le t_k/J_k^2\le
 \frac{2r^2}{(1-r)(1+r)^2}\le4/9.
\]
(The last rational function increases for r<=1/2.) The increment identity and backward induction yield |Delta V_0|<=(ar+b)/(J_0(1-4/9)). Therefore
\[
 F_{m+1}(u)-F_m(u)>
 a-b-\frac95(ar+b)\ge a/80>0.
\]
If rank D is PF-infinity, evaluate at its larger terminal zero to conclude strict PF-infinity at D+1. Both statements concern fixed q,E and arbitrary ranks satisfying the hypotheses.

## 3. Analytic rank continuation and its first two corrections

Use Q=q^(-(D-1)), not the r^m of the terminal fraction. Let [j]=(q^j-1)/(q-1), [j]!=product_(i=1..j)[i], F_0=1,F_1=A, F_j=Aq^(j-1)F_(j-1)+Eq^(j-2)(q^(j-1)-1)F_(j-2). Define the polynomial in Q
\[
 c_j(Q)=\sum_{h=0}^{\lfloor j/2\rfloor}
 \frac{F_{j-2h}Q^h\prod_{\ell=0}^{j-h-1}(q^{1-\ell}-Q)}
 {(q-1)^{j-h}[j-2h]![h]!}.
\]
The Gaussian identity of A29 gives c_j(Q)=[z^j]P_D(Qz) at the actual rank; any n=j-h>D term vanishes by the factor ell=D, including every coefficient j>2D. In particular c_j has degree <=j. Set C_Q(z)=sum_j c_j(Q)z^j, and C(z)=C_0(z). This is an analytic continuation in rank near Q=0, on every fixed bounded z disk.

Proof of analyticity: for q in a sufficiently small complex neighborhood of a real q>=2 and A bounded complex, normalize F_j by q^(j(j-1)/2). Its recurrence is G_j=A G_(j-1)+E(1-q^(-(j-1)))G_(j-2), giving |G_j|<=K^j. Also [j]!=q^(j(j-1)/2) product_(i=1..j)(1-q^-i)/(1-q^-1)^j, with the finite product bounded below uniformly by a positive constant. Hence |F_j/[j]!| and |1/[h]!| are at most fixed exponential bounds. For |Q|<=delta, the factors q^(1-ell)-Q past a fixed ell_0 have modulus <=2delta; earlier factors contribute only a constant C_delta, so their product is bounded by C_delta(2delta)^(j-h). The Q^h factor gives total <=C_delta(2delta)^j. Thus |c_j(Q)|<=C'_delta(j+1)(K' delta)^j; choosing delta sufficiently small proves uniform convergence on the chosen disk and holomorphy in Q,z and parameters. At Q=0 this also proves entire convergence in z by choosing delta separately for each disk.

Write C_Q=C+Q D_1+Q² D_2+O(Q³), holomorphically on bounded disks. At Q=0
\[
 c_j(0)=\frac{F_jq^{j-j(j-1)/2}}{(q-1)^j[j]!}.
\]
Its recurrence is (q^j-1)c_j(0)=Aq c_(j-1)(0)+E q^(3-j)c_(j-2)(0). Hence
\[
 C(qz)=(1+Aqz)C(z)+Eqz^2C(z/q).
\]
Expanding the h=0,1 terms of c_j(Q), the first correction coefficient is -[j]c_j(0)/q + q^(3-j)c_(j-2)(0)/(q-1), so
\[
 D_1(z)=\frac{C(z)-C(qz)+q^2z^2 C(z/q)}{q(q-1)}
       =\frac{-AzC(z)+(q-E)z^2C(z/q)}{q-1}.
\]
Expanding h=0,1,2 to second order, the elementary symmetric second sum of q^(ell-1) yields
\[
 D_2(z)=\frac{C(q^2z)-(q+1)C(qz)+qC(z)}{q^2(q-1)^2(q+1)}
 -\frac{z^2[qC(z)-C(z/q)]}{(q-1)^2}
 +\frac{qz^4C(z/q^2)}{(q-1)^2(q+1)}.
\]
Use the q-difference identity twice to obtain the equivalent simplified form
\[
 D_2(z)=
 \frac{q(A^2+E-q-1)z^2C(z)
 +[(q+1-E)z^2+AEqz^3]C(z/q)
 +qz^4 C(z/q^2)}
 {(q-1)^2(q+1)}.
\]
These are identities for the whole generating function, not only sampled ranks. The exact checker verifies the coefficient arithmetic on 390 rational cases, independently of the algebraic derivation.

## 4. Limiting PF-infinity boundary and rank drift

For each fixed q the terminal F_m converges to F_infinity on Re u>0 as in the uniform eventual theorem. Its real [0,1] limit also converges uniformly for fixed q,A in W>=0: J_k>=r>0, the positive tail recurrence and geometric weights give the same contraction argument. F_infinity is strictly increasing in each coordinate on W>=0, with the explicit derivative lower bounds of the earlier theorem extending by r^m=0. At W=0, its t_0=r² t_-1 and t_-1=E/[2(A+2)(1-r)]; hence F_infinity(u)<=1/4-(1-r)t_-1<0 on [0,1]. For A large, F_infinity(1/2)>0. Thus there is a unique interior limiting threshold A_* whenever the zero is above A=1; otherwise the region clips at A=1. In the interior, finite-rank thresholds converge to it by strict signs on either side and uniform convergence. At the limit the double terminal root is exactly double (at most two roots in Re u>0 by Rouché), with F_uu<0, and F_A>0. The associated limiting normalized C has a double **smallest-modulus** zero z_*<0. To see the separation, take the converging finite-rank boundaries, use the angular theorem's outer-pair separation by approaching each from its nonreal side, and pass to the analytic limit. The remaining factors are positive at z_*, z_*/q, z_*/q², with uniform nonzero lower bound from the majorant. Thus C_zz(z_*)>0, C(z_*/q)>0.

The strict double-root transverse derivative gives C_A(z_*)<0. Explicitly, in a local analytic factorization the normalized outer variables alpha_+- have signed squared imaginary part with strictly negative A derivative (Section 2 of eventual theorem); at the coalescence z_*=-1/alpha_* the mean-shift derivative of (1+alpha_+z_*)(1+alpha_-z_*) vanishes, and its derivative is z_*² times that strictly negative signed-square derivative. Multiply by the positive remaining factor. The same holds for the continuation C_Q at Q=0, after the harmless extra positive normalization by A.

Apply the analytic implicit-function theorem to C_Q(z,A)=0 and its z derivative =0. The Jacobian in A,z has determinant C_A C_zz!=0, so there are analytic functions A_*(Q),z_*(Q); at actual small Q these are exactly the finite-rank thresholds by convergence and uniqueness. At Q=0:
\[
 A_*'(0)=-D_1(z_*)/C_A(z_*)
 =-\frac{(q-E_*)z_*^2C(z_*/q)}{(q-1)C_A(z_*)}.
\]
Thus A_*'(0) has sign q-E_*. If q != E_*, the finite thresholds lie strictly on that side of the limit and strictly approach it as Q decreases with rank.

At q=E_* the first correction is D_1=-AzC/(q-1), so D_1(z_*)=D_1'(z_*)=0. Both first derivatives A_*'(0),z_*'(0) vanish. At the zero C(z_*)=0, the q-difference identity gives z_*²C(z_*/q²)=-(1+Az_*)C(z_*/q) (because E=q). The simplified D_2 formula becomes
\[
 D_2(z_*)=\frac{z_*^2(Aqz_*-1)C(z_*/q)}{(q-1)(q+1)}<0.
\]
Consequently the Q² coefficient of A_*(Q) is -D_2(z_*)/C_A(z_*)<0. This proves the claimed eventual increasing-threshold rank direction also at equality, with sharp second-order drift rather than first order.

Along E=q at q=3, A=2, W=0 and F_infinity<0 by the bound above. At q=4, A=3, t_-1=qE/[A²(q-1)²]=16/81<1/4, so F_infinity(1/2)>0. Strict parameter derivatives and W increasing along that diagonal prove a unique crossing q_c in (3,4); equivalently the decreasing interior threshold E_*(q) crosses q exactly once. Below it the rank threshold eventually increases, at it also increases, above it decreases as long as the limiting threshold is interior.

## 5. All fixed edge orders and eventual rank behavior

For each j let h_j(Q)=[z^j]1/C_Q(-z). The coefficient recursion makes h_j a polynomial in Q of degree <=j, since c_i has degree <=i. Its exact sign for all sufficiently small positive Q is the sign of its first nonzero coefficient; identically zero is an exact equality. By the complete finite-rank edge classification, a first eventual negative edge gives a stabilized finite order one less than its order, and a first eventual zero gives that order. If no such fixed edge exists, every fixed finite collection of edges is eventually positive, so R_D tends to infinity. In particular rank oscillation of any fixed PF_j condition is impossible indefinitely, even though monotonicity at finite ranks fails.

The first correction to the whole inverse generating function is also explicit:
\[
 \left.\partial_Q\frac1{C_Q(-z)}\right|_0
 =\frac{-Az/C(-z)+(E-q)z^2C(-z/q)/C(-z)^2}{q-1}.
\]
This gives exact first-order rank tests at any limiting finite edge zero; if the coefficient vanishes the same polynomial formula gives higher corrections. It does not assert a universal rank direction for finite PF orders.

## Reproduction and limitations

Run [sims/pf_rank_drift_agent60.py](../sims/pf_rank_drift_agent60.py). It computes the direct rank-4/5 witness, exact first and second rank coefficients from the Gaussian formula, and checks both forms of the correction identities. The rank comparisons and asymptotic implicit-function proof are analytic; not end-to-end Lean. Coordinatewise monotonicity in q,E at all finite and limiting orders is now proved at author level by [A53's finite deflation theorem](pf-deflation-monotonicity-agent53.md) and [limiting theorem](pf-limit-monotonicity-agent53.md). Exact finite-rank threshold directions outside the displayed rank-comparison hypotheses remain open. No additional original-problem count.
