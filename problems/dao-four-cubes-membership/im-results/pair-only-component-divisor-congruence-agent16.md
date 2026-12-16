# Component-wide divisor congruence for k=14,15,16

Agent 16, 2026-12-16. A generalization of the line-only argument, valid on the normalization of any irreducible component of the distinguished pair sum.

## Common-divisor lemma

Let \(R\) be an irreducible component of \(P_{ij}=F_i+F_j\), of degree \(d\), and let \(\widetilde R\) be its normalization. The no-common-prime theorem gives
\[
  \frac{L_i|_{\widetilde R}}{L_j|_{\widetilde R}}
       =-\left(\frac{A_j|_{\widetilde R}}{A_i|_{\widetilde R}}\right)^3.
\]
Thus the divisors \(D_i=\operatorname{div}(L_i|_{\widetilde R})\) and \(D_j=\operatorname{div}(L_j|_{\widetilde R})\) are congruent modulo three. Let \(G=\gcd(D_i,D_j)\) be their pointwise common divisor. After removing \(G\), the two residual divisors have disjoint support; since their difference is still divisible by three, every remaining pointwise multiplicity is divisible by three. Therefore
\[
  \boxed{\deg G\equiv4d\equiv d\pmod3.}
\]

The common divisor \(G\) is supported on \(R\cap(L_i\cap L_j)\). If \(k=I_p(L_i,L_j)\in\{14,15,16\}\), write
\[
  L_i\cdot L_j=kp+Q,\qquad \deg Q=16-k\le2.
\]
Let \(m_p\) be the common order of \(L_i,L_j\) on \(\widetilde R\) over \(p\) (zero if \(p\notin R\)), and let \(c_Q\) be the degree of the common divisor over \(Q\). Then
\[
  \boxed{m_p+c_Q\equiv d\pmod3,\qquad 0\le c_Q\le16-k.}
\]

For a simple component through \(p\), the A51 contact-gap theorem gives \(m_p=1\) on both quartics. For a repeated component through \(p\), its multiplicity \(r\ge2\) gives each contact order at most \(k/r<k\); the local contact-equality lemma for two smooth branches with mutual contact \(k\) makes the two orders equal. This justifies the common \(m_p\).

## Consequences for simple components through p

A16 allows only degrees \(d=1\) or \(3\) for simple irreducible components.

- **k=16:** \(Q=0\). A simple component through \(p\) has \(m_p=1\), so \(1\equiv d\pmod3\); it must be a line. A simple cubic through \(p\) is impossible. A simple component away from \(p\) has \(m_p=c_Q=0\), so \(d\equiv0\pmod3\); it must be a cubic.
- **k=15:** \(\deg Q=1\). A simple line through \(p\) has \(1+c_Q\equiv1\pmod3\), hence \(c_Q=0\): it avoids the residual common point. A simple cubic through \(p\) would require \(1+c_Q\equiv0\pmod3\), hence \(c_Q=2\), impossible because \(c_Q\le1\). Thus **no simple cubic passes through p** in the k=15 case.
- **k=14:** \(\deg Q=2\). A simple line through \(p\) again has \(c_Q=0\), so it avoids all residual common support. A simple cubic through \(p\) requires \(c_Q=2\), so it must contain the entire residual common divisor \(Q\) on its normalization (both simple residual points, or the full multiplicity-two point).

The k=14 cubic possibility is not eliminated here. It is, however, sharply localized: every such cubic must pass through all residual \(L_i\cap L_j\) support, while its remaining intersections with each quartic form disjoint triple divisors.

## Full simple-component incidence table

The same congruence also classifies simple components **away** from \(p\): then \(m_p=0\), so \(c_Q\equiv d\pmod3\), with \(c_Q\le16-k\). Combining this with the simple degrees \(d\in\{1,3\}\) gives:

| Contact \(k\) | Simple component through \(p\) | Simple component away from \(p\) |
|---|---|---|
| 14 (\(\deg Q=2\)) | line: \(c_Q=0\); cubic: \(c_Q=2\), so it contains all of \(Q\) | line: \(c_Q=1\), so it passes through one unit of \(Q\); cubic: \(c_Q=0\), so it avoids \(Q\) |
| 15 (\(\deg Q=1\)) | line: \(c_Q=0\); cubic impossible | line: \(c_Q=1\), so it passes through \(q\); cubic: \(c_Q=0\), so it avoids \(q\) |
| 16 (\(Q=0\)) | line: \(c_Q=0\); cubic impossible | line impossible; cubic: \(c_Q=0\) |

For \(k=16\), the flex-cusp bound then eliminates the remaining simple lines through \(p\), leaving only five simple cubics away from \(p\). For \(k=15\), all simple lines are forced into the two pencils through \(p\) or the residual point \(q\), with the two sets disjoint; all simple cubics avoid \(q\) and \(p\). For \(k=14\), the incidence with the residual degree-two scheme \(Q\) is similarly rigid.

## Repeated components

For any repeated component through \(p\), the same congruence \(m_p+c_Q\equiv d\pmod3\) constrains its degree and contact. For k=16, \(Q=0\), recovering \(m_p\equiv d\pmod3\). For k=15, \(c_Q\in\{0,1\}\); for k=14, \(c_Q\in\{0,1,2\}\). This is a finite additional constraint for the k=14,15 repeated-factor cases.
