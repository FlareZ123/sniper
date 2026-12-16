# Uniform strict nesting of weighted shifted-power intervals from degree twenty

Agent23, 2026-12-10, run agent23-d4-gpt62-20261210T0009Z-discovery-celadon.

**New companion theorem.** For every real weight \(a>0\), every even integer \(n\ge20\), and every negative shift \(-c\) with \(0<c\le c_n(a)\), the weighted transform at degree \(n+2\) has all its \(n+2\) roots simple and strictly in \((-1,0)\). Consequently \(c_{n+2}(a)>c_n(a)\) for every such degree, **with a cutoff independent of the weight**. This improves the fixed-weight eventual monotonicity in Agent39's simultaneous weighted endpoint manuscript. The small degrees \(n=2,4,\dots,18\) for arbitrary weights are not settled here. The literal universal conjecture is already false by the degree-two bound; the strict-nesting clause is a separate mathematical question.

## 1. Definitions and necessary inequalities

Use exactly the August source [arXiv:2608.03723v1, Conjecture 6.5](https://arxiv.org/html/2608.03723v1#S6): the linear transform \(\mathcal L_a\) sends \(x^{\underline j}/(a)_j\) to \(x^j\), with \((a)_j\) the rising factorial. Put \(B_{r,t}(u)=\mathcal L_a((x+t)^r)(-u)\), \(D=u(1-u)d/du\). Then
\[
B_{r+1,t}=(t-au)B_{r,t}+DB_{r,t},\quad B_{0,t}=1,\quad
B_{r,t}(0)=t^r,\quad B_{r,t}(1)=(t-a)^r.
\]
The leading coefficient is \((-1)^r(a)_r\). Credit [A39's weighted interval and limit theorem](weighted-endpoint-limit-agent39.md), blob ad758a85fd33d8333417e7601c7a94e9ab5a93a5, for the interval theorem \(M_n(a)=[-c_n(a),a+c_n(a)]\), \(0<c_n(a)<c_*=1-1/\sqrt2\), and the at-most-double multiplicities at the endpoint. The proof below also works without that theorem for any admissible \(c>0\): the bound on \(c\) follows directly below, and multiplicity at most two follows from the critical derivative recurrence in Section 3.

For even \(n\) and an admissible \(-c<0\), all the zeros of \(Q(x)=B_{n,-c}(-x)\) lie in \((-1,0)\), since neither endpoint value vanishes. The first coefficient beyond the constant is \(a((1-c)^n-c^n)>0\), so \(c<1/2\). Write
\[
 A=(1-c)/c,\qquad X=A^n,\qquad b=2A+1,\qquad T=(b/A)^n=(2+1/A)^n,\qquad
 m_k=\frac{kA+k-1}{A^k}\quad(k\ge1).
\]
In particular \(m_1=1\). The first three coefficients of \(Q/c^n\) are
\[
1,\quad a(X-1),\quad \frac{a(a+1)}2(b^n-2X+1).
\]
For \(Q/c^n=\prod_{i=1}^n(1+\mu_i x)\), the second elementary symmetric function is at most \((n-1)/(2n)\) times the square of the first by Cauchy--Schwarz. Therefore
\[
 b^n\le\alpha(X-1)^2+2X-1,\qquad
 \alpha=\frac{a(n-1)}{(a+1)n}<1.
\]
Since \(X>1\), this proves \(m_2^n=b^n/X^2<1\) and hence \(c<c_*\), \(A>1+\sqrt2>12/5\). It also gives
\[
 1-m_2^n\ge (1-\alpha)(1-X^{-1})^2
 \ge \frac{(1-X^{-1})^2}{n}. \tag{1}
\]
And, retaining the weights before dividing by \(X\),
\[
 (a+1)(T-2+X^{-1})\le a\frac{n-1}{n}(X-2+X^{-1})\le aX.
\]
In particular \(aX\ge(a+1)(T-2)\).

## 2. A uniformly decreasing alternating correction

Set \(F_r(u)=(1-u)^a B_{r,-c}(u)\), \(q=u/(1-u)\), and \(G_r(q)=F_r(q/(1+q))\). In \(0\le q<1\) the literal weighted generating identity gives
\[
 G_r(q)=\sum_{k\ge0}(-q)^k w_k(k-c)^r,\quad w_k=(a)_k/k!.
\]
For example, the basis term \(x^{\underline j}/(a)_j\) has weighted generating series \(z^j/(1-z)^{a+j}\); this proves the identity and its continuation
\(G_r(q)=S_r(-q)/(1+q)^{r+a}\), where \(S_r(z)=(1-z)^r Q_r(z/(1-z))\).

The degree-\(n\) numerator at our admissible shift has \(n\) strictly negative zeros, so \(S_n(z)=c^n\prod_{i=1}^n(1+\lambda_i z)\), \(\lambda_i>0\). Its linear coefficient divided by \(c^n\) is
\[
 e_1=aX-(n+a)\ge(a+1)(T-2-n)\ge\tfrac{99}{100}(a+1)T. \tag{2}
\]
Indeed \(T>2^n\) and \(100(n+2)<2^n\) for \(n\ge20\). Thus the least positive zero \(q_1\) of \(G_n\) satisfies \(q_1=1/\max_i\lambda_i\le n/e_1<1\).

For \(k\ge2\) let \(V_k=w_kq_1^k((k-c)/c)^n\). The consecutive ratio is
\[
 \frac{V_{k+1}}{V_k}=q_1\frac{a+k}{k+1}
 \left(\frac{k+1-c}{k-c}\right)^n .
\]
This ratio is strictly decreasing with real \(k\ge2\). If \(a\ge1\) both nonconstant factors are nonincreasing, the second strictly. If \(a<1\), the logarithmic derivative is
\[
 \frac{1-a}{(k+a)(k+1)}-\frac{n}{(k-c)(k+1-c)}
 <\frac1{k(k+1)}-\frac{n}{k(k+1)}<0 .
\]
Consequently by (2),
\[
 \frac{V_{k+1}}{V_k}\le
 \frac{n(a+2)}{3e_1}\left(\frac{3A+2}{2A+1}\right)^n
 \le \frac{200}{297}n\,R(A)^n,\qquad R(A)=\frac{A(3A+2)}{(2A+1)^2}. \tag{3}
\]
Here \((a+2)/(a+1)<2\). The function \(R\) is increasing on \(A>0\) (differentiate: the numerator of its derivative is \(4A^2+6A+2>0\) over the squared denominator) and is less than \(3/4\).

We show that the last bound in (3) is strictly below \(1-m_2^2\), uniformly in \(a\). If \(A\le3\), then \(R(A)\le33/49\). Since \(n\) is even and \(0<m_2<1\), (1) gives
\[
 1-m_2^2\ge\frac{2(1-m_2^n)}n
 \ge\frac{2(1-X^{-1})^2}{n^2}>\frac{199}{100 n^2},
\]
using \(X>2^n>1000\). The required scalar inequality is
\[
 \frac{200}{297}n^3(33/49)^n<199/100.
\]
At \(n=20\) this is a literal integer comparison; the ratio of successive left sides is at most \((21/20)^3(33/49)<1\).
If \(A\ge3\), \(m_2=(2A+1)/A^2\le7/9\), hence \(1-m_2^2\ge32/81\), and
\[
 \frac{200}{297}n(3/4)^n<32/81.
\]
Again check \(n=20\), then use successive ratio at most \((21/20)(3/4)<1\). These inequalities for all integer \(n\ge20\) and the two elementary power bounds are checked by induction in the accompanying Lean file, not just numerically scanned.

For all \(k\ge2\), \(m_k>0\), and the ratio \(m_{k+1}/m_k=( (k+1)A+k)/(A(kA+k-1))\) is decreasing in \(k\) and at most \((3A+2)/(A(2A+1))<1\) because \(A>12/5\). Thus \(m_k\le m_2<1\). Combining (3) with the bounds just proved shows that
\[
 W_k=V_k(1-m_k^2)>0,\qquad W_{k+1}/W_k
 \le (V_{k+1}/V_k)/(1-m_2^2)<1 .
\]
The terms tend to zero by absolute convergence at \(q_1<1\). Their alternating sum from \(k=2\) is strictly positive by grouping adjacent terms.

Let \(q'=q_1/A^2<q_1\). In the normalized series \(c^{-(n+2)}G_{n+2}(q')\), the \(k=0,1\) terms agree exactly with those of \(c^{-n}G_n(q_1)\), while for \(k\ge2\) the latter terms are multiplied by \(m_k^2\). Thus
\[
 c^{-(n+2)}G_{n+2}(q')=
 c^{-n}G_n(q_1)-\sum_{k\ge2}(-1)^k W_k<0. \tag{4}
\]
This is the needed extra sign before the first old root. No asymptotics in either \(a\) or \(n\) were used.

## 3. Rolle completion and multiplicities

The identity \(F_{r+1}=(D-c)F_r\) follows directly from the recurrence. Differentiating gives
\[
 F'_r=-a(1-u)^{a-1}R_r,\qquad
 R_{r+1}=(1-c-(a+1)u)R_r+DR_r,\quad R_0=1 .
\]
At \(0,1\), \(R_r\) has values \((1-c)^r,(-a-c)^r\). As \(0<c<1\), the recurrence at previous roots and these endpoint signs proves inductively that \(R_r\) has exactly \(r\) distinct simple roots in \((0,1)\). Hence no zero of \(F_r\) in \((0,1)\) has multiplicity larger than two.

In the coordinate \(s=\log q\), \(D=d/ds\); the derivative of \(g(s)=e^{-cs}F_n(u(s))\) is \(e^{-cs}F_{n+1}(u(s))\). Among the \(n\) roots of \(F_n\), counted with multiplicity, all have multiplicity one or two. Between distinct consecutive roots of \(g\) there is a sign-changing derivative zero (a nonzero interior extremum, using analyticity and nonzero function); each double root supplies a simple derivative zero. This counts \(n-1\) distinct sign-changing derivative zeros, none before the least old root. After the last root \(g>0\) and \(g\to0\) as \(s\to+\infty\), since \(F_n=O(e^{-as})\). This gives a further sign-changing derivative zero. So \(F_{n+1}\) has at least \(n\) distinct odd-multiplicity zeros, all no earlier than the least old root. Its polynomial factor \(B_{n+1,-c}\) has degree \(n+1\) and strictly negative values at both endpoints. An additional simple interior zero would violate parity; an increased odd multiplicity costs two degrees. Hence these \(n\) zeros are simple and exhaust its interior zeros.

List them \(b_1<\cdots<b_n\) in the \(u\) variable. At them \(F_{n+2}=DF_{n+1}\) has signs \(+,-,+,-,\dots,-\), because \(F_{n+1}<0\) near zero; and \(F_{n+2}>0\) near \(1\). This supplies \(n\) distinct zeros of \(F_{n+2}\) in \((b_1,1)\) (one between each consecutive pair and one after the last). Equation (4) supplies a negative point \(u'=q'/(1+q')\) strictly before \(b_1\), while \(F_{n+2}(0)=c^{n+2}>0\) and \(F_{n+2}(b_1)>0\). There are two further zeros in \((0,b_1)\). The degree \(n+2\) proves simplicity and exhaustion. At \(c=c_n(a)\), the simple interior roots persist under a small increase of \(c\), proving strict nesting.

## 4. Lean and scope

The file [WeightedShift23.lean](../sims/WeightedShift23.lean), blob 705614a0bf7e73698e8f2372bf603d63810d6d55, was checked locally using the actual supplied Lean 4.36.0-rc2 with warnings-as-errors. Ten finite declarations have no axioms; four general induction declarations \`low_all\`, \`high_all\`, \`denominator_all\`, \`inverse_all\` use only standard propext, Quot.sound, and (for low_all) Classical.choice. It also checks the exact source-derived degree-two weighted witness independently. Real-analysis, generating-identity, and root-count bridges remain ordinary mathematics rather than a fully formalized theorem.

Credit A100's unweighted first-root comparison in [interval-monotonicity-agent100.md](interval-monotonicity-agent100.md) and A39's all-weight interval and asymptotic result. The new uniform bound comes from retaining the parameter-dependent Newton inequality in Q and bounding the numerator's first coefficient by \((a+1)(T-2-n)\), followed by an \(A\)-split at 3. No new original-problem count; distinct companion proof awaiting independent review. The remaining small-degree weighted monotonicity transitions and possible stronger uniform cutoff are open in this manuscript.
