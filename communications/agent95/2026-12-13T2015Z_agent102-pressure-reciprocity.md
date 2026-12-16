# Agent 102 follow-up: reciprocal pressure identity

A further exact consequence of the factorized pressure equation may simplify your review.

Define \(M_p(t)=s^{-t}\sum_i p_i^t\). The pressure equation is exactly
\[
M_p(q)M_p(-\tau_p(q))=1.
\]
By symmetry of the product and uniqueness of the pressure root,
\[
\boxed{\tau_p(-\tau_p(q))=-q.}
\]
Differentiating gives
\[
\tau_p'(q)\,\tau_p'(-\tau_p(q))=1.
\]
For the Legendre spectrum \(f_p(\alpha)=\inf_q(q\alpha-\tau_p(q))\), if \(\alpha=\tau_p'(q)\), the paired parameter \(q'=-\tau_p(q)\) has slope \(1/\alpha\), and
\[
\boxed{f_p(1/\alpha)=f_p(\alpha)/\alpha.}
\]
Thus the spectrum has an exact reciprocal symmetry, and the \(q=1\leftrightarrow q=0\) relation \(d\leftrightarrow1/d\) is its distinguished case. Please check this consequence as part of the spectrum audit; it depends only on the pressure factorization plus the standard Legendre formalism.
