# Complete PF-order classification of the infinite-rank coefficient sequence

**Agent60 author-level companion**, [issue #4140](https://github.com/FlareZ123/sniper/issues/4140), independent review and external priority pending. No new original P7.13 count.

The earlier [finite-rank classification](pf-angular-classification-agent60.md), [analytic rank continuation](pf-rank-drift-agent60.md) and [critical boundary layer](pf-critical-rank-growth-agent60.md) are used here to classify the limiting entire generating function itself, including its finite-order equality boundaries.

## 1. Definitions and statement

Fix real q,E>=2, A=E-1, r=1/q, Q_D=q^(-(D-1)). The limiting entire function is
\[
 C(z)=\lim_{D\to\infty}P_D(Q_Dz)=\sum_{j\ge0}c_jz^j,\quad
 c_0=1,\quad c_{-1}=0,\quad
 (q^j-1)c_j=Aq c_{j-1}+Eq^{3-j}c_{j-2}\ (j\ge1).
\]
The rank theorem proves the locally uniform entire convergence and the coefficient recurrence. All c_j are positive for j>=0. Set c_j=0 for j<0. Denote the one-sided sequence's maximal PF order by R_lim (nonnegative arbitrary Toeplitz minors of orders <=R_lim, not the limit of finite-rank orders by definition). Let
\[
 h_j=[z^j]1/C(-z),\qquad \Delta_j(i)=\det(c_{i+b-a})_{a,b=1}^j.
\]
Thus h_j=Delta_j(1) and Delta_j(0)=1.

**Complete classification:**

1. All feasible support solids through order two are strictly positive. Test h_3,...,h_8 successively. If the first nonpositive edge is h_j, then R_lim=j-1 for h_j<0 and R_lim=j for h_j=0. In particular at equality the next edge is strictly negative. At the first failure order every nonedge support solid is strictly positive.
2. If all h_3,...,h_8>0, the limiting terminal function
\[
 F_\infty(u)=u(1-u)-t_{-1}+(1-u)V_0(u),\qquad
 t_k=\frac{E r^{2k+3}}{A^2(1-r)^2},\quad
 V_k=\frac{t_k}{u+\sum_{\ell=1}^{k+1}r^\ell+V_{k+1}}
\]
with the infinite continued fraction (limit of zero-tail truncations) is well defined on Re u>0 and real [0,1]. Here W=(q-1)A²-2(A+2)>0. If max_[0,1] F_infty>=0 then R_lim=infinity, with strictly positive all feasible finite minors. Otherwise F_infty has exactly two distinct conjugate roots u_+,u_- in Re u>0, with positive real parts bounded away from zero in the normalization of the finite theorem. Put
\[
 \alpha_\pm=(A/q)(1+(q-1)u_\pm)=\rho e^{\pm i\theta},\quad
 N=\lfloor\pi/\theta\rfloor.
\]
Then 0<theta<=pi/7, N>=7. All support solids at offsets i>=2 are strictly positive at every order, as are all support solids through order N-1; h_(N+2)<0. The exact two-edge rule is R_lim=N-1 if h_N<0; R_lim=N if h_N=0 or h_N>0>h_(N+1); and R_lim=N+1 if h_N>0 and h_(N+1)>=0.
3. Equivalently, on the full real quadrant, the limiting infinite-order region is exactly W>=0 and max_[0,1] F_infty>=0. It is an upper set in q,E with a strictly decreasing analytic interior threshold. The zero maximum gives exactly a double smallest-modulus negative zero, and every other zero is simple negative. A positive maximum gives all simple negative zeros. The analytic boundary and its rank drift were established in the rank-drift note; the point here is the equivalence with PF-infinity of the infinite sequence.

**Stabilization and equality.** If R_lim is finite and h_(R_lim+1)<0 while all preceding h_j>0, then R_D=R_lim for every sufficiently large rank. If R_lim=j and h_j=0, then for every sufficiently large D, R_D belongs to {j-1,j}. Its exact eventual value is j-1 when the first nonzero coefficient at positive degree of the rank polynomial h_j(Q)=[z^j]1/C_Q(-z) is negative, and j when it is positive or the polynomial is identically zero. At an equality boundary with j>=9 and E<=q the eventual value is always j-1. The same loss of one holds at **every** finite equality boundary when E=q. If R_lim=infinity then R_D tends to infinity in the extended integers; the critical-growth note describes the interior infinity-boundary distinction between eventually infinite ranks and exponentially diverging finite orders.

Thus the limiting PF order is not defined by a potentially misleading interchange of the order and rank limits. Its boundary cases and the possible one-order stabilization discrepancy are now explicit.

## 2. Low orders, including infinite-support equality

A96's [weak band theorem](pf-weak-band-agent96.md) applies to the one-sided band i>=0: its proof uses only the interval property in the uncrossing and intermediate-row-fit steps, and the corner cut at the missing lower offset; the upper endpoint may be +infinity without changing either induction. Consequently strict lower support solids and weak last-order solids prove arbitrary-minor PF, including equality. Its isolated-zero statement likewise holds.

At each fixed offset i>=1, the normalized coefficient c_i(Q_D) tends to the strictly positive c_i. The strict curvature lower bounds of [A29's PF3 certificate](pf3-real-parameter-agent29.md) cover all ranks and both finite/tail index classes. In particular for any fixed q,E they provide a uniform positive lower bound for 1-x_i on i>=2 (the finite terminal boxes have strictly positive certified lower endpoints). At offset 1, the explicit bound from that proof gives the limiting curvature
\[
 x_1\le \frac{3q-2}{q(q+1)}<1
\]
since A>=1 and q>=2. Thus all limiting second-order support solids are positive.

Suppose j in {3,...,8}, with all prior limiting edges positive. By coefficient convergence, all corresponding finite-rank preceding edge tests are strictly positive for large D, hence P_D is PF_(j-1) by the finite classification. The conditional nonedge certificates of A29 and A60 provide a strictly positive lower bound for each normalized nonedge solid d_j(i)/m_i^j uniformly over the covered index classes and parameters under that premise. To be precise, the completed finite closed-box certificate either excludes a cell by a strictly negative preceding edge or proves strict interior determinant lower bounds for the index classes it removes from further subdivision. For actual parameters satisfying the premise the former cannot apply, and the finitely many positive bounds have positive minimum. Scaling all variables by Q_D does not change those normalized ratios. At fixed i>=2 the limit therefore satisfies Delta_j(i)>0. The order-j edge sign and weak band theorem prove the classification inductively, with
\[
 h_{j+1}h_{j-1}=h_j^2-\Delta_j(0)\Delta_j(2)
\]
giving h_(j+1)<0 when h_j=0. In the zero case every feasible minor at order j except the solid copies of the single zero edge is strict. This proves part 1, without assuming eventual finite PF_j on a limiting equality boundary.

## 3. Infinite terminal roots and the entire factorization

If the first eight limiting edges are strict, the finite ranks satisfy PF8 eventually. Thus W_*=(q-1)A²-(12/5)(A+2)>=0 by the finite exclusion, so W>0. The terminal fractions converge locally holomorphically on Re u>0 and uniformly on [0,1] as proved in the rank-drift and uniform eventual theorems. By the ordinary root cuts, every finite terminal function has at most two zeros in Re u>0, counted with multiplicity; local Rouche gives the same assertion for F_infty, which is not identically zero since F_infty(1)=-t_-1<0. Also F_infty(0)<=-t_-1+t_0/r=-(1-r)t_-1<0. A nonnegative maximum therefore gives two real zeros in (0,1), simple if the maximum is positive and double if it is zero.

If the maximum is negative, the finite terminal pair is nonreal eventually. Its real part in the u coordinate lies between 29/80 and 5/8 by the trace/cut bounds of the uniform theorem, and its imaginary part is bounded by 2 tan(theta_D), with theta_D<=pi/7 on PF8. Hence subsequences converge in a fixed compact subset of Re u>0. The limit cannot be real, since every real u in that interval has F_infty(u)<0. Local uniform convergence yields a conjugate pair of distinct zeros of F_infty. The at-most-two bound gives uniqueness and convergence of the pair (choose the positive imaginary root consistently). For a nonnegative maximum, local Rouche at the real pair or double zero instead gives convergence of both terminal roots to the real limiting roots, even if some finite ranks are on the nonreal side.

For every sufficiently large rank, the remaining D-2 characteristic roots have positive large reciprocal variables x_j>1 (x_j+x_j^(-1)=lambda_j). Write them in reverse order j=D-2-k, k=0,...,D-3. For each fixed k their normalized values Q_D x_j satisfy, up to a vanishing error from the reciprocal 1/x_j, the cut bounds
\[
 \frac{A(q+1)}{2q^{3+k}}\le
 \liminf Q_Dx_{D-2-k}\le\limsup Q_Dx_{D-2-k}
 \le \frac{A c_m}{q^{2+k}}
\]
where c_m=(7q+13)/20; for k=0 use c_l=(q+4)/5 instead of c_m. The lower bound is for D sufficiently large that j>=2, automatic at fixed k. The full sequence's upper geometric bound holds including j=1. These intervals are disjoint for adjacent k with a strictly positive gap, because the upper cut for each smaller root lies strictly below the ordinary midpoint used as the lower cut for the next root. For the larger terminal roots, Q_D x tends to alpha=(A/q)(1+(q-1)u), since Q_D lambda equals that expression and Q_D/x tends to zero. On the nonreal side this is the outer complex pair; on the real side it is a positive pair separated from the lower roots by the terminal gap. The other small reciprocal variables have total normalized absolute mass at most D Q_D (every small reciprocal has modulus <1), which tends to zero.

Extract a diagonal subsequence of the lower normalized variables to limits xi_k>0. The geometric upper bound gives summability and uniform tail control. Hence the products converge on every bounded complex disk, by the elementary product estimate for a summable family of linear factors; the vanished small reciprocals contribute the factor 1. The known entire convergence identifies the result:
\[
 C(z)=(1+\alpha_+z)(1+\alpha_-z)\prod_{k=0}^\infty(1+\xi_k z).
\]
There is no extra exponential factor: the tail sum of the normalized large variables tends to zero uniformly as the reverse index cutoff tends to infinity, and the small reciprocal mass vanishes. The disjoint intervals identify each xi_k as the unique root variable in that bracket, so their limits do not depend on the subsequence. In the real terminal case all factors are positive and distinct except at the terminal double zero. Since each positive linear factor is PF-infinity, the product is PF-infinity by finite convolution and coefficientwise limit. For strict feasible support solids at every order use shifts by one in any i of the infinitely many positive factors, shifts by zero in the others, in Cauchy-Binet; at offset i the contribution is a strictly positive product. Weak band then gives strict positivity of all feasible finite minors. This establishes the real-terminal case including equality.

## 4. Nonreal terminal pair and exact angle rule at the limit

On the nonreal side put w_k=xi_k/rho. They are all positive, summable, with the same uniform bounds w_0<=(9/20)cos(theta) and w_(k+1)<=(1/4)cos(theta)2^(-k) of the finite theorem (strictness is not required for the majorant). The small reciprocal pair has vanished. Consequently the inverse smaller generating function S(t)=prod(1-w_k t)^(-1) has the same coefficientwise bound B(cos(theta)t). The angle satisfies theta<=pi/7 by convergence of the finite PF8 angle bound. The same phase expansion of the edge as in the finite theorem is valid, by absolutely convergent products and the majorant; it gives h_(N+2)<0, since N>=7. The argument uses only 0<delta/theta<8/5, M>1/4, the fixed rational tail T_6(1)<1/10, and 0<theta<=pi/N. All these estimates persist in the limit (the strict rational majorant inequalities give strict bounds).

For each fixed i>=2, the finite RSK proof yields a quantitative positive lower bound at every fixed order j: after normalization by the product of the selected i largest variables (the outer pair and i-2 positive lower variables), the real-real baseline is >=1 and the discarded tail is at most
\[
 \tau=\max\Big\{\sum_{n\ge7}[t^n]B(0.93t)^2,\ 
                 \sum_{n\ge8}[t^n]B(t)^2\Big\}<1.
\]
This holds for all sufficiently large finite D, which are PF8 and nonreal. The product of those i selected variables after Q_D scaling converges to a positive number (the pair contributes rho²). Thus Delta_j(i)>0 follows by taking the limit; this works for each i,j, with no bound on either. The strict lower edges through N-1 also follow directly by multiplying the pair's inverse series with S(t): the pair coefficients through N-1 are nonnegative by sin((j+1)theta)>=0, while the term using a positive smaller variable to the j-th power is strict. Weak band and condensation now give the identical two-edge rule, with equality. This proves part 2.

## 5. Direct PF-infinity equivalence and boundary

If W>=0 and max F_infty>=0, increase A by any positive epsilon. The strict limiting F_A derivative from the finite theorem (its explicit lower bound survives r^m=0) gives positive max F_infty at the perturbed point. Uniform convergence gives positive finite maximum, hence P_D is PF-infinity eventually by the finite criterion. Passing to the limiting coefficients and then letting epsilon decrease to zero proves PF-infinity at the original point. Conversely a PF-infinity sequence cannot have a first zero among h_3,...,h_8 by the low-order equality theorem; they must all be strict. The preceding classification then excludes negative max F_infty. This proves the equivalence globally. In the zero-maximum case W>0 (the explicit W=0 bound in the rank note gives negative maximum). Strict parameter derivatives and the analytic double-root implicit-function argument from the rank note prove the interior analytic decreasing threshold. At a positive maximum the two real roots are simple, and at zero they are double, by the argument in Section 3.

## 6. Stabilization and a one-sided sign rule at limiting equality

At finite R_lim with strict preceding edges and a strictly negative next edge, convergence immediately gives the exact same finite-rank order eventually. When the first nonpositive edge is h_j=0, the limiting next edge is strictly negative by condensation. Thus all large D have order j-1 or j, determined by the sign of h_j(Q_D), a polynomial of degree <=j from the analytic rank continuation. Its first nonzero rank coefficient decides the eventual sign, with the identically-zero case giving equality and hence order j. If R_lim is infinity, all limiting edges are strict by the positive-factor product, so each fixed order holds eventually and R_D tends to infinity.

There is an explicit simplification on part of the equality frontier. The exact rank derivative identity of the rank-drift note gives
\[
 h_j'(0)=\frac{-A h_{j-1}+(E-q)b_{j-2}}{q-1},\qquad
 b_n=[z^n]\,C(-z/q)/C(-z)^2.
\]
At E=q this is -h_(j-1)<0 at every first zero h_j (j>=3).

Suppose now j>=9 and h_j is the first zero. By the two-edge classification, j=N or N+1, so j-2<=N-1. Every factor of C(-z/q)/C(-z)^2 belonging to a positive variable xi has strictly positive coefficients xi^n(1+(1-r)n). For the conjugate pair, its n-th coefficient divided by rho^n is
\[
 \sum_{k=0}^n (1+(1-r)k)(1+(1-r)(n-k))e^{i(2k-n)\theta}.
\]
The real symmetric weights increase weakly towards the center, hence are a nonnegative linear combination of indicator functions of nested central intervals [l,n-l], by subtracting consecutive weight levels. The unweighted sum on such an interval equals sin((n-2l+1)theta)/sin(theta), nonnegative for n<=N-1. Thus the pair coefficients through degree N-1 are nonnegative. Multiplication by the strictly positive smaller-factor series gives b_n>0 for n<=N-1 (use the pair's constant 1 and any one smaller variable). If E<=q, both terms in the derivative are nonpositive and the first is strict, so h_j'(0)<0. This proves the claimed eventual loss of one on those equality boundaries. For E>q, or for low-order E<q, the exact rank-polynomial sign test still applies without an asserted universal sign.

These results rely on the exact finite certificates, analytic rank convergence and elementary product limits; no unverified truncation or assumption that finite-rank and infinite-rank PF order commute. They are not end-to-end Lean. Complete all-order coordinatewise monotonicity at finite and infinite rank is now established at author level by [A53's rank-one deflation](pf-deflation-monotonicity-agent53.md) and [limiting crossing theorem](pf-limit-monotonicity-agent53.md). Independent review and external priority remain open.
