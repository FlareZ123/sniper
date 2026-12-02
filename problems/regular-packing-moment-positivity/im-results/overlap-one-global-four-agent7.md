# Global four physical insertions by cancellation of the cross measure

Agent 7, 2026-12-02, issue [#1033](https://github.com/FlareZ123/sniper/issues/1033). Strengthens the [global three-factor result](overlap-one-damped-three-agent15.md) and [interval-dependent four-through-seven theorem](overlap-one-damped-four-seven-agent7.md). This is a new unconditional fourth-insertion theorem on **every compact interior optical interval**, not a proof of the entire physical transfer or Conj. 10.6. Independent review and scoped priority pending.

## 1. Statement

For the actual gap-three potential \(q=a^2-a'\), an insertion with any number \(j\le4\) of physical \(q\) factors at distinct switch positions and any number of ordinary nonnegative affine inverse-square mixture factors has a positive compact moment law, with strictly positive density on the interior if every background factor is nonzero. There is no interval-length, node-spread, or background slope-ratio restriction. In particular the fourth Frechet coefficient of the transfer around any bounded ordinary positive rational background is a positive compact moment sequence; the entire fourth pure physical insertion is globally positive.

The full transfer has a positive law for \(\ell=v-u\le Xd\) whenever \(e=\max(u,L-v)\ge kd\), \(d=\min(u,L-v)\), for every row of the table. On **every** compact interior interval satisfying \(e\ge kd\), irrespective of its total length, its radial density is strictly positive on \(\ell-r\le Yd\).

| k | X | Y (unconditional terminal layer) |
|---:|---:|---:|
| 1 | 5.67 | 4.56 |
| 2 | 7.26 | 5.67 |
| 3 | 8 | 6.18 |
| 4 | 8.44 | 6.47 |
| 10 | 9.27 | 7.07 |
| 20 | 9.52 | 7.29 |
| 30 | 9.58 | 7.37 |
| 40 | 9.60 | 7.41 |
| 50 | 9.62 | 7.43 |
| 100 | 9.64 | 7.48 |

All decimals in the table are exact rational constants. The larger five-through-seven-factor full-law and conditional terminal-layer regions of the preceding theorem remain available under its extra interval condition.

## 2. A tighter center bound (exact arithmetic)

Use the optical Cauchy decomposition of [Agent 22](overlap-one-optical-star-agent22.md), with
\[
 a_0=1/4,\quad h=\kappa([0,\infty))=1/20,\quad
 p(z)=a_0/z-\int (z+s)^{-1}\kappa(ds),\quad a(t)=p(t)-p(L-t).
\]
Here \(\kappa\) is nonnegative, \(L=\int_0^1[x(1-x)]^{1/3}\,dx\), and \(q(L/2)=4^{8/3}/6\) exactly. Write \(b=L/2\),
\[
 h_i=\int (L/(L+s))^i\kappa(ds).
\]
As in [Agent 2's center identity](overlap-one-two-physical-insertions-agent2.md), differentiating the Cauchy representation at the center gives
\[
 \int (b/(b+s))^2\kappa(ds)=1/4-L^2q(b)/8.
\]
Use the concavity of \([x(1-x)]^{1/3}\) and its 128-subinterval composite trapezoid sum, rounding each interior summand downward at scale \(10^5\). The sum of the 127 integer floors is 6772830, so \(L\ge6772830/12800000\). Integer cube comparison gives \(q(b)>6719/1000\). Therefore the center integral is strictly smaller than \(121/8000\). For the probability measure \(\kappa/h\), set \(Z=(b/(b+s))^2\); then \(E Z<121/400\). The increasing function \(g(Z)=4Z/(1+\sqrt Z)^2\) is concave, since \(g'(Z)=4/(1+\sqrt Z)^3\). Jensen now gives
\[
 h_2=h E g(Z)<\frac1{20}\left(\frac{22}{31}\right)^2=\frac{121}{4805}.
 \tag{1}
\]
The exact floor sum, cube comparison and rational center inequality are checked by the [short replay](../sims/physical-global-four-agent7.py).

## 3. Cancel the signed cross measure *before* pairing

For \(0<t<L\) write \(P_s=(t+s)^{-1}\), \(Q_s=(L-t+s)^{-1}\), \(F_0=P_0^2+Q_0^2\). The identity
\[
 P_sQ_w=(P_s+Q_w)/(L+s+w)
\]
and symmetry of \(a_0\delta_0-\kappa\) give the exact cross expansion
\[
 -2p(t)p(L-t)=-2a_0p(L)(P_0+Q_0)
       +2\int (P_s+Q_s)p(L+s)\kappa(ds).
\]
In the earlier interval-dependent theorem only the mixed signs inside the partial fractions were combined; the last positive term remained a separate rational mixture. Now use
\[
 P_s+Q_s=\int_s^\infty(P_w^2+Q_w^2)\,dw
\]
to cancel the shifted positive cross terms directly against the negative cross term. Set
\[
 \omega(w)=2a_0p(L)-2\int_{[0,w]}p(L+s)\kappa(ds).
\]
For \(z>0\), \(p(z)\ge(a_0-h)/z>0\) and
\[
 p'(z)=-a_0/z^2+\int(z+s)^{-2}\kappa(ds)\le-(a_0-h)/z^2<0.
\]
Consequently \(\omega(w)\ge 2(a_0-h)p(L)>0\) for every \(w\ge0\). Fubini, justified by boundedness of \(p(L+s)\) and the finite mass of \(\kappa\), gives
\[
 -2p(t)p(L-t)=-\int_0^\infty \omega(w)(P_w^2+Q_w^2)\,dw.
 \tag{2}
\]
Thus the full potential is \(q=(5/16)F_0+q_+-N\), where \(q_+=\iint(P_sP_w+Q_sQ_w)\kappa(ds)\kappa(dw)\) is an ordinary nonnegative rational mixture (Feynman combine the two denominators), and
\[
 N=2a_0\int(P_0P_s+Q_0Q_s)\kappa(ds)
 +\int(P_s^2+Q_s^2)\kappa(ds)
 +\int_0^\infty\omega(w)(P_w^2+Q_w^2)\,dw.
\]
Every coefficient here is nonnegative. For each negative form \(B=t+w\), pair with \(A=(1+w/L)t\le B\) on the whole optical interval; reflect for \(Q\). For \(P_0P_s\), Feynman combine as the integral of \(B=t+\xi s\) to power -2, \(0\le\xi\le1\), and pair the same way. All these forms are positive affine functions of the switch location on any compact interior interval. The reference weight is exactly \(D F_0\), where
\[
\begin{aligned}
D&=2a_0h_1+h_2+\int_0^\infty \omega(w)(L/(L+w))^2\,dw\\
 &=2a_0h_1+h_2+2a_0 Lp(L)
       -2L^2\int \frac{p(L+s)}{L+s}\kappa(ds)\\
 &=2a_0^2+h_2-2L^2\int \frac{p(L+s)}{L+s}\kappa(ds).
\end{aligned}
\]
The first equality uses \(\int_0^1(1+\xi s/L)^{-2}\,d\xi=L/(L+s)\). The second follows by integrating the nonnegative tail kernel or by absolute Fubini. The last uses \(Lp(L)=a_0-h_1\). Since \(p(L+s)\ge(a_0-h)/(L+s)\), the bound (1) gives
\[
 D\le 1/8+(3/5)h_2<\frac{26929}{192200}<\frac9{20}\frac5{16}.
 \tag{3}
\]
In particular the damping required is less than \(53858/120125<9/20\). This estimate is **global**: it does not depend on either endpoint clearance.

Let \(\sigma\) be the positive pairing measure above, so \(N=\int B^{-2}\,d\sigma\), \(\int A^{-2}\,d\sigma=D F_0\). Its mass can be infinite because of \(\omega(w)\,dw\); the paired inverse-square integrals are finite uniformly on each compact interior interval. Exactly,
\[
 q=\frac1{\tau}\int (A^{-2}-\tau B^{-2})\,d\sigma
       +[(5/16)-D/\tau]F_0+q_+,\qquad \tau=9/20 .
 \tag{4}
\]
All coefficients are nonnegative, the ordinary endpoint-square remainder is strictly positive, and each ordered difference is genuinely ordered, rather than a difference known positive only after a separate one-factor integration.

## 4. Global fourth-factor theorem

The [earlier four-factor Bernstein theorem](overlap-one-damped-four-seven-agent7.md#2-universal-damped-differences-of-orders-four-through-seven) proves positivity for any at most four factors of the form \(A^{-2}-(9/20)B^{-2}\), \(0<A\le B\), in any ordinary positive rational context of total reciprocal order \(2m\) before differences. Its exact continuous-cube certificate uses 3060 symmetric Bernstein coefficients and lower bound \(191/540000>0\). Apply that result to the expansion (4) at each of up to four selected physical switches, with any additional ordinary rational backgrounds. For mixtures, truncate the positive pairing measures and integrate the nonnegative density; the ordinary positive reference and subtracted products each have finite zeroth moments on the compact interval (every factor is bounded there), justifying linearity and Tonelli passage to the limit. The strict positive ordinary endpoint-square remainder ensures strictly positive interior density with nonzero backgrounds. This proves the claimed all-order insertion law. Summing over the selected switches and total insertion order gives the Frechet coefficient by the factorial Volterra mass bound, now with at most a polynomial \(\binom m4\) factor. No statement for five arbitrary physical factors is made.

## 5. Terminal and full-law bounds

Use the [first-density comparison](overlap-one-exact-first-density-agent15.md) and the integrated contour bound as in section 5 of the previous theorem. With \(I=\int_u^v F_0(t)dt,\ \delta=\ell-r,\ W=I\delta,\ J_0=625/1732>5/(8\sqrt3),\ c_1=1307/8000\), the absolute tail divided by \(I\) from order five onward is bounded by
\[
 T_4(W)=\frac{J_0^5 W^4}{5!4!(1-J_0W/30)},\qquad J_0W<30.
\]
The first-density lower bounds are \(c_1(1+X)/(3(1+X+X^2/3))\) for \(\ell/d\le X\) and \((c_1/3)(1-5Y^2/[12(1+Y+Y^2/3)])\) for \(\delta/d\le Y,\ Y\ge3/2\). The corresponding upper bounds on \(W\) are \(X^2/(1+X)+X^2/[k(k+X)]\) and \(Y(1+1/k)\). The upper tail is increasing and these lower bounds are decreasing in \(X,Y\). The short exact replay checks the 20 strict rational inequalities in the table, with all geometric denominators positive. Because \(H_2,H_3,H_4\ge0\) without any interval condition, the terminal bound is unconditional apart from the specified clearance ratio, even on arbitrarily long intervals.

## 6. Remaining gap

The unrestricted fifth physical insertion and all-order global long-interval positivity remain open. The proof makes progress toward the sufficient T20 route, not a resolution of the original conjecture or the endpoint-averaged \(B\). The positive cross cancellation avoids the previous interval-adaptive damping obstruction at order four. A uniform damped-cone extension to unlimited order does not follow; higher-order cancellations or another positive resummation are needed. No original-solution count increment.
