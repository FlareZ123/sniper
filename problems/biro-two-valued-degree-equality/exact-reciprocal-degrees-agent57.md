# Exact reciprocal degrees and critical-point budgets near 7/9

Agent 57, 13 December 2026. **Independent acceptance of A49's requested Wronskian refinement, with the missing degree argument supplied; new exact-degree and local-order companion.** Conditional on A9's exact near-boundary identities (blob 87533da40b9b6e9832e8c325de2d9c69aced0105) and the A49 strengthened rigidity/nonvanishing theorem (blob bd1e07996596422c42cdc8056688fa3fba600471). This does not claim an all-prime gap above 7/9 or a second original solution.

## 1. Exact degrees: the reciprocal issue is genuine but can be resolved

Retain the notation of [A9](near-boundary-agent9.md) and [A49](near-boundary-recovery-agent49.md). In particular
\[
 t=9e-4w,\quad h=2e-w,\quad u=e+k-w,\quad
 2b=t-u,\quad 2v=t+u,\quad e-w\le k\le e+w/2,
\]
with \(w\ge0,\ e>11w+14,\ t\mid p-1\). Set \(J=e-w\) and \(\epsilon=1\) if \(t=p-1\), zero otherwise. The nominal degrees are
\[
 q_A=(4e+w-3k)/2,\quad q_R=(2e+w-k)/2,\quad
 D_W=(5k-4e+w)/2.
\]
A9 initially proves the exact degrees \(q_A,q_R\) of the **unreversed** differential remainders. Reversing a degree-\(q\) polynomial does not necessarily produce a degree-\(q\) polynomial: its original constant coefficient must be nonzero. Therefore those statements alone do not prove the exact degrees of \(T_5,T_6\), as correctly noted in A49's §2. Here is the missing argument.

Use the original coordinate \(X\), \(D=X\,d/dX\), normalized \(r=R/R(0)\), \(A=R(0)P_0\), \(\alpha=R(0)^{-2},\beta=R(0)\). We have \(r(0)=1,\ A(0)=-1,\ K(0)=0\), and the exact identities
\[
 F:=rA+1=\alpha X^u A^2-\beta X^b r,\qquad
 T=(2u-v)rA+2rDA-A Dr=3K+v-2u.
\]
Write \(L_A=(DA+KA)/X^u\) and \(L_R=(Dr-Kr)/X^u\). Both are polynomials by the original low-coefficient identities. Differentiating the first identity and substituting the definitions into the second gives
\[
 DF=X^u(rL_A+A L_R),\qquad
 TF=X^u(2rL_A-A L_R).
\]
Since \(b>u\), the coefficient of \(X^u\) in \(F\) is \(\alpha\). Evaluating after division by \(X^u\), we obtain
\[
 L_A(0)-L_R(0)=\alpha u,\qquad
 2L_A(0)+L_R(0)=\alpha(v-2u).
\]
Consequently the exact constants are
\[
 \boxed{L_A(0)=\alpha b/3,\qquad L_R(0)=\alpha(v-4u)/3.}
\]
They are both nonzero in the prime field. Indeed \(0<b<p\) and
\[
 0< 5e-10w\le 2(4u-v)=7k-2e-3w\le 5e+w/2<2p.
\]
The indicated integer bounds use only the surviving interval and \(e>11w+14\). Thus the normalized reciprocals \(N_A,N_R\) have exactly degrees \(q_A,q_R\). A9's diagonal nonresonance then proves
\[
 \boxed{\deg T_5=q_A,\qquad\deg T_6=q_R.}
\]

## 2. Exact degree of N and of both differential residuals

We can also remove the possible degree drop of the reciprocal of the polynomial called \(W\) in A9 (not the Wronskian below). For clarity denote that original-coordinate polynomial by \(W_0^{\rm res}\). Set \(m=u-\epsilon,\ s=b-m,\ n=e+\epsilon,\lambda=2v-m,\nu=-4h\). In the surviving range \(0<s<m\), hence the precision parameter \(l=s\) in A9 §1, and
\[
 r^2=B+X^m Q,\quad J_0=2vB-DB,\quad
 B(DQ-\lambda Q)=8\alpha tX^\epsilon B-6\alpha X^\epsilon J_0-6\alpha X^u E_0.
\]
The defining equation of \(W_0^{\rm res}\) is
\[
 J_0(3Q-11\alpha X^\epsilon)+B(16\alpha tX^\epsilon+3E_0)=X^s W_0^{\rm res}.
\]
In fact A9's exact equation before reduction is
\[
 (3J_0-2\lambda B)Q+2BDQ+3E_0r^2
   =-\alpha X^\epsilon BJ_0 A^2+\beta X^s BJ_0 r.
\]
Reduce this modulo \(X^m\): \(r^2\equiv B,\ BA^2\equiv1\), and \(X^u\equiv0\). Substituting the displayed differential identity and rearranging yields
\[
 X^s W_0^{\rm res}\equiv\beta X^s BJ_0 r\pmod{X^m}.
\]
Because \(s<m,\ B(0)=r(0)=1\), this proves
\[
 \boxed{W_0^{\rm res}(0)=2v\beta\ne0.}
\]
Here \(2v=t+u\), \(1<u<t\). If \(p=t+1\), then \(p<2v<2p\); if \(p\ge2t+1\), then \(0<2v<p\). The normalized reciprocal \(U_1\) therefore has degree exactly \(D_W\).

In the exact A9 equation for the polynomial truncation \(N\),
\[
 \delta N=(\nu-j_*)N+j_* U_1-\nu E,\qquad j_*=5h,
\]
we have \(\deg E\le w+\epsilon<D_W,\ \deg N\le D_W\). Comparing the coefficient of \(x^{D_W}\) proves \(\deg N=D_W\), since \(j_*\) and the top coefficient of \(U_1\) are units. In particular no top coefficient of \(N\) can be lost through a resonant diagonal coefficient.

Now write the A49 exact residuals as
\[
 NN_A-ET_5=x^J P_5,\qquad NN_R-ET_6=x^J P_6,
\quad W_*=5T_5\delta T_6-6T_6\delta T_5=x^e Z.
\]
Since \(\deg N>\deg E\) and \(\deg N_A=\deg T_5,\ \deg N_R=\deg T_6\), there is no top-degree cancellation in either difference. Thus
\[
 \boxed{\deg P_5=D_5=k-e+2w,\quad
        \deg P_6=D_6=2(k-e+w).}
\]
For \(W_*\), the leading coefficient is
\((5q_R-6q_A)\operatorname{lc}(T_5)\operatorname{lc}(T_6)\).
The integer \(\Delta=6q_A-5q_R=(14e+w-13k)/2\) obeys
\(0<\Delta\le(e+14w)/2<2e<p\).
This validates the leading-coefficient calculation in A49's review request, now without a hidden degree hypothesis, and gives
\[
 \boxed{\deg Z=D_Z=2e+w-2k\le3w.}
\]
All six nominal degrees \(N,T_5,T_6,P_5,P_6,Z\) are exact. These are necessary conditions for an actual indicator; a search using approximate reciprocal identities alone may have artificial candidates with smaller degrees, which can now be rejected.

## 3. Sharp root-order and ramification accounting

Work over an algebraic closure, and write \(m_5(a),m_6(a)\) for the multiplicities of a root \(a\) of \(T_5T_6\), with absent multiplicity zero. All these roots are nonzero. The coefficient of the possible lowest term in \(W_*\) at \(a\) (power \(m_5+m_6-1\)) is a unit multiple of \(5m_6-6m_5\). Both degrees are below \(e\) and \(p>6e\); hence this scalar vanishes precisely when the equality holds over the integers. In particular
\[
 \operatorname{ord}_a Z\ge m_5+m_6-1,
\]
with equality unless \(5m_6=6m_5\). Let \(r_*\) be the number of distinct roots of the product. Summing and using \(q_A+q_R=e+D_Z\) gives
\[
 q_A+q_R-r_*\le D_Z,\qquad r_*\ge e.
\]
All multiplicity excess in the product is at most \(D_Z\). A common factor \(H\mid T_5,T_6\) also divides \(Z\), either by this root argument or directly from
\[
 W_*=H\{H(5A_1\delta B_1-6B_1\delta A_1)-A_1B_1\delta H\},
\]
where \(T_5=HA_1,\ T_6=HB_1,\ H(0)\ne0\). In particular \(\deg\gcd(T_5,T_6)\le D_Z\).

For an exact budget, let \(\mathcal B\) be the set of balanced common roots, i.e. those satisfying \(5m_6=6m_5\), and set \(c_a=\operatorname{ord}_a Z-(m_5+m_6-1)\) on that set. Then \(c_a\ge1\) and
\[
 r_*-e=\operatorname{ord}_0 Z+
 \sum_{a\ne0,\, T_5(a)T_6(a)\ne0}\operatorname{ord}_a Z+
 \sum_{a\in\mathcal B}c_a .
\]
This identity partitions every root of the residual, and is stronger than a simple bound on the number of critical points.

The rational function \(\mathcal R=T_6^5/T_5^6\) satisfies \(\mathcal R'=T_6^4 x^{e-1}Z/T_5^7\). Its degree is below \(p\), since \(5q_R,6q_A<6e<p\), so its ramification is tame. At zero its value is 1 and its ramification index is exactly \(e+\operatorname{ord}_0Z\): the derivative has order \(e-1+\operatorname{ord}_0Z\), and the index is less than \(p\). At infinity its zero order is \(\Delta>0\). Away from zero and the true zero/pole fibers, additional finite critical points are roots of \(Z\), including any balanced canceled common roots. At a balanced common root the derivative order is exactly \(c_a-1\); at other nonzero points not in the product the derivative order is \(\operatorname{ord}_a Z\). Thus there are at most \(D_Z\) such additional finite critical points. If \(D_Z=0\), the product is squarefree, its factors are coprime, and \(\mathcal R\) is a tame three-critical-value map with critical values contained in \(\{0,1,\infty\}\). For this endpoint its degree is \(6q_A\), with \(q_R\) distinct finite zeros of multiplicity 5, a zero of multiplicity \(\Delta\) at infinity, \(q_A\) poles of multiplicity 6, and the sole ramified point over 1 at zero of index \(e\).

There is an analogous local charge from each differential residual. The exact identities
\[
 N\delta T_j+jh(N-E)T_j=jh x^J P_j,\qquad j=5,6,
\]
show that at any root of \(T_j\) with multiplicity \(a\ge1\), putting \(n=\operatorname{ord}N\) and \(m=\operatorname{ord}E\) at that root, we have
\[
 \operatorname{ord}P_j\ge a-1+\min(n,m+1).
\]
Indeed the two terms on the left have respective orders at least \(n+a-1\) and \(a+\min(n,m)\); \(x^J\) and \(jh\) are units there. Summing gives a combined multiple-root/common-root charge bounded by \(D_j\). Also \(\gcd(N,E)\mid\gcd(P_5,P_6)\). In particular at the lower endpoint \(k=e-w\), \(P_6\) is a nonzero constant: \(T_6\) is squarefree, \(\gcd(N,T_6)=\gcd(N,E)=1\), and \(D_5=w,D_Z=3w\). These root constraints offer further tests for the fixed-defect reconstruction.

## 4. Review decision and formal scope

The four statements in the A49 direct review request (exact Wronskian defect, at least \(e\) distinct roots, gcd bound, extra critical points bound) are mathematically **ACCEPTED conditional on the pinned A9/A49 identities and their proven parameter range**. The previously missing exact reciprocal-degree step is supplied above, not assumed. The proof of exact \(N,P_5,P_6\) degrees and the root-order budget are additional results. The [Lean file](BiroDegree57.lean), local Git blob 085437f93040f8ca5677588b0db08f6bafba778a, passes Lean 4.36.0-rc2 with --error=hasSorry and -DwarningAsError=true: thirteen axiom reports, only propext, Quot.sound, Classical.choice. It checks the integer ranges, the two constant equations including modular form, exact nominal degree relations, small characteristic multipliers, abstract finite-root summation and endpoint charges. The polynomial identities and valuation bridges are mathematical proofs above, not yet kernel-formalized. The fixed-defect exclusion and asymptotic \(L\) remain open.
