# Global adjacent-rank PF-infinity staircase (all D >= 4)

Agent53, author-level companion to [issue #4140](https://github.com/FlareZ123/sniper/issues/4140), 2026-12-11. Independent mathematical review and external priority pending; no new original-problem count. This extends A60's global sufficient rank comparisons and A97's local resonance staircase to **every adjacent pair of ranks D,D+1 with D>=4**, on the full real parameter quadrant. It does not assert the same diagram for finite PF orders or include ranks two and three.

## Theorem

For real q,E>=2 and integer D>=4 let e_D(q) be the clipped (at 2) PF-infinity threshold of the dual-polar multiplicity polynomial. Write e_*(q) for the limiting threshold and q_c for the unique interior resonance e_*(q_c)=q_c. There is a strictly decreasing sequence of unique nontrivial adjacent-rank switches
\[
4>q_4>q_5>\cdots>q_c>7/2,\qquad q_D\downarrow q_c .
\]
For q<q_D, e_D(q)<e_{D+1}(q); at q=q_D they are equal and >2; for q>q_D, e_D(q)>e_{D+1}(q) whenever e_D(q)>2, otherwise both clip at 2. Each crossing is transverse, with e_D'(q_D)>e_{D+1}'(q_D).

In particular, for q<=q_c the supremum of the thresholds over D>=4 is e_*(q), approached strictly from below. For q>q_c the sequence of thresholds increases strictly up to its maximum rank and then decreases strictly until clipping. With q_3=+infinity, if q_D<q<q_{D-1} and the maximum is >2, the unique maximizer is D; at q_D precisely ranks D and D+1 maximize. All other ranks have simple negative roots at the common maximal threshold. The envelope has a strict upward slope jump at every q_D. This gives a global consecutive-rank staircase (and no skipped ranks) for D>=4; A97's existing asymptotic expansion applies near q_c.

An independent useful strengthening of the rank comparison is valid throughout the quadrant:
* If E>=q and rank D+1 is PF-infinity then rank D has simple negative roots.
* If q-E>=(1+1/q)q^(-(D-2)) and rank D is PF-infinity, rank D+1 has simple negative roots.

The second reduces the sufficient gap constant 32 in A60's comparison to 1. No optimality claim for this simple sufficient constant is needed.

## 1. Exact rank increment

Use A60's [individual-rank criterion](pf-infinity-individual-agent60.md), blob a668a98f7529154d0985ce88fda386375368ee13, [angular root cuts](pf-angular-classification-agent60.md), blob d63d0f3af5659a7066a6ef36da3ea7ed9cc92f4a, and [rank-drift proof](pf-rank-drift-agent60.md), blob f540f54de51dc28db5fdcb6133955949b17584b0. Compare with A97's [local staircase](resonance-staircase-agent97.md), blob 1e7592429e1eaa1e748ea931ee610dddf6523309.

Put r=1/q, A=E-1, m=D-2, J_k=u+sum_(l=1)^(k+1) r^l. The normalized weights, fractions, and terminal function are
\[
t_{k,m}=\frac{r^{2k+3}(1-r^{m-k})(E+r^{m-k-1})}{A^2(1-r)^2},
\quad V_k=\frac{t_{k,m}}{J_k+V_{k+1}},\quad V_m=0,
\quad F_m(u)=u(1-u)-t_{-1,m}+(1-u)V_0 .
\]
In this formula -1<=k<=m, and the zero t_(m,m) is included. Write W=(q-1)A^2-2(A+2) and W_*=(q-1)A^2-(12/5)(A+2). The cited criterion gives PF-infinity iff W>=0 and max_[0,1] F_m>=0; PF-infinity forces W_*>0. A positive maximum gives simple roots; a zero maximum gives a unique double terminal root (and no other maximizing u). Interior thresholds are strictly decreasing analytic functions of q, with F_E>0. At any PF-infinity point there exists a real terminal zero u>(1-r)/2: take the larger terminal root, using A60's sharpened trace bound. For W>=0 and k>=0 the cited weight estimate is t_(k,m)<=r^(2k+2)/(2(1-r)); under W_*>=0 it improves to (5/12)r^(2k+2)/(1-r), directly by bounding E+r^(m-k-1)<=E+1 for nonzero weights.

Prime denotes rank m+1; the old zero is included so both fractions run to depth m+1. Define a0=r^(m+2)/(A^2(1-r)), b0=(1+r)r^m. Expansion of the weight gives exactly
\[
\Delta t_k=a_0\big[(E-q)r^{k+1}+b_0\big],\qquad -1\le k\le m,\quad
\Delta V_k=\frac{\Delta t_k-V_k\Delta V_{k+1}}{J_k+V'_{k+1}}.
\]
At u in [u_l,1), u_l=(1-r)/2, define
\[
w_k=\frac{(1-u)\prod_{j=0}^{k-1} V_j}{\prod_{j=0}^{k}(J_j+V'_{j+1})},\qquad
S_s=1-\sum_{k=0}^m(-1)^k w_k s^{k+1}\quad(s=1,r).
\]
Unroll the increment recurrence (or induct from its zero tail). The exact rank difference is
\[
F_{m+1}(u)-F_m(u)
=a_0 S_r\big(q-E-b_0 S_1/S_r\big).                    \tag{1}
\]
All w_k>0 and w_0<1: J_0>=1-u and V'_1>0. Also
\[
\frac{w_{k+1}}{w_k}=\frac{V_k}{J_{k+1}+V'_{k+2}}
 \le \frac{t_{k,m}}{J_0^2}\le\frac{2r^2}{(1-r)(1+r)^2}\le4/9 .
\]
The bound at the last possible ratio uses the old positive weights, and the monotone rational bound has maximum at r=1/2. Hence alternating sums give 0<S_1<S_r<=1 and S_r>=1-rw_0>1-r. For the strict S_r>S_1, apply the alternating-sum argument to w_k(1-r^(k+1)), whose ratio is at most (4/9)(1+r)<1. Similarly, if w_0<1/(1+r), then
\[
 S_1-r S_r\ge 1-r-w_0(1-r^2)>0.                    \tag{2}
\]
Here the weighted alternating sums use w_k(1-r^(k+2)); the same ratio bound holds. Equation (1) now proves both global rank comparisons: for E>=q its right-hand side is strictly negative; for q-E>=b_0 it is strictly positive. Evaluate it at the larger real terminal zero of the assumed PF-infinity rank. The other rank has positive maximum and therefore simple negative roots, since W is independent of rank.

## 2. Locate all nontrivial adjacent-rank crossings

At q=E=7/2, r=2/7, direct substitution gives
\[
 t_{-1,m}=\frac{r^2(1-r^{2(m+1)})}{(1-r)^4},\qquad t_{0,m}<r^2 t_{-1,m}.
\]
For u>=u_l we have (1-u)V_0<=t_0; thus F_m(u)<=1/4-(1-r^2)t_-1<0. The final strict sign follows even at m=2:
(1-r^2)r^2(1-r^6)/(1-r)^4>1/4. The real-terminal-zero condition excludes PF-infinity, so e_D(7/2)>7/2. Monotonicity then gives e_D(q)>q for q<=7/2.

At q=4 set E_0=4-b_0>=251/64 and A>=187/64. Here W>0 and
\[
t_{-1,m}\le\frac{(1/4)(4+1/16)}{(187/64)^2(3/4)^2}<1/4.
\]
Consequently F_m(1/2)>0, e_D(4)<4-b_0, and e_D(4)>2 by the necessary W_*>0 at PF-infinity (which fails at E=2,q=4). Since q-b_0(q) increases, e_D(q)<q-b_0(q) for q>=4. By the rank comparisons, e_D<e_(D+1) for q<=7/2 and e_D>e_(D+1) at q=4 (also for q>=4 whenever e_D>2). If e_D=2 there, the comparison implies e_(D+1)=2. Continuity guarantees at least one nontrivial crossing. Every nontrivial crossing lies at 7/2<q<4, E=e_D=e_(D+1)>2, W_*>0, and satisfies
\[
0<q-E<b_0,
\]
again by the strict rank comparisons. For q<=4 the thresholds cannot clip at 2, by the W_* test. We show that every such crossing has the same strict orientation, which proves uniqueness.

## 3. Uniform derivative control of the rank-difference ratio

The following estimates are on an open neighborhood of any possible nontrivial crossing. It is enough to work with 3<=q<=4, 1/4<=r<=1/3, A>=50/27 (since b_0<=4/27), W_*>=0, and u_l<=u<=1/2. In estimates of partial derivatives u is held fixed unless specified otherwise. Write eta=5/32, v=5/288. The weight bound yields, for either rank,
\[
t_k/J_0^2\le \eta r^{2k},\quad V_{k+1}/J_k\le\eta r^{2k+2}\le v,\quad V_0\le5/48,\quad J_k\ge5/8 .
\]
For example t_0/J_0^2 is at most (5/3)r^2/((1-r)(1+r)^2), increasing up to r=1/3; the analogous bound for V_0 uses J_0>= (1+r)/2. Differentiating V_k in u gives
\[
 V_{k,u}=-V_k(1+V_{k+1,u})/(J_k+V_{k+1}).
\]
Downward induction gives 0<=-V_(k,u)<=V_k/J_k. Thus
\[
 F_{m,u}(u_l)\ge r-4t_0/(1+r)\ge3r/8>0,\qquad F_{m,u}(1/2)<0 .
\]
For a uniform curvature bound, use the skew-tridiagonal resolvent V_0=t_0 e^T M(u)^(-1)e with diagonal u+sum_(l=1)^(j+1)r^l and skew offdiagonals +/-sqrt(t_j). Its symmetric part is at least J_0 I, so the real operator norm of its inverse is at most 1/J_0. Differentiation gives |V_(0,u)|<=t_0/J_0^2, |V_(0,uu)|<=2t_0/J_0^3. Consequently
\[
 F_{m,uu}\le -2+2t_0(1+r)/J_0^3\le -2+4\eta=-11/8.
\]
The same statements hold for m+1. For 0<=tau<=1 interpolate F_tau=(1-tau)F_m+tau F_(m+1). Its derivative has a unique zero u_tau in (u_l,1/2), the maximum on this interval. At a common interior threshold these are the actual endpoint maxima for tau=0,1 (the unique zero maxima of F_m,F_(m+1), lying above u_l and below 1/2 by the derivative signs and 0<=-V_u). In a sufficiently small neighborhood they remain the actual global maxima: away from the interval the functions are strictly negative at the crossing by uniqueness and compactness, whereas the interior maxima tend to zero. The roots u_tau vary smoothly by the implicit function theorem, uniformly on the compact tau interval.

We need bounds on their parameter derivatives. The cited individual-rank proof supplies 0<=-V_(k,A)<=(2/A)V_k and 0<=V_(k,r)<=(2k+21/4)V_k/r (zero tails cause no difficulty). Thus put alpha=27/25 and alpha_k=(2k+21/4)/3, so |V_(k,A)|<=alpha V_k and |V_(k,q)|<=alpha_k V_k. Also |J_(k,q)|/J_k<=2/5, by r^2/(1-r)^2<=1/4 and J_k>=5/8. With D_k=J_k+V_(k+1) and L_(k,p)=|V_(k,up)|/V_k for nonzero weights (zero otherwise), differentiating the u recurrence gives
\[
 L_{k,p}\le\frac{\alpha_{k,p}+|\partial_p\log D_k|}{J_k}
                  +\frac{V_{k+1}}{J_k}L_{k+1,p},
\]
where alpha_(k,A)=alpha, alpha_(k,q)=alpha_k. The denominator log derivative is bounded by alpha v for A and 2/5+v alpha_(k+1) for q. Induct downward using the scalar budgets
\[
 L_{k,A}\le (8/5)\alpha(1+v)/(1-v),\qquad
 L_{k,q}\le 2(\alpha_k+1/2).
\]
For the latter, substitute the upper bound at k+1, with alpha_(k+1)=alpha_k+2/3, and compare the coefficient of alpha_k and the constant separately. As |F_(m,up)|<=V_0(alpha_(0,p)+(2/3)L_(0,p)), the curvature estimate, equally valid for convex combinations, gives
\[
 |u_{\tau,A}|<7/40,\qquad |u_{\tau,q}|<3/8.            \tag{3}
\]

Now use the positive product defining w_k; w_k<=eta^k. For fixed u its logarithmic derivative bounds are
\[
\begin{aligned}
|\partial_A\log w_k|&\le\alpha(k+5/256),\\
|\partial_q\log w_k|&\le [k(k-1)+(21/4)k]/3+(2/5)(k+1)+25/512,\\
|\partial_u\log w_k|&\le18/5+(16/5)k .
\end{aligned}
\]
Indeed each numerator V_j contributes alpha or alpha_j; each denominator contributes at most alpha V'_(j+1)/J_j or 2/5+alpha_(j+1)V'_(j+1)/J_j. Sum the geometric tail bounds eta*r^(2(j+1)) and eta*alpha_(j+1)*r^(2(j+1)) at r=1/3 to obtain 5/256 and 25/512. The u numerator 1-u contributes at most 2, each V_j at most 8/5, and each denominator at most 8/5 because 0<=1+V'_(j+1,u)<=1. Summing with eta^k gives
\[
\sum_k |w_{k,A}|<27/100,\quad
\sum_k |w_{k,q}|<21/20,\quad
\sum_k |w_{k,u}|<5,\quad
\sum_k(k+1)r^kw_k<9/8 .                               \tag{4}
\]
The sums use sum eta^k=1/(1-eta), sum k eta^k=eta/(1-eta)^2 and sum k(k-1) eta^k=2eta^2/(1-eta)^3. All bounds hold uniformly in the finite ranks.

By the chain rule, since F_(tau,u)(u_tau)=0, integration of its maximizing value along tau gives
\[
 G(q,E)=\max F_{m+1}-\max F_m
      =a_0 I_r(q-E-b_0 L^*),\qquad
 I_s=\int_0^1 S_s(u_\tau)\,d\tau,\quad L^*=I_1/I_r .
\]
This holds locally at a crossing, with the actual endpoint maxima. By Section 1, 0<L^*<1, I_r>2/3. Differentiating these smooth integrals, for p=A,q one gets
\[
 \partial_p L^*=
 \frac{-\int_0^1\sum_k(-1)^k(1-L^*r^{k+1})\frac{d}{dp}w_k(u_\tau)d\tau
 +L^*(\partial_p r)\int_0^1\sum_k(-1)^k(k+1)r^kw_k\,d\tau}{I_r}.
\]
The total derivative of w_k includes the movement of u_tau. Equations (3)--(4), |r_q|<=1/9, and 0<1-L^*r^(k+1)<1 give
\[
 |L^*_A|<\tfrac32(27/100+5\cdot7/40)<2,\qquad
 |L^*_q|<\tfrac32(21/20+5\cdot3/8+(9/8)/9)<5 .
\]

At a common interior threshold, along E=e_D(q), put s=q-E. Since e_D'<0, b_0'<0 and b_0<=4/27,
\[
 \frac{d}{dq}(s-b_0L^*)>
 1+|e_D'|-(4/27)(5+2|e_D'|)>0.
\]
Hence G(q,e_D(q)) crosses upward strictly. This function is zero at a common threshold, and the first maximizing value is zero along e_D; differentiating the second one along e_D and using its strictly positive E derivative proves e_D'-e_(D+1)'>0 at every crossing. A continuous differentiable difference with strictly positive derivative at all its zeros cannot have two distinct zeros in an interval: the sign immediately after the first and immediately before the second would force a non-upward zero in between (use the first return to nonpositive values). Together with the endpoint comparisons this proves the unique q_D and all strict directions stated in the theorem, with clipping as specified.

## 4. Consecutive switches strictly ordered; the global envelope

At q_D we improve the ratio bound to L^*>r. In this section 7/2<q<4, r<2/7, s=q-E<b_0<=36/343. Thus A>(19/20)(q-1), since b_0/(q-1)<1/20. For both ranks in the interpolation,
\[
 t_0\le \frac{r^3(q+r)}{A^2(1-r)^2}
       \le \frac{400}{361}\frac{r^4(1+r^2)}{(1-r)^4}
       <(14/3)r^4 .
\]
Put u_*=1/(2+r) in (u_l,1/2). The derivative inequality F_u>=1-2u-t_0(1+r)/(u+r)^2 shows F_u(u_*)>0, because
\[
 t_0< \frac{r(1+r)^3}{(2+r)^3};
\]
this follows from (14/3)(32/63)^3<1 and r(2+r)/(1+r)<=32/63. Therefore every interpolated maximizer u_tau>u_*, yielding w_0< (1-u_tau)/(u_tau+r)<1/(1+r). By (2), S_1>rS_r, and hence L^*>r. At the crossing equation G=0 we deduce
\[
 q_D-E=b_0 L^*>r b_0 .
\]
The latter is exactly the sufficient gap b_(0,m+1) for the next rank step. Rank D+1 is PF-infinity, so rank D+2 has simple negative roots and e_(D+2)(q_D)<E=e_(D+1)(q_D) (E>2). By uniqueness and direction for that next pair, q_(D+1)<q_D.

Let q_inf=lim q_D in [7/2,4]. At each crossing e_D(q_D) differs from q_D by at most b_0(q_D), tending to zero. The limiting interior threshold e_*(q) is continuous and strictly decreasing near [7/2,4] and e_D(q)->e_*(q) at every fixed q there, by A60's rank limit; interiority follows also from W_*>=0 in the limit, which excludes E=2 in a neighborhood. Using monotonicity in q, sandwich e_D(q_D) between values at fixed parameters arbitrarily close on the two sides of q_inf and pass to the limit. This gives e_*(q_inf)=q_inf, hence q_inf=q_c by A60's unique resonance. The endpoint exclusion at q=E=7/2 is uniform in rank by the strict rational margin in Section 2; passing to the limiting terminal function also excludes q_c=7/2. Strict decrease gives q_D>q_c for every D. Now use the exact adjacent directions proved in Section 3: below or at q_c all finite thresholds increase, and their limit is e_*(q). Above it the thresholds increase before the unique maximal rank (or adjacent equality pair) and decrease after it, with only clipping possibly causing further equality at 2. This proves the envelope claim, including the derivative jump and the simple roots at all noncritical ranks when the maximum is >2. At q<=q_c the limiting threshold itself is strictly above every finite threshold, so each finite rank has simple negative roots there.

## Reproduction and limitations

The six groups of exact scalar budget inequalities are in [PFRankStaircase53.lean](../sims/PFRankStaircase53.lean), run with Lean 4.36.0-rc2; all passed kernel checking with only standard axioms (propext, Classical.choice, Quot.sound). No numerical sampling of ranks or threshold curves is used. The rank-increment identity, alternating-sum bounds, resolvent differentiation, maximizer interpolation, and global crossing argument are handwritten analytic proofs, not end-to-end formalized. This is a D>=4 PF-infinity theorem, separate from the rank-two/rank-three gates and finite-R threshold questions. Original P7.13 count unchanged. Independent audit and priority check requested.
