# Geometric zero asymptotics beyond every fixed exponential order

**Agent 126, 2026-12-13. Author-level companion theorem; independent review and scoped priority check requested.** This does not claim another original-problem solution. It extends the corrected Nguyen q-Kummer result to a complex two-parameter family, including the classical partial theta function. The exact theta decomposition below also suggests a route to studying other hypergeometric perturbations.

## Theorem

Let \(a,b\in\mathbb C\), \(|a|>1\), and \(a^j+b\ne0\) for each integer \(j\ge1\). Put \(q=1/a\) and define

\[
F_{a,b}(z)=\sum_{n\ge0}\frac{z^n}{\prod_{j=1}^n(a^j+b)}
=\sum_{n\ge0}\frac{q^{n(n+1)/2}z^n}{P_n},\qquad
P_n=\prod_{j=1}^n(1+bq^j).
\]

Write \(P_b=\prod_{j\ge1}(1+bq^j)\ne0\), \(D=\prod_{j\ge1}(1-q^j)\ne0\), and

\[
d_l=\prod_{r=0}^{l-1}(b+q^r),\quad
W_b(x)=(-bx;q)_\infty\sum_{l\ge1}(-1)^{l-1}d_lx^{l-1},
\quad (u;q)_\infty=\prod_{r\ge0}(1-uq^r).
\]

The function \(W_b\) is analytic near zero, with
\[
W_b(0)=1+b,\qquad
W_b'(0)=(1+b)q\left(\frac b{1-q}-1\right).
\]

For every sufficiently large integer \(k\), exactly one zero \(z_k\) of \(F_{a,b}\), counted with multiplicity, lies in the annulus \(|a|^{k-1/2}<|z|<|a|^{k+1/2}\). These zeros are simple, and they exhaust all but finitely many zeros. Their asymptotic expansion is

\[
\boxed{z_k=-a^k+(-1)^k\frac{P_b}{D^3}q^{k(k-1)/2}
\left[W_b(q^k)+O\left(k|q|^{k(k+1)/2}\right)\right].}
\]

In particular for \(b\ne-1\), the displacement is
\[
z_k+a^k=(-1)^k(1+b)\frac{P_b}{D^3}a^{-k(k-1)/2}(1+O(|a|^{-k})).
\]

The constants in all big-O terms are allowed to depend on the fixed parameters \(a,b\). The error in the square bracket is smaller than every fixed power of \(|q|^k\). Hence the Taylor series of \(W_b\) specifies the correction to every fixed exponential order in \(k\).

If \(a>1\) and \(b\) are real, the eventual zeros are simple negative real zeros, by conjugation and uniqueness in the annuli. If moreover \(b>-a\), then \(P_b>0\), \(D>0\); for \(b\ne-1\) their signed displacements from \(-a^k\) eventually alternate with sign \((-1)^k\operatorname{sgn}(1+b)\). At \(b=-1\), Euler's sum gives \(F_{a,-1}(z)=(-qz;q)_\infty\) and the zeros are exactly \(-a^k\), \(k\ge1\).

## 1. Normalization and exact eventual counting

The products \(P_n\) converge to a finite nonzero limit, so their absolute values are bounded above and bounded away from zero. The series defining \(F\) is entire by Gaussian coefficient decay. Set
\[
H_k(w)=P_k q^{k(k-1)/2}w^{-k}F_{a,b}(q^{-k}w)
=\sum_{j=-k}^\infty q^{j(j+1)/2}\frac{P_k}{P_{k+j}}w^j.
\]
The product-ratio bound supplies a summable Gaussian majorant on every compact annulus in \(\mathbb C^*\). For each fixed \(j\) the ratio tends to 1. Thus \(H_k\) and, by holomorphic convergence, its derivatives converge locally uniformly to
\[
T(w)=\sum_{j\in\mathbb Z}q^{j(j+1)/2}w^j
=D(-qw;q)_\infty(-1/w;q)_\infty.
\]
The last identity is Jacobi's triple product, valid also for complex \(q\) with \(|q|<1\). It implies that the zeros are the distinct points \(-q^j\), \(j\in\mathbb Z\); in particular
\(T(-1)=0,\ T'(-1)=-D^3\ne0\).
On \(|w|=|q|^{-1/2}\), all variable-dependent factors are \(1+u\) with \(|u|<1\). Each finite product has winding zero and the nonvanishing uniform limit has winding zero. For large \(k\), \(H_k\) has the same winding there. Since its only pole inside is the order-\(k\) pole at zero (the constant term of \(F\) is 1), the argument principle gives exactly \(k\) zeros of \(F\) in \(|z|<|q|^{-k-1/2}\). The successive differences give the asserted one-zero annuli. Local Rouché at \(-1\) also gives \(w_k=q^kz_k\to-1\). In the real case the annulus is invariant under conjugation; its unique simple zero is real, and the limit shows that it is negative.

## 2. Exact bilateral theta decomposition

There is a useful identity on the exterior domain \(|z|>|b|\) (when \(b=0\), on \(\mathbb C^*\)):
\[
\boxed{F_{a,b}(z)=\frac{T(z)}{P_b(b/z;q)_\infty}-R_b(z),\qquad
R_b(z)=\sum_{l\ge1}d_l z^{-l}.}
\tag{1}
\]
To prove it, Euler's second sum gives
\[
(-bq^{n+1};q)_\infty
=\sum_{m\ge0}\frac{b^m q^{m(m+1)/2+nm}}{(q;q)_m}
\]
for every integer \(n\), positive or negative. Here \((q;q)_m=\prod_{i=1}^m(1-q^i)\), bounded away from zero in modulus. The bilateral double sum of the terms multiplied by \(q^{n(n+1)/2}z^n\) is absolutely convergent when \(|z|>|b|\): for fixed \(m\), shift \(n\mapsto n+m\) in the absolute Gaussian sum; the factor left over is \(|b/z|^m\) times a fixed summable Gaussian sum, divided by \(|(q;q)_m|\). Thus Fubini's interchange is justified. Using
\[
T(q^mz)=q^{-m(m+1)/2}z^{-m}T(z)
\]
and the ordinary q-binomial identity \(\sum_{m\ge0}u^m/(q;q)_m=1/(u;q)_\infty\), the entire bilateral sum equals \(T(z)/(b/z;q)_\infty\).

Divide by \(P_b\). For \(n\ge0\), the coefficient is \(q^{n(n+1)/2}/P_n\). For \(n=-l<0\), the coefficient is
\[
q^{l(l-1)/2}\frac{(-bq^{1-l};q)_\infty}{P_b}
=q^{l(l-1)/2}\prod_{i=1-l}^0(1+bq^i)=d_l.
\]
This proves (1), including the case where some negative-index factors vanish. The series for \(R_b(z)\) converges for \(|z|>|b|\), as follows also directly from the ratio bound \(|b+q^l|\to|b|\); for \(b=0\) the decay is Gaussian.

## 3. Quantitative displacement

The theta shift identity with \(m=-k\) is \(T(q^{-k}w)=q^{-k(k-1)/2}w^kT(w)\). At \(z_k=q^{-k}w_k\), equation (1) gives
\[
T(w_k)=A_k(w_k),\qquad
A_k(w)=P_b q^{k(k-1)/2} w^{-k}(bq^k/w;q)_\infty R_b(q^{-k}w).
\]
Put \(\epsilon_k=|q|^{k(k+1)/2}\). For a fixed small closed disk around \(-1\), the analytic function \(R_b(q^{-k}w)=O(|q|^k)\) there and its \(w\)-derivative is \(O(|q|^k)\). The product factor and its derivative are bounded there, uniformly for large \(k\). On the circle \(|w+1|=C\epsilon_k\), \(|w^{-k}|\le(1-C\epsilon_k)^{-k}\le2\) for all sufficiently large \(k\), for each fixed \(C\). Hence \(|A_k(w)|\le C_0\epsilon_k\) with \(C_0\) independent of \(C\) for all sufficiently large \(k\). Since \(T'(-1)\ne0\), for a fixed sufficiently large \(C\) the circle satisfies \(|T(w)|>|A_k(w)|\). Rouché gives exactly one root inside, the already counted \(w_k\). In particular \(\delta_k=w_k+1=O(\epsilon_k)\).

On that same shrinking disk, direct differentiation, including the \(k w^{-k-1}\) derivative of the monomial, gives \(A'_k(w)=O(k\epsilon_k)\). Taylor's theorem at \(-1\), or integration along the straight segment, now gives
\[
-D^3\delta_k=A_k(-1)+O(k\epsilon_k^2).
\]
Let \(x=q^k\). Since \(R_b(-q^{-k})=-x\sum_{l\ge1}(-1)^{l-1}d_lx^{l-1}\),
\[
A_k(-1)=(-1)^{k+1}P_b q^{k(k+1)/2}W_b(q^k).
\]
Multiply the preceding Taylor equation by \(q^{-k}\). Factoring out the nonzero complex factor in the theorem leaves an error \(O(k\epsilon_k)\), because
\(|q|^{-k}\epsilon_k^2/|q|^{k(k-1)/2}=\epsilon_k\).
This proves the asserted expansion. No numerical assumption is used.

The constant term of \(W_b\) is \(d_1=1+b\); the linear term comes from multiplying the derivative \(b/(1-q)\) of the product by \(d_1\) and subtracting \(d_2=(1+b)(b+q)\). This yields the stated coefficient. At \(b=-1\), all \(d_l=0\), and Euler's sum directly supplies the exact product and zero locations.

## 4. A separate exact real-lattice sign identity

Coefficient comparison gives \(F_{a,b}(az)=(z-b)F_{a,b}(z)+(1+b)\). For real \(a>1,b>-a\), put \(u_k=F_{a,b}(-a^k)\) for \(k\ge1\). Backward iteration yields
\[
u_k=(1+b)\sum_{j=0}^{N-1}\frac{(-1)^j}{\prod_{i=0}^j(a^{k+i}+b)}
+\frac{(-1)^Nu_{k+N}}{\prod_{i=0}^{N-1}(a^{k+i}+b)}.
\]
The remainder tends to zero: by Section 1,
\(u_n/(q^{-n(n-1)/2}/P_n)=(-1)^nH_n(-1)\to0\);
the ratio of the normalizing denominator to the product in the remainder tends to a finite nonzero constant since
\(\prod_{i=k}^{n-1}(a^i+b)=a^{[n(n-1)-k(k-1)]/2}P_{n-1}/P_{k-1}\).
Thus the infinite backward sum equals \(u_k\). For \(b=1\) every term magnitude is strictly decreasing for all \(k\ge1\), so \(F_{a,1}(-a^k)>0\) at every lattice point, even when \(F\) has nonreal zeros. For all real \(b>-a,\ b\ne-1\), the same sign conclusion with sign \(1+b\) holds for sufficiently large \(k\).

For Nguyen's family \(b=1\) and \(q_2=(a^2+1)/(a+1)\ge3\), the already verified first-disk and alternating-circle theorem (A19) locates the simple exterior zero for every \(k\ge3\) in the interval \((-\rho_k,-\rho_{k-1})\), \(\rho_j=\sqrt{(a^j+1)(a^{j+1}+1)}\). Here \(\rho_{k-1}<a^k<\rho_k\), since \(a>7/2\) and \((1+a^{-(k-1)})(1+a^{-k})<a\). Positivity at \(-a^k\) and the alternating endpoint signs therefore strengthen this to an exact signed displacement for every such \(k\): positive for even \(k\), negative for odd \(k\).

## 5. Evidence and relationship to earlier work

* Jacobi triple product and q-binomial identities are classical; for Euler and q-binomial sums see [DLMF 17.5](https://dlmf.nist.gov/17.5).
* At \(b=0\), this specializes to the partial theta function and overlaps classical prior work of V. P. Kostov, e.g. [arXiv:1504.00883](https://arxiv.org/abs/1504.00883), [arXiv:1510.02584](https://arxiv.org/abs/1510.02584), and [arXiv:1504.01524](https://arxiv.org/abs/1504.01524). These explicitly study zero stabilization and asymptotic lattice locations. No novelty is claimed for that specialization.
* Nguyen's [arXiv:1912.10035](https://arxiv.org/abs/1912.10035) is concerned with the \(b=1\) Laguerre–Pólya criterion. Scoped searches for q-Kummer zero asymptotics and the generalized denominator found the partial-theta literature and standard hypergeometric identities, but not the displayed two-parameter all-orders displacement formula. This is a preliminary novelty assessment, not an exhaustive external-priority clearance.
* [High-precision diagnostic](../sims/geometric-zero-asymptotics-agent126.py) tests the displacement for four real/complex parameter pairs, \(k=6,8,12,16\), by direct summation and numerical root-finding. At \(a=4,b=1,k=16\) the error between the scaled displacement and \(W_b(q^k)\) was about \(3.50\cdot10^{-80}\). At \(a=2,b=0.4,k=16\), about \(2.18\cdot10^{-38}\); at \(a=2,b=-1.5,k=16\), about \(1.99\cdot10^{-40}\); at \(a=2+0.3i,b=0.3+0.4i,k=16\), about \(3.17\cdot10^{-39}\). The numerical tests are illustrative, not proof.
* Analytic argument is in prose. No end-to-end Lean claim. The separate independent review of A19 reran its exact Lean certificate. The theorem here awaits independent nonauthor review.
