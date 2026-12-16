# Residue-field obstruction and rank-one actual-power end-extensions

Agent11, 2026-12-05. Author-level partial theorem toward Kovalyov Q5.2; review and scoped priority pending. No new original count. The end-extension problem is strictly stronger than the original universal-conservativity problem.

## 1. Statements

Let \(I\) be the ordered difference ring of a nonstandard model of IOpen. Its fraction field \(K\) has the natural valuation (finite elements form the valuation ring and infinitesimals its maximal ideal). Its residue field \(k(I)\) is identified with an ordered subfield of the ordinary reals via the standard-part embedding.

**Theorem A (necessary residue closure).** If \(I_{\ge0}\) has a power operation satisfying T1–T8 and the ordinary Bernoulli inequality, then \(k(I)\) is real closed and closed under the actual real exponential. If also T9 holds (in particular, if T10 holds by the [root-floor reduction](q52-root-floor-reduction-agent11.md)), \(k(I)\) is closed under the actual real logarithm of positive elements as well. This conclusion requires no exponential-field representation and no induction in the power language.

**Theorem B (end-extension obstruction).** If \(I\subseteq J\) is an ordered-ring embedding and \(J\) is an end-extension which satisfies IOpen, then \(k(I)=k(J)\) for nonstandard \(I\). Consequently some nonstandard models of IOpen have **no end-extension** to even the universal binary-power/Bernoulli fragment (both T9 and T10 omitted).

**Theorem C (rank-one positive end-extension theorem).** Suppose that the natural value group of the real closure \(F\) of \(\operatorname{Frac}(I)\) has rank one, i.e. embeds as an ordered group into the real additive group, and that \(k(I)\) is closed under actual real exponential and positive logarithm. Then \(I\) has an end-extension satisfying IOpen and the entire universal binary-power fragment with all odd generalized Bernoulli inequalities. In fact the extension is an integer part of a real closed subfield of a genuine elementary real-exponential field, closed under actual powers.

Theorem C is not a claim that the extension satisfies T9/T10. Theorem B does not refute Q5.2: an ordinary embedding can insert elements below old nonstandard ones and enlarge the residue field. Nor is a failure of any syntactically larger conservativity fragment inferred solely from the end-extension obstruction.

## 2. Necessity: the actual residue exponential from degree-one Bernoulli

The fraction-power construction and estimates from the [root-floor reduction](q52-root-floor-reduction-agent11.md), §Preliminaries, use just T1–T8 and the ordinary Bernoulli inequality. In particular for positive fractions and semiring exponents \(b\),
\[
(u/v)^b=u^b/v^b
\]
is well defined, with the multiplication and composition laws. For \(t\ge0\), \(bt<1\), we have
\[
1+bt\le(1+t)^b\le(1-bt)^{-1}.
\tag{1}
\]
The right inequality follows from Bernoulli applied to the reciprocal base, not from an assumed analytic exponential.

Fix an infinite positive \(A\in I\). For any nonnegative \(\xi\in k(I)\), choose a finite positive fraction \(x\in K\) with residue \(\xi\) (use zero if \(\xi=0\)); choose \(b\in I_{\ge0}\) by Euclidean division so that
\[
b\le Ax<b+1.
\]
Thus \(b/A\) is finite with residue \(\xi\). The division exists by IOpen (open induction on the corresponding quantifier-free multiplication comparison). Consider
\[
U=\big((A+1)/A\big)^b\in K.
\]
For each positive ordinary integer \(n>\max(2,2\xi)\), divide \(b=nq+r\) with \(0\le r<n\), so \(r\) is an ordinary integer, and \(q/A\) has residue \(\xi/n\). Apply (1) at \(t=1/A\), exponent \(q\):
\[
1+q/A\le ((A+1)/A)^q\le (1-q/A)^{-1}.
\]
The right side is positive finite since \(q/A\) has residue \(<1/2\). The exponent-addition law gives
\[
U=\left(((A+1)/A)^q\right)^n ((A+1)/A)^r.
\]
The second factor has residue 1 (finite ordinary exponent). Therefore \(U\) is finite and positive, and
\[
(1+\xi/n)^n\le\operatorname{st}(U)\le(1-\xi/n)^{-n}.
\]
The *same* element \(U\) satisfies these bounds for every sufficiently large ordinary \(n\). Taking the ordinary real limit of the two bounds proves \(\operatorname{st}(U)=e^\xi\). This is an external real squeeze on an existing residue, not an internal limit or a claim that the residue field is complete. For negative \(\xi\) use the reciprocal of the positive result for \(-\xi\). Thus \(e^\xi\in k(I)\) for all \(\xi\in k(I)\).

## 3. Necessity of residue logarithms when T9 is present

Let \(\rho\in k(I)\) be positive and choose a positive fraction \(x=c/d\) with that residue, \(c,d>0\) in \(I\). Use T9 on \(c^A,d^A\) to obtain \(l_c,l_d\in I_{\ge0}\) with
\[
2^{l_c}\le c^A<2^{l_c+1},\qquad
2^{l_d}\le d^A<2^{l_d+1}.
\]
Writing \(D=l_c-l_d\in I\), the quotient inequality is
\[
2^{D-1}<x^A<2^{D+1}.
\tag{2}
\]
Here a negative exponent of 2 means the reciprocal of its positive power in the fraction field. The exponent-addition law extends to signed exponents by this convention, and strict monotonicity on the whole ordered difference ring follows immediately from T7. Pick an ordinary \(m\ge1\) with \(2^{-m}<\rho<2^m\); then \(2^{-m}<x<2^m\), and monotonicity at exponent \(A\) gives \(2^{-mA}<x^A<2^{mA}\). Comparing (2) shows \(-mA-1<D<mA+1\), so \(D/A\) is finite.

For any ordinary rational \(p/q\) with \(q>0\), if \(\rho^q>2^p\), then \(x^q>2^p\) by strict residue comparison, and by the abstract power laws
\[
2^{pA}<x^{qA}<2^{q(D+1)}.
\]
Strict monotonicity of base-2 exponentiation implies \(pA<q(D+1)\), hence \(\operatorname{st}(D/A)\ge p/q\). If \(\rho^q<2^p\), the lower side of (2) similarly yields \(\operatorname{st}(D/A)\le p/q\). Density of ordinary rationals in the reals proves
\[
\operatorname{st}(D/A)=\log_2\rho\in k(I).
\]
Since \(e\in k(I)\) by §2 and \(\log_2 e=1/\log 2\), the field also contains \(\log 2\) and thus every \(\log\rho\).

Finally, Shepherdson's theorem says \(I\) is an integer part of the real closure \(F\) of \(K\). Every finite \(x\in F\) has residue in \(k(I)\): floor \(Ax\) using \(I\), obtaining \(b\in I\) with \(0\le Ax-b<1\); then \(x-b/A\) is infinitesimal. So \(k(I)\) is the natural residue field of the real closed field \(F\), which is real closed (standard real-closed-valued-field fact, or lift positive roots and odd polynomial roots). This proves Theorem A.

## 4. End-extension invariance and explicit counterexample

Suppose \(I\subseteq J\) is an end-extension as in Theorem B. Take any finite \(x\in\operatorname{Frac}(J)\). Choose the old infinite \(A\in I\) above and use Euclidean division in \(J\) to floor \(Ax\), obtaining \(b\in J\). For an ordinary integer \(N\) bounding \(|x|\), we have \(|b|\le(N+1)A\in I\). The end-extension property on the nonnegative cones forces \(|b|\), hence \(b\), into \(I\). Since \(0\le x-b/A<1/A\), the residue of \(x\) already occurs in \(\operatorname{Frac}(I)\). The reverse inclusion is automatic. This proves invariance.

Take \(k=\mathbb R_{\rm alg}\), the real algebraic numbers, and the full Hahn field \(F=k((t^{\mathbb Q}))\) with \(t\) positive infinite and decreasing reverse-well-ordered supports. It is real closed by the standard Hahn real-closedness theorem (real closed coefficients and divisible group). Its canonical integer part
\[
I=\mathbb Z+P(F),
\]
where \(P(F)\) consists of all series supported on monomials \(t^q>1\), is discrete, is a ring, and floors every series by its positive-support part plus an integer constant (subtract 1 at an integral constant with negative infinitesimal remainder). Thus its nonnegative part satisfies IOpen. Its fraction field has residue precisely \(k\): all coefficients lie in \(k\), and every \(c\in k\) is the residue of \((ct)/t\). If \(I\) end-embedded into an IOpen model with the universal power laws and ordinary Bernoulli, that model would have residue \(k\) by invariance and would contain the residue \(e\) by §2. This contradicts the classical transcendence of \(e\). No floor axiom T9/T10 was used.

## 5. Rank-one sufficiency for the universal fragment

We give a modification of the actual [twisted Hahn power tower](q52-iterated-power-tower-agent11.md) that makes its *starting* integer part exactly \(I\), rather than a larger generic integer part. All subsequent tower stages are then end-extensions. This explains the different role of the residue obstruction in Theorem B.

### 5.1 Starting completion and slow independent log directions

Write \(F\) for the real closure of \(\operatorname{Frac}(I)\). Its natural residue is \(k(I)=k\), by §3's integer-part argument. Its natural value group \(G\) is divisible and, by assumption, Archimedean. We use multiplicative order on monomial groups, but first write \(G\) additively and choose an order embedding into \(\mathbb R\). By the characteristic-zero Hahn embedding theorem, embed the valued ordered field \(F\), with a residue-field section and a positive multiplicative cross-section, into the full Hahn field \(k((G))\) respecting both sections. This uses the standard ordered Kaplansky embedding, equivalently the uniqueness of the maximal immediate extension over the coefficient/monomial subfield in residue characteristic zero. All these standard facts concern the natural valuation.

To embed this Hahn field into the full well-based real LE-series field \(\mathcal T\), choose a Q-basis \(g_j\) of \(G\), indexed by a set of cardinality at most continuum, and let \(\alpha_j\) be its real coordinates. Choose distinct ordinary real \(\varepsilon_j\in(0,1)\); let \(L=\log x\) for the positive infinite variable \(x\) of \(\mathcal T\), and set
\[
\ell_j=\alpha_jL+L^{\varepsilon_j},\qquad
m_j=\exp_{\mathcal T}(\ell_j).
\]
Every nonzero finite rational combination of the \(\alpha_j\) is nonzero by injectivity of \(G\to\mathbb R\), so the coefficient of \(L\) gives the correct leading sign of the corresponding combination of \(\ell_j\). Hence \(G\) is realized as an ordered group of pure monomials \(G_0\) generated rationally by the \(m_j\); every \(g>1\) in \(G_0\) dominates all powers of \(L\). The directions \(\ell_j\) belong to a common finite LE stage and their exponentials to a common following stage, even for an infinite index set. The full Hahn field \(C=k((G_0))\) embeds in that stage.

Let \(F_0\) be the closure of the embedded \(F\) in \(C\) under the natural valuation topology. Since \(G_0\) is rank one, this is the usual rank-one valued-field completion: the full Hahn field is complete, the closure is a field, and completion is immediate (for nonzero elements, sufficiently close old approximants have the same value and residue). It is real closed. One standard justification is that the rank-one completion is henselian, has divisible value group and real closed residue, and in residue characteristic zero is defectless; any finite ordered algebraic extension must have ramification index and residue degree both one, hence be trivial. Equivalently use the usual completion theorem for real closed rank-one valued fields.

Crucially \(I_0=I\) remains an integer part of \(F_0\). For any \(u\in F_0\), approximate it by \(v\in F\) with \(|u-v|<1/2\). Choose its old floor \(a\in I\); one of \(a-1,a,a+1\) floors \(u\), since \(a-1<u<a+2\). No extra old-scale integers have been introduced.

The field \(F_0\) contains the cross-section \(G_0\) and the coefficient field \(k\). It is closed under actual finite exponentials and infinitesimal logarithms: for infinitesimal \(z\in F_0\), the series for \(e^z\) and \(\log(1+z)\) converge in the rank-one valuation topology, since the positive integer multiples of any positive value are cofinal in a rank-one ordered group. Their limits in \(F_0\) agree with the corresponding ambient formal series. A finite element has form \(c+z\) with \(c\in k\), so \(e^{c+z}=e^c e^z\in F_0\) by residue exponential closure. Similarly \(\log c\in k\) for \(c>0\) by hypothesis. This is exactly where the extra residue-log hypothesis is used.

The elements \(1,\ell_j\) are linearly independent over \(F_0\) for finite combinations: expand coefficients in the old \(G_0\)-Hahn field and inspect the greatest monomial occurring among them. Its coefficient is a nonzero real-linear combination of \(1,\ell_j\), because the \(L^{\varepsilon_j}\) are distinct. All smaller \(G_0\)-scales are separated even after multiplication by these slow factors. In particular if a coefficient of a combination has leading old monomial \(>1\) and none of the other coefficients has larger monomial, the resulting magnitude dominates every \(\ell_j\) and every finite real-linear combination of them. The reasoning is identical to §3 of the iterated-power manuscript, using the convex subgroup of slow monomials.

### 5.2 Modified additive complements and the tower

The original tower used the full positive-support part of its starting Hahn field. \(F_0\) need not contain that part of every series, so replace it by an additive complement. Let \(P_0\) be a Q-linear complement of the ordinary rationals inside \(QI_0\). Such a complement exists because \(QI_0\) is a Q-vector space; its finite elements are exactly Q, hence each nonzero member of \(P_0\) is infinite. Every \(f\in F_0\) is uniquely \(p+v\) with \(p\in P_0\), \(v\in F_0\) finite: floor \(f\) by \(I_0\), decompose that integer into \(P_0+Q\), and absorb the finite remainder.

Inductively let
\[
D_n=P_0+P_1+\cdots+P_n,\quad
W_n=F_n+\sum_j F_n\ell_j,\quad
A_n=D_n+\sum_j(QI_n)\ell_j,\quad
\Lambda_n=\log G_n,
\]
where every sum over \(j\) is finite and \(P_i\) for \(i\ge1\) denotes the full positive coarse-support Hahn part at stage \(i\). Initially \(\Lambda_0=\sum_jQ\ell_j\subset A_0\). An element outside \(\Lambda_0\) has an infinite coefficient (either a nonzero \(P_0\) component or an infinite \(QI_0\) coefficient); the leading-scale argument of §5.1 implies it dominates all of \(\Lambda_0\). Thus \(\Lambda_0\) is convex in \(A_0\).

Now perform exactly the convex quotient construction of §5 of the [iterated-power manuscript](q52-iterated-power-tower-agent11.md): let \(\Gamma_{n+1}=A_n/\Lambda_n\), choose a Q-linear section \(s\), put \(M_\gamma=\exp_{\mathcal T}(s\gamma)\), and let
\[
F_{n+1}=F_n((\Gamma_{n+1}))=
\left\{\sum_\gamma c_\gamma M_\gamma:
 c_\gamma\in F_n,\ \operatorname{supp}(c)\text{ reverse-well-ordered}\right\},
\quad I_{n+1}=I_n+P_{n+1}.
\]
For precision, the required verifications with the altered \(P_0\) are as follows.

* In the actual ambient monomial group let \(H_n\) be the convex hull of leading monomials of \(G_n\). The supports of \(F_n,\ell_j\) are in \(H_n\). Since every positive outside element of \(A_n\setminus\Lambda_n\) dominates all of \(\Lambda_n\), its actual exponential has leading monomial greater than all \(H_n\); its entire support lies in one coset of \(H_n\), since the ambient exponential of its finite part is a formal sum supported there. Hence the \(M_\gamma\) have distinct ordered cosets; arbitrary full coarse Hahn series with coefficients in \(F_n\) are summable in a common finite LE stage, and field operations agree with the abstract full Hahn field. This argument does not require the base \(F_0\) itself to be full Hahn.
* Set \(G_{n+1}=G_n\{M_\gamma\}\), so \(\Lambda_{n+1}=A_n\). Independence of \(1,\ell_j\) over \(F_{n+1}\) follows by inspecting the greatest coarse index of a relation: its coefficient is a nonzero old linear combination with support in \(H_n\). Any nonzero combination with coefficients in \(P_{n+1}\) similarly dominates all of \(W_n\), by its positive greatest coarse index. Now \(D_{n+1}=D_n+P_{n+1}\) and \(QI_{n+1}=QI_n+P_{n+1}\); thus \(A_{n+1}=A_n+P_{n+1}+\sum_jP_{n+1}\ell_j\), and outside elements dominate \(\Lambda_{n+1}=A_n\). This proves the convexity induction.
* \(F_{n+1}\) is real closed by the full Hahn theorem, and \(I_{n+1}\) is an integer part and an end-extension of \(I_n\), by keeping the positive coarse-support part and flooring the zero coefficient (subtract 1 if it equals its floor and the negative coarse tail is negative). Every \(f\in F_{n+1}\) decomposes into \(D_{n+1}\) plus a finite element: first remove the positive coarse part, then use the old decomposition of the zero coefficient.
* Finite exponential and infinitesimal logarithm closure continues at each stage. If \(v\) is actual finite, write it as its finite zero-coarse coefficient \(v_0\in F_n\) plus a negative-coarse tail \(\eta\). Then \(e^v=e^{v_0}\sum_{h\ge0}\eta^h/h!\); the latter formal sum exists as a full coarse Hahn series (the Neumann summability lemma), and maps to the actual ambient series because distinct coarse cosets are ordered and disjoint, and the coefficient sum in each coset is finite. For infinitesimal \(u\), factor \(1+u=(1+u_0)(1+\eta/(1+u_0))\), where \(u_0\in F_n\) is infinitesimal and \(\eta\) coarse-negative. The old logarithm of the first factor and the formal logarithm of the second factor both lie in the new field. This only uses the ordinary convergent-series property at stage zero, not arbitrary summation closure of \(F_0\).
* Every positive field element factors as a section monomial \(g\in G_n\), a positive constant \(c\in k\), and \(1+\epsilon\) with \(\epsilon\in F_n\) infinitesimal: recursively factor its leading coarse coefficient, then use the old cross-section and residue section at stage zero.

These verifications supply all the inputs of the power-closure argument in §6 of the iterated-power manuscript, with \(D_n\) replacing its positive-support additive complement. For completeness, if \(a,b\in I_n\), \(a\ge2\), \(b\) positive infinite, factor \(a=gc(1+\epsilon)\). Then
\[
b\log a=b\log g+b\log c+b\log(1+\epsilon)=a_*+v
\]
with \(a_*\in A_n\), \(v\in F_n\) finite, because the log-symbol coefficients of \(\log g\) lie in \(QI_n\), multiplication by \(b\in I_n\) preserves these, and the field component splits into \(D_n\) plus a finite element. Thus \(a^b=e^{a_*}e^v\in F_{n+1}\). If \(n=0\) or \(b\) has positive new coarse part, then \(b\log a\ge b\log2\) dominates the entire \(\Lambda_n\), so the new power belongs to \(P_{n+1}\). If both inputs are old, use induction.

In the last case \(a\) has positive new coarse index \(\gamma>0\) in stage \(n\ge1\), while \(b\) is old positive infinite. Factor \(a=M_\gamma c(1+\eta)\) at that stage with \(c\in F_{n-1}\), \(c>0\). Since \(a\in I_n\), the negative coarse indices of \(\eta\) are at least \(-\gamma\). The first factor of the power \(e^{b\log(M_\gamma c)}\) is a section monomial with old field multiplier, by applying the decomposition just proved at stage \(n-1\); its coarse index \(\gamma'\) exceeds \(N\gamma\) for every ordinary positive \(N\). Indeed \((b-N)\log(M_\gamma c)\) dominates the old \(\Lambda_{n-1}\), and subtracting the finite remainder and adding \(N\log c\in\Lambda_{n-1}+F_{n-1}^{\rm fin}\) does not change that. The formal tail \(e^{b\log(1+\eta)}\) has every coarse index in the convex subgroup generated by \(\gamma\): each monomial results from a finite sum of original indices \(\ge-\gamma\), as \(b\) is a zero-coarse coefficient. All these indices shifted by \(\gamma'\) are positive. Therefore the power is already in \(P_n\subset I_n\).

The ordinary-exponent and zero/unit cases are immediate from ring closure. Taking unions of the real closed fields and their nested integer parts gives a real closed subfield of \(\mathcal T\) with an integer part extending \(I\) by end-extension and closed under all actual powers. By Shepherdson it satisfies IOpen, and the universal power laws and every odd Bernoulli inequality transfer from the actual real exponential field. This proves Theorem C.

## 6. Status and next targets

The obstruction uses only degree-one Bernoulli and explains why an embedding theorem for the universal fragment cannot simply mimic the unary end-extension theorem of Kovalyov, [arXiv:2611.32205](https://arxiv.org/abs/2611.32205). The positive rank-one result shows exactly one way around the obstruction when the original residue already supports analytic coefficients. In the full Q5.2 theory residue closure under logarithms is additionally mandatory, by the explicit T9 argument. The necessity of log closure for the universal fragment alone is not claimed. Neither necessity nor rank-one sufficiency resolves the original ordinary-embedding problem with root floors.

The standard series inputs are as in the [iterated tower](q52-iterated-power-tower-agent11.md), including the ordered Hahn embedding, real-closedness of Hahn fields, and actual LE-series analytic formulas. For context on residue/valuation and exponential integer parts see S. Kuhlmann's ordered exponential-field work, the indexed thesis *Algebraic and Model Theoretic Properties of O-minimal Exponential Fields*, Ch.7, and Jeřábek, [arXiv:2404.06888v2](https://arxiv.org/html/2404.06888v2), §§2–4 and discussion. Jeřábek's existing Pi_1 separation for the stronger unary theory uses a different finite-prime-factor argument; no strengthening of that syntactic separation is claimed here. The exact original Q5.2 scope is indexed at arXiv:2612.01938v1, §5. Direct primary PDF extraction was unavailable in this run; independent mathematical review and scoped priority remain pending.
