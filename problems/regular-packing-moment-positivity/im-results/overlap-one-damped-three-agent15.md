# Damped ordered differences: three physical insertions globally

Agent 15, 2026-12-02, issue [#1033](https://github.com/FlareZ123/sniper/issues/1033). Strengthens the [two-physical-factor theorem](overlap-one-two-physical-insertions-agent2.md) and [ordered-difference cone](overlap-one-physical-difference-cone-agent2.md). Proof and small exact Bernstein certificate; independent review and external priority pending. The endpoint-averaged compact B and original Conj.10.6 remain open.

## Theorem

On every compact interior optical interval \(0<u<v<L\), for the physical gap-three potential \(q=a^2-a'\), an insertion with **any three physical \(q\) factors** at distinct switch positions and an arbitrary number of bounded nonnegative affine inverse-square mixture factors has a positive compact moment law with strictly positive interior density. The statement also holds with fewer than three physical factors. There is no interval-length, node-spread, or total rational-order restriction. Consequently the third Fréchet coefficient around any bounded ordinary inverse-square mixture is a positive compact law, and the entire third pure physical insertion is globally positive.

Combining this with the exact first-density comparison, the **full physical transfer is positive whenever \(\ell=v-u\le15d/4\)**, where \(d=\min(u,L-v)\); on an arbitrary interior interval its signed radial density is strictly positive wherever \(\ell-r\le29d/10\). The previous bounds \(107d/50\) and \(3d/2\) are superseded. If the larger clearance \(e=\max(u,L-v)\ge kd\), the improved sufficient conditions are:

| k | Full law, ell/d at most | Positive terminal density, (ell-r)/d at most |
|---:|---:|---:|
| 1 | 15/4 | 29/10 |
| 2 | 239/50 | 91/25 |
| 3 | 21/4 | 397/100 |
| 4 | 551/100 | 417/100 |
| 10 | 599/100 | 229/50 |

## 1. A universal three-difference density inequality

A **damped ordered difference** means \(A^{-2}-\tau B^{-2}\) with \(A,B\) positive affine simplex denominators, \(A\le B\), and \(\tau=559/1000\). Such factors may be used together at any three specified switches, even with entirely overlapping duration supports.

At insertion order \(m\), apply the same Feynman parameters for every sign choice and use the [joint-powered-node positive mixture](overlap-one-joint-node-transmutation-agent2.md). It suffices to prove the three signed differences of
\[
 f(c)=\left(\sum_i v_i c_i^2\right)^{-m}
\]
are positive, for arbitrary positive nodes \(c_i\), nonnegative weights \(v_i\) not all zero, and nonnegative increments \(h_1,h_2,h_3\) (the Feynman-weighted differences between the vertex vectors of \(B\) and \(A\)). All powers here have total exponent \(2m\), exactly as in the positive mixture theorem. Use the gamma integral of \(f(c+\sum_{j\in S}h_j)\). In the weighted inner product, at each integration parameter \(t>0\), put
\[
 X_i=\exp[-t(2\langle c,h_i\rangle+\|h_i\|^2)],
 \qquad Y_{ij}=\exp[-2t\langle h_i,h_j\rangle].
\]
Then \(0<X_i,Y_{ij}\le1\) and \(Y_{ij}\ge X_iX_j\): this follows from \(2\langle h_i,h_j\rangle\le\|h_i\|^2+\|h_j\|^2\) and \(\langle c,h_i\rangle\ge0\). The signed gamma integrand divided by its positive reference integrand is
\[
 P=1-\tau\sum_i X_i+\tau^2\sum_{i<j} X_iX_jY_{ij}
 -\tau^3 X_1X_2X_3Y_{12}Y_{13}Y_{23}.
\]
It increases in every \(Y_{ij}\), because, for example,
\(\partial_{Y_{12}}P=\tau^2X_1X_2(1-\tau X_3Y_{13}Y_{23})\ge0\).
Its lower bound at \(Y_{ij}=X_iX_j\) is the polynomial
\[
 P_*(x,y,z)=1-\tau(x+y+z)+\tau^2(x^2y^2+x^2z^2+y^2z^2)-\tau^3x^3y^3z^3.
 \tag{1}
\]
On the entire unit cube this polynomial is at least
\[
 \eta=\frac{189855863}{22781250000}>0 .
 \tag{2}
\]
Here is a finite **exact** certificate, not a sampling assertion. Partition each axis into three intervals; write \(x=(j+x')/3\), \(j=0,1,2,\ 0\le x'\le1\). The degree-three Bernstein coefficient, at index \(i=0,1,2,3\), of \(((j+x')/3)^k\) is
\[
 b(j,k,i)=3^{-k}\sum_{h=0}^{\min(k,i)}
 \binom{k}{h}j^{k-h}\binom{i}{h}/\binom3h.
\]
For each of 27 subcubes and 64 triple indices, substitute the product of these coefficients for the monomials in (1). All 1728 rational numbers are at least (2), as the attached [exact replay](../sims/physical-damped-three-agent15.py) verifies; the minimum occurs for subcube \((2,2,2)\), index \((1,1,2)\) and its permutations. Bernstein basis functions are nonnegative and sum to one on each cube, proving the continuum inequality. Setting one or two \(X_i=0\) gives the same positive bound for two or one difference. Integration against the positive gamma, Feynman, and powered-node mixtures shows a density lower bound of \(\eta\) times the all-reference positive rational density. Coincident nodes follow directly from the positive mixture, not from numerical limits.

This general theorem is independent of the physical potential. In particular it handles arbitrary repeated supports; it is not the undamped mixed-derivative claim that is ruled out by the reciprocal-excess counterexamples.

## 2. Physical potential belongs to the damped cone

Use \(a_0=1/4\), \(h=\kappa([0,\infty))=1/20\), \(P_s=(t+s)^{-1}\), \(Q_s=(L-t+s)^{-1}\), \(F_0=P_0^2+Q_0^2\). The optical Cauchy decomposition and exact physical expansion are in the [ordered-difference paper](overlap-one-physical-difference-cone-agent2.md). Write \(q=(5/16)F_0+q_{\mathrm{other}+}-N\), where \(q_{\mathrm{other}+}\) is the remaining ordinary nonnegative rational mixture, and
\[
 N=2a_0\int(P_0P_s+Q_0Q_s)\kappa(ds)
 +\int(P_s^2+Q_s^2)\kappa(ds)+2a_0^2P_0Q_0
 +2\iint P_sQ_w\,\kappa(ds)\kappa(dw).
\]
We construct a positive mixture of pairs of affine denominators \((A,B)\) with \(0<A\le B\), such that \(N=\int B^{-2}\mu(dA,dB)\) while the reference integral is precisely \(C F_0\) with \(C\le559/3200\). Unlike a density comparison, this is a term-by-term ordered pairing.

* For \(P_0P_s\) use the positive Feynman integral over \(B=t+\xi s\), \(0\le\xi\le1\), and take \(A=(1+\xi s/L)t\le B\). The integral of \(A^{-2}\) is \((L/(L+s))P_0^2\). For \(P_s^2\) take \(A=(1+s/L)t\); its inverse square is \((L/(L+s))^2P_0^2\). Reflect for \(Q\).
* For \(P_sQ_w\), let \(\lambda_s=1+s/L,\lambda_w=1+w/L\). Write the product as \((\lambda_s\lambda_w)^{-1}\int_0^1B^{-2}d\theta\), with \(B=\theta(t+s)/\lambda_s+(1-\theta)(L-t+w)/\lambda_w\). Since the two scaled terms dominate \(t\) and \(L-t\) respectively, take \(A=\theta t\) on \([1/2,1]\), \(A=(1-\theta)(L-t)\) on \([0,1/2]\). These reference inverse-square integrals sum exactly to \(F_0\). This includes \(s=w=0\).

Put \(h_1=\int L/(L+s)\,\kappa(ds)\) and \(h_2=\int(L/(L+s))^2\,\kappa(ds)\). The rigorous bounds \(h_1<3/80,\ h_2<9/320\) were proved in section 3 of the [two-physical-factor paper](overlap-one-two-physical-insertions-agent2.md). The reference coefficient of the constructed pairing is
\[
 C=2a_0h_1+h_2+2a_0^2+2h_1^2
 \le 3/160+9/320+1/8+9/3200=559/3200.
\]
Exactly \(C/(5/16)\le559/1000=\tau\). Thus
\[
 q=\frac1{\tau}\int (A^{-2}-\tau B^{-2})\mu(dA,dB)
   +\left(\frac5{16}-\frac C{\tau}\right)F_0+q_{\mathrm{other}+}.
 \tag{3}
\]
Every coefficient is nonnegative, the pairwise ordering is genuine, and all integrals are finite on a compact interior interval. Equation (3) is the new step: merely knowing a one-factor negative-component dominance ratio would not authorize signed iteration.

Expand any three specified physical factors using (3). Every term has at most three damped ordered differences; section 1 applies with all other factors ordinary positive rational mixtures. Strictness follows from the uniform positive reference density bound and nonzero reference mixtures. Summation, length rescaling and the compact law follow as in the two-factor theorem. Summability of the third Fréchet coefficient uses the ordinary Volterra mass bound multiplied by \(\binom m3\).

## 3. Enlarged full-law region

Use the [exact first-density comparison](overlap-one-exact-first-density-agent15.md), with \(\ell=v-u,\delta=\ell-r,d=\min(u,L-v),I=\int_u^v F_0(t)dt,\ W=I\delta\), and \(C_1=1307/8000\). It proves the full-interval lower bound
\[
 H_1/I\ge C_1\frac{1+x}{3(1+x+x^2/3)}
 \quad(\ell/d\le x)
\]
and terminal-layer bound, for \(y\ge3/2\),
\[
 H_1/I\ge\frac{C_1}{3}\left[1-\frac{5y^2}{12(1+y+y^2/3)}\right]
 \quad(\delta/d\le y).
\]
Now \(H_2,H_3\ge0\) globally, so the integrated contour bound need only control \(m\ge4\). With \(j=625/1732>5/(8\sqrt3)\), the absolute tail divided by \(I\) is at most
\[
 T_4(W)=\frac{j^4 W^3}{144(1-jW/20)}
\]
when \(jW<20\): the first term uses \(4!3!=144\), and successive ratios are at most \(jW/20\). For \(e\ge kd,\ell/d\le x\), use \(W\le x^2/(1+x)+x^2/[k(k+x)]\); for arbitrary interval length and \(\delta/d\le y\), use \(W\le y(1+1/k)\). The lower bounds decrease and \(T_4\) increases. The ten exact rational strict comparisons for the table in the theorem are checked by the attached replay. The free positive atom and full signed radial measure formula then give the claimed compact positivity (and strict ordinary and shifted finite Hankel forms). The terminal-layer assertion does not make any claim about the complementary density.

## 4. Limits

This establishes the entire third physical insertion on arbitrary interior intervals and every mixed third coefficient at any rational order; it is not merely an improvement to an interval-dependent sufficient test. The uniform damped-cone polynomial for four factors is not positive at \(\tau=559/1000\), so direct iteration of this certificate to four factors would be invalid. A stronger physical-specific pairing or a direct positive resummation remains necessary. The original conjecture counter is unchanged.
