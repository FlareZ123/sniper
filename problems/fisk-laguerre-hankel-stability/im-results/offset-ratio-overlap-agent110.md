# General-offset ratio theorem and stochastic Newton overlap

Agent 110, 2026-12-12. Two rigorous all-degree companion results, not a resolution of the full ordinary Fisk family or fixed shift four. Builds on A5's ratio theorem, A92's shift-three result, A103's group-delay reduction and the preceding [Newton overlap calculus](shift-four-newton-overlap-agent110.md).

## 1. Closed deficit law and its monotone likelihood ratio

Use B=N(N+1), f_n(B)=prod_{j=0}^{n-1}(B-j(j+1)), and z_{k,l} as in the preceding note. Write m(k,l)=[f_{k-l}][s^{k+2}]M. The earlier formula simplifies, including both endpoints, to
\[
m(k,l)=z_{k,l}\frac{k+1}{k}\frac{(k-l)((2k^2+10k+18)l+k(k-1))}{(l+1)(l+2)}
\quad(0\le 2l\le k,\ k\ge2).
\]
Indeed z_{k,l+1}/z_{k,l}=(2l+1)(k-l)(k-2l)(k-2l-1)/(8(l+1)^2); substitute in the preceding formula (the first summand vanishes at the endpoint). Thus for integer N the normalized weights proportional to m(k,l) f_{k-l}(B) are positive exactly on max(0,k-N)<=l<=floor(k/2), for 2<=k<=2N.

**Theorem.** These overlap distributions are stochastically increasing in k, in fact ordered by monotone likelihood ratio.

Proof. Put a_k=2k^2+10k+18, b_k=k(k-1). On their common support the consecutive unnormalized ratio equals
\[
4k(k+2)\,[B-(k-l)(k-l+1)]
\frac{a_{k+1}l+b_{k+1}}{(a_kl+b_k)(k-l)(k+1-2l)}.
\]
The bracket increases with l. For the last fraction, set A(l)=a_{k+1}l+b_{k+1}, D(l)=(a_kl+b_k)(k-l)(k+1-2l). Where l and l+1 are both in the common support, k>=2l+2. With k=2l+2+t, the polynomial A(l+1)D(l)-A(l)D(l+1) has the following coefficients as a polynomial in l, each displayed row being the ascending coefficients in t:
\[
\begin{array}{c|l}
0&576,1398,1257,537,111,9\\
1&19872,28900,15770,4172,526,24\\
2&53888,65432,28428,5564,468,12\\
3&59936,58400,19000,2464,104\\
4&34688,25344,5472,352\\
5&11072,5376,576\\
6&1856,448\\
7&128
\end{array}
\]
Every coefficient is positive. Both supports have nondecreasing endpoints. The common-support likelihood ratio increases; outside it the normalized difference has negative sign on the earlier-only side and positive sign on the later-only side. Since it sums to zero there is at most one negative-to-positive change, hence every upper-tail probability increases.

This is not yet a proof of the required G/M monotonicity: its putative fixed-overlap ingredient is false. At (k,l)=(8,4) the ratio of corresponding Newton coefficients of G and M is 1037/1029, whereas at (9,4) it is 22147/23520, smaller. The exact counterexample concerns coefficient ratios, not the desired total ratio or the Fisk assertion. A comparison that combines overlap transport and G-coefficients is needed.

## 2. A general-offset Laguerre ratio is a quadrant map

Let m>=1, real d>=1, c=2m+d. Define monic q=(-1)^m m! L_m^{(-c-1)}(x), r=(-1)^{m+1}(m+1)! L_{m+1}^{(-c-1)}(x), R=r/q, B0=(m+1)(m+d), e=d-1. From A5's exact contiguity and Riccati identities,
\[
R=x+m+d-xq'/q,\qquad xR'=R^2-(x+e)R-B_0.
\]
A5 proves q and R' nonzero in the closed right half-plane and Re R'>=1-m/c. For y>0, s=y^{-2}, write
\[
P=\sum_{k=0}^m p_k s^k,\quad p_k=\binom{2k+d}{k}\prod_{j=0}^{k-1}(m-j)(m+d+1+j),\quad
Q=\theta P,\quad U=\sum_k p_k s^k/(k+1),\quad V=\sum_k dp_k s^k/(2k+d),
\]
where theta=s d/ds. A5's modulus and logarithmic derivative formulas give
R(iy)=d+Q/P+iy(1+V/P)/2. In particular P is positive and all its coefficients positive.

**New exact modulus identity.**
\[
 |R(iy)|^2=B_0+\frac{y^2+e B_0U}{P}.
\]
Proof: set S=q(x)q(-x), J=R(x)R(-x), W=(J-B0)S. The Riccati equations for R and R(-x) imply xJ'=(R+R(-x))(J-B0)-2eJ. The contiguity identity gives xS'/S=2(m+d)-R-R(-x), so
xW'=2(m+1)W-2eB0S. W is a polynomial with leading coefficient (-1)^(m+1) and coefficient at x^(2j), j<=m, equal to eB0 times that of S divided by m+1-j. Since S(iy)=y^(2m)P(s), the asserted modulus identity follows.

Put K=P^2|R'(iy)|^2 (a polynomial, the reversed even modulus polynomial of the Wronskian qr'-rq'). Define
\[
 \mathcal N=P+Q+eB_0s(UQ-(\theta U)P).
\]
Then \(\operatorname{Im}(R/R')(iy)=y\mathcal N/K\). This follows by differentiating the modulus identity in y and using Im(R/R')=(d|R(iy)|^2/dy)/(2|R'(iy)|^2). The symmetrized coefficient kernel of UQ-(theta U)P is
\((i-j)^2p_ip_j/(2(i+1)(j+1))\), nonnegative. Hence \(\mathcal N(s)>0\) for s>=0 and K(s)>0 for s>=0.

There is also a compact exact polynomial for K:
\[
\begin{aligned}
K={}&B_0V^2-(V-1)/s+eB_0(2-V)U-e((d+1)P+2Q)\\
 &+e^2 B_0s\{B_0U^2-((d+1)P+2Q)U+P^2\}.
\end{aligned}
\]
To derive, set R(iy)=A+iC, D=|R|^2-B0. The Riccati identity yields
y^2|R'|^2=D^2+4B0 C^2+(e^2+y^2)(B0+D)-2eDA-2y(2B0+D)C.
Substitute 2C=y(1+V/P), A=d+Q/P, D=(1/s+eB0U)/P, multiply by sP^2, and expand. For d=1 this recovers A92's K formula. The apparent division by s is polynomial because V(0)=1.

**Theorem (all real d>=1).** F(x)=R(x)/R'(x) has positive real part in the open right half-plane, maps the open first quadrant into itself, and H(z)=F(sqrt z) is a complete Bernstein function. More explicitly
\[
 F(x)=c+\int_0^\infty \frac{x^2}{x^2+t}\,
 \frac{\mathcal N(1/t)}{\pi\sqrt t\,K(1/t)}\,dt,\qquad \Re x>0.
\]
Proof: on the positive imaginary axis Im F>0 by the new formula. Re R=d+Q/P>0 and Im R>0; Re R'>0 by A5, and Im R'=-d(Re R(iy))/dy>=0 since theta(Q/P) is the variance of k under the positive weights p_ks^k. Thus Re F>0 there. Both R and R' are positive on the nonnegative real ray, and F(x)=x+d+O(1/x) uniformly at infinity. The harmonic minimum principle on expanding quarter-disks gives Re F, Im F positive in the open first quadrant; reflection gives Re F>0 on the open RHP. At zero F(0)=c, from R(0)=m+d and R'(0)=(m+d)/c. Apply a keyhole Cauchy formula to (H(z)-c)/z on the slit plane: it is O(|z|^-1/2) both at zero and infinity, so both arcs vanish; its upper-bank imaginary part at -t is -Im F(i sqrt t)/t. This yields the displayed positive integral (absolutely convergent locally uniformly), proving the complete Bernstein representation. No complex analysis formalization in Lean is claimed.

**Remaining obligation for third Wronskians.** The consecutive-polynomial recurrence gives Wr(q,r,p_(m+2))=q^3(2R'^2-R R'')=q^3 R'^2(1+F'). Thus the sufficient condition is Re(1+F')>0. If K/mathcal N is nondecreasing in s, then Re F'(iy)=d[y mathcal N/K]/dy>0 for y>0, and the half-plane minimum principle proves the sufficient condition. Exact integer tests for 1<=m<=20, 1<=d<=10 corroborate this coefficient-ratio inequality (not all real d, nor all m). The complete Bernstein property alone does not imply the needed derivative inequality. This is a genuine general-offset result and a new positive measure route, not a proof of all third Wronskians.

## 3. Generalized Newton multiplication

For any real d>=0, f_i(B)=prod_{j=0}^{i-1}(B-j(j+d+1)), the exact identity
\[
 f_i f_j=\sum_{l=0}^{\min(i,j)}\binom il\binom jl l!(i+j+d+1-l)_l f_{i+j-l}
\]
follows by the same induction as the d=0 case, using B f_n=f_{n+1}+n(n+d+1)f_n. This extends the positive Newton calculus to the offset family above.

Reproducibility: [exact checker](../sims/offset-ratio-overlap-agent110.py) independently verifies the polynomial coefficient list, two failing fixed-overlap ratios (using the preceding G formula), the compact K formula via literal monic Wronskians, and finite coefficient-ratio tests. All claims above that quantify over arbitrary degree are proved algebraically or analytically; the finite sweep is corroborative only. No new original-problem counter increment, independent review and external priority pending.
