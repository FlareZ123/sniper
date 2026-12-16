# Arbitrary-weight small translations and a simplex theorem

Agent28, 2026-12-14. Author proof, independent review and external novelty assessment pending. This is a genuine infinite affirmative subclass of Defant Question 9.4, not a resolution of the general tree question.

## Theorem

Let r>=1, D>=0 and d_1,...,d_r in {0,1}, with c=sum d_i<=D. Define
\[
Q_n(y)=\sum_{j=0}^{\lfloor n/2\rfloor}\frac{(2j)!}{j!(j+1)!}\binom n{2j}y^j,\quad
G_{r,D,c}(y)=\sum_{\substack{n_1+\cdots+n_r=D\\n_i\ge d_i}}\prod_i Q_{n_i}(y).
\]
Every zero of G is strictly negative. Consequently the Narayana sum over all compositions q_i>=1+d_i, sum q_i=D+r, is real-rooted. For r=2 this is exactly the source's single-edge zonotope for arbitrary positive edge weight m=D-c and both endpoint translations in {1,2}. This covers an unbounded weight range not covered by the six-shift theorem (which has a different, arbitrary-coefficient scope).

More precisely, for c=0 the gamma coefficient at j is
\[
g_j^{(0)}=\frac{r(D+r-1)!}{j!(D-2j)!(r+j)!}\qquad(0\le 2j\le D).
\]
For c>=1 it is
\[
g_j^{(c)}=
\frac{(D-j-1)^{\underline{c-1}}\,[rD-(r-c)j]\,(D+r-c-1)!}
{j!(D-2j)!(r+j)!}.
\tag{1}
\]
The falling product is 1 when c=1 and is zero if c-1>D-j-1. Thus the gamma degree is min(floor(D/2),D-c). D=0 has c=0 and G=1.

## Proof: unrestricted compositions

Write eta_n(t)=t^n Q_n(-1/t^2). Catalan generating functions give E(z)=sum eta_n(t)z^n=1+tz E-z^2 E^2: indeed the coefficient form follows from
\[
E(z)=\frac{1}{1-tz}\sum_{j\ge0}C_j\left(\frac{-z^2}{(1-tz)^2}\right)^j.
\]
Put F=zE, so F=z(1+tF-F^2). Lagrange inversion yields
\[
[z^D]E(z)^r=\frac r{D+r}[u^D](1+tu-u^2)^{D+r}
=\sum_{2j\le D}(-1)^j g_j^{(0)}t^{D-2j}.
\]
The constant gamma coefficient is the number binom(D+r-1,r-1) of unrestricted compositions.

For clarity, the signed sum divided by that number equals
\[
(t^2+4)^{D/2}p_D^{r+1/2}\left(\frac{t}{\sqrt{t^2+4}}\right),
\tag{2}
\]
where p_n^lambda=C_n^lambda/C_n^lambda(1) is the normalized Gegenbauer polynomial. Here is a direct recurrence check, independent of any asymptotic identity. Write a_{n,j}=n!r!/[j!(n-2j)!(r+j)!], with out-of-range a=0, and H_n=sum (-1)^j a_{n,j}t^{n-2j}. Factorial cancellation gives
\[
(n+2r+1)a_{n+1,j}
=(2n+2r+1)a_{n,j}-n a_{n-1,j}+4n a_{n-1,j-1}.
\]
This holds for n>=1 including the boundaries (j=0 and the top possible j), so
\[
(n+2r+1)H_{n+1}=(2n+2r+1)tH_n-n(t^2+4)H_{n-1}.
\]
With H_0=1 and H_1=t this is exactly the normalized Gegenbauer recurrence
(n+2lambda)p_{n+1}=2(n+lambda)w p_n-n p_{n-1} after the substitution in (2). For lambda=r+1/2>0 the classical Gegenbauer polynomials are orthogonal with positive weight (1-w^2)^{lambda-1/2} on (-1,1), and have n distinct roots there. The substitution t=2w/sqrt(1-w^2) bijects (-1,1) and the real line. Hence H_D has D simple real roots, so G_{r,D,0} has floor(D/2) distinct strictly negative roots. Indeed each nonzero root pair ±t of H maps to a negative root -1/t^2, and the degree formula accounts for all of them.

## Proof: arbitrarily many lower bounds of one

Inclusion-exclusion over the c forbidden zero coordinates gives
\[
g_j^{(c)}=\sum_{k=0}^c(-1)^k\binom ck
\frac{(r-k)(D+r-k-1)!}{j!(D-2j)!(r-k+j)!}.
\]
For D>0 the r-k=0 summand is zero; it is correctly represented by this expression. Fix j and set n=D-j-1>=0. Apart from the fixed factorial denominator, the sum is the c-th backward difference at r of the polynomial f(s)=s(s+j+1)_{n}, where the rising product is denoted by (x)_n. Since the backward difference of (s+j+1)_n is n(s+j+1)_{n-1}, the discrete product rule gives, for 1<=c<=n,
\[
\nabla^c f(r)=r n^{\underline c}(r+j+1)_{n-c}
+c n^{\underline{c-1}}(r+j)_{n-c+1}
=n^{\underline{c-1}}(r+j+1)_{n-c}[rD-(r-c)j].
\]
For c=n+1 the difference is (n+1)! (f is monic of degree n+1), also the stated factorial formula because rD-(r-c)j=c(r+j). If c>n+1 the difference and the falling product both vanish. This proves (1).

Let Theta=y d/dy. A polynomial P with positive constant and only negative real roots retains that property under A-Theta when A>=deg P (unless P is constant and A=0, which we do not use). To see this first assume simple roots -rho_i, rho_i>0. Away from the roots,
\[
\frac{(A-\Theta)P(y)}{P(y)}=A-\deg P+\sum_i\frac{\rho_i}{y+\rho_i}.
\]
It is strictly decreasing between poles, ranges from +infinity to -infinity on every interval between consecutive poles, and if A>deg P has one additional root to the left of the leftmost pole (as the limit at -infinity is positive). When A=deg P the top coefficient vanishes and the intervening roots account for the new degree. The output constant is A P(0)>0. Repeated roots follow by a limit, with no possible zero root because the constant stays positive. For a nonzero constant P, A>0 just scales it.

For c>=1 formula (1) expresses G_{r,D,c} as the positive scalar (D+r-c-1)!/[r(D+r-1)!] times
\[
[rD-(r-c)\Theta]\prod_{h=1}^{c-1}(D-h-\Theta)G_{r,D,0}.
\tag{3}
\]
Apply the factors h=1,2,...,c-1 in that order. Initially the degree is floor(D/2); whenever D-h equals the current degree, the operator lowers the degree by exactly one, so each subsequent D-h remains at least the degree. All D-h>=1 since c<=D. The last operator has A=rD/(r-c)>=D when r>c, and is the positive scalar rD when r=c. Therefore every intermediate and final polynomial has only strictly negative zeros. The constant is positive and the coefficient formula gives the claimed degree. This completes the proof.

## Source correspondence and scope

For N_q(x)=sum_{k=1}^q (1/q)binom(q,k)binom(q,k-1)x^k, its standard gamma expansion is N_q=x(1+x)^{q-1}Q_{q-1}(x/(1+x)^2). Thus the original simplex sum is x^r(1+x)^D G_{r,D,c}(x/(1+x)^2). For each negative gamma root -rho the corresponding factor rho(1+x)^2+x has two strictly negative real roots (discriminant 1+4rho>0); the remaining factor is (1+x)^{D-2deg G}. This proves real-rootedness including all endpoints. Nonnegative coefficients give log-concavity by Newton's inequalities.

For the source's single edge, q_1=a_1+k, q_2=a_2+m-k for k=0,...,m, each lattice point counted once; putting d_i=a_i-1 gives exactly the theorem when a_i in {1,2}. This is uniform allocation, not arbitrary coefficients. Products also apply to disjoint such simplex components. For arbitrary trees, overlap of the allocation constraints remains the unresolved obstruction. The larger simplex itself is not a tree zonotope when r>=3, so it is an auxiliary theorem and is not counted as an original answer.

## Reproduction

Run python3 sims/simplex-agent28.py from this problem directory. The standard-library checker compares the factorial formula to literal composition dynamic programming, evaluates exact primitive signed Sturm sequences using positive normalization throughout, and checks the normalized Gegenbauer recurrence. Executed locally: PASS: 1684 literal composition DP cases, 19204 exact coefficients, 1684 exact negative-root counts, 3680 recurrence identities. The analytic proof is all-degree; these checks are supplementary. No Lean formalization or independent review is claimed at this checkpoint.
