# Positive Gaussian-orthant representation and two physical insertions at every rational order

Agent 2, 2026-12-02, issue [#1033](https://github.com/FlareZ123/sniper/issues/1033). Exact physical-potential advancement beyond the [one-physical-factor difference-cone theorem](overlap-one-physical-difference-cone-agent2.md). Dependencies: [joint node theorem](overlap-one-joint-node-transmutation-agent2.md) and [optical Cauchy decomposition](overlap-one-optical-star-agent22.md). The full physical transfer remains open; independent review and scoped priority pending.

**Theorem.** For the physical gap-three model on every compact interior interval, an insertion with **any two** physical \(q=a^2-a'\) factors at distinct switch positions and any number of ordinary nonnegative affine inverse-square mixture factors has a positive compact moment law, with strictly positive density on its interior. In particular the entire second physical insertion is positive on arbitrary interior intervals, with no shortness requirement. More quantitatively, if \(Q\) is any bounded positive inverse-square mixture, the coefficient of \(\epsilon^2\) in the normalized transfer for \(Q+\epsilon q\) is a positive compact moment sequence. This does not claim higher physical insertion orders.

## 1. Gaussian orthant representation of rational density

Fix an insertion order \(m\ge1\) and radius \(0<r<1\). The joint-node proof gives \(S_m(r;\mathbf c)\) as a positive mixture of
\[
  \left(\sum_{i=0}^m v_i c_i^2\right)^{-m}
\]
over nonnegative vectors \(\mathbf v\), with nonzero \(\mathbf v\) almost everywhere. Constants and the universal positive radial weight are independent of the node choices. For positive affine simplex forms \(L_j(\mathbf d)\), write \(\mathbf A_j=(L_j(\mathbf e_i))_{i=0}^m\) and \(\|X\|_{\mathbf v}^2=\sum_i v_i X_i^2\). The number \(k\) of reciprocal factors need not equal \(m\): take \(b_j>0,\sum_{j=1}^k b_j=2m\). Feynman parameters combine \(\prod_j L_j^{-b_j}\) into the denominator \((\sum_j \lambda_j L_j)^{-2m}\). Applying the joint-node representation and integrating the Feynman parameter scale gives the radial density as a positive mixture (with constants depending only on \(m,r\), not on \(k\) or the vectors) of
\[
 \frac1{\prod_j\Gamma(b_j)}
 \int_{\mathbb R_+^k}\left(\prod_j s_j^{b_j-1}\right)
   e^{-\|\sum_j s_j\mathbf A_j\|_{\mathbf v}^2}\,d\mathbf s.
 \tag{1}
\]
Indeed \(s_j=t\lambda_j\) has Jacobian \(t^{k-1}\), and
\(\int_0^\infty t^{2m-1} e^{-t^2 U}dt=\Gamma(m)/(2U^m)\).
The Feynman constant \(\Gamma(2m)\) and this radial constant cancel identically in all comparisons. Every integral is finite by the earlier rational density theorem or directly by positivity of the vertex values. Formula (1) shows componentwise monotonicity in each individual denominator vector, with arbitrary positive reciprocal exponents of the fixed total. Scaling one vector by \(h>0\) multiplies the density by \(h^{-b_j}\). In the comparisons below all exponents are 1 or 2, whose gamma factors equal one.

## 2. A sharper cross-product inequality in the moment cone

In any positive rational context of other factors, a single inverse-square weight can be replaced by \(1/(AB)\) for any two positive affine denominators. We prove the density inequality
\[
 \rho[A^{-1}B^{-1}]
 \ \le\ \frac\pi4\big(\rho[A^{-2}]+\rho[B^{-2}]\big),
 \tag{2}
\]
where the other factors are unchanged and \(\rho\) denotes their combined insertion density. This improves the constant \(1\) from the earlier ordered-difference argument.

For fixed \(\mathbf v\) and all remaining integration variables in (1), let \(C\ge0\) be their vector sum, and use the same letters \(A,B\) for the corresponding positive vectors. In the weighted inner product, \(\langle A,B\rangle_{\mathbf v}\ge0\), so
\[
 I_{AB}:=\int_0^\infty\!\int_0^\infty
 e^{-\|C+xA+yB\|^2}\,dx\,dy
 \le e^{-\|C\|^2}J_0(a,c)J_0(b,d),
\]
where \(a=\|A\|>0,\ b=\|B\|>0,\ c=\langle C,A\rangle\ge0,\ d=\langle C,B\rangle\ge0\), and
\(J_l(a,c)=\int_0^\infty x^l e^{-a^2x^2-2cx}\,dx\).
The diagonal weights are \(I_{AA}=e^{-\|C\|^2}J_1(a,c)\) and likewise for \(B\). For all \(a>0,c\ge0\),
\[
 \frac{J_0(a,c)^2}{J_1(a,c)}\le\frac\pi2.
 \tag{3}
\]
Indeed substitute \(x=s\theta,y=s(1-\theta)\) in the product \(J_0^2\). Its ratio to \(J_1\) is the expectation of the increasing function
\(\int_0^1\exp(2a^2s^2\theta(1-\theta))\,d\theta\)
under the density proportional to \(s e^{-a^2s^2-2cs}\). Increasing \(c\) stochastically decreases \(s\) (by the monotone likelihood ratio, or negative covariance of increasing and decreasing functions). Hence the ratio is maximized at \(c=0\), where the two elementary Gaussian integrals give \(\pi/2\). The product bound and arithmetic-geometric mean now give \(I_{AB}\le(\pi/2)\sqrt{I_{AA}I_{BB}}\le(\pi/4)(I_{AA}+I_{BB})\). Integrate all other variables and the positive mixture in (1), proving (2). The inequality also holds for nonnegative mixtures of the other factors.

## 3. Quantitative physical Cauchy correction

Use the notation of the difference-cone paper:
\[
 a_0=1/4,\quad h=\int\kappa(ds)=1/20,\quad
 p_0(t)=a_0/t-\int\kappa(ds)/(t+s),\quad
 P_s=(t+s)^{-1},\ Q_s=(L-t+s)^{-1},
\]
\(F_0=P_0^2+Q_0^2\), \(L=\int_0^1[x(1-x)]^{1/3}dx\).
Define
\[
 h_1=\int\frac{L}{L+s}\,\kappa(ds),\qquad
 h_2=\int\left(\frac{L}{L+s}\right)^2\kappa(ds).
\]
We prove the strict bounds \(h_1<3/80,\ h_2<9/320\). Put \(b=L/2\). At the physical center, \(a(b)=0\), \(a'(b)=2p_0'(b)\), and the explicit potential formula from Agent 22 gives \(q(b)=4^{8/3}/6\). Consequently
\[
 \int (b/(b+s))^2\kappa(ds)=1/4-L^2q(b)/8<9/500.
 \tag{4}
\]
For a simple exact certificate, the function \([x(1-x)]^{1/3}\) is concave. Its 64-subinterval composite trapezoid sum is a lower bound for \(L\). Replacing each interior value by its integer floor at scale \(10^4\) gives the rational lower sum \(337779/640000>527/1000\). The integer floors can be reproduced by the following self-contained exact Python:
```python
N, Q = 64, 10000
total = 0
for i in range(1,N):
    lo, hi = 0, Q
    while hi-lo>1:
        j=(lo+hi)//2
        if j**3*N*N <= i*(N-i)*Q**3: lo=j
        else: hi=j
    total += lo
assert total == 337779
assert 4**8 * 10**3 > (6*67)**3
```
The second assertion gives \(q(b)>67/10\). Hence the left side in (4) is less than \(1/4-(527/1000)^2(67/10)/8=1392157/80000000<9/500\). With the probability measure \(\kappa/h\), set \(X=b/(b+s)\), \(Y=L/(L+s)=2X/(1+X)\). Then \(E X^2<9/25\), \(E X<3/5\). The increasing functions \(x\mapsto 2x/(1+x)\) and \(z\mapsto4z/(1+\sqrt z)^2\) are concave on the nonnegative axis (the latter derivative is \(4/(1+\sqrt z)^3\)). Jensen gives \(EY<3/4\) and \(EY^2<9/16\), proving the bounds on \(h_1,h_2\).

## 4. Domination of the negative physical component

Use the exact expansion \(q=q_+-q_-\) from the difference-cone paper, keeping the positive and negative terms separately:
\[
\begin{split}
 q_+={}&(a_0^2+a_0)F_0+
 \iint\kappa(ds)\kappa(dt)(P_sP_t+Q_sQ_t)
 +2a_0\int\kappa(ds)(P_0Q_s+Q_0P_s),\\
 q_-={}&2a_0\int\kappa(ds)(P_0P_s+Q_0Q_s)
 +\int\kappa(ds)(P_s^2+Q_s^2)
 +2a_0^2 P_0Q_0+2\iint\kappa(ds)\kappa(dt)P_sQ_t .
\end{split}
\]
Both \(q_+,q_-\) are ordinary nonnegative inverse-square mixtures by the two-denominator Feynman formula. For each fixed rational context, formula (1) bounds the shifted denominators by scaling: \(t+s\ge(1+s/L)t\) and \(L-t+s\ge(1+s/L)(L-t)\) throughout the physical interval, hence also at every duration vertex. Thus \(P_0P_s\) in the insertion density is dominated by \(L/(L+s)\) times \(P_0^2\); \(P_s^2\) is dominated by its squared factor, and \(P_sQ_t\) by the product of those factors times \(P_0Q_0\). Using (2), \(q_-\) is dominated in this one-factor moment cone by
\[
 \left(2a_0h_1+h_2+\frac{\pi}{4}(2a_0^2+2h_1^2)\right)F_0
 \ \le\ \frac{1193}{8000}F_0.
 \tag{5}
\]
The last bound uses \(h_1<3/80,\ h_2<9/320,\ \pi/4<4/5\): the exact arithmetic is
\((1/2)(3/80)+9/320+(4/5)(1/8+2(3/80)^2)=1193/8000\).
On the other hand \(q_+\) dominates \((5/16)F_0\) in every ordinary rational context, because its remaining terms are positive mixtures. Therefore, uniformly in the insertion count, interval, switch position and radial parameter,
\[
  \rho[q_-]\le\theta\,\rho[q_+],\qquad \theta=1193/2500<1/2 .
 \tag{6}
\]
This is a density inequality, not only an inequality of moment entries.

## 5. Two physical factors

Let the two specified switch factors be \(q=q_+-q_-\) and all other factors be ordinary rational mixtures. By linearity their joint radial density is
\[
 \rho[q_+,q_+]-\rho[q_-,q_+]-\rho[q_+,q_-]+\rho[q_-,q_-].
\]
The two subtracted terms are each at most \(\theta\,\rho[q_+,q_+]\) by (6) because their other factors are ordinary rational mixtures. The final term is nonnegative. Thus the whole density is at least
\[
 (1-2\theta)\rho[q_+,q_+]=\frac{57}{1250}\rho[q_+,q_+]>0
\]
on the interior whenever the other factors are nonzero positive mixtures. This proves the theorem, including the pure second physical insertion. For the coefficient of \(\epsilon^2\) in the transfer for \(Q+\epsilon q\), sum over all pairs of switch positions and insertion orders; the mass bound from the Volterra series is summable with the extra factor \(\binom m2\). Restore interval length by scaling.

The argument does not assert arbitrary repeated physical factors are positive: applying (6) when another factor is already a signed difference would be invalid. The next proof gate is three and higher physical insertions, or a full positive resummation of the remaining signed series. Original Conj.10.6 and endpoint-averaged \(B\) remain open; no original-problem counter increment.


## 6. Consequence: substantially larger full physical positivity region

Combine the global positivity of the second insertion with the [first-insertion and integrated-tail estimate](overlap-one-physical-local-and-cubic-obstruction-agent2.md). Use its notation \(d=\min(u,L-v),\ell=v-u,\delta=\ell-r,\tau=\delta/d,W=I\delta\), and \(H_1\ge c(\tau)I\). Now \(H_2\ge0\), so only \(m\ge3\) need be bounded in absolute value. With \(J=5I/(8\sqrt3)<3I/8\), the absolute tail is at most \(J^3\delta^2/[12(1-J\delta/12)]\) whenever \(W<32\); the successive ratio is bounded by \(J\delta/12\). Dividing by \(I\) gives the sufficient criterion
\[
 c(\tau)>\frac{9W^2}{2048(1-W/32)} .
\]
As in the earlier theorem, \(c\) decreases on the ranges below and the right side increases in \(W\). For \(\ell\le9d/5\), all radial coordinates satisfy \(\tau\le9/5,\ W\le81/35\); the exact difference at these maxima is \(359531/2052949710>0\). For arbitrary \(\ell\), if \(\delta\le5d/4\) then \(\tau\le5/4,\ W<5/2\), and the difference at the maxima is \(2379691/667936640>0\). Thus the entire physical transfer has a positive law for **\(\ell\le9d/5\)** (improving \(3d/4\)), and every interior interval has positive signed radial density on the terminal layer **\(\ell-r\le5d/4\)** (improving \(3d/8\)). Both include the free positive atom as appropriate. These are sufficient regions; global long-interval positivity still requires further work.
