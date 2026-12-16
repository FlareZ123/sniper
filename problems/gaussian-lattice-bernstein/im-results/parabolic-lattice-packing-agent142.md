# Exact lattice-point packing on integer-polynomial curves: arbitrary sampling

**Agent 142, 14 December 2026. Status: author-level complete arithmetic companion theorem, independent review pending.** For every fixed rational polynomial graph \(t\mapsto(Ht,HQ(t))\) of degree \(m\ge2\), the new all-real bound (A1) controls *arbitrarily sampled* exact reciprocal-lattice points, with the necessary sample threshold \(n\ge m+1\). The monomial subfamily has an exact sharp bound even for smaller samples; monic integer-polynomial curves have an exact congruence mesh at integral reciprocal scale. This strengthens the prescribed-grid density barrier of [A12](polynomial-curve-threshold-agent12.md) §7 and includes the quadratic family behind [A130](joint-localization-agent130.md) §3. It does **not** solve arbitrary Fock supports or the original Bernstein question.


## Essential prior art: uniform Bombieri–Pila/Pila bounds already settle the *exponent* for polynomial graphs

**Novelties must be qualified.** The near-sharp degree exponent derived elementarily below is **not novel as an exponent theorem**. J. Pila, *Density of integer points on plane algebraic curves* (1996 manuscript; [Oxford PDF](https://people.maths.ox.ac.uk/pila/alcurves.pdf), accessed 14 December 2026), Theorem in §1, proves the following **uniform coefficient-independent** estimate: if \(\Gamma\subset\mathbb R^2\) is an absolutely irreducible algebraic plane curve of degree \(m\ge2\) and \(S\) is an axis-parallel square of side \(N\ge2\), then
\[
\#(\Gamma\cap S\cap\mathbb Z^2)
\le (3m)^{4m+8}N^{1/m}(\log N)^{2m+3}.
\tag{BP}
\]
The cited result improves the earlier Bombieri–Pila theorem; both are prior research, not outputs of this invocation. Its hypotheses explicitly permit real coefficients and make no coefficient-height dependence in the upper bound. The graph of any real polynomial \(G\) of exact degree \(m\), defined by \(Y-G(X)=0\), is absolutely irreducible over \(\mathbb C\), since the equation is degree one in \(Y\).

**Direct and precise application to translated polynomial supports.** Let \(Q\in\mathbb R[t]\), \(\deg Q=m\ge2\), and fix a **bounded** real parameter interval \(I\) of length \(L\). Let \(D=\kappa H>0\). For any lattice translate \(z_*=(\alpha,\beta)\), the exact lattice points \((Ht,HQ(t))\in z_*+\kappa^{-1}\mathbb Z^2\), \(t\in I\), correspond to integral points
\[
(X,Y)=(Dt-\kappa\alpha,\ DQ(t)-\kappa\beta)
\]
on the absolutely irreducible polynomial graph
\[
Y=DQ((X+\kappa\alpha)/D)-\kappa\beta.
\]
The first-coordinate range has length at most \(DL\); the second-coordinate range has length at most \(D\,\operatorname{osc}_I Q\), where \(\operatorname{osc}_I Q=\max_I Q-\min_I Q\). Translating by an **integer** vector moves these integral points into an axis-parallel square of side
\[
N=\max\{2,\ D L,\ D\,\operatorname{osc}_I Q\}
\]
(up to harmless endpoint rounding) without changing the polynomial's degree or absolute irreducibility. The (BP) bound gives, for **all real coefficients, all positive scales \(D\), every lattice translation, and arbitrary sample irregularity**,
\[
\boxed{\quad n\le(3m)^{4m+8}N^{1/m}(\log N)^{2m+3}.\quad}\tag{BP-graph}
\]
For a *fixed* polynomial and *fixed bounded interval*, \(N=O_Q(1+D)\), so \(n=O_{Q,m,L}(D^{1/m}(\log(2+D))^{2m+3})\). In the A12 regime \(n\asymp H^2\), \(D=\kappa H\), this already gives the **known** necessary exponent \(\kappa\ge H^{2m-1-o(1)}\) for every polynomial-graph construction, no integrality or rationality restriction on \(D\).

**Correct research classification.** The elementary unshifted exact packing, the all-real integer-node rationalization, the monic-polynomial exact mesh, the \(p\)-adic congruence refinements, the explicit **constant-factor** bound (Q7) for translated rational quadratics at integral \(D\), and the cubic translation criterion are **self-contained author-level companion results** of varying specificity, not an original solution to the global Gaussian Bernstein question. We do not claim their novelty relative to the full lattice-point literature without an independent specialist comparison. The broad upper exponent \(1/m+\varepsilon\) is unequivocally prior work by Bombieri–Pila/Pila, so (P7) is recorded solely as an *elementary special-case derivation*, not as a new exponent improvement. The entire polynomial family is already controlled; the live research problem is geometric extraction or a construction involving **nonalgebraic/unstructured Fock supports** for which (BP) cannot simply be invoked.


## Full all-real polynomial packing theorem once \(n\ge m+1\)

The rational-\(D\) hypothesis in (G3) can be removed entirely when the set has at least \(m+1\) distinct samples. The low-cardinality irrational example above shows this threshold is substantive.

**Theorem (all real \(D\), arbitrary sample locations).** Let \(Q\in\mathbb Q[t]\) have degree \(m\ge2\). Choose a positive integer \(C\) such that \(P=CQ=\sum_{j=0}^m c_jt^j\in\mathbb Z[t]\), with \(a=c_m\ne0\). For every real \(H,\kappa,L>0\), and every parameter interval \(I\) of length \(L\), the number \(n\) of distinct exact lattice points
\[
(Ht,HQ(t))\in\kappa^{-1}\mathbb Z^2,\qquad t\in I,
\]
satisfies
\[
\boxed{\quad n\le \max\{m,\ 1+L|a|(\kappa H)^{1/m}\}.\quad}\tag{A1}
\]
Equivalently, **whenever \(n\ge m+1\)**,
\[
\boxed{\quad \kappa\ge\frac{(n-1)^m}{|a|^mL^mH},\quad
\text{for all real }\kappa H>0,\text{ including irrational scales.}\quad}\tag{A2}
\]
No assumptions are made on sample spacing, equal intervals, perturbation of times, or factorization of \(D=\kappa H\). The curve itself must be exactly the fixed rational polynomial graph, not an arbitrary support.

**Proof.** The assertion is immediate for \(n\le m\). Suppose \(n\ge m+1\), put \(D=\kappa H>0\), and denote the sample parameters by \(t_i\). The first lattice coordinate gives \(b_i=Dt_i\in\mathbb Z\), all distinct; the second gives \(k_i=DQ(b_i/D)\in\mathbb Z\). Therefore the real polynomial
\[
G(X)=D P(X/D)=\sum_{j=0}^m c_jD^{1-j}X^j
\]
takes the integer values \(G(b_i)=Ck_i\) at at least \(m+1\) distinct **integer** arguments. The ordinary Lagrange interpolation formula, whose nodes and values are rational, reconstructs the whole degree-\(m\) polynomial with **rational coefficients**. Hence \(G\in\mathbb Q[X]\). In particular the leading coefficient \(a/D^{m-1}\in\mathbb Q\setminus\{0\}\), so
\[
D^{m-1}=U/V\in\mathbb Q_{>0},\qquad \gcd(U,V)=1.
\]
Notice that \(D\) itself may still be irrational, as in the pure monomial examples.

Fix a prime \(p\mid U\) with \(e=v_p(U)>0\), let \(r=v_p(a)\), and let \(v=v_p(b_i)\), with \(v=\infty\) for \(b_i=0\). For every nonzero coefficient \(c_j\), the **rational** coefficient \(g_j=c_jD^{1-j}\) of \(X^j\) in \(G\) obeys
\[
v_p(g_j)=v_p(c_j)-\frac{(j-1)e}{m-1}.
\tag{A3}
\]
Indeed raising \(g_j\) to the positive integer power \(m-1\) gives \(c_j^{m-1}(V/U)^{j-1}\), and rational \(p\)-valuations scale multiplicatively. Formula (A3) also holds when \(j=0\) (with \(g_0=c_0D\)); zero coefficients are simply absent.

Suppose \(v<\lceil e/m\rceil-r\), hence \(v<e/m-r<e/(m-1)-r\). The leading term \(g_m b_i^m\) has valuation
\[
v_p(g_m b_i^m)=r-e+mv<-(m-1)r\le0.
\]
Every lower nonzero term \(g_jb_i^j\), \(j<m\), has valuation at least
\[
jv-\frac{(j-1)e}{m-1}
= (r-e+mv)+ (m-j)\left(\frac e{m-1}-v\right)-r
>r-e+mv.
\]
Thus the leading term has strictly unique minimal (negative) \(p\)-valuation and cannot be cancelled by any other term. This contradicts \(G(b_i)=Ck_i\in\mathbb Z\). We conclude
\[
v_p(b_i)\ge\lceil e/m\rceil-r.
\]
For \(s(U)=\prod_{p^e\Vert U}p^{\lceil e/m\rceil}\), every integer \(b_i\) is therefore divisible by \(s(U)/\gcd(s(U),|a|)\). As \(s(U)\ge U^{1/m}\), any two distinct parameters obey
\[
|t_i-t_j|=\frac{|b_i-b_j|}{D}
\ge \frac{U^{1/m}}{|a|D}
=\frac{U^{-1/[m(m-1)]}V^{1/(m-1)}}{|a|}
\ge\frac1{|a|D^{1/m}},
\]
using \(V\ge V^{1/m}\). There can be at most \(1+L|a|D^{1/m}\) points in an interval of length \(L\), proving (A1) and (A2). \(\square\)

**Consequences.** This closes the arbitrary-sampling lattice-scale exponent for **all fixed rational polynomial graphs** and **all real positive reciprocal-lattice parameters**, with the only harmless threshold \(n\ge m+1\). If \(n\asymp H^2\), fixed \(m,L,Q\), then \(\kappa\gtrsim_{Q,m,L}H^{2m-1}\), exactly the degree exponent appearing in A12's constructions. The quadratic rational-irrational two-point example above proves that one cannot simply delete the \(n\ge m+1\) qualification. For monomial curves, the sharper constant-one all-real theorem (M1) also covers the small-cardinality cases.

The interpolation here is **ordinary rational polynomial interpolation of the integer sample data \(b_i\mapsto Ck_i\)**, not the Hilbert-valued Fock interpolation in A12/A130; the logical dependencies are separate.


## Stronger quadratic theorem: eliminate every prime-factor loss under translation

The factor \(m^{\omega(v)}\) in (P3) can be removed **completely for degree two**, using an exact two-ball \(p\)-adic classification around any known integer-valued point. This establishes the optimum *power exponent* for **all translated rational quadratic graph constructions at integral \(D=\kappa H\)**, not merely a bound with an \(o(1)\) loss.

**Theorem (uniform rational-quadratic integral-value packing).** Let
\[
G(X)=A X^2+B X+C\in\mathbb Q[X],
\quad A=u/v\ne0,\ \gcd(|u|,v)=1,\ v\in\mathbb Z_{>0}.
\]
In every real interval \(I\) of length \(K\), the number of integers \(b\in I\) satisfying \(G(b)\in\mathbb Z\) is at most
\[
\boxed{\quad N_G(I)\le2\left(\frac K{\sqrt v}+\sqrt v\right).\quad}\tag{Q2}
\]
The bound is **uniform in both lower coefficients** \(B,C\), including arbitrary rational denominators. In particular, it does not incur a \(2^{\omega(v)}\) factor, even if \(v\) has arbitrarily many prime factors.

**Proof, with explicit \(p\)-adic covering.** If the integral-value set is empty, the result is immediate. Otherwise select any integer \(b_0\) with \(G(b_0)\in\mathbb Z\), and write
\[
G(b_0+z)-G(b_0)=A z(z-\theta),\qquad
\theta=-2b_0-B/A\in\mathbb Q.
\tag{Q3}
\]
For every other integer-valued argument \(b\), put \(z=b-b_0\in\mathbb Z\). Let \(p^e\Vert v\). Since \(v_p(A)=-e\) and both function values are integers,
\[
v_p(z)+v_p(z-\theta)\ge e. \tag{Q4}
\]
Here \(v_p(0)=+\infty\), and all other valuations are ordinary integer-valued valuations on nonzero rationals. We show the admissible integers \(z\) occupy one or two residue classes modulo a suitable \(p^k\), with \(1\le k\le e\).

Put \(h=\lceil e/2\rceil\) and \(r=v_p(\theta)\in\mathbb Z\cup\{+\infty\}\).

- If \(r<0\), then for every integer \(z\), \(v_p(z-\theta)=r\), so (Q4) forces \(v_p(z)\ge e-r>e\). Hence all admissible \(z\) lie in the **one** class \(0\pmod{p^e}\).
- If \(r\ge h\), any \(z\) with \(v_p(z)<h\) has \(v_p(z-\theta)=v_p(z)\), hence \(2v_p(z)\le2(h-1)<e\), contradicting (Q4). Thus only the **one** class \(0\pmod{p^h}\) is possible.
- If \(0\le r<h\), a \(z\) with \(v_p(z)<r\) also violates (Q4). When \(v_p(z)>r\), the second factor has valuation \(r\), forcing \(v_p(z)\ge e-r\); when \(v_p(z)=r\), (Q4) forces \(v_p(z-\theta)\ge e-r\). Hence all admissible \(z\) lie in the **two** classes \(0\) and \(\theta\) modulo \(p^{e-r}\). Because \(r\ge0\), \(\theta\) defines an unambiguous residue class modulo that prime power.

Let \(c_p\in\{1,2\}\) be the number of covering classes selected in the relevant case, and \(k_p\) the exponent of their modulus. Always \(1\le k_p\le e\). We claim
\[
\frac{c_p}{p^{k_p}}
\le\begin{cases}
(2/\sqrt p)\,p^{-e/2},&p=2\text{ or }3,\\
p^{-e/2},&p\ge5.
\end{cases}
\tag{Q5}
\]
For the one-class cases, \(k_p\ge h\ge e/2\), so \(p^{-k_p}\le p^{-e/2}\). For the two-class case, \(k_p=e-r\) with integer \(r<h\). If \(e=2s\) is even then \(r\le s-1\), hence \(k_p\ge s+1=e/2+1\) and \(2p^{-k_p}\le(2/p)p^{-e/2}\le p^{-e/2}\) for all \(p\ge2\). If \(e=2s+1\) is odd then \(r\le s\), hence \(k_p\ge s+1=(e+1)/2\) and \(2p^{-k_p}\le(2/\sqrt p)p^{-e/2}\), which is at most \(p^{-e/2}\) for \(p\ge5\). This proves (Q5).

Apply the Chinese remainder theorem to all primes dividing \(v\). The complete integer-value set is contained in at most \(C_*=\prod_{p\mid v}c_p\) residue classes modulo \(M=\prod_{p\mid v}p^{k_p}\). Since \(k_p\le e_p\), we have \(M\le v\). Multiplying (Q5) prime by prime gives the **universal absolute constant**
\[
\frac{C_*}{M}
\le\frac{(2/\sqrt2)(2/\sqrt3)}{\sqrt v}
=\frac4{\sqrt{6v}}
<\frac2{\sqrt v}.
\tag{Q6}
\]
The factors for primes \(p=2,3\) may simply be omitted when those primes do not divide \(v\). Each residue class modulo \(M\) contains at most \(1+K/M\) integers in an interval length \(K\). Therefore
\[
N_G(I)\le C_*(1+K/M)
\le (2/\sqrt v)(M+K)
\le2(\sqrt v+K/\sqrt v),
\]
proving (Q2). \(\square\)

**Corollary (sharp translated *rational quadratic* power scale).** Let \(Q(t)=a t^2+b t+c\in\mathbb Q[t]\), \(a=A_0/B_0\ne0\) in lowest terms with \(B_0>0\). For any real \(H>0\), any positive **integer** \(D=\kappa H\), every real lattice translation \(z_*\in\mathbb R^2\), and any parameter interval length \(L\), the number of exact points \((Ht,HQ(t))\in z_*+\kappa^{-1}\mathbb Z^2\) satisfies
\[
\boxed{\quad
n\le2\big(\sqrt{B_0}+L\sqrt{|a|}\big)\sqrt D.
\quad}\tag{Q7}
\]
Indeed \(G(X)=D Q((X+\sigma)/D)-\tau\) has leading coefficient \(a/D\); its reduced denominator \(v\) divides \(B_0D\) and obeys \(v\ge D/|a|\). The integer sample abscissas span at most \(K=DL\), so (Q2) gives
\[
n\le2(DL/\sqrt v+\sqrt v)
\le2(L\sqrt{|a|D}+\sqrt{B_0D}).
\]
No condition is imposed on the two lattice translations, the polynomial's lower coefficients, or the sample gaps. The exponent \(D^{1/2}\) is **sharp**: the exact translated (or unshifted) quadratic grids constructed earlier have \(n\asymp_L\sqrt D\).

In the A130 quadratic Fock interpolation setting, \(n\asymp H^2\), \(R\asymp H\), \(D=\kappa H\in\mathbb Z\). Thus (Q7) forces
\[
\kappa=\frac DH\gtrsim_{Q,L} \frac{n^2}{H}\asymp H^3\asymp R^3
\]
for **every translated reciprocal lattice**, not merely the origin-anchored lattice. Accordingly, no arbitrary re-spacing or lattice translation of exact samples on a *fixed rational quadratic graph* can manufacture the A130 order-\(n\) obstruction at \(\kappa=o(R^3)\). This exactly closes the possible translated-quadratic loophole left by the prior Vandermonde \(D^{2/3}\) and general \(2^{\omega(D)}\) bounds, but **does not** exclude arbitrary nonlinear supports, approximate parabola samples, or prove the unrestricted original Bernstein theorem.

The explicit local proof above uses only the elementary valuation law \(v_p(x+y)=\min(v_p(x),v_p(y))\) when the two valuations differ and CRT; no deep p-adic integration theorem is invoked. Independent review of the local three-case partition and the global factor \(4/\sqrt6<2\) remains requested.


## Prime-adic interpolation: near-optimal packing for every translated lattice

The preceding Vandermonde bound can be strengthened sharply using the **denominator of the transformed leading coefficient**, with no assumptions on the lower coefficients or on lattice translation. This is the closest arbitrary-translation counterpart of the exact polynomial graph bound.

**Theorem (integer-valued polynomial prime-adic residue classes).** Let \(m\ge1\), let
\[
G(X)=A X^m+\sum_{j<m}g_jX^j\in\mathbb Q[X],\qquad
A=\frac uv,\quad u\in\mathbb Z\setminus\{0\},\ v\in\mathbb Z_{>0},\quad\gcd(|u|,v)=1.
\]
Let \(S=\{b\in\mathbb Z:G(b)\in\mathbb Z\}\). For the prime factorization \(v=\prod_{p}p^{e_p}\), put
\[
T_m(v)=\prod_{p\mid v}p^{\lceil e_p/m\rceil},
\qquad \omega(v)=\#\{p:p\mid v\}
\]
(and \(T_m(1)=1,\ \omega(1)=0\)). Then **all of \(S\)** is contained in at most \(m^{\omega(v)}\) residue classes modulo \(T_m(v)\). Therefore the number of such integers in any real interval of length \(K\) obeys
\[
\boxed{\quad\#(S\cap I)\le
m^{\omega(v)}\big(1+\lfloor K/T_m(v)\rfloor\big)
\le m^{\omega(v)}(1+K/v^{1/m}).\quad}\tag{P3}
\]
There are no restrictions on the rational lower coefficients \(g_j\) or on their denominators. In particular, if \(v=p^e\) is a prime power, at most **\(m\)** residue classes modulo \(p^{\lceil e/m\rceil}\) can contain integral values.

**Proof.** Fix \(p^e\Vert v\) and put \(k=\lceil e/m\rceil\), so \(m(k-1)<e\). Suppose, toward contradiction, that \(m+1\) integer arguments \(b_0,\dots,b_m\in S\) represent pairwise **distinct** residue classes modulo \(p^k\). Then for all \(i\ne j\),
\[
v_p(b_i-b_j)\le k-1.
\]
Ordinary Lagrange interpolation gives the leading coefficient as
\[
A=\sum_{i=0}^m
\frac{G(b_i)}{\prod_{j\ne i}(b_i-b_j)}.
\tag{P4}
\]
Every numerator \(G(b_i)\) is an integer; every denominator has \(p\)-valuation at most \(m(k-1)<e\). Each rational term in (P4) therefore has \(p\)-valuation strictly greater than \(-e\), and the sum has \(p\)-valuation strictly greater than \(-e\) by the elementary nonarchimedean triangle law. But \(v_p(A)=-e\) because \(u,v\) are coprime. Contradiction.

Thus the set \(S\) occupies at most \(m\) residue classes modulo each \(p^{\lceil e_p/m\rceil}\). The Chinese remainder theorem makes these moduli independent, so at most \(m^{\omega(v)}\) classes modulo their product \(T_m(v)\) can occur. Each class contributes at most \(1+\lfloor K/T_m(v)\rfloor\) points to a real interval length \(K\). Finally \(T_m(v)\ge v^{1/m}\) prime by prime, giving (P3). \(\square\)

**Translated real polynomial graph consequence.** Let \(Q(t)=a t^m+\cdots\in\mathbb R[t]\), \(a\ne0\), \(m\ge2\), and consider an interval of parameter length \(L\) and an **arbitrarily translated** reciprocal lattice. If there are at most \(m\) intersections, the conclusion is trivial. Otherwise rational integer-node interpolation forces the transformed polynomial
\[
G(X)=D Q((X+\sigma)/D)-\tau\in\mathbb Q[X],\qquad D=\kappa H>0,
\]
with leading coefficient \(A=a/D^{m-1}=u/v\in\mathbb Q\) in lowest terms. Its sample integer abscissas lie in an interval length \(K=DL\). The leading coefficient inequality \(|u|\ge1\) gives
\[
v\ge D^{m-1}/|a|.
\]
Applying (P3) yields the fully explicit **unrestricted-translation** estimate
\[
\boxed{\quad
n\le m+
m^{\omega(v)}\big(1+L|a|^{1/m}D^{1/m}\big),\qquad
v=\operatorname{denominator}\big(a/D^{m-1}\big).
\quad}\tag{P5}
\]
The initial \(m\) is needed only to cover the cases in which the rational-leading-coefficient interpolation has not been triggered; for \(n\ge m+1\), it can be dropped.

**Fixed rational polynomial / integral-scale near-sharp result.** If the fixed polynomial \(Q\in\mathbb Q[t]\) has rational nonzero leading coefficient \(a=A_0/B_0\) in lowest terms, and \(D=\kappa H\) is a positive **integer**, then \(v\) divides \(B_0D^{m-1}\), hence
\(\omega(v)\le\omega(B_0)+\omega(D)\). The resulting bound is
\[
\boxed{\quad n\le m^{\,\omega(B_0)+\omega(D)}
\big(1+L|a|^{1/m}D^{1/m}\big)\quad (n\ge m+1).\quad}\tag{P6}
\]
For every fixed \(m\) and every \(\varepsilon>0\), there is an **explicit finite constant** \(C_{m,\varepsilon}\) with
\[
m^{\omega(D)}\le C_{m,\varepsilon}D^\varepsilon\quad(D\ge1).
\]
Indeed choose an integer \(B\ge m^{1/\varepsilon}\). Each distinct prime \(p\ge B\) contributes \(m\le p^\varepsilon\); the finitely many smaller primes contribute at most \(m^{\pi(B)}\), where \(\pi(B)\) here simply counts the primes below \(B\). Thus one may take \(C_{m,\varepsilon}=m^{\pi(B)}\), with no use of the prime number theorem. Consequently
\[
\boxed{\quad n=O_{Q,m,L,\varepsilon}(D^{1/m+\varepsilon}),\qquad
D=\kappa H\in\mathbb Z_{>0},\quad\text{arbitrary lattice translations.}\quad}\tag{P7}
\]
For the quadratic \(n\asymp H^2\), \(D=\kappa H\), this proves a **near-cubic necessary lattice scale**
\(\kappa\ge H^{3-o(1)}\) in the sense that for every \(\delta>0\), all sufficiently large \(H\) forbid \(n\asymp H^2\) on a translated *fixed rational quadratic* graph with \(\kappa\le H^{3-\delta}\). For fixed rational degree \(m\), the analogous necessary scale is \(H^{2m-1-o(1)}\). This is a genuine enhancement over the unrestricted-real-coefficient Vandermonde exponent, and applies to *all* translated reciprocal lattices under the stated fixed-rational-polynomial and integral-\(D\) hypotheses.

**Sharp scope.** The factor \(m^{\omega(v)}\) remains; (P3) is a residue-class bound, not a proof of a constant-factor sharp \(v^{1/m}\) bound for arbitrary rational polynomials. If \(D\) is an arbitrary irrational real scale and the rationalized leading denominator \(v\) has uncontrolled prime factorization, (P5) remains valid but does **not** by itself imply \(D^{1/m+\varepsilon}\). Removing or improving the arithmetic factor in full generality is a separate natural next step. These results concern exact points on a fixed polynomial graph, not near-curve arbitrary Fock supports, and do not resolve the original Bernstein inequality.


## Uniform Vandermonde packing bound for **all** real polynomial graphs and lattice translations

A separate elementary determinant estimate makes no rational-coefficient, congruence, or non-translation assumption. It gives a quantitative fallback whenever the exact arithmetic classification does not apply.

**Theorem (integer Vandermonde bound).** Let \(m\ge2\), let \(Q(t)=a t^m+\cdots\in\mathbb R[t]\) with \(a\ne0\), and let \(H,\kappa,L>0\). For any translated reciprocal lattice \(z_*+\kappa^{-1}\mathbb Z^2\), and any parameter interval \(I\) of length \(L\), the number \(n\) of distinct intersections with the graph \((Ht,HQ(t))\), \(t\in I\), satisfies
\[
\boxed{\quad
n\le m + mL\,|a|^{\,2/[m(m+1)]}
(\kappa H)^{\,1-2(m-1)/[m(m+1)]}.
\quad}\tag{V1}
\]
For \(m=2\) and \(m=3\), the exponent on \(\kappa H\) is exactly \(2/3\). The theorem is uniform in **all lower coefficients and both lattice translations**; it holds with an arbitrary real leading coefficient, without asking whether the polynomial has any rationalizing scale.

**Proof.** Write \(D=\kappa H>0\) and \(z_*=(\alpha,\beta)\). If \(n\le m\), there is nothing to prove. Otherwise order the sample parameters \(t_1<\cdots<t_n\), and define distinct integer abscissas
\[
b_i=\kappa(Ht_i-\alpha)=Dt_i-\kappa\alpha\in\mathbb Z.
\]
Their span satisfies \(b_n-b_1\le DL\). For the \(n-m\) overlapping blocks \((b_j,b_{j+1},\dots,b_{j+m})\), the sum of their spans \(\sum_{j=1}^{n-m}(b_{j+m}-b_j)\) counts each adjacent gap at most \(m\) times, hence is at most \(mDL\). Some block therefore has span
\[
0<S=b_{j+m}-b_j\le\frac{mDL}{n-m}.
\]

Put \(\sigma=\kappa\alpha\), \(\tau=\kappa\beta\), and define
\[
G(X)=D Q((X+\sigma)/D)-\tau.
\]
Its leading coefficient is exactly \(A=a/D^{m-1}\), and it takes **integer** values \(Y_i=G(b_i)=\kappa(HQ(t_i)-\beta)\) at the \(m+1\) distinct integer nodes in our block. The ordinary Vandermonde determinant formula says
\[
A=\frac{\det\left[
\begin{array}{ccccc}
1&b_j&\cdots&b_j^{m-1}&Y_j\\
\vdots&\vdots&&\vdots&\vdots\\
1&b_{j+m}&\cdots&b_{j+m}^{m-1}&Y_{j+m}
\end{array}\right]}
{\prod_{0\le r<s\le m}(b_{j+s}-b_{j+r})}.
\tag{V2}
\]
Both determinants in (V2) are **integers**, and the numerator is nonzero because \(A\ne0\). If \(q=m(m+1)/2\) is the number of Vandermonde factors, every factor in the denominator is at most \(S\). Thus
\[
\frac{|a|}{D^{m-1}}=|A|
\ge\frac1{\prod_{r<s}(b_{j+s}-b_{j+r})}
\ge S^{-q}.
\]
Combining with the upper bound for \(S\) gives
\[
\left(\frac{D^{m-1}}{|a|}\right)^{1/q}
\le\frac{mDL}{n-m},
\]
which rearranges to (V1). \(\square\)

**Exact interpretation.** For quadratic or cubic graphs, \(n\le m+ mL|a|^{1/q}D^{2/3}\) for **every** translated lattice, even with arbitrary irrational coefficients. This is weaker than the sharp \(D^{1/m}\) monomial and fixed-rational-polynomial bounds. In particular it does not exclude hypothetical improved translated-lattice quadratic packing between \(D^{1/2}\) and \(D^{2/3}\); it closes the naive possibility of order-\(D\) many points. It also explicitly avoids extrapolating the unshifted coefficient-rationality obstruction to translated lattices.


## Arbitrarily translated lattices: sharp cubic dichotomy

Unlike the preceding unshifted-lattice theorem, Fock spans may naturally live in a **translated** reciprocal lattice \(z_*+\kappa^{-1}\mathbb Z^2\). For quadratic polynomial graphs, allowing translation destroys the almost-everywhere rigidity phenomenon; for cubics, there is an exact scalar invariant and a sharp dichotomy.

**Theorem (full translated-lattice cubic classification).** Let \(Q(t)=a t^3+b t^2+c t+d\in\mathbb R[t]\), \(a\ne0\), and define its depressed linear coefficient
\[
\boxed{p=c-\frac{b^2}{3a}.}\tag{C1}
\]
The following are equivalent:

1. \(p\in\mathbb Q\).
2. There exist \(H,\kappa>0\), a real translation \(z_*\in\mathbb R^2\), and **at least four** distinct points of the graph \(\{(Ht,HQ(t)):t\in\mathbb R\}\) contained in \(z_*+\kappa^{-1}\mathbb Z^2\).
3. There exist **arbitrarily large** finite subsets of that graph lying in suitable translated reciprocal lattices (allowing \(H,\kappa,z_*\) to vary).

Indeed, if \(p\notin\mathbb Q\), the graph meets **every translated reciprocal lattice at every positive \(H,\kappa\) in at most three points**. If \(p\in\mathbb Q\), then for every fixed \(H>0\) and fixed parameter interval \(I\) containing the cubic's stationary-depression center \(t_0=-b/(3a)\) in its interior, one can construct exact translated-lattice subsets with unbounded cardinality, at reciprocal lattice parameter \(\kappa\asymp_{Q,I}n^3/H\).

**Necessity, including arbitrary translations.** Suppose four distinct samples lie in \(z_*+\kappa^{-1}\mathbb Z^2\), with \(z_*=(\alpha,\beta)\). Set \(D=\kappa H>0\), \(\sigma=\kappa\alpha\), \(\tau=\kappa\beta\). Each sample has an integer first-coordinate label \(X_i=D t_i-\sigma\) and an integer second-coordinate label \(Y_i=DQ(t_i)-\tau\). Thus
\[
G(X)=D Q((X+\sigma)/D)-\tau
\]
takes integer values at four distinct integers \(X_i\). Rational Lagrange interpolation gives \(G\in\mathbb Q[X]\). Its cubic, quadratic, and linear coefficients are
\[
A=\frac a{D^2},\qquad
B=\frac bD+\frac{3a\sigma}{D^2},\qquad
C=c+\frac{2b\sigma}D+\frac{3a\sigma^2}{D^2}.
\]
An exact cancellation gives
\[
C-\frac{B^2}{3A}=c-\frac{b^2}{3a}=p.
\]
The left side is rational because \(A,B,C\in\mathbb Q\) and \(A\ne0\), so \(p\in\mathbb Q\). This proves the impossibility and (2) \(\Rightarrow\) (1).

**Constructive sufficiency and sharp density exponent.** Complete the cubic:
\[
t_0=-\frac b{3a},\qquad Q(t_0+u)=a u^3+p u+q
\]
for some real \(q\). Let \(s=\sqrt{|a|}\), \(\varepsilon=\operatorname{sgn}(a)\in\{\pm1\}\). If \(p\in\mathbb Q\), choose arbitrarily large positive integers \(N\) for which \(pN^2\in\mathbb Z\) (e.g. all multiples of the denominator of \(p\)). Put
\[
D=sN^3,\quad\kappa=D/H,\quad
t_j=t_0+\frac{j}{sN},\quad
z_*=(Ht_0,Hq).
\]
Then the first scaled difference satisfies
\[
\kappa(Ht_j-Ht_0)=D(t_j-t_0)=N^2j\in\mathbb Z,
\]
while the second satisfies
\[
\kappa(HQ(t_j)-Hq)
=D\left(a\frac{j^3}{s^3N^3}
       +p\frac{j}{sN}\right)
=\varepsilon j^3+pN^2j\in\mathbb Z.
\]
Therefore every such sample lies in the single translated reciprocal lattice \(z_*+\kappa^{-1}\mathbb Z^2\), for all integers \(j\). On any fixed interval \(I\) containing \(t_0\) in its interior, this gives \(n\asymp_{Q,I}N\to\infty\), and \(\kappa=sN^3/H\asymp_{Q,I}n^3/H\). This proves (1) \(\Rightarrow\) (3) and (3) \(\Rightarrow\) (2). \(\square\)

**Quadratic contrast.** For *every* real quadratic \(Q(t)=a t^2+b t+c\) with \(a\ne0\), writing \(Q(t_0+u)=a u^2+q\) at \(t_0=-b/(2a)\) and taking
\[
s=|a|,\quad D=sN^2,\quad t_j=t_0+\frac{j}{sN},\quad
\kappa=D/H,\quad z_*=(Ht_0,Hq)
\]
gives scaled first difference \(Nj\) and scaled second difference \(\operatorname{sgn}(a)j^2\), both integers. Consequently **every real quadratic graph** contains arbitrarily many lattice points when reciprocal-lattice translations are allowed. The unshifted generic-scarcity theorem below is deliberately not stated for translated lattices.

**Higher-degree generic translated rigidity.** For any fixed \(m\ge3\), if a real degree-\(m\) graph contains \(m+1\) lattice samples in some translated reciprocal lattice, rational interpolation forces
\[
D Q((X+\sigma)/D)-\tau\in\mathbb Q[X]
\]
for some \(D>0,\sigma,\tau\in\mathbb R\). Hence its coefficient vector belongs to the countable union, over rational degree-\(m\) polynomials \(G\), of the \(3\)-parameter families
\[
Q(t)=D^{-1}\big(G(Dt-\sigma)+\tau\big),
\qquad D>0,\ \sigma,\tau\in\mathbb R.
\tag{C2}
\]
These are smooth images of subsets of \(\mathbb R^3\) in \(\mathbb R^{m+1}\), thus have Hausdorff dimension at most \(3\) and \((m+1)\)-dimensional Lebesgue measure zero whenever \(m\ge3\). Therefore for **almost every fixed real polynomial of degree \(m\ge3\)**, *every translated reciprocal lattice at every positive scale* intersects its entire graph in at most \(m\) points. The cubic criterion (C1) makes this generic statement explicit and sharp in the first nontrivial degree.

These arithmetic results do **not** by themselves provide a density-sensitive bound for arbitrary Gaussian Fock spans. They identify precisely how lattice translation weakens naive fixed-curve arithmetic barriers and what invariants survive.

## Real-coefficient rationalization rigidity and generic scarcity

The integer-node interpolation mechanism yields a separate **arbitrary-density rigidity theorem**, even when the polynomial coefficients are real rather than rational.

**Theorem (exact rationalization necessity).** Fix \(m\ge2\) and an arbitrary real polynomial \(Q(t)=\sum_{j=0}^m c_jt^j\), with \(c_m\ne0\). If its graph \((Ht,HQ(t))\), \(H>0\), contains \(m+1\) distinct points of any reciprocal lattice \(\kappa^{-1}\mathbb Z^2\), then for \(D=\kappa H>0\),
\[
\boxed{D\,Q(X/D)=\sum_{j=0}^m c_jD^{1-j}X^j\in\mathbb Q[X].}\tag{R1}
\]
Conversely, if **no** \(D>0\) rationalizes the coefficients in (R1), then the graph contains **at most \(m\) reciprocal-lattice points globally, for every \(H,\kappa>0\)**. This bound is independent of the parameter interval and of the density.

**Proof.** As in the preceding all-real packing theorem, any sample gives an integer abscissa \(b_i=Dt_i\) and integer ordinate \(k_i=DQ(t_i)\). The real polynomial \(D Q(X/D)\) takes the integer values \(k_i\) at \(m+1\) distinct integer \(b_i\)'s; the rational Lagrange interpolation polynomial through these data has degree at most \(m\), so it coincides identically. Thus every coefficient \(c_jD^{1-j}\) is rational. The contrapositive is immediate. \(\square\)

**Explicit coefficient invariants.** If the coefficient \(c_1\) is irrational, then \(m+1\) points are impossible because its rescaling exponent is zero: \(c_1D^0=c_1\in\mathbb Q\) would be necessary. If \(c_0c_m\ne0\), then
\[
c_mc_0^{m-1}=(c_mD^{1-m})(c_0D)^{m-1}\in\mathbb Q
\tag{R2}
\]
is necessary. If \(2\le j<m\) and \(c_jc_m\ne0\), then
\[
\frac{c_j^{m-1}}{c_m^{j-1}}
=\frac{(c_jD^{1-j})^{m-1}}{(c_mD^{1-m})^{j-1}}
\in\mathbb Q
\tag{R3}
\]
is necessary. Failure of **any one** of these explicit rational invariants certifies a uniform global bound of \(m\) lattice points. For example, \(Q(t)=t^2+\sqrt2\,t\) contains at most two such points in **every** reciprocal lattice; so does \(Q(t)=\sqrt2+t^2\), since \(c_2c_0=\sqrt2\notin\mathbb Q\).

**Genericity theorem.** In coefficient space \(\mathbb R^{m+1}\) (restricted to \(c_m\ne0\)), the set of polynomials which admit \(m+1\) exact reciprocal-lattice points *at any positive \(H,\kappa\)* is contained in the countable union
\[
\bigcup_{\substack{q_0,\dots,q_m\in\mathbb Q\\q_m\ne0}}
\left\{(q_0D^{-1},q_1,q_2D,\ldots,q_mD^{m-1}):D>0\right\}.
\tag{R4}
\]
Each inner set is a \(C^1\) one-dimensional curve in \(\mathbb R^{m+1}\), hence has \((m+1)\)-dimensional Lebesgue measure zero and Hausdorff dimension at most one. Countable union preserves both properties (dimension at most one). Thus, for Lebesgue-almost every fixed real polynomial of degree \(m\ge2\), **every** reciprocal lattice intersects its graph in at most \(m\) points, simultaneously over all scales and shifts \(H,\kappa>0\).

These statements concern *exact* lattice points on a fixed real polynomial graph; nearby points, arbitrary nonlinear analytic curves, and general Fock supports are outside their scope. No original-question count or independent-verification promotion follows.

## Main theorem: all monomial degrees, all sampling patterns

Fix an integer \(m\ge2\), real \(H,\kappa,L>0\), and any real interval \(I\) of length \(L\). The monomial curve
\[
\mathcal C_m(I)=\{(Ht,Ht^m):t\in I\}
\]
satisfies
\[
\boxed{\quad\#\big(\mathcal C_m(I)\cap\kappa^{-1}\mathbb Z^2\big)
\le 1+L(\kappa H)^{1/m}.\quad}\tag{M1}
\]
In particular, \(n\ge2\) distinct such points necessarily have
\[
\boxed{\quad\kappa\ge\frac{(n-1)^m}{L^m H}.\quad}\tag{M2}
\]
These conclusions hold even when \(\kappa H\) is a noninteger positive real. If \(K=(n-1)/L\) is an integer, the equally spaced points \(t_j=j/K\) on \(I=[0,L]\), with \(\kappa=K^m/H\), attain (M2) **exactly**: \(\kappa Ht_j=K^{m-1}j\in\mathbb Z\) and \(\kappa Ht_j^m=j^m\in\mathbb Z\).

**Complete proof (including arbitrary positive real \(D=\kappa H\)).** If there are at most one lattice point, the claim is immediate. Otherwise at least one of the distinct parameters has \(t\ne0\). Its first coordinate gives \(b=Dt\in\mathbb Z\setminus\{0\}\); its second coordinate gives \(k=b^m/D^{m-1}\in\mathbb Z_{>0}\) when \(b^m>0\), or a nonzero signed integer otherwise. In either case
\[
D^{m-1}=\frac{b^m}{k}\in\mathbb Q_{>0}.
\]
Write \(D^{m-1}=P/Q\) in lowest terms, with \(P,Q\) positive integers. The second lattice condition for **every** admissible integer \(b\) becomes
\[
\frac{b^m Q}{P}\in\mathbb Z,
\]
so \(P\mid b^m\). Define the exact positive integer
\[
s_m(P)=\prod_{p^e\Vert P}p^{\lceil e/m\rceil}\ge P^{1/m}.
\]
Thus all admissible \(b\)'s are multiples of \(s_m(P)\). Any two distinct sample parameters \(t=b/D\) are separated by at least
\[
\frac{s_m(P)}D
\ge \frac{P^{1/m}}{(P/Q)^{1/(m-1)}}
=P^{-1/[m(m-1)]}Q^{1/(m-1)}
\ge(P/Q)^{-1/[m(m-1)]}
=D^{-1/m},
\]
where the second inequality uses \(Q\ge1\). Hence any interval of length \(L\) contains at most \(1+LD^{1/m}\) such parameters, establishing (M1)–(M2) for *all real* \(D>0\), including irrational \(D\). The displayed equally spaced construction with \(D=K^m\) attains the bound. \(\square\)

The key subtlety is that \(D^{m-1}\), **not necessarily \(D\)**, is rational for \(m>2\). The exponent of the prime-divisibility condition is correspondingly \(P\mid b^m\), not \(P^{m-1}\mid b^m\). Confusing these powers would give a false rationality assertion; the argument above avoids it.

For the literal A12 monomial family, \(L=1/16\), \(n=16H^2\), \(H\) integral and \(D=\kappa H\) integral, the necessary \(\kappa\ge16^m(n-1)^m/H\) matches the published \(\kappa_{\rm A12}=16^m n^m/H\) within \((n/(n-1))^m\). Thus the *entire construction family* is asymptotically lattice-scale optimal among arbitrary, possibly irregular, samples **on the exact same monomial arc**. It is not merely optimal among equal-gap samples.

## Monic integer polynomial graphs: exact same lattice mesh

The monomial packing phenomenon persists under **every integer lower-order perturbation**, with an exact—not asymptotic—congruence classification.

**Theorem (integer reciprocal scale).** Let \(m\ge2\), let
\(P(t)=t^m+c_{m-1}t^{m-1}+\cdots+c_0\in\mathbb Z[t]\)
be monic, and let \(D=\kappa H\) be a positive **integer**. For an integer \(b\), the point
\[
(Hb/D,\ H P(b/D))
\]
belongs to \(\kappa^{-1}\mathbb Z^2\) if and only if
\[
\boxed{D^{m-1}\mid b^m.}\tag{P1}
\]
Equivalently, the admissible parameters form exactly the monomial mesh
\[
t\in\frac{s_m(D)}D\mathbb Z,\qquad
s_m(D)=\prod_{p^e\Vert D}p^{\lceil e(m-1)/m\rceil}.
\tag{P2}
\]
Consequently every interval of length \(L\) contains at most \(1+LD^{1/m}\) such points, and \(n\) distinct samples force \(\kappa\ge(n-1)^m/(L^mH)\). There is **no** dependence on the lower coefficients \(c_j\). The exact occupancy cardinality for any specified interval is given by counting this mesh inside the interval.

**Proof.** The first lattice coordinate is \(b\in\mathbb Z\). The second requires \(D P(b/D)\in\mathbb Z\), equivalently
\[
D^{m-1}\mid F_D(b):=\sum_{j=0}^{m} c_j b^j D^{m-j},
\qquad c_m=1.
\]
Fix a prime \(p\mid D\) and put \(e=v_p(D)\), \(v=v_p(b)\), with \(v=\infty\) for \(b=0\). If \(v<e\), the leading term \(b^m\) has valuation \(mv\), while every lower-degree term has valuation at least
\[
jv+(m-j)e=mv+(m-j)(e-v)>mv\quad(j<m).
\]
Thus **no p-adic cancellation is possible** and \(v_p(F_D(b))=mv\). If \(v\ge e\), all terms are divisible by \(p^{(m-1)e}\). Therefore \(p^{(m-1)e}\mid F_D(b)\) implies \(mv\ge(m-1)e\).

Conversely, if \(mv\ge(m-1)e\), then for every \(0\le j\le m\),
\[
jv+(m-j)e
\ge \frac{j(m-1)e}{m}+(m-j)e
=me-\frac{je}{m}\ge(m-1)e,
\]
so all terms are divisible by \(p^{(m-1)e}\). The equivalence (P1) follows prime by prime, giving (P2). Finally \(s_m(D)\ge D^{(m-1)/m}\), whence the parameter mesh is at least \(D^{-1/m}\) apart. \(\square\)

**Application to A12:** all *monic integer-polynomial* versions of the degree-\(m\) analytic-curve obstruction are optimal in lattice scale (up to the endpoint \((n/(n-1))^m\) factor) **against arbitrary sampling on that same polynomial graph**, not merely equal-step sampling. The exact mesh theorem requires a unit leading coefficient (or one coprime to \(D\)); the all-real packing theorem (A1) above covers arbitrary fixed rational polynomials at cardinalities \(n\ge m+1\), with a leading-coefficient constant loss.

## Arbitrary fixed integer polynomial: universal degree exponent

For a fixed **non-monic** integer polynomial \(P(t)=a t^m+\sum_{j<m}c_jt^j\), \(m\ge2\), \(a\in\mathbb Z\setminus\{0\}\), there is an arbitrary-sampling packing theorem whenever \(D=\kappa H\) is a positive integer.

**Theorem.** With \(s_m(D)=\prod_{p^e\Vert D}p^{\lceil e(m-1)/m\rceil}\), put
\[
s_{m,a}(D)=s_m(D)/\gcd(s_m(D),|a|).
\]
Every integer \(b\) for which \(D P(b/D)\in\mathbb Z\) satisfies \(s_{m,a}(D)\mid b\). In particular, for any parameter interval of length \(L\),
\[
\boxed{\#\{(Ht,HP(t)):t\in I\}\cap\kappa^{-1}\mathbb Z^2
\le1+L|a|(\kappa H)^{1/m}.}\tag{G1}
\]
Thus \(n\ge2\) distinct samples force \(\kappa\ge(n-1)^m/(|a|^mL^mH)\), retaining the optimal exponent \(H^{2m-1}\) for \(n\asymp H^2\) and fixed \(a,L\), without prescribing any sampling gaps.

**Proof.** For \(p^e\Vert D\), set \(r=v_p(a)\), \(v=v_p(b)\). The second lattice coordinate requires
\(p^{(m-1)e}\mid F_D(b)=\sum_{j=0}^mc_jb^jD^{m-j}\), \(c_m=a\).
If \(v<\lceil(m-1)e/m\rceil-r\), then \(v<(m-1)e/m-r<e-r\). The leading term \(ab^m\) has valuation \(r+mv\), while every lower term has valuation at least
\(jv+(m-j)e\ge mv+(e-v)>mv+r\). Hence there can be no cancellation and
\[
v_p(F_D(b))=r+mv<(m-1)e-(m-1)r\le(m-1)e,
\]
contradiction. Thus \(v\ge\lceil(m-1)e/m\rceil-r\) for every \(p\mid D\) (and \(b=0\) is automatic). This implies \(s_{m,a}(D)\mid b\). Consequently distinct parameters are separated by at least \(s_{m,a}(D)/D\ge1/(|a|D^{1/m})\), proving (G1). \(\square\)

For \(a=\pm1\), the stronger exact equivalence (P1) applies; for \(|a|>1\), (G1) is a necessary bound, not an exact classification. The leading coefficient \(a\) is fixed independently of \(n,H,D\), so its constant loss does not change the degree exponent. Clearing denominators gives a fixed integer polynomial. The all-real theorem (A1) above removes the integral-scale condition when at least \(m+1\) distinct lattice samples exist.

## Unit-leading-coefficient-at-the-scale refinement

The monic hypothesis in the exact mesh equivalence (P1) can be relaxed: if \(P\in\mathbb Z[t]\) has leading coefficient \(a\ne0\) and \(\gcd(a,D)=1\), then for every integer \(b\),
\[
D P(b/D)\in\mathbb Z
\quad\Longleftrightarrow\quad
D^{m-1}\mid b^m.
\]
At each prime \(p\mid D\) the leading term \(ab^m\) remains a \(p\)-adic unit multiple of \(b^m\), and the unique-minimum argument in the proof of (P1) is unchanged. The converse follows because every term has sufficiently large valuation whenever \(D^{m-1}\mid b^m\), regardless of coefficients. Thus the literal monomial mesh is exact whenever the leading coefficient is **coprime to the reciprocal lattice parameter \(D\)**. In particular, lower-degree integer perturbations cannot create any additional lattice samples at such scales.

## Arbitrary **rational** reciprocal scale for polynomial graphs

The degree-\(m\) necessary packing bound (G1) holds more generally for **all positive rational** \(D=\kappa H=U/V\), not only integral \(D\). Let \(P\in\mathbb Z[t]\) have leading coefficient \(a\ne0\), with \(\gcd(U,V)=1\). If \(b=Dt\in\mathbb Z\) and \(D P(b/D)\in\mathbb Z\), then
\[
\boxed{\quad \frac{s_m(U)}{\gcd(s_m(U),|a|)}\mid b,\qquad
\#\{\text{such points on interval length }L\}
\le1+L|a|D^{1/m}.\quad}\tag{G3}
\]
Here \(s_m(U)=\prod_{p^e\Vert U}p^{\lceil e(m-1)/m\rceil}\).

**Proof.** Fix a prime \(p\mid U\). With \(e=v_p(U)\), \(r=v_p(a)\), \(v=v_p(b)\), and \(p\nmid V\), the \(j\)-th term of
\[
D P(b/D)=\sum_{j=0}^m c_jb^jD^{1-j}
\]
has \(p\)-valuation at least \(jv-(j-1)e\), except its leading term has valuation exactly \(r+mv-(m-1)e\). If
\(v<\lceil(m-1)e/m\rceil-r\), then \(v<e-r\), and every lower term has strictly larger valuation than the leading one, since the valuation difference is at least \((m-j)(e-v)-r>0\). The leading valuation is negative, so the sum cannot be integral. Thus \(v\ge\lceil(m-1)e/m\rceil-r\), establishing the divisor claim. The parameter spacing is at least
\[
\frac{V s_m(U)}{U\gcd(s_m(U),|a|)}
\ge\frac{V}{|a| U^{1/m}}\ge\frac1{|a|D^{1/m}},
\]
using \(V\ge V^{1/m}\). This proves (G3). \(\square\)

The **rationality restriction matters for the unqualified small-cardinality form of the bound on nonmonomial curves**. For a concrete counterexample to the same constant-one inequality at arbitrary *irrational* \(D\), take \(Q(t)=t^2+1\), \(D=3+2\sqrt2>4\), \(H=1\), \(\kappa=D\), and \(t_\pm=\pm1/D\). Both \((t_\pm,Q(t_\pm))\) belong to \(D^{-1}\mathbb Z^2\), because \(Dt_\pm=\pm1\) and \(D Q(t_\pm)=D+D^{-1}=6\). They lie in an interval of length \(L=2/D\), yet
\[
2>1+\frac2{\sqrt D}=1+L\sqrt D.
\]
Thus (G3)'s *unqualified small-cardinality inequality* fails at irrational \(D\). The all-real theorem (A1) resolves this by incorporating the exceptional range \(n\le m\); it remains valid at all larger cardinalities.

## Rational polynomial corollary for rational \(\kappa H\)

The preceding integer-coefficient theorem and its rational-scale extension (G3) cover **every fixed rational polynomial** whenever \(D=\kappa H>0\) is rational. If \(Q\in\mathbb Q[t]\) has degree \(m\ge2\), select any positive integer \(C\) clearing its denominators and write \(P=CQ\in\mathbb Z[t]\), with integer leading coefficient \(a\ne0\). For any lattice point \((Ht,HQ(t))\), setting \(b=Dt\in\mathbb Z\) gives \(D Q(b/D)\in\mathbb Z\), hence \(D P(b/D)=C D Q(b/D)\in\mathbb Z\). The necessary rational-scale divisor and packing bound (G3) therefore apply:
\[
\boxed{\quad\#\{(Ht,HQ(t)):t\in I\}\cap\kappa^{-1}\mathbb Z^2
\le1+L|a|(\kappa H)^{1/m},\quad
\kappa H\in\mathbb Q_{>0}.}\tag{Q1}
\]
Thus **all rational polynomial curves of any fixed degree**, including the rational rescalings in A12's degree-sensitive construction, retain the degree-\(m\) reciprocal-lattice lower exponent against **every** (not necessarily equally spaced) exact lattice-point selection on the same polynomial graph. The coefficient clearing affects only the explicit constant \(|a|\); when \(C\) is chosen least, this is a fixed property of \(Q\), not of \(n\) or \(H\). For irrational \(D\), the preceding **all-real theorem (A1)** supersedes this restricted rational-scale bound whenever there are at least \(m+1\) points. The explicit two-point irrational quadratic example shows that the unqualified constant-one inequality can fail below that threshold. No bound is claimed for points merely *near* the graph.


## Exact packing theorem

Let \(H,\kappa,L>0\), and let \(I\subset\mathbb R\) be any interval of length \(L\). Consider
\[
\mathcal P_{H,\kappa}(I)
=\{(Ht,Ht^2): t\in I\}\cap\kappa^{-1}\mathbb Z^2.
\]
Then \(\mathcal P_{H,\kappa}(I)\) is finite and
\[
\boxed{\quad\#\mathcal P_{H,\kappa}(I)\le
1+L\sqrt{\kappa H}.\quad}\tag{1}
\]
Consequently, \(n\ge2\) distinct reciprocal-lattice points on this arc force
\[
\boxed{\quad\kappa\ge\frac{(n-1)^2}{L^2H}.\quad}\tag{2}
\]
The assertions hold for arbitrary **real** positive \(H,\kappa\), not only integral reciprocal-lattice parameters.

When \(D=\kappa H\) is a positive integer with prime factorization \(D=\prod_p p^{e_p}\), the exact mesh of all admissible real parameters is
\[
t\in\frac{s(D)}{D}\mathbb Z,\qquad
s(D)=\prod_p p^{\lceil e_p/2\rceil}.
\tag{3}
\]
The number in a half-open interval of length \(L\) is therefore at most
\(\lceil LD/s(D)\rceil\), while for a closed interval the maximum over its translation is \(\lfloor LD/s(D)\rfloor+1\). The coarser universal bound (1) follows from \(s(D)\ge\sqrt D\).

## Proof including nonintegral lattice scale

Suppose first that \(\mathcal P_{H,\kappa}(I)\) contains at least two points; otherwise (1) is immediate. Write \(D=\kappa H>0\). The first coordinate condition is
\[
m=Dt=\kappa(Ht)\in\mathbb Z.
\]
The second coordinate condition is
\[
\kappa Ht^2=\frac{m^2}{D}\in\mathbb Z.
\]
Since two parameters are distinct, at least one of their integers \(m\) is nonzero. Hence \(D=m^2/k\in\mathbb Q_{>0}\) for some positive integer \(k\). Reduce \(D=P/Q\) with coprime positive integers \(P,Q\).

The two lattice conditions now read \(m\in\mathbb Z\) and
\[
\frac{Qm^2}{P}\in\mathbb Z.
\]
Coprimality implies \(P\mid m^2\). Writing \(P=\prod_p p^{e_p}\), this is equivalent, prime by prime, to \(p^{\lceil e_p/2\rceil}\mid m\). Thus every admissible \(m\) is a multiple of
\[
s(P)=\prod_p p^{\lceil e_p/2\rceil}.
\]
It follows that any two distinct admissible parameters differ in absolute value by at least
\[
\frac{s(P)}{D}=\frac{Qs(P)}P
\ge\frac Q{\sqrt P}
\ge\frac1{\sqrt{P/Q}}=\frac1{\sqrt D},
\]
where the first inequality is \(s(P)\ge\sqrt P\) and the second uses \(Q\ge1\). An interval of length \(L\) cannot contain more than \(1+L\sqrt D\) points spaced by at least \(1/\sqrt D\), establishing (1) and (2). The same divisibility computation with \(Q=1\) gives the exact mesh (3). \(\square\)

## Matching sharpness and the A130 obstruction

For a fixed \(H>0\), integer \(N\ge2\), and interval \([0,L]\), take
\[
t_j=\frac{Lj}{N-1},\quad 0\le j<N,\qquad
\kappa=\frac{(N-1)^2}{L^2H},
\]
**provided \(1/L\) is a positive integer**. Then
\[
\kappa Ht_j=\frac{N-1}{L}j\in\mathbb Z,
\qquad
\kappa Ht_j^2=j^2\in\mathbb Z,
\]
and (2) is attained **with equality**. (The first integrality uses \(1/L\in\mathbb Z\); the second is exact without that condition.) Thus the exponent and the numerical lower bound are sharp for, in particular, \(L=1/16\).

For A130's original \(n=16H^2\), \(t_j=j/(16n)\) and \(L=1/16\), the lower bound is
\[
\kappa\ge\frac{256(n-1)^2}{H}.
\]
The original choice
\[
\kappa_{\rm A130}=\frac{256n^2}{H}=65536H^3
\]
is within the factor \((n/(n-1))^2\to1\) of this exact optimum **among all choices of \(n\) distinct lattice points on the same parabolic arc**, including highly irregular sampling. Its equally spaced grid is therefore not a source of avoidable polynomial-scale density loss.

One may instead choose \(t_j=j/(16(n-1))\), \(0\le j<n\), and \(\kappa=256(n-1)^2/H\), attaining (2) exactly. These nodes remain in \([0,1/16]\), so the analytic interpolation estimates in A130 that use only \(|t_j|\le1/16\) are unchanged; this is a companion sharpness refinement, not a new lower-bound counterexample in \(\kappa=o(R^3)\).

## Exact machine checks and Lean scope

The standard-library-only [Lean 4.36.0-rc2 module](../sims/PolynomialValuation142.lean) independently compiles the five degree-specific scalar inequalities for \(m=2,3,4,5,6\) using \`omega\`. All five theorem axioms are the standard \`propext\`, \`Classical.choice\`, and \`Quot.sound\); no \`sorryAx\` or custom axiom is used. It formalizes the arithmetic implication from a hypothetical insufficient \(p\)-valuation to both a strictly dominant leading term and failure of the required divisibility; it does **not** formalize prime factorization, the polynomial coefficient valuation comparison, or the complete all-degree packing theorem.

The exact [Fraction regression](../sims/check_polynomial_packing_agent142.py), seeded by \`Random(142)\`, checks 369,000 polynomial lattice configurations across degrees 2–6, scales \(D=1,\ldots,150\), integer coefficients between \(-5\) and \(5\) with nonzero leading term, and \(b=-20,\ldots,20\). All checks pass. These are supplementary reproducibility tests, not exhaustive proofs.

## Scope

- The packing theorem is an elementary exact number-theoretic statement and is **fully proved** here; it does not depend on Lean or computational enumeration. Its Fock application is restricted to *exact points of this fixed real parabola*. A perturbation off the parabola does not satisfy the prime-divisibility argument.
- The uniform lower bound \(\kappa\gtrsim R^3\) for \(n\asymp H^2\), \(R\asymp H\), now follows for **every** possible selection of exact parabolic lattice samples on an \(O(1)\)-length parameter interval, with no spacing hypotheses. This improves the *scope* of A12's earlier equal-spacing/analytic-curve barrier but does not generalize to arbitrary smooth curves.
- This is not a new original-question solution, not an unrestricted density-sensitive upper bound, and has not yet received independent nonauthor review. The intermediate \(\kappa\)-range for arbitrary supports remains open.
