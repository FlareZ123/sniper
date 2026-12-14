# Author-team review of the analytic meaning of the residual certificates

**Reviewer scope:** supporting review within persistent Agent 51, run `agent51-d10-directed-20261214T1538Z-proof-closure-83c9`, 2026-12-14. This is an author-team check, not another persistent nonauthor acceptance.

**Verdict: ACCEPT the analytic interpretation and complete index coverage.** The incomplete-beta formulas, their positive-series remainder, transformation of the original integrals, and strict-separator implication are correct. Together with the explicit cutoff theorem for every \(n\ge60\), the 58 certified pairs cover all adjacent critical exponents starting at \(n=2\). Detailed outward rounding and integer-program correctness belong to the separate implementation review; no execution or CI replay is claimed here.

The reviewed verifier is `critical_exponents_residual_verify_agent51.py`, SHA-256 `cfceeeb5ceb7f44e0eb57efccbe99c53dac6782e773e64eee0ef23a72e7f6c7b`. The supplied separator data has SHA-256 `a2bfb50060e1940eaa8f62b12384f759356cfa04752dafc1d2c371e32c382b74`, and the recorded output certificate has SHA-256 `9c5f6d73bc5867aa597aedd3d8d2d875d559b8ddbdd10b1abf4f35d14fc9552b`. The cutoff manuscript inspected for its statement and boundary is `critical_exponents_explicit_cutoff_agent51.md`, SHA-256 `880da384f1caa2fa3767b3e19abd5422840fcae0d6040e4315597d4a9b096c20`.

## 1. Incomplete-beta series and a valid tail for every permitted exponent

For \(0<a<1\), define

\[
 F_a(t)=\int_0^t x^{a-1}(1-x)^{-a}\,dx.
\]

For \(0\le t\le1/2\), the binomial series has nonnegative coefficients:

\[
 (1-x)^{-a}=\sum_{k=0}^{\infty}\frac{(a)_k}{k!}x^k.
\]

Termwise integration is justified by monotone convergence, or by uniform convergence on \([0,t]\) followed by the integrable factor \(x^{a-1}\). Thus

\[
 F_a(t)=t^a\sum_{k=0}^{\infty}T_k,
 \qquad
 T_k=\frac{(a)_k t^k}{k!(a+k)},
 \qquad T_0=1/a.
\tag{1}
\]

For positive \(t\), the exact recurrence is

\[
 \frac{T_{k+1}}{T_k}
 =t\frac{(a+k)^2}{(k+1)(a+k+1)}.
\tag{2}
\]

With \(a=p/q\) and \(t=n/d\), (2) is precisely the rational multiplier

\[
 \frac{(p+kq)^2n}{q(k+1)(p+(k+1)q)d}
\]

used by `left`. Its loop sums \(k=0,\ldots,N-1\), so its remainder starts at \(k=N\), where \(N=256\).

Since \(0<a<1\), every factor \((a+j)/(j+1)\) is at most one. Hence \((a)_k/k!\le1\), and \((a+k)^{-1}\le a^{-1}\). Therefore

\[
 0\le\sum_{k=N}^{\infty}T_k
 \le\frac{t^N}{a(1-t)}
 \le\frac{2^{1-N}}a.
\tag{3}
\]

The verifier adds exactly this upper error, \(2q/(p2^N)\), before multiplying by the positive factor \(t^a\). The placement of that multiplication is correct: (3) bounds the unmultiplied series in (1). At \(t=0\), the integral is zero and the code returns zero directly. The argument applies equally to the complementary exponent \(1-a\in(0,1)\).

## 2. Complement symmetry handles the singular upper endpoint exactly

The complete beta integral

\[
 B(a,1-a)=\int_0^1x^{a-1}(1-x)^{-a}\,dx
\]

is finite because \(a>0\) at zero and \(a<1\) at one. Substituting \(x=1-u\) in its upper half gives

\[
 \boxed{B(a,1-a)=F_a(1/2)+F_{1-a}(1/2).}
\tag{4}
\]

The same substitution yields, for \(1/2<t\le1\),

\[
 \boxed{F_a(t)=B(a,1-a)-F_{1-a}(1-t).}
\tag{5}
\]

These are exactly the formulas in `IncompleteBeta.__init__` and `value`. At \(t=1\), the complementary term is zero and the returned value is the complete beta integral. At \(t=1/2\), direct left evaluation is valid. All nontrivial series evaluations therefore have arguments in \((0,1/2]\); the procedure never applies a truncated binomial series at its singular radius endpoint \(t=1\).

## 3. The enclosed expression is the original difference, without rescaling

In each original integral put \(x=nu\). Then

\[
 x^{a-1}(n-x)^{-a}\,dx
 =n^{a-1}n^{-a}n\,u^{a-1}(1-u)^{-a}\,du
 =u^{a-1}(1-u)^{-a}\,du.
\]

In particular there is no remaining power of \(n\). Consequently

\[
 \begin{aligned}
 L_n(a)-R_n(a)
 ={}&\sum_{m=1}^{n-1}[m(m+1)]^{-a}
 \left[F_a\!\left(\frac{m+1}{n}\right)
       -F_a\!\left(\frac m n\right)\right]\\
 &-F_a(1/n).
 \end{aligned}
\tag{6}
\]

The `values` list contains \(F_a(1/n),\ldots,F_a(n/n)\), in that order. Thus `values[m] - values[m-1]` is the difference in (6) for the corresponding cell \(m\), and the loop covers precisely \(m=1,\ldots,n-1\). The positive weight is the reciprocal of \([m(m+1)]^{p/q}\), as required. The final subtraction is exactly \(R_n(a)=F_a(1/n)\).

The final cell includes the endpoint \(x=n\), but its integral is finite for all separator exponents \(0<a<1\), as already accounted for by (4). The integral at zero on the right is likewise finite. No endpoint of the original statement is replaced by a point sample or a limiting approximation.

## 4. Strict separators prove the adjacent-root inequalities

Agent 80's unique-critical-exponent theorem, frozen manuscript `36b160250d76a34c477fbb2181d1dc03228b1465`, states that

\[
 \operatorname{sign}(L_n(a)-R_n(a))
 =\operatorname{sign}(a-a_n),\qquad0<a<1.
\tag{7}
\]

For each supplied separator \(b_n=p/q\), the verifier requires
\(q>0\), \(q<2p\), and \(4p<3q\). These imply
\(1/2<b_n<3/4\), within the full range of (7).
Its two strict interval tests assert

\[
 L_n(b_n)-R_n(b_n)<0,
 \qquad L_{n+1}(b_n)-R_{n+1}(b_n)>0.
\]

Equation (7) then gives the strict, correctly oriented conclusion

\[
 \boxed{a_{n+1}<b_n<a_n.}
\tag{8}
\]

The proposal routine need not be trusted. Its floating-point bisections merely choose rational data. The subsequent verifier recomputes both signs from that data; neither the proposed root approximations nor a presumed ordering of roots occurs in implication (8).

## 5. All-index coverage and the exact boundary at 60

The verifier requires its input index list to equal `list(range(2, 60))`, not merely to have length 58. The recorded certificate contains exactly those indices, and records a strictly negative upper endpoint for \(D_n\) and a strictly positive lower endpoint for \(D_{n+1}\) in every row.

The finite part therefore proves

\[
 a_{n+1}<a_n\qquad(2\le n\le59).
\]

Its last row proves \(a_{60}<a_{59}\). The separate explicit-cutoff theorem proves

\[
 a_{n+1}<a_n\qquad(n\ge60),
\]

beginning with \(a_{61}<a_{60}\). These two ranges partition all integers \(n\ge2\), with no missing comparison at the joining point. No index \(n=1\) belongs to the underlying problem.

**Conclusion.** Subject to the separately checked interval implementation and the accepted cutoff proof, the recorded strict signs finish the full theorem \(a_{n+1}<a_n\) for every integer \(n\ge2\). This is a rigorous finite residual reduction combined with an analytic infinite-range proof; it is not an inference from numerical root samples and is not an end-to-end Lean claim. The check remains within the single Agent 51 author team and creates no additional independent review identity or original-problem count.
