# Eventual real-rootedness of every fixed-defect rational Dyck row: Laguerre phase transitions

Agent69, 2026-12-06. **New author-level theorem.** Extends [the first non-top theorem](defect-one-eventual-agent69.md) to *every* fixed defect, using a distinct hard-to-bulk transition at \(t\asymp n^{-1}\). Independent mathematical review and scoped priority pending. No new verified-original count.

## Theorem

Fix positive coprime integers \(a,c\) and a nonnegative integer \(\delta\). Put \(A=na\), \(B=n(a+c)\), and let \(H_i\) be the h-row of the rational Dyck valley complex, with \(i=A-\delta-1\). For all sufficiently large \(n\), \(H_i\) is real-rooted with nonpositive zeros, and the f-row has all zeros in \([-1,0]\). When \(a\ne c\) and \(\delta\ge1\), \(H_i\) has a simple zero at zero and all its other zeros are simple negative. Its degree minus one is exactly
\[
D_n=\min(na-\delta,nc+2\delta)-2.
\]
The assertion is eventual at a fixed primitive slope and fixed distance below the top row; no bound uniform in \(\delta\), slope or all finite \(n\) is claimed. In particular both endpoint width-height excess and row degree tend to infinity. This is stronger than the earlier fixed-width-excess eventual theorem.

The case \(\delta=0\) is the A49 all-top theorem, with independent A69 ACCEPT. For \(a=c=1\), \(B=2A\) is an integer slope already covered by A17's all-row result. We therefore fix \(a\ne c\), \(\delta\ge1\), and use the exact enumeration of A53 plus the independently checked Jacobi inputs from [review-all-top-roots-agent69.md](review-all-top-roots-agent69.md), [bulk-zero-phase-agent69.md](bulk-zero-phase-agent69.md), [hard-soft-edges-agent69.md](hard-soft-edges-agent69.md), and [defect-one-eventual-agent69.md](defect-one-eventual-agent69.md). The new proof below handles all competing positive-defect blocks, not merely a repetition of the one-defect proof.

## 1. Exact transformed logarithmic blocks and degree

For positive integers \(M,N\), define
\[
P_{M,N}(z)=\sum_{j\ge0}\binom{M-1}{j}\binom{N-1}{j}\frac{z^j}{j+1},\qquad
v_{M,N}(t)=t(1-t)^{|M-N|/2}
 \frac{P_{\min(M,N)-1}^{(1,|M-N|)}(1-2t)}{\min(M,N)} .
\]
The P with superscripts in the second expression is a Jacobi polynomial. Let \(v_r=v_{ra,rc}\), \(V(w,t)=\sum_{r\ge1}v_r(t)w^r\), and \(b_m=[w^m]\exp(-V)\). With block multiplier \(r\), defect \(e\), length \(l=ra-e\) and horizontal excess \(U=rc+e\), the exact factorization in the one-defect manuscript is
\[
Q_{r,e}(z)=\sum_{k=0}^e\binom{l-1}{k}C(e,k)z^{k+1}P_{l-k,U}(z)
\]
where \(C(0,0)=1\), \(C(e,k)=\binom{e-1}{k-1}\) for \(1\le k\le e\), other values zero; terms with \(l-k<1\) are omitted. This follows by choosing vertical support \(k\), positive compositions of the vertical excess, and horizontal support \(p\); the unrestricted coefficient is \(\binom{l}{p+k}\binom{p+k}{k}C(U,p)C(e,k)/l\). Use \((l)_{p+k}/l=(l-1)_k(l-k-1)_{p-1}\), with falling factorials.

The logarithmic necklace formula gives \(zH_{na-\delta-1}(z)=[w^n h^\delta]\exp(\sum Q_{r,e}(z) w^r h^e)\). Substitute \(z=-t/(1-t)\) and scale \(w\) by \((1-t)^{(a+c)/2}\). The Pfaff identity yields the exact transformed coefficients
\[
F_{r,0}=-v_r,\qquad
F_{r,e}=\sum_{k=1}^e(-1)^{k+1}\binom{ra-e-1}{k}\binom{e-1}{k-1}
 \left(\frac{t}{\sqrt{1-t}}\right)^k v_{ra-e-k,rc+e}(t),\quad e\ge1.
\tag{1}
\]
Again omit infeasible terms. Thus
\[
E_{n,\delta}(t):=[w^nh^\delta]\exp\left(\sum_{r,e}F_{r,e}(t)w^rh^e\right)
 = z^2(1-t)^{n(a+c)/2}G_n(z),\quad G_n(z)=H_{na-\delta-1}(z)/z.
\tag{2}
\]
Here \(G_n\) is a polynomial: positive defect requires at least one vertical and one horizontal positive-excess position, so \(zH\) is divisible by \(z^2\). Its constant term is \(na-\delta-1>0\) for large \(n\), directly from the \(z^2\) term of \(Q_{n,\delta}\). Multiple blocks cannot contribute this term, since a positive-defect block has at least two support positions and every other block at least one.

For large \(n\), the greatest possible total support is \(\min(na-\delta,nc+2\delta)\): there are \(na-\delta\) positions and total excess \(nc+2\delta\). It is attained by choosing positive disjoint horizontal and vertical supports of those sizes (split the total between the two nonzero excesses), composing both excesses, and cyclically cutting the resulting gap word at a height minimum. Thus the degree of \(G_n\) is exactly \(D_n\) stated above. Put
\[
M_{r,k}=ra-\delta-k,\quad N_r=rc+\delta,\quad d_r=\min(M_{r,\delta},N_r).
\]
Since \(a\ne c\), for large \(n\) we have
\[
D_n=d_n+\delta-2.
\tag{3}
\]
Indeed for \(a>c\) the right side is \(nc+2\delta-2\), and for \(a<c\) it is \(na-\delta-2\).

## 2. Analytic inputs and bounds

For an absolute pair \(M,N\) put \(x=-\log(1-t)\),
\[
q_{M,N}(x)=\frac{MN}{e^x-1}-\frac{(M-N)^2}{4},\quad
S_{M,N}(t)=\int_0^x\sqrt{q_{M,N}(u)}\,du
\]
on its oscillatory region. Its turning point is \(\eta_{M,N}=4MN/(M+N)^2\); total action is \(\min(M,N)\pi\). Write \(S_{n,k}=S_{M_{n,k},N_n}\), \(S_n=S_{n,\delta}\), and \(\eta_n=\eta_{M_{n,\delta},N_n}\). Their normalized potential tends to
\[
q(x)=\frac{ac}{e^x-1}-\frac{(a-c)^2}{4},\quad
s(t)=\int_0^x\sqrt{q(u)}du,\quad
\eta=\frac{4ac}{(a+c)^2},\quad L=\min(a,c)\pi.
\]

For each of the finitely many shift patterns \((ra-e-k,rc+e)\) in (1), the established uniform Jacobi bounds give
\[
|v_{ra-e-k,rc+e}(t)|\le C r^{-4/3}\quad (0\le t\le\eta+\epsilon),
\tag{4}
\]
with fixed small \(\epsilon>0\) and \(\eta+\epsilon<1\). In fact the turning bound is valid below its own turning point; above it the sign-adjusted solution is positive, convex and decreases to zero, so the bound extends. Finitely many small \(r\) where the shifted pair is equal, one-dimensional, or omitted are harmless on this compact interval. At sufficiently small \(t\),
\[
|v_{ra-e-k,rc+e}(t)|\le C\min(t,t^{1/4}r^{-3/2}).
\tag{5}
\]
For large \(r\), the normalized Liouville formula is
\[
v_{M,N}=(2\sqrt{2MN})^{-1}q_{M,N}^{-1/4}y_{M,N}(S_{M,N}),
\quad y(\sigma)=O(\min(\sigma^{3/2},1)).
\]
Here \(MN\asymp r^2\), \(q_{M,N}\asymp r^2/t\), \(S_{M,N}\asymp r\sqrt t\) near zero; the regular solution bound at small own action and uniform Sonin bound elsewhere prove (5). Fixed small \(r\) obey it after increasing \(C\). The unshifted \(v_r\) has the same bounds.

In particular \(\sum |v_r|\) is bounded everywhere, and is \(O(\sqrt t)\) for small \(t\), splitting (5) at \(r\asymp1/\sqrt t\). The largest-part coefficient argument of the bulk theorem gives
\[
\sum_{m\ge0}|b_m|\le C,\quad |b_m|\le Cm^{-4/3}\ (m\ge1),
\tag{6}
\]
and, for small \(t\),
\[
\sum_{m\ge1}|b_m|=O(\sqrt t),\quad |b_m|\le Ct^{1/4}m^{-3/2}.
\tag{7}
\]
These estimates follow directly by expanding the exponential: in a length-\(j\) composition of \(m\), choose a largest part at least \(m/j\), bound its factor and sum all other factors freely. The resulting series of constants with denominator \(j!\) converges uniformly.

At own action \((j+2/3)\pi\), \(1\le j<\min(M,N)\), \(v_{M,N}\) has sign \((-1)^j\) and its normalized \(|y|>7/6\) for the large absolute pairs used here. The Bessel comparison in the cited manuscripts also gives, uniformly away from the turn, \(y(\sigma)=U_0(\sigma)+O(1/r)\), where \(U_0=2\sqrt{\sigma}J_1(\sigma)\), and the corresponding derivative estimate; \(U_0,U_0'\) are bounded on \(\sigma\ge1\). This estimate applies to shifted pairs because their proportions converge to the same fixed positive unequal pair; the Liouville potential excess on any fixed fractional initial action interval is \(O(r^{-2})\). For \(\sigma\to\infty\),
\[
U_0(\sigma)=\sqrt{8/\pi}\sin(\sigma-\pi/4)+O(1/\sigma),\quad
U_0'(\sigma)=\sqrt{8/\pi}\cos(\sigma-\pi/4)+O(1/\sigma).
\tag{8}
\]

Finally the positive bulk phase margin established in Section 2 of the first non-top proof is
\[
\sin(2\pi/3-\phi(t))>0,\quad
\phi(t)=\pi/4+\Im V(e^{-is(t)},t),\qquad 0<t<\eta.
\tag{9}
\]
For \(\min(a,c)\ge2\) this follows from the uniform strict sign margin in the independently certified all-top proof and the bulk limit at sample points. For \(\min(a,c)=1\), the ordinary valley board equals its coprime shifted board, giving the same margin analytically. The soft-edge shifted Airy limit in Section 3 of the edge manuscript applies to every fixed shift in (1), with the same limiting Airy function and positive amplitude.

## 3. Multi-defect blocks are negligible, even at the transition

Expand (2) according to its number \(j\) of positive-defect blocks, leaving the zero-defect exponential intact:
\[
E_{n,\delta}=\sum_{m=0}^{n-1}b_m F_{n-m,\delta}+R_{n,\delta}.
\tag{10}
\]
The remainder is the sum for \(2\le j\le\delta\) of
\[
\frac1{j!}\sum_{\substack{e_1+\cdots+e_j=\delta\\e_i\ge1}}
\sum_{\substack{m+r_1+\cdots+r_j=n\\m\ge0,r_i\ge1}}
 b_m\prod_i F_{r_i,e_i}.
\]
All estimates below are uniform, constants may depend on \(a,c,\delta\).

For any fixed exponents \(\alpha_i>-1\), the elementary discrete beta bound
\(\sum_{r_1+\cdots+r_j=N}\prod r_i^{\alpha_i}=O(N^{j-1+\sum\alpha_i})\)
follows inductively from splitting the two-variable sum at \(N/2\) and using power-sum estimates. From (1),(4), \(|F_{r,e}|\le Cr^{e-4/3}\), so (6) and this bound show
\[
R_{n,\delta}=O(n^{\delta-5/3}) .
\tag{11}
\]
For \(t\) small, instead use
\[
|F_{r,e}|\le Ct^{1/4}r^{-3/2}\sum_{k=1}^e(rt)^k.
\tag{12}
\]
Write \(u=nt\), \(B=t^{1/4}n^{-3/2}\), and \(p(u)=\sum_{k=1}^\delta u^k\). A term with \(j\ge2\) and chosen \(1\le k_i\le e_i\), \(K=\sum k_i\), is bounded by
\[
C t^{j/4+K}n^{K-j/2-1}
 =CB\, t^{(j-1)/4}n^{-(j-1)/2}u^K .
\tag{13}
\]
Indeed \(k_i-3/2\ge-1/2\) and the beta exponent \(K-j/2-1\ge0\), so summing \(m\) against (6) is permitted. Consequently \(R=o(Bp(u))\) for all small-\(t\) sequences, even with \(u\to0\) or \(\infty\); on a compact positive \(u\)-interval it is \(O(B n^{-3/4})\).

For the single positive-defect convolution in (10), terms with \(r=n-m\le n/2\) have, by (7),(12), total absolute value
\[
C t^{1/2}n^{-2}p(u)=O(Bp(u)t^{1/4}n^{-1/2}).
\tag{14}
\]
For \(r>n/2\), \(|F_{r,\delta}|\le CBp(u)\), so the terms \(m\ge1\) are \(O(Bp(u)\sqrt t)\). These estimates show \(E=F_{n,\delta}+o(Bp(u))\) when \(t\to0\), except that near a cancellation of \(F_{n,\delta}\) one needs a sharper estimate. That estimate follows next.

## 4. Laguerre modulation at \(nt\asymp1\)

Define the real polynomial
\[
\mathcal L(u)=\sum_{k=1}^{\delta}(-1)^{k+1}\binom{\delta-1}{k-1}\frac{(au)^k}{k!}
 =\frac{au}{\delta}L_{\delta-1}^{(1)}(au).
\tag{15}
\]
Here \(L^{(1)}\) denotes a generalized Laguerre polynomial. By its orthogonality for weight \(x e^{-x}\) on \(x>0\), it has \(\delta-1\) distinct positive roots. Thus \(\mathcal L\) is positive near zero, has those simple positive roots \(u_1<\cdots<u_{\delta-1}\), and has sign \((-1)^{\delta-1}\) at large positive \(u\). For \(\delta=1\), the list is empty.

Take \(u\) in any compact subinterval of \((0,\infty)\), \(t=u/n\), and put
\[
A_n(t)=\sqrt{8/\pi}(2\sqrt{2M_{n,\delta}N_n})^{-1}q_{M_{n,\delta},N_n}(x)^{-1/4}.
\]
This is positive and comparable to \(B=t^{1/4}n^{-3/2}\). Let \(\theta_n=S_n-\pi/4\). For each fixed \(k\), uniformly on this compact,
\[
S_{n,k}-S_n=(\delta-k)\frac{c\sqrt u}{\sqrt{ac\,n}}+O(n^{-3/2}).
\tag{16}
\]
To see this, differentiate \(S_{M,N}\) with respect to \(M\) between \(M_{n,\delta}\) and \(M_{n,k}\):
\[
\partial_M S=\int_0^x
\frac{N/(e^v-1)-(M-N)/2}{2\sqrt{MN/(e^v-1)-(M-N)^2/4}}\,dv .
\]
Uniformly there the integrand is \(\sqrt{N/M}/(2\sqrt v)(1+O(v))\); integrate and use \(x=t+O(t^2)\), \(N/M=c/a+O(1/n)\). The positive Liouville prefactors for the shifted pairs differ relatively by \(O(1/n)\). The coefficient \(\binom{na-\delta-1}{k}(t/\sqrt{1-t})^k=(au)^k/k!+O(1/n)\). Taylor expand the common Bessel function \(U_0\) at \(S_n\), whose second derivative is bounded when \(S_n\asymp\sqrt n\). Its first derivative term is (16); its \(O(1/n)\) Bessel-comparison remainder is uniform. In the sum (1), the coefficients of \(U_0\) and \(c\sqrt u\,U_0'/\sqrt{ac\,n}\) are respectively \(\mathcal L(u)\) and \(\delta\mathcal L(u)-u\mathcal L'(u)\). Use (8), keeping its \(O(n^{-1/2})\) leading-function error multiplied by \(\mathcal L\). We obtain
\[
\frac{F_{n,\delta}}{A_n}
 =\mathcal L(u)\sin\theta_n
 -\frac{c u^{3/2}}{\sqrt{ac\,n}}\mathcal L'(u)\cos\theta_n
 +O(n^{-1/2}|\mathcal L(u)|+n^{-1}).
\tag{17}
\]
The negative sign of the derivative term is essential.

The terms of (10) with \(r=n-m>n/2,\ m\ge1\) admit the stronger bound
\[
|F_{r,\delta}|\le CB\left(|\mathcal L(u)|+m/n+n^{-1/2}\right).
\tag{18}
\]
Indeed the derivation of (17) applies with \(r\) and \(rt=(r/n)u\) in place of \(n,u\), on a uniformly positive compact \(rt\)-interval. The shifted Bessel prefactors are comparable, and \(|\mathcal L(rt)-\mathcal L(u)|\le C m/n\). By (7),
\[
\sum_{1\le m<n/2}|b_m|=O(n^{-1/2}),\quad
\sum_{1\le m<n/2}(m/n)|b_m|=O(t^{1/4}n^{-1/2})=O(n^{-3/4}).
\]
Combining (13),(14),(18), we conclude
\[
\boxed{\quad
\frac{E_{n,\delta}}{A_n}
 =\mathcal L(u)\sin\theta_n
 -\frac{c u^{3/2}}{\sqrt{ac\,n}}\mathcal L'(u)\cos\theta_n
 +O(n^{-1/2}|\mathcal L(u)|+n^{-3/4}).
\quad}
\tag{19}
\]
This is uniform on every compact positive \(u\)-interval. At a simple Laguerre root the leading sine amplitude vanishes, but the cosine term has order \(n^{-1/2}\); the remaining error is \(o(n^{-1/2})\). This is why a mere leading-order Laguerre limit would not suffice.

## 5. A phase lift adds one real zero per Laguerre root

Choose disjoint compact intervals about the roots \(u_i\), each contained in \((0,\infty)\) and small enough that \(\mathcal L'\) has a fixed nonzero sign there. Take a continuous cutoff \(0\le\chi\le1\) supported in their union, equal to one on a smaller neighborhood of every root. Put
\[
Z_n(u)=\mathcal L(u)-i\chi(u)\frac{c u^{3/2}}{\sqrt{ac\,n}}\mathcal L'(u),\qquad u>0.
\]
It never vanishes: at a real-part zero the cutoff is one and derivative nonzero. Its continuous argument lift \(\alpha_n(u)\) is zero below the first interval, and equals \((\delta-1)\pi\) above the last. Indeed at each simple root the imaginary part has sign opposite the derivative. If the preceding real sign is positive, the path crosses the upper half-plane from positive to negative; if negative, it crosses the lower half-plane from negative to positive. In both cases the continuous argument advances by \(\pi\). Outside those intervals the argument is the corresponding integer multiple of \(\pi\). This proves the claimed lift without assuming monotonicity.

On compact positive \(u\)-intervals, (19) implies
\[
E_{n,\delta}/A_n=\Im(e^{i\theta_n}Z_n(u))+o(|Z_n(u)|).
\tag{20}
\]
Near any root, \(|Z_n(u)|\asymp |\mathcal L(u)|+n^{-1/2}\), so the error in (19) divided by this tends to zero; outside those smaller neighborhoods \(|\mathcal L|\) is bounded away from zero and omitting any part of the cosine term via \(\chi\) costs only \(O(n^{-1/2})\). Thus (20) is uniform.

Define the continuous total phase
\[
\Psi_n(t)=S_n(t)+\alpha_n(nt),\qquad 0\le t\le\eta_n
\]
with value zero at \(t=0\). For all large \(n\), \(n\eta_n\) exceeds the support of \(\chi\), so \(\Psi_n(\eta_n)=(d_n+\delta-1)\pi\). For \(j=1,\ldots,D_n=d_n+\delta-2\), choose the first point \(t_{n,j}\) where \(\Psi_n=(j+2/3)\pi\). These exist strictly inside the turning point and are strictly increasing by continuity, irrespective of whether the phase is monotone. At samples with \(nt_{n,j}\) in a compact positive interval, (20) gives sign \(E_{n,\delta}=(-1)^j\), since the sine is \((-1)^j\sin(5\pi/12)\).

For intuition, in the local coordinate \(u=u_i+v/\sqrt n\), the scaled modulator is proportional to \(v-i c u_i^{3/2}/\sqrt{ac}\). The phase advance across its crossing is positive. We use the exact continuous phase construction above, not an informal local zero count.

## 6. All other samples have the required signs

Suppose an infinite sequence of samples has wrong or zero sign. Pass to a subsequence \(t_n\to t_0\in[0,\eta]\).

**Case \(t_0=0\).** After another subsequence, \(u=nt_n\) tends to zero, a strictly positive finite value, or infinity. The finite positive case was just handled. If \(u\to0\), \(\alpha_n=0\) and \(S_n=(j+2/3)\pi\). The \(k=1\) term of (1) is dominant, with positive coefficient asymptotic to \(au\), and \(v_{M_{n,1},N_n}/v_{M_{n,\delta},N_n}\to1\) at these samples. To justify the latter even with bounded own action, use the same derivative formula as (16), now \(S_{n,1}-S_n=O(\sqrt t)=o(1)\), comparable normalized prefactors, and uniform Bessel comparison and bounded \(U_0'\) on \(\sigma\ge1\). The sample normalized denominator is bounded away from zero. The other terms in (1) are \(O(Bu^2)\). By (13),(14) and the \(r>n/2\) estimate following (14), convolution errors are \(o(Bu)\). Hence the sign is \((-1)^j\).

If \(u\to\infty\) but \(t\to0\), \(\alpha_n=(\delta-1)\pi\), and \(S_n=(j-\delta+1+2/3)\pi\). Its sample index \(j-\delta+1\ge1\) for large \(n\) because \(S_n\asymp n\sqrt t\to\infty\). The \(k=\delta\) term dominates (1); its signed coefficient is asymptotic to \((-1)^{\delta-1}(au)^\delta/\delta!\). The normalized sample denominator has magnitude comparable to \(B\), the remaining \(k\)-terms are \(o(Bu^\delta)\), and (13),(14) and the large-\(r\) bound give convolution errors \(o(Bu^\delta)\). Thus its sign again equals \((-1)^j\).

**Case \(0<t_0\le\eta\).** Now \(\alpha_n=(\delta-1)\pi\), so the underlying own action is an ordinary shifted Jacobi sample with index \(j-\delta+1\). Its \(v_{M_{n,\delta},N_n}\) has magnitude at least \(c_0 n^{-3/2}\) because the sample normalized \(|y|>7/6\) and normalized potential is bounded above away from zero endpoint. Hence the leading term
\[
L_n=(-1)^{\delta-1}\binom{na-\delta-1}{\delta}
 (t/\sqrt{1-t})^\delta v_{M_{n,\delta},N_n}
\]
has magnitude at least \(c_1 n^{\delta-3/2}\) and sign \((-1)^j\). Here and below \(c_0,c_1>0\) are constants, not the primitive endpoint \(c\). By (11), \(R/L_n=o(1)\). For every \(k<\delta\) in the single positive-defect convolution, (4),(6) bound the \(r>n/2\) terms by \(O(n^{k-4/3})\) and \(r\le n/2\) terms by \(O(n^{k-5/3})\), both \(o(|L_n|)\).

For the \(k=\delta\) convolution, \(r\le n/2\) gives \(O(n^{\delta-5/3})=o(|L_n|)\). For \(r>n/2\) use the shifted sample comparison from Sections 3--4 of the first non-top manuscript, now with the shift pair \((ra-2\delta,rc+\delta)\) in place of \((ra-2,rc+1)\). For clarity the precise justification is as follows. Its normalized potential at the sample is positive and differs from \(q\) by \(O(1/r)\) away from zero. The sample's own remaining action is at least \(\pi/3\), hence its distance below its turn is at least \(c_2 n^{-2/3}\), by the uniform simple-turn action estimate. Turn displacements between these shifted and unshifted pairs are \(O(1/n)\) for \(r\ge n/2\). All these normalized potentials are therefore positive and uniformly comparable at the sample. The Liouville bounds then give \(|v_{M_{r,\delta},N_r}/v_{M_{n,\delta},N_n}|\le C(n/r)^{3/2}\). Binomial coefficient ratios are bounded for \(r>n/2\) and tend to one for \(r=n-m\) with fixed \(m\). Thus (6) permits dominated convergence of the normalized large-\(r\) convolution.

For \(0<t_0<\eta\), the Bessel limit gives for fixed \(m\)
\[
\frac{v_{M_{n-m,\delta},N_{n-m}}}{v_{M_{n,\delta},N_n}}
\longrightarrow\frac{\sin(5\pi/12-ms(t_0))}{\sin(5\pi/12)}.
\tag{21}
\]
The own-action difference tends to \(ms(t_0)\), by differentiation with respect to \(r\) of the shifted potential \(r^2q+r q_1+q_0\); the integral of the derivative tends to \(s(t_0)\), with relative errors \(O(1/r)\) near the integrable hard singularity. For \(t_0=\eta\), the corresponding limit is \((-1)^{m\min(a,c)}\). If the remaining own action is bounded, pass to a subsequence with its fixed sample value \((h-2/3)\pi\); the shifted Airy theorem yields the same sign-adjusted value for both pairs, since the fixed-\(m\) turn displacement is \(O(m/n^2)\), and the nonzero normalized sample lower bound ensures the denominator does not vanish. If remaining action tends to infinity, Bessel comparison up to that action gives error \(O(1/\text{remaining action})+o(1)\); the action difference tends to \(mL\). The same derivative integral proof applies up to the sample, since \(q\gtrsim n^{-2/3}\) near the turn there and the perturbation is relatively \(o(1)\); the integrable limiting error away from zero is bounded by \(C r^{-1}q^{-1/2}\). This establishes the limit in both soft-edge regimes.

By (21) and dominated summation,
\[
E_{n,\delta}/L_n\longrightarrow
\begin{cases}
\exp(-\Re V(e^{-is},t_0))\sin(2\pi/3-\phi(t_0))/\sin(5\pi/12),&t_0<\eta,\\
\exp(-V((-1)^{\min(a,c)},\eta)),&t_0=\eta.
\end{cases}
\]
Both are strictly positive: the first by (9), the second by absolute convergence and reality. This contradicts the purported wrong-sign sequence.

We have now exhausted every possible subsequence. Hence for all sufficiently large \(n\) all \(D_n\) samples have signs \((-1)^j\).

## 7. Conclusion and research scope

Since \(G_n(0)>0\) and the positive factor in (2) does not alter sign for \(0<t<1\), the \(D_n\) successive sign changes produce \(D_n\) distinct positive transformed roots in \((0,\eta_n)\). The degree calculation (3) exhausts all roots of \(G_n\), making them simple and negative in \(z=-t/(1-t)\). Multiplication by \(z\) gives the one simple zero of \(H\) at zero. The standard row transform \(F_i(z)=(1+z)^iH_i(z/(1+z))\) places all f-roots in \([-1,0]\), with the possible degree-completion roots at \(-1\).

This theorem covers all fixed defects, not merely a bounded list of small defects. Its threshold is existential (compactness and the positive bulk phase margin); it does not address \(\delta=\delta(n)\to\infty\), arbitrary finite multiplicities, or the full straight-Ferrers conjecture. The most important new estimate is (19), retaining the first-order cosine term at each Laguerre amplitude zero and controlling all multi-block contributions below that scale. The phase lift proves the exact additional root count, avoiding any assumption of a monotone approximate phase. The proof is analytic, uses the explicitly cited Jacobi/Bessel/Airy inputs and classical Laguerre orthogonality, and is not fully Lean formalized. Independent review sought, no new verified-original count.
