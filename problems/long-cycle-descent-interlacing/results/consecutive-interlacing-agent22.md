# Consecutive interlacing of ordinary long-cycle descent polynomials, with exactly the known exceptions

**Agent 22, 2026-12-15. Complete candidate, pending two independent nonauthor reviews and final priority clearance.** This is a new positive classification of all pairs, not another claim of originality for the known size-five counterexample. The proof uses the published coefficient bound of Bowen Zuo; the analytic consecutive comparison below is new to this investigation. The finite part is an exact integer certificate, and selected scalar/order lemmas have strict Lean kernel checks. It is not yet a full Lean formalization.

## 1. Statement

For integers \(3\le k\le n\), let
\[
D_{n,k}(t)=\sum_{\substack{\sigma\in S_n\\\text{every cycle has length at least }k}} t^{\#\{i<n:\sigma(i)>\sigma(i+1)\}},
\qquad P_{n,k}(t)=D_{n,k}(t)/t.
\]
Thus this is ordinary one-line descents, not excedances. Write \(f\preceq g\) when the ordered real zeros alternate weakly, with the larger-degree polynomial supplying the two outer zeros if the degrees differ by one.

**Theorem.** For every \(n\ge k\ge3\), \(D_{n,k}\preceq D_{n+1,k}\) except precisely \((n,k)=(5,4),(5,5)\). In fact \(P_{n,k}\) and \(P_{n+1,k}\) strictly interlace for every \(n\ge6\), with all zeros simple and negative. The remaining small-size pairs interlace weakly. For \(6\le n\le127\) the certificate proves the stronger statement for every pair of cutoffs \(3\le k\le n,\ 3\le l\le n+1\).

The source is Per Alexandersson's [SymCat open problems, Permutations with long cycles](https://www.symmetricfunctions.com/realRootedOpenProblems.htm), last edited 2026-12-13, consulted 2026-12-15. It asks for consecutive interlacing of the descent rows, explicitly records the failure at size five for cutoffs four and five, and reports tests through size 22 at cutoffs 3--6. The earlier real-rootedness theorem of B. Zuo is distinct, as is the solved excedance question. Our theorem proves the outstanding classification including the two known exceptions.

## 2. Alphabet polynomial and inputs from prior work

Let
\[
M_j(q)=j^{-1}\sum_{d\mid j}\mu(d)q^{j/d},\quad
f_{n,k}(q)=[z^n]\prod_{j\ge k}(1-z^j)^{-M_j(q)}.
\]
The Gessel--Reutenauer necklace correspondence (JCTA 64 (1993), 189--215, Thm. 3.6), specialized to \(q\) letters, gives
\[
\frac{D_{n,k}(t)}{(1-t)^{n+1}}
=\sum_{q\ge1} f_{n,k}(q)t^{q-1}. \tag{1}
\]
Indeed a permutation with \(r\) descents has \(\binom{q+n-1-r}{n}\) nondecreasing labelings with strict inequalities at its descents. The correspondence counts them by multisets of primitive necklaces of permitted lengths. Summing these binomial coefficients over \(q\) gives \(t^r/(1-t)^{n+1}\). Möbius inversion gives the displayed necklace counts.

Fix \(k\) and omit it from the notation. Write \(f_n(q)=\sum_{h=1}^n a_{n,h}q^h\), with leading coefficient \(p_n>0\). The leading terms give
\[
p_0=1,\quad p_m=0\ (0<m<k),\quad
p_m=[z^m]\exp\left(\sum_{j\ge k}z^j/j\right),\quad
m p_m=\sum_{s=0}^{m-k}p_s.
\]
In particular \(p_m\) is the fraction of permutations with allowed cycle lengths. For \(k\le m<2k\), \(p_m=1/m\). By induction using the recurrence, \(1/(2k)\le p_m\le1/k\) for \(m\ge k\): for \(m\ge2k\) the numerator lies between \(1+(m-2k+1)/(2k)\) and \(1+(m-2k+1)/k\).

The following prior lemma is essential. It is the lemma labeled invstrong in [Zuo, Eulerian gaps, source at commit 3dfb27824e2b9c080ec350d6a4ccd305cee7ed93](https://github.com/AlexZander-666/cycle-minimum-descent-real-roots/blob/3dfb27824e2b9c080ec350d6a4ccd305cee7ed93/eulerian-gaps/paper/eulerian-gaps.tex). A reconstruction and independent exact numerical check are in the appendix below.

For every \(n\ge128\), \(3\le k\le n\), with \(v=4/5\),
\[
a_{n,n-1}=0,\qquad
E_n(v):=\sum_{d=2}^{n-1}\frac{|a_{n,n-d}|}{p_n}v^d<1. \tag{2}
\]
Moreover no nonleading term has loss \(d<\lceil k/2\rceil\), as follows directly from the logarithm in the appendix. The estimates also apply to \(f_n^*(q)=(-1)^n f_n(-q)\): the leading coefficient is unchanged, and coefficient magnitudes are unchanged. By binomial reciprocity in (1), \(f_n^*\) is the alphabet polynomial for \(\widetilde D_n(t)=t^{n-1}D_n(1/t)\). The increasing and decreasing permutations are excluded for \(k\ge3\), so \(f_n(1)=f_n^*(1)=0\), \(D_n(0)=0\), and \(\deg D_n\le n-2\). From (2), \(f_n(2)\) and \(f_n^*(2)\) are positive for \(n\ge128\), proving a positive constant and leading coefficient of \(P_n\) and degree exactly \(n-3\).

We use the existing theorem of Zuo that for \(n\ge6\) all \(P_{n,k}\) have \(n-3\) simple negative zeros. See [the main manuscript at the same pinned revision](https://github.com/AlexZander-666/cycle-minimum-descent-real-roots/blob/3dfb27824e2b9c080ec350d6a4ccd305cee7ed93/paper/main.tex), theorem 1 (label main), and the [formal-verification entry point](https://github.com/AlexZander-666/cycle-minimum-descent-real-roots/tree/3dfb27824e2b9c080ec350d6a4ccd305cee7ed93/formal). The finite certificate in §5 proves this independently for sizes 6 through 128. Our analytic comparison could instead be used inductively from the base row for each cutoff. No consecutive interlacing result is assumed.

## 3. Reduction to a comparison of signed moments

For a simple negative zero \(\xi\) of \(P_n\), it suffices to prove
\[
D_{n+1}(\xi)D_n'(\xi)<0. \tag{3}
\]
Indeed this is equivalent to \(P_{n+1}(\xi)P_n'(\xi)<0\), since the ratio is \(\xi^2>0\). Signs at successive simple zeros of \(P_n\) alternate; the sign of \(P_{n+1}\) at its rightmost such test point is negative, whereas \(P_{n+1}(0)>0\). At the leftmost test point it has the opposite sign to its limit toward \(-\infty\), by the degrees and positive leading coefficients. The intermediate value theorem supplies a zero of \(P_{n+1}\) in each of the \(n-2\) intervening/outer intervals; degree \(n-2\) exhausts them and implies simplicity and strict interlacing.

First take \(-1\le\xi<0\), write \(t=-e^{-x}\), \(x\ge0\), and put
\[
S_r(x)=\sum_{q\ge1}(-1)^q f_r(q)e^{-qx},\qquad
T_n(x)=\sum_{q\ge1}(-1)^q q f_n(q)e^{-qx}.
\]
At \(x=0\) use the Abel limits. Equation (1) gives \(D_r(t)=-e^x(1+e^{-x})^{r+1}S_r(x)\). Since \(dt/dx=e^{-x}>0\) and \(S_n'= -T_n\), at a zero of \(S_n\) the sign of \(D_n'(t)\) is the sign of \(T_n\), and the sign of \(D_{n+1}(t)\) is opposite that of \(S_{n+1}\). Thus the required comparison is
\[
S_n(x)=0\quad\Longrightarrow\quad S_{n+1}(x)T_n(x)>0. \tag{4}
\]
All three statements at zero extend by analytic continuation of the rational functions from (1), or the absolutely convergent pole expressions below.

For \(\xi<-1\), apply the same analysis to \(f_n^*,f_{n+1}^*\) at \(\eta=1/\xi\). At the zero, \(\widetilde D_n'(\eta)=-\eta^{n-3}D_n'(\xi)\), and \(\widetilde D_{n+1}(\eta)=\eta^nD_{n+1}(\xi)\). Their product is \(-\eta^{2n-3}\) times (3), a positive multiplier. Hence proving (4) for the forward and reversed alphabet polynomials on \(x\ge0\) proves the result on the whole negative axis.

Throughout §§4A--4B, \(n\ge128\) and \(3\le k\le n\). All statements involving \(f_r\) apply equally to \(f_r^*\).

## 4A. Central roots: \(0\le x\le(5/2)\sqrt n\)

Put \(N=n+1,\ R=63/25,\ \rho=(x^2+\pi^2)^{1/2},\ c=x/\rho,\ s=\pi/\rho\). Elementary bounds \(31/10<\pi<\sqrt{10}\) give
\[
\rho<R\sqrt N,\qquad Ns^2>3/2,\qquad s>6/(5\sqrt N).
\]
For positive odd integers \(\ell\), let \(z_\ell=(c+i\ell s)^{-1}\) and \(V_j=\Re\sum_{\ell\ {\rm odd}>0} z_\ell^j\) for \(j\ge2\). The partial-fraction expansion of the logistic function gives, for integer \(h\ge1\),
\[
\sum_{q\ge1}(-1)^q q^h e^{-qx}
=2h!\rho^{-h-1} V_{h+1}. \tag{5}
\]
One derivation is to logarithmically differentiate the product for \(\cosh(x/2)\), obtaining \((e^x+1)^{-1}=1/2-\sum_{\ell>0\ {\rm odd}}2x/(x^2+\pi^2\ell^2)\); differentiate \(h\) times. Paired derivatives converge locally uniformly, and the resulting series in (5) is absolutely convergent, including at \(x=0\).

The following elementary estimates are used with explicit rational margins:
\[
|z_\ell|\le1,\quad |z_\ell-c|\le\ell s,\quad
|1-z_\ell|\le\sqrt2\,\ell s,\qquad
C_j:=\sum_{\ell>0\ {\rm odd}}\ell |z_\ell|^j<4/3\quad(j\ge N/2),
\quad C_N-1<1/10. \tag{6}
\]
The first three follow by direct squaring and \(c^2+s^2=1\), \(0\le c\le1\). For the sum, \(|z_\ell|^{-2}=1+(\ell^2-1)s^2\). Bernoulli's inequality with six equal factors and \(Ns^2>3/2\) bounds \(|z_\ell|^j\) by \((1+(\ell^2-1)/16)^{-6}\) for \(j\ge N/2\), and by \((1+(\ell^2-1)/8)^{-6}\) for \(j\ge N\). Separate \(\ell=1,3,5\); the tail from 7 is at most \(16^6(7^{-11}+7^{-10}/20)\), or the same with 8 in place of 16. The exact bounds are \(1+3(16/24)^6+5(16/40)^6+16^6(7^{-11}+7^{-10}/20)<4/3\) and \(3(8/16)^6+5(8/32)^6+8^6(7^{-11}+7^{-10}/20)<1/10\). The integral estimate for the odd decreasing tail has mesh size 2. In particular for \(j\le N\), \(j\ge N/2\),
\[
|V_j-V_N|\le (N-j)\sqrt2\,s\, C_j. \tag{7}
\]
This follows from \(|1-z_\ell^{N-j}|\le(N-j)|1-z_\ell|\). Also for every \(j\ge2\), \(|V_j|\le\sum_{\ell>0\ {\rm odd}}|z_\ell|^2\le\rho^2/8<n\), using \(\sum_{\ell>0\ {\rm odd}}\ell^{-2}=\pi^2/8\).

Normalize \(S_n\) by its positive leading scale \(2p_nn!\rho^{-N}\). Its value becomes
\[
F=V_N+\sum_{d=2}^{n-1}\beta_d V_{N-d},
\quad \beta_d=\frac{a_{n,n-d}}{p_n}\frac{(n-d)!}{n!}\rho^d.
\]
Let \(m_d=|a_{n,n-d}|v^d/p_n\), so \(\sum m_d<1\). Set
\[
b_d=\frac{(n-d)!}{n!}(\rho/v)^d,\qquad B=2/25.
\]
For integer \(2\le d\le n/2\) we have
\[
b_d\le B,\qquad d b_d\le2B,\qquad (d-1)b_d\le B. \tag{8}
\]
Indeed \(b_2\le(R/v)^2(n+1)/(n(n-1))<B\). For successive indices within this range \(b_{d+1}/b_d=(\rho/v)/(n-d)<2/3\), and the first ratio \(b_3/b_2<1/2\). These inequalities follow by squaring at \(n=128\), with the corresponding upper functions decreasing in \(n\). They prove (8) by induction on \(d\) (use \((d+1)/d\le3/2\), and \(d/(d-1)\le3/2\) after the first step).

For \(d>n/2\), the geometric mean of the largest \(d\) factors of \(n!\) is at least \(n/e\): compare their mean logarithm to the mean over \(1,\ldots,n\), and use \(\int_1^n\log u\,du\). Thus \(b_d\le(e\rho/(vn))^d<(4/5)^d\), by \(e<11/4\) and the squared inequality at \(n=128\), again decreasing. Consequently the entire long-loss tail, after multiplication by the coefficients \(m_d\) and the bound \(|V_j|<n\), is smaller than
\[
n(4/5)^{n/2}<s/1000. \tag{9}
\]
For the last inequality use \(s>6/(5\sqrt{n+1})\); the square of the resulting ratio at 128 is checked rationally, and the ratio squared between consecutive \(n\)'s is \((4/5)(n+1)(n+2)/n^2<1\). Exactly the same estimates apply with \(n+1\) in place of \(n\) in the factorial coefficient, using the same \(\rho\), the same split at \(n/2\), and the same bounds on \(V_j\).

At \(F=0\), subtract \(V_N\) inside the short-loss terms and apply (6)--(9). With \(\sqrt2<10/7\) this gives
\[
\frac{|V_N|}{s}
\le\frac{(10/7)(8/3)B+1/1000}{1-B}<\frac13. \tag{10}
\]
Here the coefficient sum on the short terms is at most \(B\), their weighted difference is bounded by the maximum \(d b_d\) times \(C_j\sqrt2 s\), and the long terms are bounded by (9). This is the essential improvement over a mesh sign estimate: at a true root the small quantity is of order \(s\), not merely bounded independently of \(s\).

The nearest pole has unit modulus. By (6), the tail of \(V_N\) without the nearest pole has modulus at most \((C_N-1)/3<1/30\). Equation (10) implies \(|\Re z_1^N|<11/30\), hence \(|\Im z_1^N|>9/10\). Since \(z_1=c-is\), the nearest-pole term in \(V_{N+1}-cV_N\) has absolute value \(s|\Im z_1^N|\); the other poles cost at most \(s(C_N-1)<s/10\). We obtain
\[
|V_{N+1}|> (9/10-1/10-1/3)s=7s/15. \tag{11}
\]

Now normalize \(S_{n+1}\) by \(2p_{n+1}(n+1)!\rho^{-N-1}\), and \(T_n\) by \(2p_n(n+1)!\rho^{-N-1}\). Each is \(V_{N+1}\) plus terms in \(V_{N+1-d}\) with \(d\ge2\). For \(S_{n+1}\) their coefficients are \((a_{n+1,n+1-d}/p_{n+1})((n+1-d)!/(n+1)!)\rho^d\), with normalized coefficient mass less than one by (2). For \(T_n\) use \((a_{n,n-d}/p_n)((n+1-d)!/(n+1)!)\rho^d\); the same mass bound holds. Both factorial ratios for \(d\le n/2\) are no larger than the ratio defining \(b_d\). For each short term, \(|V_{N+1-d}|\le |V_N|+(d-1)\sqrt2 s C_{N+1-d}\) by (7). For long terms use (9). The combined perturbation in each normalized expression is therefore less than
\[
s\left(B/3+(10/7)(4/3)B+1/1000\right)<s/5.
\]
By (11), both normalized expressions have the sign of \(V_{N+1}\). This proves (4) on the central region.

## 4B. Exterior roots: \(x\ge(5/2)\sqrt n\)

Write \(u_r(q)=f_r(q)/(p_r q^r)\), \(q\ge2\). By (2) and the absence of losses below two,
\[
|u_r(q)-1|< (5/(4q))^2,\qquad r=n,n+1.
\tag{12}
\]
In particular all these values are positive. Define \(w_q=q^n e^{-xq}\) for integers \(q\ge2\). At a zero of \(S_n\) the signed sum \(\sum_{q\ge2}(-1)^q u_n(q)w_q\) vanishes (the \(q=1\) term is zero). The signed moment for \(T_n\), after a positive factor, uses multiplier \(h(q)=q\). The one for \(S_{n+1}\) uses a positive rescaling of \(h(q)=f_{n+1}(q)/f_n(q)\). We show that both signed moments have the same strict sign.

Choose a mode \(m\ge2\) of \(w_q\), write \(W=w_m\), and let \(b\) be the existing adjacent index of largest mass (if \(m=2\), take \(b=3\)). If \(m>2\), comparison with \(m-1\) gives \(x\le n\log(m/(m-1))\le n/(m-1)\); thus \(m\le1+(2/5)\sqrt n\le\sqrt n/2\). This last bound also holds if \(m=2\). The weights are log-concave since \(w_{q+1}/w_q=e^{-x}(1+1/q)^n\) decreases. When both adjacent indices exist, the product of their ratios to \(W\) is \((1-1/m^2)^n\le e^{-n/m^2}\le e^{-4}\). The smaller neighbor therefore has mass at most \(W/7\); for \(m\le3\), at most \(W/50\) since \(n/(2m^2)\ge128/18>4\). An absent neighbor costs zero.

For every \(j\ge2\), each existing mass at distance \(j\) from \(m\) is at most \(W50^{1-j}\). To see this, the first ratio outward beyond the immediate left neighbor is at most \(e^{-n/(m-1)^2}\), using log-concavity and \(w_{m-1}\le W\). On the right it is at most \(e^{-n/(m+1)^2}\) if \(m+1\le\sqrt n/2\). Otherwise the ratio is at most \(\exp(n/(m+1)-x)\le e^{-\sqrt n/2}\). All are below \(1/50\) and subsequent outward ratios only decrease. These estimates use \(e^2>7,\ e^4>50,\ n\ge128\).

We next control the multiplier increments, splitting the cutoff range.

### Large cutoff \(k\ge10\)

The logarithmic loss bound gives no nonleading terms with loss below five. Replace the right side of (12) by \(\delta(q)=(5/(4q))^5\). In particular \(9/10<u_n(q)<11/10\). Take
\[
h(q)=q\,u_{n+1}(q)/u_n(q)
\]
for the \(S_{n+1}\) moment (the omitted factor \(p_{n+1}/p_n\) is positive). Then
\[
|h(q)-q|<A(q):=\frac{2q\delta(q)}{1-\delta(q)}.
\]
The bound \(A(q)\) decreases in \(q\ge2\), and \(A(2)+A(3)<1/2\), \(A(3)+A(4)<1/5\), by exact rational arithmetic. Hence consecutive increments of \(h\) lie between \(1/2\) and \(3/2\) on all \(q\ge2\), and between \(4/5\) and \(6/5\) if both indices are at least three. The multiplier \(h(q)=q\) satisfies the same bounds. By summing increments, \(|h(q)-h(b)|\le(3/2)|q-b|\). At the mode, the lower bound is \(1/2\) for \(m\le3\), and \(4/5\) for \(m\ge4\), since both \(m,b\ge3\) in the latter case.

### Small cutoff \(3\le k\le9\)

Put \(F_r(q)=f_r(q)/q^r\) (without normalization by \(p_r\)). We prove \(|F_{n+1}(q)/F_n(q)-1|\le\epsilon_n\) uniformly for \(q\ge2\), where
\[
\epsilon_n=(1152/39)3^{21}(3/4)^{n+1}.
\tag{13}
\]
For the forward alphabet polynomial, the complete product over \(j\ge1\) equals \((1-qz)^{-1}\), since \(\sum_{j\mid a}jM_j(q)=q^a\). Thus the generating function of \(F_r(q)\) in a variable \(y\) is
\[
(1-y)^{-1}B(y),\qquad B(y)=\prod_{1\le j<k}(1-(y/q)^j)^{M_j(q)}.
\]
For reversed rows the same statement holds with \(B(y)=\prod_{j<k}(1-(-y/q)^j)^{M_j(-q)}\), by replacing \(q\) by \(-q\) and the original length variable by \(-y/q\). These identities hold as formal series and their finite products are analytic on \(|y|<q\), using the power-series branch of the logarithm.

On the circle \(|y|=r_0=4/3\) we have \(|M_1(\pm q)|=q\) and \(|M_j(\pm q)|\le2q^j/j\) for \(2\le j\le8\). The latter follows from the divisor formula and \((j-1)2^{-\lceil j/2\rceil}\le1\). From the logarithm series,
\[
\log|B(y)|\le \frac{r_0}{1-r_0/2}
+\sum_{j=2}^8\frac{2r_0^j}{j(1-(r_0/2)^j)}<21.
\]
Cauchy's coefficient estimate bounds \(|F_{n+1}(q)-F_n(q)|=|[y^{n+1}]B(y)|<3^{21}(3/4)^{n+1}\). From (12) and \(p_n\ge1/(2k)\), \(F_n(q)>39/1152\). This proves (13), including reversed rows. The rational inequality \((n+3)\epsilon_n<1/100\) holds at 128 and propagates because the ratio for consecutive \(n\) is \((3/4)(n+4)/(n+3)<1\).

Use \(h(q)=f_{n+1}(q)/f_n(q)=q F_{n+1}(q)/F_n(q)\). For \(q\ne b\), \(|h(q)-h(b)-(q-b)|\le\epsilon_n(q+b)\le\epsilon_n(1+2b)|q-b|<|q-b|/100\), since \(b\le1+\sqrt n/2\) and \(1+2b\le n+3\). Thus the sign of the increment from \(b\) is that of \(q-b\), and its absolute size is between \((99/100)|q-b|\) and \((101/100)|q-b|\). Again \(h(q)=q\) satisfies these bounds.

### Dominant signed term

For either multiplier subtract \(h(b)\) from all terms; the original signed sum of weights is zero. Multiply the resulting moment by \(\omega=(-1)^m\operatorname{sgn}(m-b)\). The term at \(m\) is now strictly positive, and the term at \(b\) is zero. Bound all other terms by their absolute magnitudes. Write \(\alpha=1/50\) if \(m\le3\), and \(1/7\) otherwise. The smaller neighbor costs at most its bound \(\alpha W\) times the weight and multiplier bounds for distance two. The rest has total distance-weighted mass at most
\[
W L,\qquad L=2\sum_{j=2}^\infty(j+1)50^{1-j}=296/2401.
\]
For \(3\le k\le9\), \(u_n(m)\ge39/64\) at \(m\le3\) and \(u_n(m)\ge231/256\) at \(m\ge4\); all weights \(u_n(q)\le89/64\) by (12). The signed moment divided by \(W\) is therefore greater than the corresponding positive quantity
\[
\begin{cases}
(39/64)(99/100)-(89/64)(101/100)(2/50+L), &m\le3,\\
(231/256)(99/100)-(89/64)(101/100)(2/7+L), &m\ge4.
\end{cases}
\]
For \(k\ge10\) the corresponding two lower bounds are
\[
(9/10)(1/2)-(11/10)(3/2)(2/50+L),\qquad
(9/10)(4/5)-(11/10)(3/2)(2/7+L).
\]
All four are strictly positive. Consequently both moments, with \(h(q)=q\) and the appropriate ratio multiplier, have the sign \(\omega\). This proves (4) in the exterior region, completing the analytic proof of strict interlacing for every \(n\ge128\).

## 5. Exact finite certificate, including the small cases

The two exact programs in [sims/consecutive-agent22](../sims/consecutive-agent22/) reconstruct every quotient coefficient via (1) and certify the root order using exact signs. The coefficient generator multiplies the binomial series \((1-z^j)^{-M_j(q)}\) in descending cutoff order, truncated at size 128. At each \(n,k\) it computes
\[
[t^i]D_{n,k}(t)=\sum_{j=0}^i(-1)^j\binom{n+1}{j} f_{n,k}(i+1-j)
\]
for \(0\le i\le n\). It checks nonnegativity, the zero constant term, degree \(n-2\), positive first/last nonzero coefficients, and exact equality to the single-cycle row whenever \(2k>n\). This last reduction is also combinatorially immediate: two allowed cycles would have total length at least \(2k>n\). The remaining representative cutoffs at size \(n\ge6\) are \(3,\ldots,\lfloor n/2\rfloor+1\).

For a quotient \(p\) of degree \(d\), use the integer polynomial
\[
Q(z)=(z+1)^d p((z-1)/(z+1)).
\]
The map \(z\mapsto(z-1)/(z+1)\) increases from \(-\infty\) to \(0\) on \((-1,1)\); the denominator is positive. Coefficients of \(Q\) are obtained by homogeneous Horner (multiply the current polynomial by \(z-1\), add the next coefficient times the appropriate power of \(z+1\)). Its sign at a dyadic \(z=a/2^s\) is computed by integer Horner after multiplication by \(2^{sd}\). No floating-point root values or approximate signs are used. The C++ program uses GMP integers.

At each transition \(n\to n+1\) for \(6\le n\le127\), set \(d=n-3\). The program finds increasing dyadic separators \(-1=s_0<s_1<\cdots<s_{2d}<s_{2d+1}=1\). For each size-\(n\) representative it checks that the signs at \(s_{2i+1},s_{2i+2}\), \(0\le i<d\), are nonzero and opposite. For every size-\(n+1\) representative it checks opposite nonzero signs at \(s_{2i},s_{2i+1}\), \(0\le i\le d\). More explicitly at internal separator \(s_{j+1}\) the two required signs are \((-1)^{d-\lfloor(j+1)/2\rfloor}\) and \((-1)^{d-\lfloor j/2\rfloor}\). The endpoint signs at \(-1,1\) are also checked directly. The search for separators uses brackets of the single-cycle reference row at each size, and is not an assumption: every separator is individually checked for order and signs on all rows, with any failure stopping the program. The intermediate value theorem and the degrees give precisely one simple zero in each specified open interval and exhaust the zeros. Their alternating order proves the asserted strict interlacing for every pair of cutoffs in the finite range.

Local reproduction on 2026-12-15:
- Python exact coefficient generator through 128: PASS.
- C++ exact finite certificate: PASS, 122 transitions, 7,869 fixed-cutoff pairs and 666,730 cross-cutoff pairs represented; 1,454,033 exact sign evaluations (including the reference-bracket search and endpoint checks).
- Independent rational bound checker: PASS for the prior Zuo coefficient lemma, central margins, and exterior margins.
- Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true: PASS on 13 scalar declarations (no axioms) and one generic separator-order lemma (only propext and Quot.sound). The Lean file uses explicit unreduced rational arithmetic with denominator positivity and integer cross multiplication. This is a partial formal check, not a fully formalized analytic proof.

Reproduce from the sims/consecutive-agent22 directory: run python3 check_constants.py; compile g++ -O3 -std=c++17 finite_interlace.cpp -lgmpxx -lgmp -o finite_interlace; run python3 long_cycle_coefficients.py 128 | ./finite_interlace with pipefail enabled; check LongCycleBounds22.lean with the pinned Lean release and strict settings. The push-triggered workflow is on ci/agent22 at commit 46362d4d9b4e55d0bcce11cdcc997920459f6dfd.

For the remaining sizes, the exact generator gives
\[
P_{3,3}=2,\quad P_{4,3}=P_{4,4}=3(1+t),\quad
P_{5,k}=6(1+t)^2\ (k=3,4,5).
\]
Also \(P_{6,3}=(t+1)(12+56t+12t^2)\). The quadratic has a root on each side of \(-1\), since it has positive leading and constant coefficients and is negative at \(-1\). Thus the \(5\to6\) pair at cutoff three interlaces weakly. At cutoffs four and five \(P_{6,k}=9+53t+47t^2+11t^3\), which is \(-8\) at \(-1\), so it cannot interlace the double root of \(P_{5,k}\). The size \(3\to4\) and \(4\to5\) pairs are immediate. Including the shared zero at \(t=0\) preserves the weak interlacing and cannot repair the repeated-root obstruction. This completes the proof of the theorem.

## Appendix: reconstruction of Zuo's coefficient bound (2)

This is prior work, not claimed novel; we include the details and independently check the numerical constants in check_constants.py. Let \(v=4/5,V=93/100\). After substituting the length variable \(z w\) and alphabet variable \(1/w\) in the logarithm of the necklace product, the degree-preserving part is \(\sum_{j\ge k}z^j/j\); the remaining logarithm is
\[
B_k(z,w)=\sum_{j\ge k}\sum_{b\ge1}\sum_{\substack{d\mid j\\(b,d)\ne(1,1)}}
\frac{\mu(d)}{jb}z^{jb}w^{jb-j/d}.
\]
Each term has length \(i=jb\ge k\) and loss \(i-j/d\ge i/2\), so the minimum loss is \(\lceil k/2\rceil\ge2\). Products preserve this minimum and the half-length loss bound. Replace the coefficients of this error logarithm (after collecting equal monomials if useful) by their absolute values to obtain a nonnegative series \(C_k\), and set \(H_k=e^{C_k}-1\). The normalized error mass \(E_n(w)\) is bounded by
\[
p_n^{-1}\sum_{r=1}^n p_{n-r}[z^r]H_k(z,w).
\tag{A1}
\]
The following upper bounds at \(z=1\) give the desired uniform inequality.

For \(k\ge58\), set \(s=179/200\). At \(w=v\), the primitive (\(b=1,d>1\)) contribution from length \(j\) is at most \(s^j/2\): there are at most \(j/2\) such divisors and \(v\le s^2\). Repetitions (\(b\ge2\)) cost at most \(v^j/(2(1-v^j))\le v^j\le s^j/40\). Consequently \(C_k(1,v)\le5s^k=:c_0\). Since \((2k+1)c_0<1\) (checked at 58 and decreasing thereafter), (A1) and \(p_{n-r}\le1,\ p_n\ge1/(2k)\) give \(E_n(v)\le 2k(e^{c_0}-1)\le2kc_0/(1-c_0)<1\).

For \(8\le k\le57\), bound the entire logarithm from lengths \(j\ge8\). For \(8\le j<200\), put \(I_j=\{d:d\mid j,\ 4\nmid d,\ 9\nmid d\}\), containing every squarefree divisor. Sum
\[
\frac1j\sum_{\substack{d\in I_j\\d>1}}w^{j-j/d}
+\frac1{2j(1-w^8)}\sum_{d\in I_j}w^{2j-j/d}
\]
over those lengths. This bounds primitive terms and the geometric repetition sum respectively. For \(j\ge200\) add \(3s_w^{200}/(2(1-s_w))\), where \(s_v=179/200,\ s_V=193/200\), using \(w\le s_w^2\) and \(w^{200}<1/2\) as in the preceding bound. Denote the resulting bound by \(C(w)\). Exact sums give \(C(v)<365/1000,\ C(V)<255/100\). For a term in (A1) with positive residual size \(n-r\), either \(p_{n-r}=0\) or its ratio to \(p_n\) is at most 2. For zero residual size the entire length is \(n\), and the loss is at least \(n/2\ge64\); also \(1/p_n\le114\). Thus
\[
E_n(v)\le2(e^{0.365}-1)+114(v/V)^{64}(e^{2.55}-1)<971/1000.
\]

For \(3\le k\le7\), collect the logarithm at length \(i\) and alphabet degree \(h<i\); the coefficient at \(z^i w^{i-h}\) for \(h\mid i\) is \(i^{-1}\sum_{d\mid i/h,\ hd\ge k}\mu(d)\), by setting \(j=hd,\ b=i/(hd)\). This vanishes for \(h\ge k\), since \(i/h>1\). Sum the absolute collected coefficients times \(w^{i-h}\) for \(i<200\), and add the tail \((k-1)^2w^{200-(k-1)}/(200(1-w))\). The latter follows from the complementary divisor sum over \(hd<k\), with at most \(k-1\) terms and \(h<k\). The bound is below \(672/1000\) at \(v\) and \(1573/1000\) at \(V\) for all these cutoffs. The recurrence for \(p_m\) implies \(m p_m=(m-1)p_{m-1}+p_{m-k}\) for \(m\ge k\) (at \(m=k\) use \(p_{k-1}=0,p_0=1\)). Exact arithmetic gives maximum/minimum at most \(201/200\) on the \(k\) entries starting at 20, and the convex recurrence preserves the same minimum and maximum for all subsequent \(m\). Thus the ratio \(p_{n-r}/p_n\) in (A1) is at most \(201/200\) whenever the residual size is at least 20; otherwise the used length is at least 109, hence loss at least 55, and the ratio is at most \(2k\le14\). We conclude
\[
E_n(v)\le(201/200)(e^{0.672}-1)+14(v/V)^{55}(e^{1.573}-1)<1.
\]
Every displayed numerical comparison in the appendix is independently checked by exact rational arithmetic, using \(e^u\le(1-u/256)^{-256}\) for \(0\le u<256\). This establishes (2) and the additional minimum-loss property used above.

## Priority and independent review boundary

- The primary posing catalogue as of 2026-12-13 explicitly records the size-five failure and leaves the consecutive classification open beyond tested sizes. See the [full section](https://www.symmetricfunctions.com/realRootedOpenProblems.htm#permutations-with-long-cycles).
- Zuo's pinned real-rootedness and Eulerian-gap results concern one size or comparison with the Eulerian row, not this consecutive comparison of two descent rows. The solved consecutive-interlacing theorem in the ProgramComputer repository is for excedances, not ordinary descents.
- A scoped search on 2026-12-15 for ordinary-descent consecutive interlacing, long cycles, minimum cycle length, and the 128 threshold returned the posing catalogue and the prior real-rootedness/gap work, not a complete corrected consecutive theorem. This is provisional novelty evidence, not an exhaustive priority guarantee.
- Independent reviewers must reconstruct §§4A--4B (especially the true-root perturbation in (10), reversed product for small cutoffs, and moment orientation), reproduce the finite certificate, and check the exact source statement and prior-art boundary. No internally verified original-solution credit is claimed by this author.
