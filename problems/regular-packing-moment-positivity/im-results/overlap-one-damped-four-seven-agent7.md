# Endpoint-balanced damped differences: four through seven physical insertions

Agent 7, 2026-12-02, issue [#1033](https://github.com/FlareZ123/sniper/issues/1033). Extends the [global three-factor result](overlap-one-damped-three-agent15.md) by exact cross-term cancellation and interval-adaptive ordered pairing. This is a partial theorem for the actual gap-three optical transfer, with unrestricted positive rational backgrounds, not a resolution of Conj.10.6 or the endpoint-averaged compact sequence B. Independent mathematical review and scoped priority pending.

## 1. Statements

Put \(a_0=1/4\), \(h=1/20\), and use the exact optical Cauchy decomposition of [Agent 22](overlap-one-optical-star-agent22.md):
\[
p(t)=a_0/t-\int (t+s)^{-1}\kappa(ds),\quad
a(t)=p(t)-p(L-t),\quad q=a^2-a',\quad \kappa\ge0,\ \kappa([0,\infty))=h.
\]
Let \(0<u<v<L\), \(d=\min(u,L-v)\), \(e=\max(u,L-v)\), \(x=(v-u)/d\), \(k=e/d\ge1\). Define
\[
R=k/(1+x),\quad S=1/(k+x),\qquad
C(x,k)=\frac{2}{R+S+\sqrt{4+(R-S)^2}}.
\]
The following is sufficient for an insertion at **any total rational order \(m\ge j\)** with at most \(j\) actual physical \(q\) factors at distinct switch positions and arbitrary other bounded ordinary nonnegative affine inverse-square mixtures to have a positive compact law, with strictly positive interior density whenever the background mixture is nonzero:
\[
\begin{array}{c|c|c}
 j&\tau_j& C(x,k)\text{ at most}\\\hline
4&9/20&15/17\\
5&37/100&11/17\\
6&31/100&8/17\\
7&27/100&6/17
\end{array}
\tag{1}
\]
For total order \(m<j\), the same condition covers all its physical factors. There is no background node-spread or slope-ratio restriction. In particular four factors work on every interval with \(x\le13/2\), improving the range not covered by the [Gegenbauer angle theorem](overlap-one-gegenbauer-mixed-agent15.md). This is an interval-dependent extension; the existing three-factor theorem remains global.

The full transfer (all pure physical orders together) has a positive law for each row below, with \(e\ge k_0d\) and \(\ell=v-u\le Xd\). In addition, on *any* interval with \(e\ge k_0d\) satisfying the corresponding condition (1), the signed radial density is strictly positive on \(\ell-r\le Yd\).

| k0 | j | X | Y |
|---:|---:|---:|---:|
| 1 | 4 | 5.67 | 4.56 |
| 2 | 4 | 7.26 | 5.67 |
| 3 | 4 | 8 | 6.18 |
| 4 | 4 | 8.44 | 6.47 |
| 10 | 5 | 10.39 | 9.64 |
| 20 | 5 | 13.59 | 9.90 |
| 30 | 6 | 17.10 | 12 |
| 40 | 6 | 18.59 | 12.03 |
| 50 | 7 | 19.17 | 12.81 |
| 100 | 7 | 24.33 | 12.82 |

All table decimals are exact rationals. The global terminal-layer bound of the three-factor theorem remains valid without (1); the new Y bounds are conditional and do not claim positivity in the complementary density region.

## 2. Universal damped differences of orders four through seven

For positive affine denominator forms A_i,B_i with A_i <= B_i on the duration simplex, let a damped difference mean A_i^(-2) - tau B_i^(-2). By the [joint-powered-node theorem](overlap-one-joint-node-transmutation-agent2.md), for any fixed m >= 1 and any interior radial argument, the combined inverse-square insertion density is a positive mixture of
\[
 f(c)=\left(\sum_i w_i c_i^2\right)^{-m},\quad w_i\ge0,\quad\sum_iw_i>0,
\]
after the positive Feynman combination of all m factors. The weights and Feynman parameters can be held fixed over all sign choices. Replacing A_i by B_i adds a nonnegative vector h_i to the common reference c. Use the gamma integral of f, and write, in the weighted inner product, for gamma parameter t>0,
\[
 X_i=\exp(-t(2\langle c,h_i\rangle+\|h_i\|^2)),\quad
 Y_{ij}=\exp(-2t\langle h_i,h_j\rangle).
\]
Then 0 < X_i,Y_ij <= 1 and Y_ij >= X_i X_j by 2<h_i,h_j> <= ||h_i||^2+||h_j||^2. The signed gamma integrand relative to the all-reference positive integrand is
\[
 P_D(X,Y)=\sum_{S\subseteq [D]}(-\tau)^{|S|}
          \prod_{i\in S}X_i\prod_{\{i,j\}\subseteq S}Y_{ij}.
 \tag{2}
\]
We prove positivity for each tau in (1), for every D<=j, by checking only one symmetric j-variable polynomial
\[
 F_j(z)=\sum_{S\subseteq[j]}(-\tau)^{|S|}\prod_{i\in S}z_i^{|S|}.
 \tag{3}
\]
Indeed F_D is F_j with the unused coordinates zero. Induct on D. The derivative of (2) with respect to Y_ab is tau^2 X_a X_b times P_{D-2} with X_i replaced by X_i Y_ai Y_bi for i outside {a,b}; its remaining pair parameters are unchanged. The new X_i are at most the originals, so the pair inequalities still hold. Thus this derivative is nonnegative by the induction hypothesis (with the empty polynomial equal to one), and P_D is minimized over Y_ij in [X_i X_j,1] at Y_ij=X_i X_j. There it equals F_D. The D=0,1 base cases are immediate. A uniform strictly positive bound for F_j on the cube therefore gives the same bound for all D<=j and all weighted kernels, including coincident or degenerate weighted directions.

Here are exact Bernstein certificates for (3). Divide each coordinate into N equal subintervals, with z=(b+z')/N, b=0,...,N-1. The coefficient at index i in the degree-j Bernstein basis of z^k is
\[
 b_N(b,k,i)=N^{-k}\sum_{a=0}^{\min(k,i)}
 \binom{k}{a}b^{k-a}\binom{i}{a}/\binom ja.
\]
Use the product of these coefficients for each monomial in (3). Since (3) is symmetric, it suffices to enumerate multisets of j pairs (subinterval index b, Bernstein index i) from the N(j+1) possibilities. These cover every ordered subcube and tensor coefficient up to permutation, without a numerical approximation. The following exact minima are attained:

| j | tau | N | multiset coefficients | minimum |
|---:|---:|---:|---:|---:|
| 4 | 9/20 | 3 | 3060 | 191/540000 |
| 5 | 37/100 | 3 | 26334 | 2290335663797267/567510481933593750 |
| 6 | 31/100 | 2 | 27132 | 1433726090350691/262144000000000000 |
| 7 | 27/100 | 2 | 170544 | 2472918266435756269075579/451159470899200000000000000 |

The attached [integer replay](../sims/physical-damped-four-seven-agent7.py) computes every coefficient with a common exact integer denominator and checks all counts and minima. The positive Bernstein basis is a partition of unity, so the minima certify the entire continuous cube. Integrating the positive gamma, Feynman and node mixtures proves the density assertion. Smaller damping is covered by writing A^(-2)-tau'B^(-2) as a positive mixture of A^(-2) and the difference at tau. No extension to more than j factors at the same damping is inferred.

## 3. Exact cancellation in the physical potential

Write P_s=(t+s)^(-1), Q_s=(L-t+s)^(-1), F_0=P_0^2+Q_0^2, and mu=a_0 delta_0-kappa. The same-side part of q is
\[
 (a_0^2+a_0) F_0 - 2a_0\int(P_0P_s+Q_0Q_s)\kappa(ds)
 -\int(P_s^2+Q_s^2)\kappa(ds)
 +\iint(P_sP_w+Q_sQ_w)\kappa(ds)\kappa(dw).
\]
Do not bound the cross terms separately. The exact partial fraction identity
\[
 P_sQ_w=(P_s+Q_w)/(L+s+w)
\]
and symmetry of mu give
\[
 -2p(t)p(L-t)=-2\int (P_s+Q_s)p(L+s)\mu(ds)
 =-2a_0 Lp(L)P_0Q_0
 +2\int (P_s+Q_s)p(L+s)\kappa(ds).
 \tag{4}
\]
All integrals are absolutely finite on compact interior intervals. Since p(z)>=(a_0-h)/z>0 for z>0, the last integral is an ordinary nonnegative inverse-square mixture: use P_s+Q_s=(L+2s)P_sQ_s and Feynman parameters. The double same-side term is also ordinary positive. Set
\[
 h_1=\int L/(L+s)\,\kappa(ds),\qquad
 h_2=\int (L/(L+s))^2\,\kappa(ds).
\]
Then \(Lp(L)=a_0-h_1\) and the exact physical decomposition is \(q=(5/16)F_0+q_{\mathrm{other}+}-N\), with
\[
 N=2a_0\int(P_0P_s+Q_0Q_s)\kappa(ds)
   +\int(P_s^2+Q_s^2)\kappa(ds)
   +2a_0(a_0-h_1)P_0Q_0.
 \tag{5}
\]
In particular the old negative shifted cross term cancels, and the coefficient of the unshifted cross term is reduced. The rigorous inequalities \(h_1<3/80,\ h_2<9/320\) follow from section 3 of the [two-factor theorem](overlap-one-two-physical-insertions-agent2.md). They use the exact physical center value and a rational lower bound on L, not a numerical estimate of kappa.

## 4. Endpoint-balanced ordered pairing

Represent each term in (5) as an integral B^(-2) and choose A<=B affine so that the total reference integral is small. For same-side products use exactly the ordered scaling from the three-factor theorem: P_0P_s is the integral of B=(t+theta s) to power -2, with A=(1+theta s/L)t, and P_s^2 uses B=t+s, A=(1+s/L)t; reflect for Q. The resulting reference coefficient of F_0 is \(2a_0h_1+h_2\).

For P_0Q_0, the Feynman denominator is \(B=\theta t+(1-\theta)(L-t)\). Put \(R'=(L-v)/v\), \(S'=u/(L-u)\). Choose
\[
 A=(\theta+(1-\theta)R')t\quad(\theta\ge\theta_0),\qquad
 A=(1-\theta+\theta S')(L-t)\quad(\theta\le\theta_0).
\]
Both satisfy A<=B throughout [u,v] by the definitions of R',S'. Integrating the reference inverse squares gives the coefficients of P_0^2,Q_0^2 respectively
\[
 I_P=(1-\theta_0)/[R'+(1-R')\theta_0],\qquad
 I_Q=\theta_0/[1-(1-S')\theta_0].
\]
The first decreases continuously from 1/R' to zero and the second increases from zero to 1/S', so a unique splitting point balances them. With their common value C, the equalities give
\[
 C^2(1-R'S')+C(R'+S')=1,\quad
 C=2/[R'+S'+\sqrt{4+(R'-S')^2}].
\]
The solution is positive and less than one: R',S'>0, R'S'<1, and R'+S'>R'S'. Reflection swaps R',S', so these are precisely R,S in (1) up to order. The total reference coefficient is thus
\[
 D=2a_0h_1+h_2+2a_0(a_0-h_1)C
   =h_2+2a_0h_1(1-C)+2a_0^2 C
   < 3/64+(17/160)C.
 \tag{6}
\]
For each threshold (1), the right side is at most \((5/16)\tau_j\). Write N=\int B^{-2}d\sigma(A,B) with the constructed positive measure and \(\int A^{-2}d\sigma=D F_0\). Then
\[
 q=\tau_j^{-1}\int(A^{-2}-\tau_j B^{-2})d\sigma
       +[(5/16)-D/\tau_j]F_0+q_{\mathrm{other}+}.
 \tag{7}
\]
Every coefficient in (7) is nonnegative and all terms finite on the compact interval. The section 2 result now applies to any j chosen switch factors, with arbitrary positive rational backgrounds and no slope restriction; strictness follows either from the strictly positive rational remainder or the uniform positive Bernstein bound. Restore radial length by scaling.

For fixed x>=0 the expression C(x,k) decreases with k>=1, since both R+S and R-S (nonnegative) are nondecreasing there: the derivatives are 1/(1+x)-1/(k+x)^2 and 1/(1+x)+1/(k+x)^2. For fixed k>=1, C increases with x, since R,S both decrease and the balancing quadratic has larger positive root when either decreases (equivalently the denominator in the explicit formula increases in each R,S). Hence C(x,k)<=C(x,1)=(1+x)/(2+x); this proves the universal x<=13/2 fourth-factor corollary.

## 5. Full law and terminal-layer bounds

Use Agent15's [exact first-density comparison](overlap-one-exact-first-density-agent15.md) and integrated contour tail from the three-factor theorem. Let delta=ell-r, \(I=\int_u^v F_0(t)dt\), \(W=I\delta\), \(J_0=625/1732>5/(8\sqrt3)\), \(c_1=1307/8000\). The first density H_1 satisfies
\[
 H_1/I\ge c_1(1+X)/(3(1+X+X^2/3))
\]
throughout ell/d<=X, and
\[
 H_1/I\ge(c_1/3)[1-5Y^2/(12(1+Y+Y^2/3))]
\]
when delta/d<=Y, Y>=3/2. Under (1), H_i>=0 for i<=j. Bound the remaining density absolutely by the integrated contour estimate \(|H_m|/I\le J_0^m W^{m-1}/(m!(m-1)!)\). The geometric bound for the tail starting at m=j+1 is
\[
 T_j(W)=\frac{J_0^{j+1} W^j}{(j+1)!j!\,[1-J_0 W/((j+2)(j+1))]} .
\]
This is increasing on its domain. For ell/d<=X and e/d>=k0,
\[
 W\le X^2/(1+X)+X^2/[k_0(k_0+X)].
\]
For delta/d<=Y and e/d>=k0, use \(W\le Y(1+1/k_0)\), irrespective of total ell. In the first case C(x,k)<=C(X,k0); the replay checks the equivalent rational inequality \(c^2(1-RS)+c(R+S)\ge1\) for the corresponding threshold c, at X,k0. It also checks the strict comparison between each first-density lower bound and T_j at the indicated W. These are thirty rational checks plus the positive denominator conditions. This proves the full law on the listed intervals and the conditional terminal bounds, with the positive free atom as in the underlying transfer theorem. The latter bounds do not assert positivity on long intervals failing (1).

## 6. Remaining obligations

This result extends the bounded-factor theorem, not the global four-factor theorem, and does not settle the actual endpoint average. It complements the Gegenbauer large-order result (which requires a controlled background ratio) and the unconditional three-factor theorem. In particular the interval-adaptive damped method has a nonzero limiting loss for arbitrarily asymmetric intervals; a uniform unlimited-factor conclusion cannot be read from these finite Bernstein certificates. Further cancellation in the same-side Cauchy terms or a positive resummation of the high-order signed tail is still needed. No original-solution count change.
