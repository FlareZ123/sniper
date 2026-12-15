# Exact valuation at the binary saturation boundary

Companion to [the corrected binary congruence](../candidate-binary-agent69.md). Author-level, independent review pending.

## Theorem

For every \(q\ge4,m\ge1\), put \(A=2^q-1\), \(B=3q+m-3\). Then
$$
v_2\left(\sum_{k=0}^{2^q-1}\binom{2^q-1}{k}^{2^m+1}\right)=
\begin{cases}
B & B<A,\\
A+2 & B=A,\\
A & B>A.
\end{cases}
$$
The strict cases are established by the previous proof. Here we prove the new equality case, not simply a finite observation.

More generally, for \(q\ge5\), at the equality boundary \(m=2^q-3q+2\), if \(R=1+2^m a\) for any positive odd integer \(a\), then
$$
 F_q(R)/2^A\equiv1+3a\pmod8.
$$
This gives exact valuation \(A+2\) if \(a\equiv1\bmod8\), \(A+1\) if \(a\equiv3,7\bmod8\), and at least \(A+3\) if \(a\equiv5\bmod8\).

We use the weighted-moment lemma and harmonic polynomial approximation from the previous proof. The proofs below have only small finite base certificates.

## 1. Stable normalized derivatives

For any odd rational unit \(u\in\mathbb Z_{(2)}^\times\), define
$$
 w_m(u)=(u^{2^m}-1)/2^m,\qquad \ell(u)=\lim_{m\to\infty}w_m(u)\ \text{in }\mathbb Z_2.
$$
Every \(w_m(u)\) is divisible by 4, and \(w_{m+1}(u)-w_m(u)=2^{m-1}w_m(u)^2\) has valuation at least \(m+3\). Therefore the limit exists, \(\ell(u)\in4\mathbb Z_2\), and
$$
 \ell(u)\equiv w_m(u)\pmod{2^{m+3}}.
$$
This definition uses only stable finite modular residues. Multiplication gives
\(w_m(uv)=w_m(u)+w_m(v)+2^m w_m(u)w_m(v)\), so
\(\ell(uv)=\ell(u)+\ell(v)\) and \(\ell(-u)=\ell(u)\).

If \(z\in2^t\mathbb Z_{(2)}\), \(t\ge2\), the normalized binomial expansion and limit give
$$
 (1+z)\ell(1+z)=z+\sum_{i\ge2}\frac{(-1)^{i-2}}{i(i-1)}z^i. \tag{8}
$$
Indeed, the coefficient of \(z^i\), \(i\ge2\), in \(((1+z)^{1+2^m}-(1+z))/2^m\) tends to \((-1)^{i-2}/(i(i-1))\). The coefficient always has valuation at least \(-v_2(i(i-1))\) by the binomial coefficient identity used in the previous proof. Thus the series can be truncated uniformly modulo any fixed power of 2 before taking the limit.

Put
$$
 \Lambda_t(f)=\sum_{k=0}^{2^t-1}u_t(k)\ell(u_t(k))f(x_t(k)).
$$
The prior moment lemma, divided by \(2^m\) at \(R=1+2^m\) and passed to the stable limit, gives for every odd \(j\ge1,t\ge3\),
$$
 \Lambda_t(X^j)\equiv2^{2t-1}\pmod{2^{2t}}. \tag{9}
$$
Even monomial moments vanish by reflection, and a polynomial with coefficient loss at most \(c\) has functional valuation at least \(2t-1-c\). Each summand's coefficient \(u_t(k)\ell(u_t(k))\) is divisible by 4.

## 2. Refined moment calculation

For \(t\ge9\) and every odd positive \(j\), we claim
$$
 \frac{\Lambda_t(X^j)}{2^{2t-1}}\equiv2-j\pmod8. \tag{10}
$$
It suffices first to establish the recurrence modulo \(2^{2t+2}\)
$$
 \Lambda_t(f)\equiv\Lambda_{t-1}\big(f(2X-1)+f(2X+1)\big),\quad f(X)=X^j. \tag{11}
$$
Use \(N=2^t,M=N/2,A_s,V_s,H_s,x\) as in the previous proof. The contribution for \(V=V_s\) or \(V_{s+1}\) equals
$$
 (AV)\ell(AV)f(2x\pm1)
 =A\ell(A)Vf(2x\pm1)+AV\ell(V)f(2x\pm1).
$$
The homogeneous term gives the right-hand side of (11). Write \(V_s=1-NH_s+N^2 E_s\bmod N^3\), where \(E_s=\sum_{0\le i<j<s}(2i+1)^{-1}(2j+1)^{-1}\in\mathbb Z_{(2)}\). The difference from the homogeneous term in the first summand is
\(-N A\ell(A)H_s f(2x-1)\) (and the analogous plus term), modulo \(2^{2t+2}\), since \(4\mid\ell(A)\).

For these first-summand errors, approximate the harmonics modulo \(2^t\). Per-term coefficient divisibility 4 absorbs the approximation error modulo \(2^{t+2}\) in the inner sum. The approximating polynomial in \(x\) has loss \(c_t=1+\lfloor\log_2 t\rfloor\le t-5\) for \(t\ge9\). By (9), its \(\Lambda_{t-1}\) value has valuation at least \(2t-3-c_t\ge t+2\). Multiplying by \(N\) proves the errors vanish.

For the second summand, (8) gives modulo \(2^{2t+2}\)
$$
 V_s\ell(V_s)=-NH_s+N^2(E_s+H_s^2/2)
             =-NH_s+N^2(H_s^2-K_s/2),
$$
where \(K_s=\sum_{j=0}^{s-1}(2j+1)^{-2}\). Higher terms vanish because \(t\ge9\); replacing \(V_s-1\) by its displayed approximation introduces only terms of valuation at least \(3t-1\).

* In the linear harmonic term, use approximation modulo \(2^{t+2}\): the harmonic polynomial has degree at most \(t+2\), and \(f(2x\pm1)\) degree at most \(\lfloor(t+1)/2\rfloor\) after truncation in \(4s\). The product degree is below \(M-1\). The alternating binomial identity (4) from the previous proof gives inner sum valuation at least \(t+2\), as required.
* In the quadratic term, approximate \(H_s,K_s\) modulo 8 by polynomials of degree at most 3. For \(H_s\) this is the prior Newton formula. For \(K_s\), expand \((1+2j)^{-2}\) to degree 2 modulo 8 and sum that polynomial over \(j<s\); summing a degree-2 polynomial produces a rational polynomial of degree at most 3. The same applies with \(s+1\). Approximate \(f(2x\pm1)\) modulo 8 to degree at most 1 in \(s\). Then the product for \((2H_s^2-K_s)f(2x\pm1)\) has degree at most 7, below \(M-1\). Its sum with \(A_s\) is divisible by 8 using (4). Dividing by 2 and multiplying by \(N^2\) gives the claimed vanishing.

This proves (11).

The base value \(\Lambda_8(X)/2^{15}\equiv1\bmod8\) is certified by a single exact modular sum in [the checker](../sims/verify_binary_boundary_agent69.py). By (11) at \(j=1\), the normalized value of \(\Lambda_t(X)\) is constant modulo 8 for \(t\ge8\). For general odd \(j\), the polynomial in (11), divided by 4, is congruent modulo 8 to
$$
 jX+4\binom j3 X^3.
$$
After normalizing by \(2^{2t-1}\), equation (11), the just-proved value 1 for the linear moment, and (9) for the cubic moment show that the result is \(j+4\binom j3\bmod8\). Since \(\binom j3\) is odd exactly when \(j\equiv3\bmod4\) for odd \(j\), this residue equals \(2-j\bmod8\). This proves (10).

## 3. Refined derivative for the unsigned sum

Let
$$
 L_q=\sum_{k=0}^{2^q-1}b_k\ell(b_k),\qquad b_k=\binom{2^q-1}k.
$$
We prove
$$
 L_q/2^{3q-3}\equiv3\pmod8,\qquad q\ge4. \tag{12}
$$
For \(q=4,\dots,9\), the checker computes this directly in modulus \(2^{3q}\) using \(w_m\) with \(m=3q-3\), which suffices by Section 1. For \(q\ge10\), work modulo \(2^{3q}\). The binomial block factorization and odd sign give
$$
 L_q=\sum_s \{ A_s\ell(A_s)(V_s-V_{s+1})
       + A_s(V_s\ell(V_s)-V_{s+1}\ell(V_{s+1}))\}.
$$
Set \(N=2^q, M=N/2,d=2s+1=x+M,\lambda_s=A_s\ell(A_s)\). Expanding (8) through order 3 and using \(V_s-V_{s+1}=NV_s/d\), we get the following contributions modulo \(2^{3q}\):
$$
 N\sum_s(\lambda_s+A_s)/d
  -N^2\sum_s(\lambda_s+A_s)H_s/d
  -\frac{N^2}{2}\sum_s A_s(2H_s/d+1/d^2)
  +\frac{N^3}{6}\sum_s A_s(H_s^3-H_{s+1}^3).
$$
Here terms of degree at least 4 vanish because \(iq-v_2(i(i-1))\ge3q\) for \(i\ge4,q\ge4\). In the first-order term, \(V_s=1-NH_s+N^2E_s\bmod N^3\) makes the \(E_s\) term divisible by \(N^3\). In the quadratic term, the cross term involving \(H_s E_s\) has factor \(N^3\) even after division by 2, and all later terms vanish. In the cubic term the displayed signed sum is even, since each \(H_s^3-H_{s+1}^3\equiv1\bmod2\), \(A_s\) is odd, and \(M\) is even. Thus the cubic term also vanishes.

The ordinary term \(N\sum_s A_s/d\) vanishes: the beta integral from the previous proof gives inner valuation \(2^q-1-q\ge2q\). In the \(N^2\) term with \(A_s\), approximate \(H_s/d\) modulo \(2^q\); product degree at most \(2q-1<M-1\) gives divisibility by \(2^q\). In the term with \(\lambda_s\), approximation modulo \(2^{q-2}\) suffices because \(4\mid\lambda_s\). Coefficient loss \(c_{q-2}\le q-3\) and (9) at \(q-1\) give functional valuation at least \(2q-3-c_{q-2}\ge q\). The quadratic \(N^2/2\) term requires inner valuation at least \(q+1\); approximate \(2H_s/d+1/d^2\) modulo \(2^{q+1}\) with degree at most \(2q+1<M-1\) and use (4). This proves
$$
 L_q\equiv N\sum_s\lambda_s/d\pmod{2^{3q}}.
$$
Use \(1/d=1/x-M/x^2+M^2/(x^2d)\). The second term sums to zero by reflection; the third vanishes modulo \(2^{2q}\) since \(4\mid\lambda_s\). Approximate \(1/x\) modulo \(2^{2q-2}\) by \(x^j\) with \(j=2^{2q-4}-1\), using the odd-unit power congruence, and absorb the error with \(4\mid\lambda_s\). By (10) at \(t=q-1\) (at least 9), \(j\equiv7\bmod8\) and hence
$$
 \sum_s\lambda_s/d\equiv3\cdot2^{2q-3}\pmod{2^{2q}}.
$$
After multiplication by \(N\), this proves (12).

## 4. Equality-case valuation

Take \(q\ge5,m=2^q-3q+2\), so \(m\ge3q-3\). Section 1 gives \(w_m(b)\equiv\ell(b)\bmod2^{3q}\). For positive odd \(a\), expand \((1+2^m w_m(b))^a\); after division by \(2^m\), every term of order at least 2 has valuation at least \(m+4\ge3q\). Therefore
$$
 (F_q(1+2^m a)-2^A)/2^m\equiv a L_q\pmod{2^{3q}}.
$$
Using (12) and \(A=m+3q-3\), divide by \(2^{3q-3}\) and add the normalized ordinary term to obtain
\(F_q(1+2^m a)/2^A\equiv1+3a\bmod8\).
For \(a=1\) this is 4 modulo 8, exactly valuation \(A+2\). At \(q=4,m=6\), a direct modular sum of the 16 terms modulo \(2^{18}\) gives the same residue \(4\cdot2^{15}\); the checker verifies it. Thus the original exponent \(R=2^m+1\) has the claimed exact piecewise valuation for every \(q\ge4,m\ge1\).

No proof of the finer valuation for arbitrary \(a\equiv5\bmod8\) is claimed. All base computations are small, finite and exact. In particular no asymptotic numerical evidence substitutes for the induction.
