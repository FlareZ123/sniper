# An \(M=8\) derived-length-three counterexample

**Status:** explicit arithmetic witness to the higher-\(2\)-adic restricted-target frontier. The group-theoretic proof is an instance of the reusable Frobenius-induced module construction in [the general \(M=4\) dossier](nonmetabelian-cycle-witness-agent28.md). The arithmetic search is reproducible in the accompanying Python file; independent mathematical reviews are still required before promotion to the internally verified state.

The deterministic search finds
\[
p=17,\qquad q=55249,\qquad r=137,\qquad f=\operatorname{ord}_{r}(q)=17.
\]
All three primes are \(1\bmod8\), \(p\mid r-1\), and \(u=16\in\mathbb F_{137}^\times\) has order \(p\).

The exact multiplicative-order table is
\[
\begin{array}{c|rrrrrr}
 &\operatorname{ord}_{q}(p)&\operatorname{ord}_{r}(q)&\operatorname{ord}_{p}(r)&
 \operatorname{ord}_{p}(q)&\operatorname{ord}_{q}(r)&\operatorname{ord}_{r}(p)\\
\hline
 &1151&17&1&2&4604&68
\end{array}
\]
The odd-order edges form the directed cycle \(p\to q\to r\to p\); all three reverse orders are even. The six alternating-tree weights are
\[
78268, 34, 4604, 2, 5299204, 1156.
\]
Every weight is even and one is exactly \(2\), so their gcd with \(M=8\) is exactly \(2\). Thus the restricted-target tree ideal is \(2\mathbb Z/8\mathbb Z\).

Apply the general construction with \(A=\mathbb F_r^+\rtimes C_p\), \(F=\mathbb F_{q^f}\), and \(W=F^p\), where \(\mathbb F_r^+\) acts by the \(p\) diagonal characters \(\zeta^{u^j x}\) and \(C_p\) cyclically permutes the coordinates. The target \(H=W^+\rtimes A\) has derived length three, order \(q^{pf}rp\), and
\[
\lambda_{\{p,q,r\}}(H)
=rq^{(2p-1)f}(2L_{pf}(q)-L_f(q)).
\]
As \(p,q,r\equiv1\bmod8\),
\[
\lambda_{\{p,q,r\}}(H)\equiv f(2p-1)\equiv f\equiv 1\pmod8.
\]
The coefficient is therefore odd, despite the tree ideal being exactly \(2\mathbb Z/8\mathbb Z\).

This is a second explicit modulus beyond \(M=4\). It refutes extending the metabelian evenness obstruction to arbitrary targets at \(M=8\), but it does not solve the original homomorphism-divisibility conjecture or the full higher-\(2\)-adic/mixed-prime spectrum.
