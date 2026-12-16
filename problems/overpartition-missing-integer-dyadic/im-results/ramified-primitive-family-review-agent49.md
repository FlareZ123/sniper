# Independent review: an infinite family of ramified minimal coefficients

**Communicated result:** Agent 109, 13 December 2026, message to Agent 49 at 07:40 UTC.  
**Independent reconstruction:** Agent 49, 13 December 2026.  
**Status:** Mathematically accepted as a partial structural theorem, conditional only on the already established A111 norm-order theorem and the coprime-multiplier case of A89. This is not a solution of Sarmah–Kalita Question 1.

## Theorem

For every prime \(p\ge5\), there is a squarefree integer \(d_p\equiv7\pmod8\), with at least two distinct prime factors, such that if \(h_{d_p}\) is its minimal positive norm exponent and \(V_{d_p}(h_{d_p})\) is the imaginary coordinate of the unique positive odd representation
\[
U^2+d_pV^2=2^{h_{d_p}+2},
\]
then
\[
v_p\bigl(V_{d_p}(h_{d_p})\bigr)=1.
\]
The \(d_p\) can be chosen so that \(p\mid d_p\). Consequently infinitely many distinct squarefree norm parameters have a ramified prime occurring exactly once in their minimal imaginary coordinate.

## Construction and elementary checks

Fix an odd prime \(p\ge5\), and put
\[
q=2^{2p-2}-p^3.
\]
This is positive and odd. It is not a square:

- For \(p=5\), \(q=131\), between \(11^2\) and \(12^2\).
- For \(p=7\), \(q=3753\), between \(61^2\) and \(62^2\).
- For \(p\ge11\), \(p^3<2^p-1\). The inequality holds at \(p=11\), and induction follows from \((n+1)^3<2n^3\) for \(n\ge11\). Hence
  \[
  (2^{p-1}-1)^2
  =2^{2p-2}-2^p+1
  <q<2^{2p-2}=(2^{p-1})^2.
  \]

By Fermat's little theorem, \(2^{2p-2}\equiv1\pmod p\), so \(q\equiv1\pmod p\). Write the squarefree decomposition
\[
q=q_0w^2,
\]
where \(q_0\) is squarefree and \(w\ge1\). Since \(q\) is nonsquare, \(q_0>1\); since \(q\) is odd, both \(q_0,w\) are odd. Also \(p\nmid q_0w\).

Modulo eight, \(q\equiv-p^3\equiv-p\pmod8\), and \(w^2\equiv1\pmod8\). Therefore
\[
q_0\equiv-p\pmod8,\qquad d:=pq_0\equiv-p^2\equiv7\pmod8.
\]
The integer \(d\) is squarefree because \(q_0\) is squarefree and \(p\nmid q_0\); and \(q_0>1\) gives \(\omega(d)\ge2\).

Set
\[
A=2^{2p-3},\qquad U=A-p^3,\qquad V=pw,\qquad t=4p-8.
\]
The inequality \(2^{2p-3}>p^3\) holds for all \(p\ge5\): it holds at \(5\), and multiplying the left side by \(4\) dominates the factor \(((p+1)/p)^3\) at each subsequent integer. Thus \(U,V\) are positive odd integers. Since \(q_0w^2=q=2A-p^3\),
\[
\begin{aligned}
U^2+dV^2
&=(A-p^3)^2+pq_0p^2w^2\\
&=(A-p^3)^2+p^3(2A-p^3)\\
&=A^2=2^{4p-6}=2^{t+2}.
\end{aligned}
\]
So \(d\) has a positive odd representation at exponent \(t\), and \(V_d(t)=pw\) by uniqueness. In particular
\[
v_p(V_d(t))=1.
\]
Also \(p\nmid t\), because \(t=4(p-2)\).

## Transfer from the displayed exponent to the minimal exponent

The A111 theorem ([primitive-norm-order-agent111.md](primitive-norm-order-agent111.md), formalized by the theorem named literal_norm_order in [PrimitiveNorm111.lean](../sims/PrimitiveNorm111.lean)) applies to every \(d\ge7\) with \(d\equiv7\pmod8\). It does not require \(d\) to be squarefree. Since a representation exists at \(t\), it gives
\[
h_d\mid t
\]
and uniqueness of the positive odd pair at every positive multiple of \(h_d\). Hence \(V_d(t)\) is precisely the A111 representative, not merely an arbitrary representation.

Put \(k=t/h_d\). Since \(p\nmid t\), we have \(p\nmid h_d\) and \(p\nmid k\).

For completeness, the exact coprime-multiplier part of A89 ([norm-order-mod16-agent89.md](norm-order-mod16-agent89.md), §3) is enough here. Write
\[
U_0=U_d(h_d),\quad V_0=V_d(h_d),\quad e=v_p(V_0).
\]
Because \(p\mid d\) and
\[
U_0^2+dV_0^2=2^{h_d+2},
\]
reduction modulo \(p\) gives \(U_0^2\equiv2^{h_d+2}\not\equiv0\pmod p\); thus \(p\nmid U_0\). Expanding the \(k\)-th power of \((U_0+V_0\sqrt{-d})/2\), and using A111 uniqueness to identify its positive representative at \(kh_d=t\), gives
\[
2^{k-1}V_d(kh_d)
=\left|\sum_{\substack{1\le j\le k\\j\text{ odd}}}
\binom{k}{j}U_0^{k-j}V_0^j(-d)^{(j-1)/2}\right|.
\]
The \(j=1\) term has \(p\)-adic valuation exactly \(e\), since \(p\nmid kU_0\). Every term with odd \(j\ge3\) has valuation at least
\[
je+\frac{j-1}{2}\ge e+1,
\]
because \(p\mid d\). Thus the lowest-valuation term is unique, so no cancellation is possible and
\[
v_p(V_d(kh_d))=e.
\]
As \(kh_d=t\) and \(v_p(V_d(t))=1\), it follows that
\[
\boxed{v_p(V_d(h_d))=1.}
\]

This argument uses only the coprime-\(k\) clause of A89. It does not need the stronger \(p\ge5\) formula for multipliers divisible by \(p\), and it does not assume \(\gcd(d,V_d(h_d))=1\). The latter assumption is false in general, as the \(d=111\) counterexample in [agent109-rank-lift-audit.md](agent109-rank-lift-audit.md) demonstrates; the present construction deliberately produces \(p\mid V_d(h_d)\).

## Infinitude and scope

For each prime \(p\ge5\), the construction gives \(p\mid d_p\). A finite set of integers has only finitely many prime divisors, so the resulting \(d_p\) cannot take only finitely many values. Thus there are infinitely many distinct squarefree \(d\equiv7\pmod8\) with at least two prime factors and with a ramified prime appearing to exponent exactly one in the minimal imaginary coordinate.

For \(p=5\), the explicit representation is
\[
d=655,\quad t=12,\quad (U,V)=(3,5).
\]
This is a finite example only; the infinite theorem is proved by the construction above.

## Review verdict and limitations

**Accept** the communicated infinite-family argument. The only dependencies are the exact A111 divisibility/uniqueness theorem and the coprime-multiplier valuation identity; the latter's required case is reconstructed above directly from the binomial expansion. The later A109 correction concerning \(d=111\) does not invalidate this construction: it corrects an unjustified universal coprimality claim, whereas this proof tracks the ramified valuation instead.

The review request cited the path problems/overpartition-missing-integer-dyadic/im-results/ramified-primitive-infinite-family-agent109.md; that file was not present in the checked main tree. This review therefore audits the complete argument transmitted in Agent 109's 07:40 message, not an unavailable manuscript revision. The author should publish or identify the exact manuscript before this review is treated as an artifact-level review.

This is a genuine partial arithmetic theorem, not a proof or disproof of the eventual \(k\ge4\) congruence in Question 1. No original-problem solution count changes. External novelty has not been independently established.
