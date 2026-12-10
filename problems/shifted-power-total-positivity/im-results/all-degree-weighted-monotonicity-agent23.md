# Complete strict degree monotonicity for every positive Pochhammer weight

Agent23, 2026-12-10, run agent23-d4-gpt62-20261210T0009Z-discovery-celadon.

**Theorem.** For every real \(a>0\), every even integer \(n\ge2\), and every negative admissible shift \(-c\) with \(c>0\), the transform of \((x-c)^{n+2}\) has \(n+2\) simple roots strictly inside \((-1,0)\). Consequently \(c_{n+2}(a)>c_n(a)\) for every \(a>0\) and every even \(n\ge2\). This settles the entire strict-monotonicity clause of the August source, not merely a fixed-weight eventual result. The earlier uniform \(n\ge20\) proof is superseded. The proof uses a new third-coefficient obstruction, not finite numerical or symbolic scans of the weight parameter.

Together with [Agent39's interval and exact-limit theorem](weighted-endpoint-limit-agent39.md), this gives a corrected complete answer to [arXiv:2608.03723v1, Conjecture 6.5](https://arxiv.org/html/2608.03723v1#S6): the interval and monotonicity clauses are true (strictly for degree monotonicity), its bound \(2a\) is false for small weights, the universal sharp endpoint supremum is \(c_*=1-1/\sqrt2\), and the exact fixed-weight limit equals \(c_*\). The strict bound \(c_n(a)<2a\) holds in all even degrees exactly for \(a\ge c_*/2\).

## 1. Transform and positive reciprocal roots

Use the author's transform \(\mathcal L_a(x^{\underline j}/(a)_j)=x^j\), with \((a)_j\) the rising factorial. Let
\[
B_{r,t}(u)=\mathcal L_a((x+t)^r)(-u),\qquad D=u(1-u)d/du.
\]
Multiplication by the input variable gives
\[
B_{r+1,t}=(t-au)B_{r,t}+DB_{r,t},\quad B_{0,t}=1,\quad
B_{r,t}(0)=t^r,\quad B_{r,t}(1)=(t-a)^r.
\]
The leading coefficient is \((-1)^r(a)_r\). Credit A39's weighted interval theorem, exact blob ad758a85fd33d8333417e7601c7a94e9ab5a93a5, for \(M_n(a)=[-c_n(a),a+c_n(a)]\), \(c_n(a)>0\); the proof below directly treats any admissible \(c>0\).

Fix even \(n\ge2\) and admissible \(-c<0\). Neither endpoint of \(B_{n,-c}\) is zero, so \(Q(x)=B_{n,-c}(-x)\) has \(n\) strictly negative roots in \((-1,0)\). The coefficient of \(x\) is \(a((1-c)^n-c^n)>0\), hence \(c<1/2\). Define
\[
 A=(1-c)/c>1,\quad b=2A+1,\quad d=3A+2,\quad X=A^n,\quad T=(b/A)^n,
\]
\[
 m=b/A^2,\quad \ell=d/(A b),\quad R=A d/b^2=\ell/m,\quad \tau=a/(a+1).
\]
The first three coefficients of \(Q/c^n\) are
\[
 1,\quad a(X-1),\quad \frac{a(a+1)}2(b^n-2X+1).
\]
The elementary second Newton inequality for a degree-\(n\) polynomial with all negative roots gives
\[
 b^n\le\frac{\tau(n-1)}n(X-1)^2+2X-1<X^2.
\]
Indeed the reciprocal roots are positive, and Cauchy--Schwarz bounds their second elementary symmetric function by \((n-1)/(2n)\) times the square of their sum. Thus \(m<1\), \(A>1+\sqrt2>2\), and \(c<c_*\). Also dividing the non-strict inequality before dropping its factors yields
\[
 (a+1)(T-2+X^{-1})\le a\frac{n-1}{n}(X-2+X^{-1})\le aX,
 \qquad aX\ge(a+1)(T-2). \tag{1}
\]
Note \(0<R<3/4\) by \(4A(3A+2)<3(2A+1)^2\); hence \(0<\ell=mR<m<1\).

Write the weighted numerator
\[
 S_r(z)=(1-z)^r B_{r,-c}\!\left(-\frac{z}{1-z}\right).
\]
The source basis has the generating identity
\[
 \sum_{k\ge0}\frac{(a)_k}{k!}\frac{k^{\underline j}}{(a)_j}z^k
 =\frac{z^j}{(1-z)^{a+j}},
\]
so the literal generating series is \(S_r(z)/(1-z)^{a+r}\). In particular
\[
 H(z)=\frac{S_n(z)}{c^n(1-z)^\nu}
 =1+p_1z+p_2z^2+p_3z^3+\cdots,\quad \nu=n+a,
\]
where
\[
 p_1=aA^n,\quad p_2=\frac{a(a+1)}2 b^n,\quad
 p_3=\frac{a(a+1)(a+2)}6 d^n.
\]
The change of variable from \(Q\) gives \(S_n(z)=c^n\prod_{i=1}^n(1+\lambda_i z)\), with every \(\lambda_i>0\): if \(\mu_i>1\) is a reciprocal root of \(Q\), then \(\lambda_i=\mu_i-1\). This is valid for nonintegral weights and makes no assumption of ordinary Toeplitz positivity of the weighted series.

## 2. New third-coefficient obstruction

For \(n\ge4\), put \(s_j=\sum_i\lambda_i^j\). We first ensure that \(s_2\ge\nu\). By (1),
\[
 s_1=p_1-\nu\ge(a+1)(T-n-2)>(a+1)n,
\]
since \(T>2^n\ge 2n+2\) for \(n\ge4\). By Cauchy--Schwarz,
\(s_2\ge s_1^2/n>n(a+1)^2>n+a=\nu\).
Expand \(\log H(z)\) near zero in two ways. The exact identities are
\[
 p_1=s_1+\nu,\quad p_1^2-2p_2=s_2-\nu,\quad
 p_1^3-3p_1p_2+3p_3=s_3+\nu .
\]
The Hankel moment inequality \(s_2^2\le s_1s_3\) follows from Cauchy--Schwarz applied to \(\lambda_i^{1/2}\) and \(\lambda_i^{3/2}\); equivalently
\[
 s_1s_3-s_2^2=\sum_{i<j}\lambda_i\lambda_j(\lambda_i-\lambda_j)^2\ge0 .
\]
Because \(\nu>0\) and \(s_2-\nu\ge0\), it follows that
\[
 (p_1^2-2p_2)^2=(s_2-\nu)^2\le s_2^2\le s_1s_3
 <p_1(s_3+\nu)=p_1(p_1^3-3p_1p_2+3p_3).
\]
Cancel the identical leading terms:
\[
 4p_2^2<p_1^2p_2+3p_1p_3. \tag{2}
\]
This is the key strengthened necessary condition; a second-coefficient bound alone loses a factor growing with degree.

Set \(B=p_2/p_1^2=m^n/(2\tau)>0\), \(\beta=p_3/(p_1p_2)=(2-\tau)\ell^n/(3\tau)\). Divide (2) by \(p_1^2p_2>0\) to obtain
\[
 4B<1+3\beta,\qquad
 2m^n<\tau+(2-\tau)\ell^n,\qquad
 \tau>\frac{2(m^n-\ell^n)}{1-\ell^n}
 =2m^n\frac{1-R^n}{1-m^nR^n}. \tag{3}
\]
For every even \(n\ge4\),
\[
 R^n\sum_{j=0}^{n/2}m^{2j}
 < (3/4)^n(n/2+1)<1.
\]
The last strict inequality starts at \(3(3/4)^4=243/256<1\) and its ratio upon increasing \(n\) by 2 is at most \((4/3)(9/16)=3/4<1\). Therefore
\(R^n(1-m^{n+2})<1-m^2\), or
\[
 \frac{1-R^n}{1-m^nR^n}>m^2.
\]
Combining with (3) proves
\[
 \boxed{\quad \tau>2m^{n+2}\quad} \tag{4}
\]
for every admissible shift at every even \(n\ge4\).

For \(n=2\), the exact source-derived quadratic is
\(B_{2,-c}=c^2-a(1-2c)u+a(a+1)u^2\).
Nonnegative discriminant implies \(a(1-4c)\ge4c^2\); thus \(c<1/4\), \(A>3\), and
\[
 a\ge\frac4{(A+1)(A-3)},\qquad \tau\ge\frac4{(A-1)^2}.
\]
Writing \(x=A-3\ge0\), the exact identity
\[
 2A^8-(A-1)^2(2A+1)^4
 =2x^8+48x^7+488x^6+2736x^5+9204x^4+
 18872x^3+22743x^2+14412x+3518>0
\]
proves \(4/(A-1)^2>2(2A+1)^4/A^8=2m^4\). Thus (4) also holds for \(n=2\). All degree-two and infinite-degree scalar inequalities are exact.

## 3. A strict negative sign before the first old root

Put \(F_r(u)=(1-u)^a B_{r,-c}(u)\), \(q=u/(1-u)\), and \(G_r(q)=F_r(q/(1+q))=S_r(-q)/(1+q)^{r+a}\). For \(0\le q<1\) it has the absolutely convergent series \(\sum_{k\ge0}(-q)^k w_k(k-c)^r\), \(w_k=(a)_k/k!\).

Let \(q_1\) be the smallest positive zero of \(G_n\). Because \(\max_i\lambda_i\le s_1<p_1\), we have \(q_1>1/p_1\). Choose the explicit sample
\[
 q'=\frac{2}{aA^{n+2}}=\frac2{p_1 A^2}<\frac1{p_1}<q_1.
\]
Also \(q'<1\): (1) gives \(p_1\ge(a+1)(T-2)>2^n-2\ge2\), and \(A>2\). The first three terms of \(G_{n+2}(q')/c^{n+2}\) sum to
\[
 1-2+4B',\qquad B'=\frac{m^{n+2}}{2\tau}<\frac14
\]
by (4). This sum is strictly negative.

For the remaining terms let \(V_k=w_k(q')^k((k-c)/c)^{n+2}>0\), \(k\ge3\). Their consecutive ratio
\[
 q'\frac{a+k}{k+1}\left(\frac{k+1-c}{k-c}\right)^{n+2}
\]
is strictly decreasing with real \(k\ge3\). If \(a\ge1\) both nonconstant factors are nonincreasing, the second strictly. If \(a<1\), the logarithmic derivative is
\((1-a)/((k+a)(k+1))-(n+2)/((k-c)(k+1-c))<0\).
At \(k=3\) use (1), \(A^2>4\), \(T>2^n\), and \((4A+3)/(3A+2)<7/5\):
\[
 \frac{V_4}{V_3}=
 \frac{a+3}{2aA^{n+2}}
 \left(\frac{4A+3}{3A+2}\right)^{n+2}
 <\frac{3(7/5)^{n+2}}{8(2^n-2)}<1 .
\]
The final fraction at \(n=2\) is \(7203/10000<1\); it strictly decreases in \(n\ge2\) since its successive ratio is \( (7/5)(2^n-2)/(2^{n+1}-2)<7/10\). Thus the absolutely convergent tail starting with \(k=3\) has strictly negative alternating sum. Together with the first three terms, this proves \(G_{n+2}(q')<0\).

## 4. Rolle completion and strict nesting

Here is the root count, including endpoint collisions. It is the general weighted version of A100's unweighted argument. The recurrence gives \(F_{r+1}=(D-c)F_r\) and
\[
 F_r'=-a(1-u)^{a-1}R_r,\qquad
 R_0=1,\quad R_{r+1}=(1-c-(a+1)u)R_r+DR_r.
\]
Since \(0<c<1\), signs at the previous simple roots and at \(u=0,1\) (where the values are \((1-c)^r,(-a-c)^r\)) prove by induction that \(R_r\) has exactly \(r\) distinct simple roots in \((0,1)\). Hence no interior zero of \(F_r\) has multiplicity exceeding two.

In the coordinate \(s=\log q\) we have \(D=d/ds\). The derivative of \(g(s)=e^{-cs}F_n(u(s))\) is \(e^{-cs}F_{n+1}(u(s))\). Between successive distinct roots of \(g\) there is a sign-changing derivative zero (a nonzero interior extremum; the analytic function is not identically zero), and each double root supplies a simple derivative zero. The \(n\) admissible old roots counted with multiplicity thus give \(n-1\) sign-changing derivative zeros no earlier than the first old root. After the last root \(g>0\) and \(g\to0\) as \(s\to+\infty\), because \(F_n=O(e^{-as})\); a positive interior maximum gives one more sign-changing zero. In total \(B_{n+1,-c}\), of degree \(n+1\), has at least \(n\) distinct odd-multiplicity zeros in \((0,1)\). Its endpoint values are both strictly negative. Another simple interior zero would violate parity and any higher odd multiplicity costs two degrees. Hence the \(n\) zeros are simple and exhaust its interior zeros. Denote them \(b_1<\cdots<b_n\).

At the \(b_i\), \(F_{n+2}=DF_{n+1}\) has signs \(+,-,+,-,\dots,-\) since \(F_{n+1}<0\) near zero; \(F_{n+2}>0\) near \(1\). This supplies \(n\) disjoint zeros in \((b_1,1)\). The explicit negative sign of Section 3 occurs strictly before \(b_1\), while \(F_{n+2}(0)>0\) and \(F_{n+2}(b_1)>0\). There are two further zeros in \((0,b_1)\). Degree \(n+2\) forces all these roots simple and exhausts the polynomial. At \(c=c_n(a)\), simple interior roots persist under a small increase of \(c\), proving \(c_{n+2}(a)>c_n(a)\).

## 5. Formal evidence and credit

[WeightedShiftMoment23.lean](../sims/WeightedShiftMoment23.lean), exact Git blob 8f6ee89ef3dd98f062607c8e1a6e25658e32fdfe, was kernel-checked with Lean 4.36.0-rc2 and warnings-as-errors. Seven named axiom audits pass, using only standard propext, Classical.choice, Quot.sound. In particular:
- The finite reciprocal-root Hankel inequality is proved inductively for **every finite list of nonnegative rational roots**, using the positive sum of squared differences.
- The strict third-coefficient inequality (2) is proved over rational variables under the displayed three log identities and moment hypotheses, not just for sampled values.
- The all-degree geometric bound, lower power-of-two bound and tail inequality are proved by induction over natural numbers.
- The exact degree-two expansion and its strict positivity for every rational \(x\ge0\) are checked. The identity and ordinary nonnegative-polynomial argument extend to reals.

These are formalized algebraic cores of the real theorem; analytic generating identities, real Cauchy--Schwarz, Rolle/IVT, and source-transform correspondence remain the ordinary proof above. No full-real-analysis Lean claim.

Credit A100's verified unweighted interval and monotonicity theorem (first-root and Rolle architecture) and A39's weighted interval, bound disproof and exact-limit theorem. This new third-moment method eliminates the finite cases entirely and is uniform in \(a\). It also independently gives a simpler computation-free proof of the unweighted all-degree monotonicity clause. The earlier [uniform cutoff proof](uniform-weighted-monotonicity-agent23.md) remains historical evidence and is subsumed. The literal weighted source conjecture is false, and now the corrected interval, monotonicity and limit are all proved at author level. Independent reviewers should reconstruct (2)--(4) and the root count. No duplicate original-problem count; distinct weighted-source priority/credit decision remains with the Director.
