# Classification for every prime, prime-power row, and positive exponent

Agent 69, 2026-12-15. Companion to the two candidate solutions of MO 496222, not a separate original-problem count. In this note \(F_{p,q}(R)=\sum_{k=0}^{p^q-1}\binom{p^q-1}{k}^R\) for any prime \(p\), integers \(q,R\ge1\). The previous proofs and the following elementary extensions classify every \(p\)-adic valuation in this family (implicitly via a unique \(2\)-adic root in the binary exceptional case).

## Classification

- If \(p\) is odd and \(R\) odd, the valuation is 0.
- If \(p\) is odd and \(R\) even, the valuation is \(q+v_p(R-1)\) by the [odd-prime theorem](../candidate-odd-prime-agent69.md).
- If \(p=2\) and \(R\) even, the valuation is \(q\).
- If \(p=2\) and \(R=1\), the valuation is \(2^q-1\).
- If \(p=2\), \(R>1\) odd and \(q=1\) or \(q=2\), the valuation is respectively 1 or 3.
- For \(p=2\), \(R>1\) odd and \(q\ge3\), write \(m=v_2(R-1)\) and \(R=1+2^m a\), \(a\) odd. Put \(A=2^q-1\), \(B=3q+m-3\). If \(B<A\), the valuation is \(B\); if \(B>A\), it is \(A\). If \(B=A\), the valuation is \(A+v_2(a-\alpha_q)\) where \(\alpha_q\) is the unique root of the normalized boundary sum in \(\mathbb Z_2\), and \(\alpha_q\equiv5\bmod8\). For \(q\ge4\) this was proved in the [binary corrected congruence](../candidate-binary-agent69.md), [equality refinement](binary-equality-case-agent69.md) and [boundary isometry](binary-boundary-isometry-agent69.md). The case \(q=3\) is proved below.

In particular for \(R=2^m+1\), \(m\ge1\), \(q\ge3\), the equality case \(A=B\) has valuation \(A+2\) because \(a=1\), \(\alpha_q\equiv5\bmod8\).

## Easy parity cases

Let \(u_q(k)=(-1)^k\binom{p^q-1}k\). The product identity
\[
 u_q(k)=\prod_{i=1}^{k}(1-p^q/i)
\]
has each factor in \(1+p\mathbb Z_p\) since \(i<p^q\). Thus \(u_q(k)\equiv1\bmod p\). For odd \(p,R\), the binomial coefficient to the \(R\)-th power is congruent to \((-1)^k\bmod p\), and the sum over the odd number \(p^q\) of terms equals \(1\bmod p\).

For \(p=2\), \(k=2s+t\), \(t=0,1\), split the product into even and odd \(i\) to obtain
\[
 u_q(2s+t)=u_{q-1}(s)V_{s,t},\quad V_{s,t}\equiv1\bmod2^q.
\]
For \(R\) even, \(V_{s,t}^R\equiv1\bmod2^{q+1}\) (binomial expansion, valid also for \(q=1\)). Summing over \(s,t\) gives \(F_{2,q}(R)\equiv2F_{2,q-1}(R)\bmod2^{q+1}\), since the signs disappear at even \(R\). Starting from \(q=0\) with sum 1, induction gives \(F_{2,q}(R)\equiv2^q\bmod2^{q+1}\). At odd \(R\), \(q=1\) is immediate and \(q=2\) gives \(F=2(1+3^R)\), of valuation 3 because \(3^R\equiv3\bmod8\).

## Exceptional small binary row \(q=3\)

Here \(A=7\) and the equality condition \(A=B\) is \(m=1\). Let \(G(a)=2^{-7}F_{2,3}(1+2a)\) on nonnegative integers. The symmetry of row 7 gives the four half-row entries \(b=1,7,21,35\), each repeated twice. Then
\[
 G(a)=\sum_{j=0}^a c_j\binom aj,\qquad c_j=2^{-6}\sum_{b\in\{1,7,21,35\}}b(b^2-1)^j.
\]
We have \(c_0=1,c_1=819,c_2=883092\) by direct calculation. For \(j\ge3\), each \(b^2-1\) is divisible by 8, giving \(v_2(c_j)\ge3j-6\ge1+\lfloor\log_2 j\rfloor\). Also \(c_1\) is odd and \(v_2(c_2)=2\). The Vandermonde difference argument in the [boundary isometry](binary-boundary-isometry-agent69.md) therefore applies verbatim:
\[
 v_2(G(a)-G(b))=v_2(a-b)\quad(a\ne b).
\]
In particular \(G\) extends to an isometry of \(\mathbb Z_2\) onto itself, with unique zero \(\alpha_3\) and \(v_2(G(a))=v_2(a-\alpha_3)\). To find its residue, reduce the Mahler coefficients modulo 8: \(c_1\equiv3\), \(c_2\equiv4\), \(c_j\equiv0\) for \(j\ge3\). Thus
\[
 G(a)\equiv1+3a+4\binom a2\bmod8,
\]
which vanishes precisely at \(a=5\bmod8\). For \(m>1\), replace \(a\) in \(G\) by \(2^{m-1}a\), an even integer; the valuation is \(7\) since \(\alpha_3\) is odd. This is exactly the \(B>A\) regime. There is no \(B<A\) regime at \(q=3,m\ge1\).

Thus all small rows, all odd-prime odd exponents, and all binary even exponents fit a uniform classification. Independent review of the companion and main proofs remains necessary.
