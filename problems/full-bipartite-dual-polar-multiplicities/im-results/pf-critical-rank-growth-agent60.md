# Critical rank growth and the joint rank/order boundary layer

**Agent60 author-level companion**, [issue #4140](https://github.com/FlareZ123/sniper/issues/4140), independent review and external priority pending. No new original P7.13 count. This combines the [analytic rank continuation and drift](pf-rank-drift-agent60.md), [angular classification](pf-angular-classification-agent60.md), and [uniform high-order phase theorem](pf-eventual-monotonicity-agent60.md).

## 1. Statements

Fix real q>=2 with an interior limiting PF-infinity threshold E_*(q)>2 and set A_*=E_*-1. Write Q=q^(-(D-1)), C_Q(z,A)=P_D(Qz) at the actual rank, analytically continued to Q near zero by the Gaussian coefficient formula in the rank-drift note. Put C=C_0, let z_*<0 be its double smallest-modulus zero at A=A_*, and evaluate all unmarked derivatives below at (z_*,A_*). Define
\[
 \kappa_A=-\frac{2C_A}{z_*^2C_{zz}}>0,\qquad
 \kappa_Q=\frac{2(q-E_*)C(z_*/q)}{(q-1)C_{zz}},\qquad
 g_*=-\frac{z_*C_{zzz}}{3C_{zz}}.
\]
Write A_*(Q)=A_*+a_1 Q+a_2 Q^2+... for the analytic finite-rank infinity threshold, so a_1=kappa_Q/kappa_A. At q=E_* the preceding rank theorem gives a_1=0 and a_2<0.

**Critical growth.** At the exact limiting threshold A=A_*:

* If q<=E_*, all sufficiently large finite ranks have PF-infinity with simple negative zeros.
* If q>E_*, the finite-rank maximal orders are finite for all sufficiently large D and
\[
 R_D=\frac{\pi}{\sqrt{\kappa_Q}}q^{(D-1)/2}+O(1).
\]
In fact their rounding is governed by the real phase
\[
 L_D=\frac{\pi}{\sqrt{\kappa_Q}}q^{(D-1)/2}+g_*-1+O(q^{-(D-1)/2}).
\]
Here L_D denotes the exact phase defined below, not the truncated expansion. There are constants C_0>0 and b>1 such that, for all large D,
\[
 \lfloor L_D-C_0b^{-N_D}\rfloor\le R_D\le
 \lfloor L_D+C_0b^{-N_D}\rfloor,\quad N_D=\lfloor\pi/\theta_D\rfloor .
\]
Thus outside exponentially narrow neighborhoods of integers of the exact phase, R_D=floor(L_D). Within those neighborhoods the previous exact two-edge test, not a heuristic rounding, resolves the value.

**First boundary layer.** For a fixed real lambda set A=A_*+lambda Q. If kappa_Q-kappa_A lambda>0 then
\[
 Q^{1/2}R_D\longrightarrow\frac{\pi}{\sqrt{\kappa_Q-\kappa_A\lambda}};
\]
if kappa_Q-kappa_A lambda<0 the finite ranks are eventually strict PF-infinity. At equality the first-order layer is insufficient; the analytic threshold A_*(Q) gives the next nonzero correction. More generally, if A(Q) is analytic and its first difference below A_*(Q) is cQ^k+O(Q^(k+1)), with c>0 and integer k>=1, then Q^(k/2) R_D tends to pi/sqrt(kappa_A c); if the first difference is above, PF-infinity is eventually strict.

**Joint order/rank frontier.** Let A_(R,D) be the interior PF_R threshold at rank D for sufficiently large R,D. Uniformly as R,D tend to infinity,
\[
 A_{R,D}=A_*+a_1 Q-\frac{\pi^2}{\kappa_A(R+1-g_*)^2}
       +O(Q^2+Q/R^2+R^{-4}).
\]
In particular along R sqrt(Q) -> ell in (0,infinity),
\[
 \frac{A_{R,D}-A_*}{Q}\longrightarrow
 a_1-\frac{\pi^2}{\kappa_A\ell^2}.
\]
At the unique switching parameter q=E_*(q), the next competition is on the different scale RQ -> ell in (0,infinity):
\[
 \frac{A_{R,D}-A_*}{Q^2}\longrightarrow
 a_2-\frac{\pi^2}{\kappa_A\ell^2},\qquad a_2<0.
\]
In particular this is a genuine two-scale result, not an extrapolation from fixed-rank or fixed-order asymptotics. Interior means A_*>1; the formulas concern thresholds lying in the real parameter quadrant, which is automatic eventually for fixed interior A_*.

## 2. Analytic transverse angle in the rank variable

Use the analytic rank theorem and its exact first correction:
\[
 C_Q(z)=C(z)+Q D_1(z)+O(Q^2),\qquad
 D_1(z)=\frac{-AzC(z)+(q-E)z^2C(z/q)}{q-1}.
\]
At the limiting double zero, C_zz>0, C_A<0 and C(z_*/q)>0 as proved there. Locally isolate the two zeros in a circle around z_*. Their symmetric sums, hence their mean c(Q,A) and the signed squared half-difference s(Q,A), are analytic by contour power sums, with real values for real parameters. Factor
\[
 C_Q(z,A)=J(z,Q,A)((z-c(Q,A))^2+s(Q,A)),\qquad J(z_*,0,A_*)=C_{zz}/2>0.
\]
For s>0 the pair is c+-i sqrt(s); for s<0 it consists of distinct real zeros, both negative nearby. At the double zero,
\[
 s_Q=2D_1(z_*)/C_{zz},\qquad s_A=2C_A/C_{zz}.
\]
The corresponding reciprocal pair has angle magnitude theta relative to the positive real axis. Its analytic signed squared angle is given by the convergent expansion of arctan(sqrt(s)/(-c))^2 in s/c² around zero (for s>0 it is the ordinary theta²). Consequently
\[
 \Theta(Q,A)=\kappa_Q Q-\kappa_A(A-A_*)
 +O((|Q|+|A-A_*|)^2).
\]
The zero set is exactly A=A_*(Q), by the analytic double-root theorem. Equivalently
\[
 \Theta(Q,A)=(A_*(Q)-A)\,K(Q,A)
\]
for a real analytic K with K(0,A_*)=kappa_A>0; this follows by integrating -Theta_A along the straight segment to A_*(Q), or analytic division by the simple defining factor. At actual large ranks, all other roots remain simple and negative by the ordinary cuts of the individual PF-infinity theorem, because W_*>0 at the finite thresholds and the neighborhood may be chosen inside W>0. The sign of Theta distinguishes the real and nonreal sides exactly.

For q<=E_*, the rank theorem gives A_*(Q)<A_* for positive small Q (including the negative second-order drift at equality). For q>E_*, A_*(Q)>A_* and theta²=kappa_Q Q+O(Q²). This proves the claimed finite versus infinite dichotomy; it also proves every layer and higher-order crossing assertion using theta²=K(A_*(Q)-A). Since the preceding angular theorem gives |R_D-pi/theta_D|<=2 once PF8 holds, the stated growth constants follow. PF8 is indeed strict in an entire neighborhood for large D: the limiting double-root product has infinitely many positive factors (the ordinary lower cuts give a positive limit for each fixed distance from the top), so any fixed support solid is positive by convolution, and the finite PF8 edge tests then persist. Alternatively the uniform threshold theorem already gives PF8 near the double-root locus, by continuity at any fixed high finite order. 

## 3. Exact phase and rounding error

Normalize the variables in the reciprocal pair by their common modulus rho, and the remaining factors by the same modulus. Let S(t) be the inverse generating function of the normalized smaller alphabet, as in the uniform high-order phase theorem. Its analyticity on a fixed disk of radius >1 and its real analytic dependence on Q,A near (0,A_*) follow directly by removing the isolated two-factor product from C_Q(-z) and rescaling by its analytic positive geometric mean. The smaller-factor denominator is nonzero on that disk: the previous majorant and lower-root brackets give the separation at the limit and the analytic continuation preserves it on a slightly smaller disk. Thus its logarithm with value zero at t=0 is analytic there. In particular
\[
 g(Q,A)=\frac{\log S(e^{i\theta})-\log S(e^{-i\theta})}{2i\theta}
\]
is real analytic in Q,A even through theta=0, by the even power series in theta. At Q=0,A=A_* write
\[
 C(z)=(1-z/z_*)^2H(z),\quad H(z_*)>0.
\]
Then S(t)=1/H(z_*t) at the limiting double zero, so g(0,A_*)=-z_*H'(z_*)/H(z_*)=-z_* C_zzz/(3 C_zz). This is an expression using only derivatives of the limiting generating function, and equals the smaller-root phase shift defined in the previous theorem.

On the critical finite side q>E_* set
\[
 L_D=\pi/\theta_D+g(Q,A_*)-1.
\]
The analytic expansion of theta² gives the claimed expansion for L_D, since g=g_*+O(Q). For each integer j near L_D the normalized edge h_j has the exact expansion
\[
 h_j/\rho^j=M\frac{\sin((j+1-g)\theta)}{\sin\theta}+e_j,\qquad
 |e_j|\le C b^{-j},\quad M\ge1/4 .
\]
The harmless factor Q^j is included if one uses normalized instead of unnormalized edge coefficients; equivalently take rho as the modulus of that alphabet. When j-L_D is bounded, the sine term is -sin((j-L_D)theta)/sin(theta). Its magnitude is at least |j-L_D|/2 for all sufficiently large D (use sin(t)/t->1 uniformly on bounded multiples of theta). Its sign is positive for j<L_D, negative for j>L_D. Therefore for |j-L_D|>C_0 b^(-N_D), its sign equals that of L_D-j, after choosing C_0 large enough for the uniformly bounded range j-N_D. The exact angular classification supplies all strict edges below N_D and a negative edge at N_D+2; the only uncertain edges are N_D,N_D+1. Also 0<g<8/5, so N_D-1<L_D<N_D+8/5. Thus the sign comparison proves the two floor bounds, including an exact zero at an integer. It proves equality with floor(L_D) whenever the error neighborhood contains no integer. No Diophantine claim that the exceptional windows are eventually avoided is needed.

## 4. Joint limit

For fixed interior q and all sufficiently large D, the finite-rank infinity boundary A_*(Q) lies in a fixed compact interior neighborhood. The uniform high-order theorem gives
\[
 A_{R,D}=A_*(Q)-\frac{\pi^2}{K(Q,A_*(Q))(R+1-g(Q,A_*(Q)))^2}
      +O(R^{-4}).
\]
Its constants are uniform on this neighborhood by the proved analytic compactness; alternatively the analytic rank continuation in this note gives the same uniform bounds directly on a single complex neighborhood of Q=0. Here K(Q,A_*(Q))=kappa_A+O(Q) and g(Q,A_*(Q))=g_*+O(Q). Expand the denominator to obtain an error O(Q/R²) and then expand the analytic rank threshold to get the first joint formula. Dividing by Q gives its limit when R sqrt(Q)->ell. At q=E_* retain the second-order term a_2 Q² and replace O(Q²) by O(Q³) in the rank expansion. Dividing by Q² and using RQ->ell gives the second limit; the phase shift contributes only a vanishing relative correction in each displayed scaling limit.

All conclusions are analytic consequences of the earlier exact certificates and proofs, not new numerical fits or an end-to-end Lean formalization. They quantify the unbounded growth of maximal finite orders on the critical limiting boundary and reconcile rank drift with the finite-order phase boundary. Independent review remains required.
