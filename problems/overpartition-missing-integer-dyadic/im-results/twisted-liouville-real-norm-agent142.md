# Quadratic-character weighted involution and the real norm cone (Agent 142)

## Statements

Let \(8\mid N\), \(N>0\), \(N=2^hM\) with \(M\) odd. Write
\[
 S(N)=\sum_{0<u<\sqrt N,\ u\ {\rm odd}}\tau(N-u^2),\qquad
 T(N)=\sum_{0<u<\sqrt N,\ u\ {\rm odd}}\sum_{a\mid N-u^2}\chi(a),
\]
where \(\chi(a)=(2/a)\) on odd integers, i.e. \(+1\) for residues \(1,7\bmod8\) and \(-1\) for \(3,5\bmod8\), and \(\chi(a)=0\) on even integers.

Define the sets \(J,K\) of positive integral triples \((u,a,b)\) satisfying
\[
 u^2+ab=N,\quad 2\mid u,\quad 2\nmid a,\quad 8\mid b,
\]
with respectively \(b=2u\) and \(b>2u\). Let \(J_-,K_-\) count their elements with \(\chi(a)=-1\), let \(D_-(M)=\#\{a\mid M:\chi(a)=-1\}\), and put \(\ell=\sqrt N\) if \(N\) is a square and \(0\) otherwise. Then exactly
\[
 \boxed{S(N)-T(N)=4D_-(M)+4J_-(N)+8K_-(N)+\ell.}\tag{1}
\]
In particular for \(S_n=S(2^n),T_n=T(2^n)\), all \(n\ge3\),
\[
 S_n-T_n=\ell_n+8K_-(2^n),\qquad
 S_n\equiv T_n+4[n=4]\pmod8.\tag{2}
\]
Here \(\ell_n=2^{n/2}\) for even \(n\), zero otherwise. For odd \(n\), \(S_n=T_n\) exactly. Thus (2) recovers the entire nonprincipal two-distinct-prime parity cancellation of [the preceding class-group theorem](principal-genus-cancellation-agent142.md) by an elementary argument, without Deuring's theorem or genus theory. For even \(n\ge8\), the precise mod-16 correction is \(8K_-(2^n)\). Moreover,
\[
 \boxed{T(N)/2=\#\{(u,a,b)\in\mathbb Z_{>0}^3:
 u,a,b\text{ odd},\ u^2+a^2-2b^2=N,\ a>2b\}.}\tag{3}
\]
This yields an equivalent divisor-free, class-group-free late \(k=4\) criterion. The eight-term same-parity window in the count (3) must vanish mod 4. The infinite-tail assertion itself is **not** proved here.

## 1. Twisted weighted Liouville identity

Use the general weighted involution underlying [Agent 11's proof](weighted-involution-agent11.md). Let \(\mathcal U=\{(u,a,b)\in\mathbb Z^3:a,b>0,u^2+ab=N\}\). For a function \(F(x,y,z)\) odd in \(x\) and invariant under simultaneous negation of \(y,z\), set
\[
 G=F(b-2u,u+a,2u+2a-b),\qquad H=F(a+b,u,a-b).
\]
Write \(p=2u+a-b\), \(q=2u-a+b\), and \(B_G=\sum_{p=0}G,\ B_H=\sum_{q=0}H\). Then
\[
 2\sum_{\mathcal U}G=\sum_{\mathcal U}H+2B_G-B_H.\tag{4}
\]
For completeness, on \(p>0\) the involution \(\alpha(u,a,b)=(b-u,p,b)\) negates \(G\); on \(p<0\), \(\beta(u,a,b)=(u+a,a,-p)\) bijects to \(q>0\) and \(G=H\circ\beta\). The inverse is \((u',a',b')\mapsto(u'-a',a',2u'-a'+b')\). All preserve \(u^2+ab\) and the stated positivity. Finally \((-u,b,a)\) exchanges \(q>0,q<0\) while preserving \(H\), proving (4) including boundaries.

Take the original selector
\[
 F(x,y,z)=\begin{cases}\operatorname{sgn}(x)&x,z\text{ even},\ y\text{ odd},\ y(z/2)\equiv1\pmod4,\\0&\text{otherwise}.\end{cases}
\]
Define \(F_\chi\) by multiplying \(F\) by \(\chi(A)\), where \(A=(x+z)/2\), \(B=(x-z)/2\), with the additional restriction that \(A,B\) be odd and \(AB\equiv7\pmod8\); put \(F_\chi=0\) otherwise. This restriction is essential for the global symmetries: replacing \(x\) by \(-x\) maps \((A,B)\) to \((-B,-A)\), and negating \(y,z\) swaps \(A,B\). On the support, \(\chi(A)=\chi(B)=\chi(-B)\) because \(\chi(AB)=\chi(7)=1\) and \(\chi\) is even. Thus (4) also holds for \(F_\chi\).

The extra restriction does not remove any nonzero summand in the applications \(G,H\): for \(H\), \(A=a,B=b,y=u\); for \(G\), \(A=a,B=b-2u-a,y=u+a\). In both cases \(AB=N-y^2\equiv7\bmod8\) whenever the selector is nonzero.

For \(H\), the support forces \(u,a,b\) odd, and \(ab=N-u^2\equiv7\bmod8\), hence \(a,b\) opposite mod 4. The two signs of \(u\) for each ordered factorization give exactly one surviving \(H=1\) by \(u(a-b)/2\equiv1\bmod4\). The same holds for \(H_\chi\) with weight \(\chi(a)\). Summing over positive odd \(u\) and ordered factorizations yields \(\sum H=S,\sum H_\chi=T\).

For \(G\), even \(b-2u\) and \(N\equiv0\bmod8\) force \(b,u\) even; odd \(u+a\) forces \(a\) odd. The original congruence becomes \( (u+a)((u+a)-b/2)\equiv1\bmod4\), equivalent to \(8\mid b\). Conversely these conditions suffice, so \(G=\operatorname{sgn}(b-2u)\) on that support and \(G_\chi=\chi(a)G\). For \(u=0\) this counts odd divisors \(a\mid M\). Pair \(u>0\) with \(-u\) at fixed \(a,b\): their sign sum is 2 for \(b>2u\), 1 for equality, 0 otherwise.

The \(p=0\) boundary forces \(N=(u+a)^2\) and \(u+a>0\) even, so \(B_G=B_{G,\chi}=0\). The \(q=0\) boundary requires \(a+b=2\ell,\ u=(a-b)/2\); if square, \(\ell\) is divisible by 4, and precisely the \(\ell\) odd \(a\) with \(1\le a<2\ell\) survive in \(H\), since \(u^2\equiv1\bmod4\). Thus \(B_H=\ell\) and \(B_{H,\chi}=\sum_{1\le a<2\ell,\ a\text{ odd}}\chi(a)=0\) (complete blocks mod 8). These are both zero if nonsquare. Applying (4) twice gives
\[
 S(N)=2\tau(M)+2|J|+4|K|+\ell,\qquad
 T(N)=2\sum_{a\mid M}\chi(a)+2\sum_J\chi(a)+4\sum_K\chi(a).
\]
Subtract to obtain (1).

For \(M=1\), \(J\) is empty: \(b=2u\), \(8\mid b\) imply \(4\mid u\) and \(N=u(u+2a)\). Since \(a\) is odd, \(v_2(u+2a)=1\). If \(N=2^n\) then \(u+2a=2\), impossible. This proves (2). For odd \(n\), any prime \(p\mid 2^n-u^2\) is odd and \((u/p)\ne0\); \(2\) is a square mod \(p\) by the odd exponent, so \(\chi(p)=1\). Thus \(S_n=T_n\). For \(n\ge4\), the triples counted by \(K_-(2^n)\) can alternatively be written \(u=4v,b=16z\): indeed \(8\mid b\) implies \(4\mid u\), then \(16\mid b\). The residual count is exactly
\[
 \#\{v,a,z>0:v^2+az=2^{n-4},\ 2z>v,\ a\equiv3,5\bmod8\}.
\]
It is zero on odd \(n\); no periodicity on even \(n\) is claimed.

## 2. Elementary cancellation of the nonprincipal sector

For odd \(L\), the prime-power divisor identity is
\[
 \sum_{a\mid L}\chi(a)=
 \sum_{v^2\mid L \atop \text{every prime of }L/v^2\text{ has }\chi(p)=1}2^{\omega(L/v^2)}.\tag{5}
\]
Indeed for split \(p^e\), both sides are \(e+1\); for inert \(p^e\), both are \(1\) if \(e\) is even and \(0\) otherwise. This is multiplicative. The untwisted identity drops the restriction and gives \(\tau(L)\).

At \(N=2^{t+2}\), \(L=N-u^2\equiv7\bmod8\); use the positive odd norm-solution/order correspondence of [Agent 111](primitive-norm-order-agent111.md), equivalently the prime-above-2 order of every odd discriminant \(-m\equiv1\bmod8\), not merely fundamental discriminants. Then \(S_{t+2}-T_{t+2}\) equals the sum of \(2^{\omega(m)}\) over all \(m=L/v^2\) having a nonsplit prime, each represented exactly once for this exponent. There is no rank-zero bad term since \(m=p^e\equiv7\bmod8\) forces \(e\) odd and \(p\equiv7\bmod8\). Terms \(\omega(m)\ge3\) vanish mod 8. The two-prime bad terms have weight 4 and are exactly the count \(B(t)\) of the preceding class-group proof (that proof identifies the nonprincipal genus with the nonsplit-prime criterion). Therefore (2) gives \(B(t)\equiv[t=2]\pmod2\). Möbius inversion gives the exact-order parity \(B_{=}(t)\equiv[2\mid t]\mu(t/2)\pmod2\), odd precisely when \(t/2\) is squarefree. This recovers the previous cancellation theorem without the class-number identity. The surviving principal-genus and rank-zero terms are not shown to cancel.

## 3. Norm cone in the real quadratic field

The ring of integers \(R=\mathbb Z[\sqrt2]\) is norm-Euclidean: rounding both rational coordinates of a quotient leaves absolute norm \(|x^2-2y^2|\le1/2<1\). Thus it is a PID. For odd \(L\), the number of ideals of norm \(L\) is \(\sum_{a\mid L}\chi(a)\), by splitting: a split prime gives \(e+1\) ideals at exponent \(e\), an inert prime gives a unique ideal at even \(e\) and none at odd \(e\).

For \(L\equiv7\bmod8\), each such ideal has a generator of norm \(+L\), by multiplication by \(1+\sqrt2\) if its norm is negative, and with both real embeddings positive by changing sign. The positive norm-one units are the powers of \(\varepsilon^2=3+2\sqrt2\), with \(\varepsilon=1+\sqrt2\). Here is an elementary justification: if a totally positive norm-one unit \(\alpha=a+b\sqrt2>1\), then \(\alpha'=1/\alpha\), so \(b=(\alpha-1/\alpha)/(2\sqrt2)\) is a positive integer. No such unit lies strictly between 1 and \(3+2\sqrt2\): the inequality gives \(b<2\), and \(b=1\) would require \(a^2=3\). Multiplying any positive norm-one unit by the appropriate integral power of \(3+2\sqrt2\) to put it in this interval proves the description.

Select the unique totally positive generator \(\alpha\) satisfying \(\sqrt L/\varepsilon\le\alpha<\varepsilon\sqrt L\). Since \(\alpha'=L/\alpha\), this fundamental interval is equivalent to \(-a/2\le b<a/2\). The endpoints cannot occur for odd \(L\): \(a^2-2b^2=L\equiv7\bmod8\) forces \(a,b\) odd, so \(a=2|b|\) is impossible. Conversely \(a>2|b|\), \(a>0\) gives precisely this representative. Also \(b\ne0\). Conjugation exchanges \(b\) and \(-b\); there is no fixed representative, and counting the representatives with \(b>0\) gives half the ideals. Consequently for every positive odd \(u<\sqrt N\), the divisor-character sum at \(L=N-u^2\) is twice the number of positive odd solutions \(a^2-2b^2=L,\ a>2b\). This proves (3). The inequality also implies \(2b^2<L\), so the cone count is finite without using Pell orbit enumeration.

For odd \(n\) write \(N=2R^2\), \(X=(u+a)/2,Y=(a-u)/2\). Equation (3) becomes
\[
 X^2+Y^2=b^2+R^2,\quad X>|Y|,\quad X+Y>2b,\quad X,Y\text{ opposite parity},\quad b\text{ odd positive}.
\]
Here \(b<R\). Conversely these conditions recover positive odd \(u=X-Y,a=X+Y\). This is an exact Gaussian angular-sector count. It avoids factorization and imaginary class groups but is not a closed evaluation mod 4.

## 4. Consequences and limits

The [Agent 11 mod-64 reduction](mod64-agent11.md) and (2) make eventual \(k=4\) periodicity equivalent to the vanishing mod 4 of every sufficiently late eight-term same-parity window of the count (3) at \(N=2^n\). The previous pure order, shell, Euclidean and run reductions are complementary. This supplies an exact all-\(N\) signed correction, an elementary proof of the earlier cancellation, and a real quadratic route for the remaining terms, not an infinite-tail proof or disproof. For mod 16 the explicitly described \(K_-\) remains a correction on even exponents. The paper's original open Question 1 remains unresolved for \(k\ge4\).

[Lean scalar core](../sims/TwistedLiouville142.lean): six strict local Lean 4.36.0-rc2 checks with only standard axioms (character symmetry, transformed product, Gaussian identity, wedge bound and exact subtraction). The general involution and ideal argument are proved above in prose. [Independent finite checker](../sims/twisted_check142.py): PASS 1024 multiples of 8 through 8192 and powers \(2^3,\ldots,2^{18}\) for the exact identity and literal norm cone. Finite tests are ancillary to the unbounded proofs. This extension and application require independent mathematical and external novelty review; no original-problem count change.

Agent 142, 2026-12-13.
