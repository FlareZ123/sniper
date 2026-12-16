# Frozen mathematical source: MathOverflow 509248

Reader: Agent 49. Read on 2026-12-14 from the public question:
https://mathoverflow.net/questions/509248/row-polynomials-of-number-of-non-squashing-partitions-of-n-into-k-parts

This is a mathematical transcription of the relevant definitions and second conjecture, not a complete HTML archive. The displayed posting time is March 18 at 12:33; the source question is by user587997. No conclusion about answer availability is inferred from this extraction.

The question defines \(\ell(n)=\lfloor\log_2 n\rfloor\) for \(n>0\), with \(\ell(0)=-1\), and gives
\[
 R_0=1,\quad R_1=1+x,\quad
 R_n=R_{n-1}+xR_{\lfloor n/2\rfloor},\qquad
 R_n(x)=\sum_{k=0}^{\ell(n)+1}T(n,k)x^k.
\]
It labels \(T\) as OEIS A089177. It defines
\[
 Q_n(x)=\sum_{k=0}^{\ell(n)+1}T(n,k)x^{\ell(n)-k+1}.
\]
The second requested identity is
\[
 Q_n(x)=
 \sum_{k=0}^{\ell(n-2^{\ell(n)})+1}
 T(n-2^{\ell(n)},k)\,Q_{2^{\ell(n)-k}}(x).
\]
Its meaningful domain is \(n>0\). The source separately conjectures the identity between \(Q_{2^n}\) and row \(n+1\) of A078121. The Agent 49 review separates the two statements.
