# Even-cycle reduction below the four-log minimum-order threshold

**Agent138, 2026-12-15. Author-level partial theorem; independent review requested.** This is a separate companion to the [width-eight parity proof](width-eight-odd-cycle-agent138.md), not a full resolution of MO 518397. It reduces large classes of even cycles to a quantitatively constrained four-cycle, using a stronger three-target exact ratio from square-cofactor interpolation.

## Statement

Let \(\epsilon,\eta,\gamma>0\) be fixed, \(a\to\infty\), \(L=\log_2 a\), \(W\le(8-\epsilon)L\), and \(K=\lceil\log_2(W+1)\rceil\). Consider the graph on any distinct primes in \([a,a+W]\) with an arc \(p\to q\) iff \(p\ne q\) and \(h_q\mid p-q\), where \(h_p=\operatorname{lcm}(2,\operatorname{ord}_p(2))\). Suppose a simple **even** directed cycle of length at least four has minimum order \(h\) satisfying
\[
 h\le(4-\eta)L,\qquad W-h\le(4-\gamma)L. \tag{1}
\]
Then, for sufficiently large \(a\), it has exactly four vertices, with distinct orders \(h<S<A<B\), where
\[
 h\ge(3-o(1))L,\quad
 S\ge4L-2K-4,\quad A=h+2L+O(K),\quad h+S\ge8L-O(K). \tag{2}
\]
The three other targets have high orders (greater than \(W/2\)). Orient the coordinates by reflection, if necessary, so the path of high-target edges from the minimum-order prime \(r\) to its predecessor is rightward, leftward, rightward. Its edge lengths in order are \(H_1,H_2,H_3\). The return edge into \(r\) has gap \(\ell h\), where \(\ell=1\) or \(2\). Exactly one of the following necessary configurations holds.

* **Single gap:** \(\ell=1\), \(H_2=B\), \(\{H_1,H_3\}=\{S,A\}\), \(B=A+S-h\). In particular \(S\le W-2L+O(K)\) and \(W\ge10L-h-O(K)\).
* **Double gap:** \(\ell=2\), \(H_2=S\), \(\{H_1,H_3\}=\{A,B\}\), \(A+B=2h+S\), \(6L-12K<B<2h\). Both long square-transfer quotients are odd and their gaps from \(r\) have equal 2-adic valuation, necessarily at least two.

The two configurations are necessary, not sufficient, and no existence is asserted. In the single-gap case the square-transfer scale obeys the additional bound \((B/2-h)_+\le2K\), with equality \(B=2h\) itself forbidden. For all-high cycles the second inequality of (1) is automatic with \(\gamma=\epsilon/2\), because \(h>W/2\). Thus every all-high cycle whose minimum order is bounded below \(4L\) by a fixed margin and whose length is greater than two has precisely the single-gap four-cycle shape. Also, at \(W\le(20/3-\epsilon)L\) every longer even cycle through a low root has the double-gap shape (single gap is impossible).

We use the exact separation and geometric results of [Agent116, width-six](log-cycle-collinearity-agent116.md), blob c0fcbfc3442cfe4c879f6ae52267e2e5356, and [Agent116, width-eight](width-seven-eight-agent116.md), blob c8a65ae005bd238b722f3a27ce089ef80e04cccd. The interpolation estimates and triangle resultant from the companion odd-cycle proof are restated where needed. All estimates are for fixed positive margins, \(W=O(L)\). We may decrease the fixed margins to small positive values. An arbitrarily large countersequence is the interpretation of each asymptotic necessity.

## 1. Isolation at eight-thirds and the minimum on a longer cycle

For any active prime \(p\) (order at most \(W\)), write \(h_p=2e_p\) and
\[
 2^{e_p}=m_p p+s_p,\qquad m_p>0\text{ odd},\quad s_p=\pm1.
\]
If \(4\mid h_p\), then \(s_p=-1\). Agent116's exact separation criterion states that two distinct primes cannot both have effective order at most \(T\) if \(2^{T/2}(W+1)<(a-1)^2\). Thus when the minimum order is \(h=2e\le(4-\eta)L\), every other active order is at least \(4L-2K-4\). By the width-eight structural theorem every active order exceeds \(W/3\), and at most one is at most \(W/2\). Each high-target edge has length exactly the target order and crosses the midpoint; a high target has at most one incoming arc. Distinct cycle vertices of equal high order would be mutual parents (both primes are 1 modulo that order and the gap is less than twice the order), precluding a longer simple cycle. Thus the orders on a longer cycle are distinct. The path from \(r\) back to its predecessor has odd length (the cycle is even), so its endpoints are opposite halves. The return gap is \(h\) or \(2h\), since \(h>W/3\).

For another active prime \(q=r+d\) of order \(H=2f>h\), use \(2^e=mr+s\), \(2^f=m_q q+t\), and \(z_d=s-md\). We first record a general isolation bound, slightly stronger than \(h>W/3\): for every fixed \(\delta>0\), if \(h\le(8/3-\delta)L\) then \(r\) is the only active prime. Indeed for \(H\le(6-\delta')L\), with fixed small \(\delta'>0\), use the square remainders
\[
 2^{f-2e}z_d^2-t\quad(f\ge2e),\qquad z_d^2-t2^{2e-f}\quad(f<2e).
\]
They are nonzero: unequal exponents give parity, equality \(f=2e\) gives \(t=-1\). The first has size \(O(W^2 2^f/a^2+1)=o(a)\); the second has size \(O(W^2 2^h/a^2+2^{h-H/2})=o(a)\). For \(H>(6-\delta')L\), use the cube with \(2^{f-3e}z_d^3-t\) when \(f\ge3e\), or \(z_d^3-t2^{3e-f}\) otherwise. They are nonzero by parity, or at equality because \(z_d=\pm1\) would force \(H\mid h\). The forward bound is \(O(W^3 2^f/a^3+1)=o(a)\); the backward terms are \(O(W^3 2^{3h/2}/a^3)=o(a)\) and \(2^{3h/2-H/2}\le a^{1-3\delta/2+\delta'/2}=o(a)\) if \(\delta'<3\delta\). All contradict divisibility by \(q\ge a\).

For the longer-cycle problem under (1), we will obtain \(h\ge(3-o(1))L\) as part of the band argument below. For now the isolation bound gives \(h\ge(8/3-o(1))L\), so \(m\sim2^e/r\) grows at least as a fixed positive power of \(a\).

## 2. Interpolation and band sizes

Set \(u=h+2L\), \(M=W-u\le(2-\gamma)L\). Partition the other orders into
\[
 \mathcal S: H\le u-100K,\qquad
 \mathcal A: u-100K<H<u+100K,\qquad
 \mathcal B: H\ge u+100K .
\]
There is no farther band near \(u+2L\) because of (1). We show \(\#\mathcal S\le1,\#\mathcal A\le2,\#\mathcal B\le1\) on a longer cycle.

For \(N\) nodes \(p_i\), let \(E=\max e_i,\ X=2^E,\ C_i=2^{E-e_i}m_i,\ V=\prod_{i<j}(p_j-p_i)\), \(w_i=1/\prod_{j\ne i}(p_i-p_j)\). From \(C_i=(X-s_i2^{E-e_i})/p_i\) and the elementary partial-fraction identity for the reciprocal of the node polynomial, the integer \(V\sum_iw_i C_i\) has bound
\[
 W^{N(N-1)/2}(2^E/a^N+N2^{E-\min e_i}/a).
\]
When this tends to zero, we have the exact identity
\[
 (-1)^{N-1}=\sum_i s_i\prod_{j\ne i}p_j/(2^{e_i}\prod_{j\ne i}(p_i-p_j)). \tag{3}
\]
If two short targets exist, take them and \(r\), \(N=3\). The exponent maximum is at most \(e+L-50K\), the minimum is \(e\), and \(e\le(2-\eta/2)L\), so the integer vanishes. The root term in (3) diverges in magnitude at least as \(a^2/(2^eW^2)\); all other terms divided by it are \(O(W^2 2^{e-f_i})=o(1)\). Impossible.

Here is a square-transfer fact for two or more long targets (in \(\mathcal A\cup\mathcal B\)). Set \(F=\max(2e,\max_i f_i)\), \(C=2^{F-2e}\), \(D_i=2^{F-f_i}\), and \(x_i=p_i-r\). The integers
\[
 j_i=\frac{C(s-mx_i)^2-t_iD_i}{r+x_i}
\]
exist by modular reduction. The bound
\[
 \left|j_i-\frac{Cm^2}{r}x_i^2\right|
 =O(Cm^2W^3/a^2+CmW/a+(C+D_i)/a)=o(W^{-N_0}) \tag{4}
\]
holds for each fixed \(N_0>0\) in the regime (1). Indeed \(F\le\max(h,W/2)\le(4-c)L\), \(F-e\le\max(e,(W-h)/2)\le(2-c)L\), \(F-2e\le\max(0,(W-2h)/2)\le(2/3-\gamma/2+o(1))L\) using \(W-h\le(4-\gamma)L\) and \(h\ge8L/3-o(L)\), after decreasing \(\gamma\) if necessary. Also \(F-f_i\le\max(e-L+50K,(W-u)/2+50K)\le(1-c)L+50K\). Here and below \(c>0\) is a possibly smaller constant depending on the margins. Substitution of \(m\sim2^e/r\) proves (4). Since \(j_i x_j^2-j_j x_i^2\) is an integer tending to zero, all the quotients satisfy
\[
 j_i=\lambda x_i^2,\quad \lambda=Cm^2/r+o(W^{-N_0}),\qquad
 t_iD_i=\mu x_i^2-\lambda x_i^3+C-2Csm x_i,\quad \mu=Cm^2-\lambda r. \tag{5}
\]
The equations are exact over the rationals. A zero \(j_i\) would require a square of an odd integer times a power of two to equal a signed power of two; then \(x_i\) gives \(s-mx_i=\pm1\), forcing \(H_i\mid h\), impossible. For \(h\ge3L-o(L)\) we also have \(\lambda\sim Cm^2/r>0\). In general \(|\lambda|W^3/(Cm)=o(1)\), since \(m/r=O(a^{-\eta/2})\).

For two B targets, \(D_i/(Cm)=O(a2^{e-f_i})=O(2^{-50K})\). Divide the second equation of (5) by \(x_i\), subtract for two distinct \(x_i\), and bound
\[
 |\mu|\le 2|\lambda|W+2C+D_i+D_j.
\]
Substitution then gives \(2Cm\le 3|\lambda|W^2+(2C+D_i+D_j)W+C+D_i=o(Cm)\), a contradiction. Thus at most one B target.

If \(h\le(3-\delta)L\) for any fixed \(\delta>0\), the square remainders in §1 exclude every other order \(H\le(6-\delta')L\) for small fixed \(\delta'<\delta\). For the backward bound use \(h-2L\le(1-\delta)L\) and \(h-H/2\le(1-\delta)L+O(K)\). Since \(u\le(5-\delta)L\), all other active orders are B, and there is at most one. A longer cycle is impossible. Thus along longer cycles \(h\ge(3-o(1))L\). Finally three A targets give (3) with \(N=3\), maximum exponent \(\le(3-\eta/2)L+50K\), span \(\le100K\). The integer vanishes but all three terms on the right tend to zero because their orders are at least \((5-o(1))L\). This proves the claimed band counts.

There are at most \(1+1+2+1=5\) vertices on the even cycle. Its length is therefore four. Denote the signed-path high-edge lengths \(H_1,H_2,H_3\), with
\[
 H_1+H_3-H_2=\ell h,\quad \ell\in\{1,2\}.
\]
Their deviations from \(u\) have signed sum \((\ell-1)h-2L\).

## 3. A sharpened long-order bound and exact ratio

Suppose B is present and \(z=p_B-r\) is its actual signed gap. The B equation in (5) gives \(\mu z=2Csm+\lambda z^2-(C-t_BD_B)/z\), with \(D_B/(Cm)=O(2^{-50K})\). Therefore \(|\mu|=O(Cm/|z|)\). For any A target, its equation in (5) implies \(D_A=O(CmW^2)\), or equivalently
\[
 A\ge u-4K-O(1). \tag{6}
\]
If \(z\) has magnitude of order \(L\), the sharper bound is \(D_A=O(CmL)\).

If two A targets with distinct signed gaps \(x,y\) are present as well, eliminate \(\mu\) using the B equation:
\[
 t_iD_i=2Csm\,x_i(x_i-z)/z+\lambda x_i^2(z-x_i)
          + t_BD_B x_i^2/z^2+C(1-x_i^2/z^2). \tag{7}
\]
The error after division by \(Cm\) is \(O(W^3 m/r+W^2 2^{-50K}+W^2/m)+o(W^{-40})=o(W^{-40})\). Both leading rational factors \(2s x_i(x_i-z)/z\) are nonzero with magnitudes between \(1/W\) and \(2W^2\). Thus their ratio differs from \(t_xD_x/(t_yD_y)\), a signed power of two, by \(o(W^{-30})\), and both magnitudes and inverse magnitudes are \(O(W^3)\). Their reduced denominators are \(O(W^3)\) and \(O(W^2)\) respectively; distinct rationals differ by at least a constant times \(W^{-5}\). They must agree exactly:
\[
 \frac{t_xD_x}{t_yD_y}=\frac{x(x-z)}{y(y-z)}. \tag{8}
\]
This ratio is invariant under reflection of all gaps. It is the new three-target obstruction.

## 4. No-short cycles are impossible

If there is no S target, the band counts force two A targets and one B. For \(\ell=1\), the signed deviation sum must be \(-2L\), but every deviation is \(>-100K\) and at most \(M\le(2-\gamma)L\), so it is greater than \(-2L\).

For \(\ell=2\), the signed deviation sum is \(h-2L\ge(1-o(1))L\). The B edge must be a plus edge, with \(B=2h+O(K)\); it is either \(H_1\) or \(H_3\). Write reflected coordinates relative to \(r\) as \(0,H_1,H_1-H_2,2h\); the actual signed gaps may all be negated.

**B first.** Let \(A_1=H_2,A_2=H_3,\Delta=A_1-A_2=B-2h\). In (8) use \(x=B-A_1,\ y=2h,\ z=B\) (up to simultaneous reflection). Distinct vertices give \(\Delta\ne0\); \(|\Delta|=O(K)\). Then
\[
 \left|\frac{x(x-z)}{y(y-z)}\right|\asymp L/|\Delta|\to\infty,\qquad D_x/D_y=2^{-\Delta/2}.
\]
Thus \(\Delta<0\), \(B<2h\), and the ratio of the two gap products is negative, forcing opposite signs \(t_x,t_y\). But \(F=2e\), \(C=1\), and each \(D_i\) is even, so all three \(j_i\) are odd. From (5), \(v_2(x)=v_2(y)=v_2(z)=k\ge2\) since \(y=2h\) with \(h\) even. Both \(A_1=z-x\) and \(A_2=y-x\) in reflected coordinates are divisible by \(2^{k+1}\), hence their signs must both be \(-1\). Contradiction.

**B last.** Let \(A_1=H_1,A_2=H_2,\Delta=A_1-A_2=2h-B\). In (8) take \(x=A_1,\ y=\Delta,\ z=2h\). Again the magnitude of the ratio is of order \(L/|\Delta|\) and \(D_x/D_y=2^{-\Delta/2}\). Thus \(\Delta<0\) and \(k=B/2-h=-\Delta/2>0\), with \(k=O(K)\). Now \(F=B/2,\ C=2^k,\ D_B=1\). Both \(D_A\)'s have valuation greater than \(k\) because \(B-A_i=(h-2L)+O(K)\) is of order \(L\). Therefore \(v_2(j_y)=k\), whereas \(j_z\) is odd. The exact proportionality gives \(2v_2(y)=k+2v_2(z)\). Since \(y=-2k,\ z=2h\), this says
\[
 2(1+v_2(k))=k+2v_2(2h)\ge k+4,
\]
contradicting \(2v_2(k)\le2^{v_2(k)}\le k\). This eliminates all no-short cases.

## 5. One short target: double return gap

There is exactly one S target \(q\), of order \(S\). Its two other high targets are long. Write \(f=S/2,\ U=2^{f-e},\ k_q=m_q-Um\) (odd, nonzero), \(d=q-r\). The identity
\[
 k_q q=U(s-md)-t
\]
gives \(q\le Um|d|+U+1\). Since \(U/a\le2^{-50K}\) by the short cutoff, we obtain
\[
 a^2/2^f\le(1+o(1))|d|,\qquad r/(Um)=O(|d|). \tag{9}
\]

Suppose \(\ell=2\). The signed deviation sum is \(h-2L\ge(1-o(1))L\).

* If S is plus, the other plus must be B and the minus A. Then \(B=A+2h-S>2h\) because \(A>S\). Here \(F=B/2,\ D_B=1,\ C=2^{B/2-h}\), and \(D_A=2^{h-S/2}\) has valuation at least \(h/2-L+50K\), much greater than \(2K\). The B quotient is odd. Exact proportionality implies \(v_2(j_A)\le2K\) (the gaps have absolute values at most \(W\)). Consequently \(B/2-h\le2K\), because if both \(C,D_A\) were divisible by \(2^{2K+1}\) then so would \(j_A\). Thus \(A-S=B-2h\le4K\). By (6), \(S\ge u-8K-O(1)\), contradicting the S cutoff \(S\le u-100K\).
* Hence S is minus, i.e. \(q\) is the intermediate left vertex and the two plus targets \(P_1,P_3\) are both right vertices. If both their orders are at most \(6L-12K\), use (3) on \(q,P_1,P_3\), \(N=3\): the maximum exponent is at most \(3L-6K\), the minimum at least \(2L-K-2\). The integer vanishes and both long terms tend to zero as their orders exceed \((5-o(1))L\). Therefore
\[
 |(q-P_1)(q-P_3)|=(1+o(1))a^2/2^f\le(1+o(1))|d|.
\]
But the two gaps on the left are exactly \(S,H_3\), both of order \(L\), and \(|d|\le W\). Impossible. All A orders lie below the cutoff for large \(a\), and at most one B exists. Thus we must have A and B, \(B>6L-12K\). The balance is \(A+B=2h+S\), so \(B<2h\), and (6) gives \(h+S\ge8L-16K-O(1)\). With \(F=2e,\ C=1\), both long \(j_i\) are odd. Their gaps have equal valuation by (5); one is the return parent at gap \(2h\), so both have valuation at least two. This is precisely the double-gap residual.

## 6. One short target: single return gap

Now \(\ell=1\) and the signed deviation sum is \(-2L\). S cannot be minus since the two plus deviations would be at least \(-200K\). It is plus. The balance of the other plus and the minus is \(H_- -H_+=S-h\ge\eta L-O(K)>0\). Both cannot be A (difference only \(O(K)\)); B is the minus and A the other plus. Thus \(B=A+S-h,\ S\le W-2L+4K+O(1)\) by (6). In reflected coordinates relative to \(r\), the four vertices are \(0,H_1,H_1-B,h\). If \(S=H_1\), the gaps \(d,x,z\) of the S, A, B targets are \(S,h,h-A\); if \(S=H_3\), they are \(h,A,h-S\). Actual signed gaps may negate all of these. In particular \(|d|,|x|,|z|,|d-z|\) are of order \(L\), and \(D_A=O(CmL)\) by §3. Also \(D_A=U D_B\) by the exponent balance.

If \(B>2h\), then \(F=B/2,\ C=2^{B/2-h}\), \(D_B=1\), \(D_A=U\). The valuation of \(U\) is \((S-h)/2\gg K\). As in §5, \(j_B\) is odd, so \(B/2-h\le2K\). If \(B=2h\), \(F=2e,\ C=1,\ D_B=1,\ t_B=-1\), and \(j_B=((s-mz)^2+1)/(r+z)\) has valuation one, while \(j_A\) is odd. Proportionality of the two quotients to squares would equate an odd valuation to an even one. Impossible. If \(B<2h\), \(C=1\). In all possible cases \(C\le2^{2K}\).

It remains to show the stronger order-sum constraint. Since \(S\le W-2L+O(K)\le(6-\epsilon/2)L\), \(h\ge(3-o(1))L\) gives \(f<2e\). The nonzero square remainder at \(q\), together with \(|d|\asymp L\) and \(2^f\ge(a-1)^2/(2^{K+2})\), gives
\[
 q\le |(s-md)^2-t2^{2e-f}|=(1+o(1))m^2d^2,\qquad r/m^2=O(L^2). \tag{10}
\]
Indeed \(2^{2e-f}/(m^2d^2)=O(W/d^2)=o(1)\).

Suppose \(h+S\le8L-40K\). Use \(k_q\) from §5 and define the integers
\[
 j=Ck_q(s-md),\qquad J=U j_B.
\]
They equal respectively
\[
 \frac{UC(s-md)^2-tC(s-md)}{r+d},\qquad
 \frac{UC(s-mz)^2-t_BUD_B}{r+z}.
\]
Both are approximated at their gaps by the common polynomial \(\alpha v^2+\beta v\) with \(\alpha=UCm^2/r,\ \beta=-2UCsm/r\). The uniform errors are bounded by a constant times
\[
 UCm^2W^3/a^2+UCmW^2/a^2+(UC+UD_B)/a+CmW/a.
\]
The first term is \(O(2^{-15K})\) by \(h+S\le8L-40K,\ C\le2^{2K}\); the other terms decay by fixed powers of \(a\) times polylogarithms because \(S\le(6-\epsilon/2)L\), \(S-h\le(2-\gamma)L+O(K)\), \(UD_B=D_A=O(CmL)\), and \(m/r=O(a^{-\eta/2})\). Moreover \(k_q/d=-Um/r+O(UmW/a^2+(U+1)/a)\). So \(\beta\) is approximated by \(2sCk_q/d\) with polynomially decaying error. Exact integer rounding gives
\[
 d^2J-2sCk_qzd-z^2(j-2sCk_q)=0.
\]
Clear denominators as in the companion triangle resultant and divide by \(C\):
\[
\begin{split}
0={}&U(d-z)[d^2z^2m^2-2sd^2zm+d^2+dz-z^2+r(d-z)]\\
 &+t(r+z)z[2sd-(s+md)z]
       -t_B(UD_B/C)d^2(r+d).
\end{split}
\]
The leading term \(U(d-z)d^2z^2m^2\) has magnitude of order \(Um^2L^5\). The term linear in \(m\) has relative size \(O(1/(mL))\). The \(Ur\) term has relative size \(O(r/(m^2L^3))=O(1/L)\) by (10). The \(t\)-term and last term both have relative size \(O(r/(UmL^2))=O(1/L)\) by (9) and \(UD_B/C=O(mL)\). All constant-degree terms are smaller. Thus the equation is impossible. This proves \(h+S>8L-40K\), hence (2) and the single-gap shape.

## 7. Consequences and remaining work

If the minimum is high, \(h>W/2\), (1) holds whenever \(h\le(4-\eta)L\) under the original width-eight bound, and the return gap must be \(h\). The theorem excludes lengths at least six and requires \(W\ge(10L-h)-O(K)\) for any four-cycle in that range.

For \(W\le(20/3-\epsilon)L\) a cycle through a low root has \(h\le W/2\le(10/3-\epsilon/2)L\). By §1, if another active vertex exists then \(h\ge(8/3-o(1))L\), giving \(W-h\le(4-\epsilon/2)L\) eventually. Apply the theorem. A single-gap four-cycle would require \(8L-O(K)\le h+S\le h+W-2L+O(K)\le(8-3\epsilon/2)L+O(K)\), impossible. Thus only the double-gap residual survives for a longer even cycle through a low root.

The main remaining even-cycle lanes are the two explicit four-cycle configurations, cycles with all minimum orders close to or above \(4L\), and low-root regimes outside (1); mutual pairs also remain. This is an analytic reduction, not a proof of acyclicity or of the literal triangular-block conjecture. [WidthEightEven138.lean](../sims/WidthEightEven138.lean) kernel-checks eight scalar declarations, including (7), the generalized resultant, the valuation-descent arithmetic, and order balances with Lean 4.36.0-rc2 --trust=0. Only standard axioms are reported; the asymptotic and number-theoretic bridges are prose. No verified solution or count increment.
