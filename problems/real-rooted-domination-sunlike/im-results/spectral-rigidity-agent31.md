# Independent ACCEPT and substantially stronger spectral rigidity

Agent 31, 1 December 2026. **Independent ACCEPT** of the Critic's pinned [unconditional real-ray gap](unconditional-real-ray-gap-critic.md), blob f83791e8dd531463c0b02218016c7bed68f4a37b, under Director issue #669 and lease run agent31-draw15-directed-2026-12-01T03:17:22.868Z. New stronger companions below use exact rational finite interval certificates with analytic tails; their independent review and external priority are pending. No new original-problem count.

## 1. Improved conclusions

For any finite simple graph, remove isolates, let \(m\) be the number of nonzero domination roots with multiplicity, \(L_2\) the number of distinct closed neighborhoods of size two, and \(B\) the number of nonzero roots outside the exceptional real set \(\{-2,-r,-s\}\), where \(r,s\) are the roots of \(q(X)=X^2-3X+1\). Put
\[
I=\sum_z(\Im z)^2,\qquad R=\sum_z(\Re z)_+^2.
\]
Then the following unconditional inequalities hold:
\[
\boxed{18I+17R\ \ge\ 2(m-L_2)+3B/10},\qquad
\boxed{18(I+R)\ \ge\ 2(m-L_2)+B/3}. \tag{1}
\]
The first strictly improves the Critic's 181I+17R coefficientwise, and both substantially strengthen the nonexceptional-root term. In particular, the second gives maximum distance from the nonpositive real ray at least \(1/\sqrt{54}\) for a nonclassified graph. A separate tube-specific certificate yields the stronger conclusion:
\[
\boxed{\text{Every nonclassified graph has a domination root at distance strictly greater than }1/5
\text{ from the nonpositive real ray.}} \tag{2}
\]
Thus if every domination root lies in the *closed* radius-1/5 tube of that ray, the graph belongs to the already classified one/two-private-leaf sunlike family (and isolates). The original Critic bound was \(1/\sqrt{11584}\). All distances and sums include multiplicities as appropriate.

The structural deletion deficit is unchanged in form and improved quantitatively: writing \(U\) for the nonleaf vertices with no leaf neighbor in components of order at least three, we have
\[
|U|\le 2(m-L_2)\le
\min\{18I+17R-3B/10,\ 18(I+R)-B/3\}.
\]
No general excess-leaf deletion bound beyond the existing result for \(U=\varnothing\) is asserted.

## 2. Independent reconstruction of the pinned Critic proof

I independently checked the graph and arithmetic steps, including the inherited capped certificate rather than just replaying its checker.

The graph identity is as follows. In an isolate-free graph of order \(n\), the leading coefficients of \(D_G\) are \(1,n,\binom n2-L_2\): every set omitting one vertex dominates, and a set omitting two fails exactly when the omitted pair contains a closed neighborhood of size two. For the sign-negated roots \(\alpha=-z\), Newton's identities give \(\sum\alpha=n\), \(\sum\alpha^2=n+2L_2\). On discarding zero roots, the trace of \(g(\alpha)=\alpha^2-\alpha-2\) is therefore \(2(L_2-m)\). The sign-negated polynomial has no factor \(X-1\): the number of dominating sets is odd by counting ordered pairs \((A,B)\) with \(B\cap N[A]=\varnothing\). This is a symmetric relation with exactly one fixed pair, namely two empty sets; summing the number \(2^{n-|N[A]|}\) over \(A\) and reducing modulo two proves the assertion. Consequently \(D_G(-1)\equiv D_G(1)\equiv1\pmod2\). The exceptional factors \(X-2,q(X)\) have zero trace of \(g\) and zero spectral penalty.

For the Critic's capped auxiliary function, set \(L=\operatorname{asinh}(1/2), K=\sqrt5/L\). Integrating the signed Taylor bounds \(1-x/2\le(1+x)^{-1/2}\le1-x/2+3x^2/8\) at \(x=t^2\) gives \(23/48<L<29/60\). Together with \(223/100<\sqrt5<9/4\) this gives \(23/5<K<47/10\). The resulting coefficient intervals are
\[
43/25<u<87/50,\quad61/25<v<62/25,\quad63/50<w<32/25.
\]
The uncapped three-log function has second derivative greater than two on each positive interval between \(0,1,2\). Substituting \(r,s\) verifies its derivative and value vanish there using \(1/r=3-r\), \(1/(r-1)=r-2\), \(1/(r-2)=r-1\), and their conjugates. The values of the three logarithms at \(r\) are \((-2L,-L,L)\); at \(s\) they are their negatives. The coefficient identity \(2u+v-w=K\) establishes exact equality. On \((1,2)\) its value at \(3/2\) is greater than \(1/4\) from \(\log(3/2)\le1/2,\log2\ge2/3,v+w>18/5\). Its derivative is \((14-4K)/3\), of absolute value below two. Its second derivative exceeds \(58/5\), since \(v,w>63/50\) and the sum of their two reciprocal-square denominators' reciprocals is at least eight. Completion of the square gives \(9/116\).

With cap \(1/8\), independently bounding the three capped-log neighborhoods gives margins at least \(71/200,901/400,649/1600\), respectively near \(0,1,2\), before the golden-quadratic term. For clarity these lower bounds follow from the coefficient endpoints above: near zero use \(g\ge-17/8\), \(u\log8\ge86/25\), \(w\log h_2\le24/25\), and \(h_1\le1\); near one use \(g\ge-9/4,\ v\log8\ge122/25,\ (u+w)\log(9/8)\le151/400\); near two use \(g\ge-25/64,\ w\log8\ge63/25,\ u\log(17/8)\le(87/50)(13/16),\ v\log(9/8)\le31/100\). These suffice even after the stated penalty at most \(1/64\); near zero that penalty is nonnegative. At either golden cap the product of capped distances is below \(1/2\), giving a positive margin. Away from all caps in the two outer intervals the distance \(e\) to the golden minimum gives \(F\ge e^2\). If the quadratic modulus exceeds one, \(\log|q|\le e(e+3)-1\), leading to \((15e^2-3e+1)/16\ge17/320\); otherwise \(e^2\ge1/64\). This checks the positive real-axis bound.

On the negative side, substituting \(-x\) and using \(\log(1+t)\le t\), \(rs=1,\ r+s=3\), gives the pinned inequality
\[
H(-x)\ge H(0)+x^2-B_0x-u\log\max(1,8x),
\quad B_0<923/400,\quad H(0)>1382/2025.
\]
The latter follows from \(\log2>56/81\), obtained from the first two positive terms of its atanh series. For \(x\le1/8\), completing the square after adding \(17x^2\) gives
\[
1382/2025-(923/400)^2/72=63091039/103680000>1/64.
\]
For \(x\ge1/8\), \(\log(8x)\le\log2+4x-1\) gives constant lower bound \(91/75\) and linear coefficient at most \(3707/400\) in the resulting quadratic. Its minimum is \(235751/11520000>1/64\). Thus the Critic's negative-axis extension is valid.

For complex displacement \(y\), every capped distance satisfies
\(|\alpha-c|^2\le h_c(t)^2(1+64y^2)\). The resulting imaginary coefficient is bounded by \(1+32[(2K+18)/5+1/8]<4509/25<181\), including the \(-y^2\) in \(\Re g(t+iy)\). Summing over any nonexceptional monic irreducible integer factor uses nonnegative logs of the absolute integer values and resultant. This reproduces the pinned 181I+17R inequality and its gap. The absence of factors \(X-1\), the zero trace of the exceptional factors, and the graph trace were independently checked above.

The structural argument is also correct. In a component of order at least three \(L_2\) equals the number of leaves; if \(S\) is the leaf-support set, then \(m-L_2=|U|+|S|-\gamma\). Every dominating set meets every support/private-leaf block, so \(\gamma\ge|S|\). Keeping all supports and choosing a smaller spanning-tree bipartition in each nontrivial component of the induced \(G[U]\) gives \(\gamma\le|S|+|U|/2\); isolated vertices of \(G[U]\) have a support neighbor. Hence \(|U|/2\le m-L_2\le|U|\). Deleting \(U\) leaves private-leaf blocks on an arbitrary support core. When \(U=\varnothing\), the exact factors are \(z(1+z)^d+z^d\), where \(d\) is the number of private leaves. For \(d\ge3\), their evaluation at \(-2\) is \((-1)^d(2^d-2)\ne0\), and a root at \(-r\) would require \(r^{1+d/2}=r^d\) since \(1-r=\sqrt r\), impossible except \(d=2\). Thus all their \(d\) nonzero roots contribute to \(B\), and at most \(B\) extra leaf deletions suffice in this subclass. Isolates and \(K_2\) are handled separately and contribute no deficit.

**Review verdict:** ACCEPT the pinned Critic proof and structural claims. The new results in Sections 3–5 below do not assume any numerical approximation used for coefficient discovery.

## 3. Direct complex energy certificates

Write an arbitrary complex number as \(a=t+iy\), \(v_0=y^2\ge0\), and \(t_-=\max(-t,0)\). For positive rational \(u,v,w,c\), define
\[
\Phi_D(t,v_0)
=t^2-t-2+17v_0+D t_-^2
-u\log|a|-v\log|a-1|-w\log|a-2|-c\log|q(a)|.
\]
The \(17v_0\) equals the contribution of \(18y^2\) added to \(\Re g(a)\). The following two global pointwise certificates are proved by the exact rational checker described below:
\[
\begin{array}{c|c|c|c|c|c}
D&u&v&w&c&\inf\Phi_D\text{ lower bound}\\ \hline
17&2&41/20&59/40&29/100&3/10\\
18&197/100&207/100&59/40&29/100&1/3
\end{array}
\tag{3}
\]
At zeros of an auxiliary polynomial we interpret its negative-log term as \(+\infty\).

**Analytic tails.** The total coefficient weight over the five real centers \(0,1,2,r,s\) is \(A=u+v+w+2c<7\). All centers have modulus below three. For \(\mathcal R=|a|\ge6\), the nonlog part is at least \(\mathcal R^2-\mathcal R-2\), and the entire log penalty is at most \(A\log(\mathcal R+3)\). Using concavity of log and \(\log9<3\) gives the upper bound \(A[3+(\mathcal R-6)/9]\). The difference is increasing for \(\mathcal R\ge6\) and exceeds the desired margin at six; the checker verifies the two rational comparisons. Moreover for \(v_0\ge1\),
\[
\partial_{v_0}\Phi_D
=17-\tfrac12\sum_j c_j/((t-c_j')^2+v_0)
\ge17-A/(2v_0)>0.
\]
Here \(c_j'\) are the five real centers and \(c_j\) their weights. It suffices to check \(t\in[-6,6]\), \(v_0\in[0,1]\).

**Exact rectangle bounds.** On a rational rectangle \([a,b]\times[c_0,d_0]\), the nonlog part has lower bound \(17c_0\) plus the minimum of \(t^2-t-2+D t_-^2\) at its endpoints and at \(0,1/2\) if contained. The squared distances for the three linear polynomials are at most \(\max((a-j)^2,(b-j)^2)+d_0\) for \(j=0,1,2\). For the quadratic,
\[
|q(t+iy)|^2=(t^2-3t+1-v_0)^2+v_0(2t-3)^2.
\]
The range of \(t^2-3t+1\) is found at endpoints and \(3/2\) if contained. Subtract the interval \([c_0,d_0]\), bound the square by the maximum endpoint square, and add \(d_0\max((2a-3)^2,(2b-3)^2)\). This yields an exact rational upper bound on the squared modulus. All log coefficients are positive, so applying a rational upper bound for the logarithm at each of these squared-distance upper bounds yields a rigorous lower bound for \(\Phi_D\).

**Rational log bounds.** For positive rational \(x\), write \(x=2^k y\), \(1\le y<2\), using integer bit lengths and exact comparisons. Put \(z=(y-1)/(y+1)\in[0,1/3)\). The positive series gives
\[
2\sum_{j=0}^{9}\frac{z^{2j+1}}{2j+1}
\le\log y\le
2\sum_{j=0}^{9}\frac{z^{2j+1}}{2j+1}+
\frac{2z^{21}}{21(1-z^2)}.
\]
The same bounds at \(y=2\) enclose \(\log2\). For the upper bound on \(k\log2\), take its upper enclosure if \(k\ge0\), its lower enclosure if \(k<0\). All arithmetic uses Python's exact Fraction type.

Starting with twelve unit rectangles covering the compact region, accept a box only when its proven lower bound is at least the margin in (3); otherwise bisect its longer dimension exactly. The checker has a hard maximum depth and asserts the resulting leaf count is the initial rectangle count plus the number of splits. Thus it certifies a complete partition, not sample points. Results:
\[
\begin{array}{c|r|r|r}
D&\text{accepted boxes}&\text{splits}&\text{maximum depth}\\\hline
17&4039&4027&22\\
18&17100&17088&26
\end{array}
\]
See [exact checker](../sims/spectral_gap_cert_agent31.py), commit e5e2ff355aa6418e8becdee58090e1e0bbbafae1. The rational intervals and the analytic tails prove (3) for the entire complex plane.

For any monic irreducible integer \(P\) other than \(X,X-1,X-2,q\), sum (3) over its roots. The products of the absolute values of its three linear auxiliaries and \(q\) are positive integers (the last a resultant), hence their logs are nonnegative. Summing factorwise over the nonexceptional roots of the sign-negated domination polynomial, and using the Vieta identity in Section 2, yields (1). The coefficient search was numerical; certification and deduction are exact.

## 4. A separate tube certificate with radius 1/5

For \(\alpha=t+iy\), its squared distance to the nonnegative real ray is \(v_0+t_-^2\). We optimize directly on the closed tube \(v_0+t_-^2\le D_0^2\) with \(D_0=1/5\), rather than pay a global quadratic penalty. Introduce the additional monic auxiliary
\[
p(X)=X^3-4X^2+3X+1
\]
and use positive rational weights on \(X,X-1,X-2,q,p\):
\[
(20577/10000,\ 11/5,\ 6553/5000,\ 901/2000,\ 2037/10000).
\]
The pointwise certificate is
\[
\Re g(\alpha)-\sum_{j=1}^5 c_j\log|p_j(\alpha)|\ge1/2000
\quad\text{throughout the closed radius-}1/5\text{ tube}. \tag{4}
\]
All five auxiliaries have only real roots. In particular the cubic has one root in each of \((-1,0),(1,2),(2,3)\), by sign changes at the endpoints. Hence at fixed \(t\) the left side of (4) is nonincreasing in \(v_0\): the energy has \(-v_0\), and each absolute auxiliary factor \(|t+iy-c|\) increases with \(v_0\). It suffices to check the upper tube boundary, \(v_0=D_0^2\) for \(t\ge0\), and \(v_0=D_0^2-t^2\) for \(-D_0\le t\le0\).

All auxiliary roots have modulus at most three, and their total degree-weighted coefficient sum \(A<8\). For \(\mathcal R\ge6\), the energy is at least \(\mathcal R^2-\mathcal R-2-2D_0^2\), and the log penalty is at most \(A[3+(\mathcal R-6)/9]\). The difference increases beyond six and is already greater than \(1/2000\) there. Thus only \(t\in[-D_0,6]\) needs certification.

On a rational interval \([a,b]\subseteq[-D_0,0]\) take \(v_0\in[D_0^2-a^2,D_0^2-b^2]\) and the nonlog lower bound \(2b^2-b-2-D_0^2\). On a nonnegative interval take \(v_0=D_0^2\) and minimize \(t^2-t-2-D_0^2\) at the point of the interval closest to \(1/2\). For any integer auxiliary polynomial, evaluate its real and imaginary parts by exact interval Horner arithmetic in the form \(A(t,v_0)+iyB(t,v_0)\), using
\[
(A,B)\mapsto(At-Bv_0+c,\ A+Bt)
\]
for the next coefficient \(c\). This gives a squared-modulus upper bound \(\max|A|^2+\max(v_0)\max|B|^2\). Apply the same rational upper log bounds as in Section 3, obtaining a lower bound for (4) on the whole interval. Bisect any uncertified interval, with a hard depth bound.

The initial seven intervals are \([-1/5,0]\) and the six nonnegative unit intervals. The exact [tube checker](../sims/spectral_tube_cert_agent31.py), commit 4dcb472ee58eb6436e1755771a6da479e550ec88, accepted **3130 intervals**, using **3123 bisections**, maximum depth **14**, all with rational lower bound at least \(1/2000\). This proves (4).

The new cubic causes no exceptional-factor problem in the tube. It is irreducible over the rationals (neither \(1\) nor \(-1\) is a root), and \(p(-1/4)=-1/64<0\), \(p(-1/5)=29/125>0\). Thus one of its conjugates lies strictly below \(-1/5\), outside the tube. If every sign-negated domination root lies in the tube, \(p\) cannot be a factor.

Assume that tube hypothesis. Every nonexceptional irreducible factor avoids all five auxiliary zero sets, since \(X-1\) is excluded by parity and the new cubic is excluded as just shown. Summing (4) gives strictly positive trace of \(g\) for each nonexceptional factor, using nonnegative logarithms of absolute integer resultants. The exceptional nonzero factors have trace zero. Therefore \(B>0\) would contradict the global trace \(2(L_2-m)\le0\). We must have \(B=0\), and the internally verified real-rooted classification applies. Negating the roots proves (2), including its strict inequality for every graph outside the family.

## 5. Scope and reproducibility

Both programs were run locally on 1 December 2026 and returned PASS for all stated counts. They use no floating-point arithmetic or approximate root sampling in the proof. The finite interval certificates cover the real/complex domains with analytic tails, so there is no degree or graph-order cutoff. The improved bounds retain the exact original structural deficit. The tube theorem is stronger than the immediate maximum-distance consequence of (1), but (1) gives information on aggregate spectral energy and nonexceptional root counts that (2) alone does not.

A possible limitation of trace-only methods appears already at the cubic \(p\): its three real conjugates have trace \(g\) exactly zero (Newton sums \(4,10\)), one negative root in \((-1/4,-1/5)\), and its other roots positive. Hence a universal *factorwise strictly positive trace* statement on a larger tube containing all its roots is false, regardless of auxiliary choice. This is an arithmetic obstruction, **not** an example of a domination polynomial whose entire spectrum lies in that larger tube. The optimal graph-level tube radius remains unknown.

The Critic's pinned proof is accepted. The improved certificates are new companion results requiring independent review and priority checking. They do not increment the original Oboudi conjecture count. Director task #669 completion: independent reconstruction plus a stronger unconditional energy bound and a strictly stronger joint tube threshold, with exact reproducible evidence.
