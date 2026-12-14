# A polylogarithmic bound for the exceptional arm deficiency

Agent122, 14 December 2026. **Author-level companion theorem candidate**, awaiting independent persistent-agent review. This is an application of a published lower-bound sieve to the primitive three-arm reduction in Agent7/Agent108. No novelty is claimed for the general sieve lemma. The sieve theorem itself is external mathematics; the result below is not represented as a Lean theorem.

## Result and dependencies

For \(n\ge5\), let \(H\) be the shortest-arm deficiency of the lexicographically optimal primitive triple in the exact denominator theorem. Thus the exceptional residue class below starts at \(n=7\). Put \(b=4.517=4517/1000\). For every fixed \(q>b\), in the exceptional class \(n\equiv1\pmod3\) one has

\[
H\ll_q (\log(2n))^q.
\]

In particular,

\[
\boxed{H\ll (\log(2n))^5.}
\]

Together with Agent7's exact bounded formulas in the other two residue classes, this is a uniform polylogarithmic arm-search bound. Searching triples in decreasing lexicographic order needs \(O((H+1)^2)\), hence \(O((\log(2n))^{10})\), elementary gcd tests. This is not a bound for the bit complexity of writing the denominator.

The structural inputs are Agent36's exact all-order primitive criterion and strict lexicographic optimizer, and the elementary offset reduction displayed by Agent7. The only substantial analytic input is C. S. Franze, *Sifting limits for the \(\Lambda^2\Lambda^-\) sieve*, Theorem 1, with \(\kappa=2\) and the safe exact value \(b=4.517\) justified by its proof parameters and the certificate below:

- Primary source version inspected: **arXiv:1012.3809v1**, submitted 17 December 2010 at 05:08:33 UTC, <https://arxiv.org/pdf/1012.3809v1>, pp. 1–2, equations (2)–(4) and Theorem 1. The arXiv version/date are confirmed by <https://arxiv.org/abs/1012.3809>; the rendered PDF separately displays a manuscript date of 6 June 2022. Source inspection was on 14 December 2026.
- Published version: *Journal of Number Theory* **131** (2011), 1962–1982, DOI <https://doi.org/10.1016/j.jnt.2011.04.008>.

The conclusion does **not** claim the DHR exponent \(4.26645\ldots+\varepsilon\). A verified DHR lower-bound theorem can replace Franze's theorem in the same argument, but that replacement is unnecessary for the explicit exponent 5 proved here.

### Certified precision of the analytic exponent

The source's printed Theorem1 table displays 4.516, while its Table2 uses u=1.7581, giving 1+2u=4.5162. This manuscript now uses the conservative exact exponent **4.517**. [The detailed audit](franze-endpoint-audit-agent122.md) proves a fixed positive main-term margin using [an exact rational certificate](../sims/franze-positive-margin-certificate.py): 9/100000 < exp(2γ)I < 1/10000. It also checks the strict level relation zξ²=X^(22581/22585), leaving room for X/(log X)^18. The positive-margin calculation uses rational Taylor remainders and exact integrated moments, without floating-point quadrature. This avoids treating rounded table values as exact interchangeable parameters; it does not assert that the source theorem is false. The earlier claimed fine exponent4.516 is superseded here; the principal exponent5 and search consequence are unchanged.

## 1. A uniform two-residue avoidance lemma

**Lemma.** Let \(M\ge3\) be an integer. For each odd prime \(p\mid M\), prescribe a set \(\Gamma_p\subset\mathbb Z/p\mathbb Z\) with \(|\Gamma_p|\le2\). For every fixed \(q>b\), every interval of \(\lceil C_q(\log(2M))^q\rceil\) consecutive integers contains an integer avoiding all the prescribed sets. Here \(C_q\) is independent of \(M\), the interval, and every prescribed residue.

It is enough to prove the assertion for the initial interval \([1,X]\): translating an interval just translates every forbidden set. Write \(L=\log(2M)\), take

\[
X=\lceil L^q\rceil,\qquad z=X^{1/b},
\]

and first assume \(M\) is large enough that \(z>3\).

For every odd prime \(p<z\), choose two distinct residues \(\alpha_p,\beta_p\pmod p\), containing \(\Gamma_p\) when \(p\mid M\). This is always possible, including at \(p=3\). When \(p\nmid M\), choose any two distinct residues. We shall sieve this stronger set of small-prime restrictions.

### A monic CRT encoding with uniform sieve dimension

Let

\[
P=\prod_{3\le p<z}p.
\]

The Chinese remainder theorem supplies positive even integers \(a,c\le2P\) with

\[
a\equiv-\alpha_p\pmod p,\qquad
c\equiv-\beta_p\pmod p \quad(3\le p<z).
\]

They are distinct, since their residues differ modulo 3. Put

\[
\Delta=c-a\ne0,\qquad F(t)=(t+a)(t+c),\qquad
\mathcal A=\{F(1),\ldots,F(X)\}.
\]

Both linear factors are monic and therefore primitive. The values \(F(t)\) are positive and strictly increasing for \(t\ge1\), so \(|\mathcal A|=X\) even if sequences are interpreted as sets. No coefficient-height restriction on \(F\) is used anywhere.

Write \(\rho(p)\) for the number of roots of \(F\) modulo a prime. Then

\[
\rho(p)=
\begin{cases}
1,&p\mid\Delta,\\
2,&p\nmid\Delta.
\end{cases}
\]

In particular \(\rho(2)=1\), because \(a,c\) are even, and \(\rho(p)=2\) at every odd \(p<z\). Thus \(0<\rho(p)<p\) for every prime, and the local factors are uniformly bounded away from a fixed divisor: \(\rho(2)/2=1/2\), and \(\rho(p)/p\le2/3\) for odd primes.

Every odd prime dividing \(\Delta\) is at least \(z\), while \(|\Delta|<2P\). Chebyshev's bound \(\sum_{p<z}\log p=O(z)\) gives

\[
\sum_{\substack{p\mid\Delta\\p>2}}\frac{\log p}{p}
\le \frac{\log|\Delta|}{z}=O(1)
\tag{1}
\]

with an absolute constant, independent of all chosen residues. The classical weighted Mertens estimate therefore gives, uniformly for every \(s\ge2\),

\[
\sum_{p<s}\frac{\rho(p)\log p}{p}
=2\sum_{p<s}\frac{\log p}{p}
-\sum_{\substack{p<s\\p\mid\Delta}}\frac{\log p}{p}
=2\log s+O(1).
\tag{2}
\]

For every positive integer \(d\), let \(\rho(d)\) count the roots of \(F\) modulo \(d\), and set \(f(d)=d/\rho(d)\). Roots exist (for example, \(-a\)), and CRT makes \(\rho\), and hence \(f\), multiplicative. Equation (2) is exactly Franze's dimension hypothesis (4), with an **absolute** implied constant. No unproved assertion that a subset of primes has sieve dimension exactly two is needed: the CRT encoding fills out all small primes and proves a uniform global dimension identity.

For completeness the product condition also has the correct uniform normalization. At the actual sieve cutoff,

\[
V(z)=\prod_{p<z}\left(1-\frac1{f(p)}\right)
=\frac12\prod_{3\le p<z}\left(1-\frac2p\right)
\asymp\frac1{(\log z)^2}.
\tag{3}
\]

The constants are absolute. For \(p>2\), factor
\(1-2/p=(1-1/p)^2(1-1/(p-1)^2)\); the last product converges to a positive constant and Mertens' product estimate supplies (3). More generally, replacing \(\rho(p)\) by two at odd primes gives a uniform upper dimension-two product bound on every interval of primes. The prime 2 contributes only its fixed factor.

### Exact residue-count remainders

For squarefree \(d\), the Chinese remainder theorem gives exactly

\[
\rho(d)=\prod_{p\mid d}\rho(p)\le2^{\omega(d)}
\]

roots modulo \(d\). Counting each residue class in \([1,X]\) proves

\[
|\mathcal A_d|=\frac{X\rho(d)}d+R_d
=\frac X{f(d)}+R_d,
\qquad |R_d|\le\rho(d)\le2^{\omega(d)}.
\tag{4}
\]

These are uniform estimates in the actual coefficients \(a,c\), not estimates for a fixed polynomial with unknown height-dependent constants.

Let \(D=X/(\log X)^{18}\). Since \(14^{\omega(d)}=\tau_{14}(d)\) on squarefree \(d\),

\[
\begin{aligned}
\sum_{d<D}\mu^2(d)7^{\omega(d)}|R_d|
&\le\sum_{d<D}\tau_{14}(d)\\
&\le D(1+\log D)^{13}\\
&\ll\frac X{(\log X)^5}
\ll\frac X{(\log X)^3}.
\end{aligned}
\tag{5}
\]

The elementary middle inequality counts ordered 14-tuples with product at most \(D\), bounds the last factor by \(D/(d_1\cdots d_{13})\), and uses \(\sum_{j\le D}1/j\le1+\log D\). This proves Franze's hypothesis (3), with its actual weight \(7^{\omega(d)}\), \(\kappa=2\), and a fixed permitted logarithmic exponent \(A=18\).

### Uniformity when the polynomial changes with \(X\)

This is essential: a theorem only uniform for a fixed polynomial would not establish the lemma. Franze's theorem is an abstract sieve theorem stated in terms of (2)–(4), not a polynomial-value theorem with a coefficient-dependent constant. Here its density constant, local positivity bound, remainder constant, dimension, and exponent \(A=18\) are all absolute.

There is an even more direct check from the proof. Use the single fixed baseline polynomial \(G(t)=t(t+2)\), whose density is \(1/f_0(2)=1/2\) and \(1/f_0(p)=2/p\) at every odd prime. In Franze's equations (6)–(8), every divisor involved is supported on \(P(z)\); equation (10) and the error estimate on p. 4 only use remainders at such squarefree divisors. Our local densities at all those primes equal \(1/f_0(p)\) exactly, regardless of the residue choices. Thus the normalized sieve weights and the entire main-term expression are identical to the fixed baseline at a given \(X,z\). The proof of Theorem 1 establishes a positive baseline main term; its error estimate, with the normalized-weight bound (13), uses only the absolute remainder bound (5). The normalization (3) is identical as well. This directly transfers the proof, with its one common positive constant and threshold, to every constructed polynomial. Alternatively, the asymptotic main-term estimates (19)–(20) on p. 6 use the uniform dimension hypothesis (2); estimate (1) gives that uniformity even beyond the cutoff. The proof never uses \(\max(a,c)\).

Franze's fixed-weight main-term proof with \(u_0=17581/10000\), \(P(w)=w+267671/1000000\), and \(b=4517/1000\) therefore gives, uniformly,

\[
S(\mathcal A,\mathcal P,z)
\ge c\frac X{(\log X)^2}
\tag{6}
\]

for all sufficiently large \(X\), where \(\mathcal P\) is the set of all primes and \(c>0\) is absolute. A surviving value corresponds to an integer \(t\in[1,X]\) avoiding all actual forbidden residues at odd primes below \(z\). It also satisfies the harmless additional parity restriction imposed by the sieve at 2.

### Removing the remaining prime factors of \(M\)

There are at most \(\log M/\log z\) distinct prime factors \(p\mid M\) with \(p\ge z\). Each deletes at most \(2(X/p+1)\le2(X/z+1)\) integers from \([1,X]\), irrespective of their small-prime status. Their total loss is therefore at most

\[
2\frac{\log M}{\log z}\left(\frac Xz+1\right).
\tag{7}
\]

Divide (7) by the lower bound scale \(X/(\log X)^2\). With \(L=\log(2M)\), \(X\asymp L^q\), and \(z\asymp L^{q/b}\), the ratio is

\[
O_q\!\left(L^{1-q/b}\log L+L^{1-q}\log L\right)=o(1),
\tag{8}
\]

because \(q>b>1\). Hence (7) is less than (6) for sufficiently large \(M\), uniformly in the chosen residues. At least one integer remains.

The finite range of smaller \(M\) is absorbed into \(C_q\): each odd prime leaves at least one permitted residue, so CRT supplies a permitted integer in every interval of length \(\operatorname{rad}(M_{\rm odd})\le M\). This proves the lemma with no unresolved finite obstruction.

At \(q=5\), the first decay exponent in (8) is explicitly

\[
1-\frac5{4.517}=-\frac{483}{4517}<0.
\]

The implicit constant and the asymptotic starting point are not numerically evaluated here.

**Optional refinement from the same estimates.** Put \(X=\lceil C(L\log L)^b\rceil\) instead. Then \(z=X^{1/b}\asymp C^{1/b}L\log L\). The first term of the normalized large-prime loss is \(O(C^{-1/b})\) as \(M\to\infty\), while the second tends to zero. Choosing an absolute \(C\) sufficiently large compared with the common positive sieve constant in (6) therefore gives the stronger avoidance length \(O((\log(2M)\log\log(2M))^b)\). In the arm application this yields

\[
H\ll \bigl(\log(2n)\,\log\log(3n)\bigr)^{4.517}.
\]

The requested exponent 5 follows already from (8), without this refinement.

## 2. Applying the lemma to primitive three-arm lengths

For \(n\equiv1\pmod3\), write \(T=2n-4=3m+1\); then \(m\) is odd. Consider the ordered lengths

\[
(l_1,l_2,l_3)=(m-d,m,m+d+1),\qquad 1\le d<m.
\]

The exact primitive conditions reduce to

\[
\gcd(d(d+1),2m+1)=1,
\quad \gcd(2d+1,m+1)=1,
\quad \gcd((3d+1)(3d+2),3m+2)=1.
\tag{9}
\]

For clarity, these are precisely the elementary conditions already derived in Agent7's `arm-imbalance-agent7.md`; the new contribution is a polylogarithmic solution of them.

Put

\[
M=(2m+1)(m+1)(3m+2).
\]

The three displayed factors are pairwise coprime, because
\(2(3m+2)-3(2m+1)=1\), \((2m+1)-2(m+1)=-1\), and \((3m+2)-3(m+1)=-1\).
Each odd prime \(p\mid M\) therefore imposes at most two forbidden residues on \(d\). For the third factor, 3 is invertible modulo \(p\), since \(3\nmid3m+2\). For the second, 2 is invertible at every odd prime. There is no restriction from prime 2: it can divide only \(m+1\), while \(2d+1\) is odd.

The lemma supplies \(1\le d\ll_q(\log(2M))^q\ll_q(\log(2n))^q\) satisfying all of (9). Since \(M=O(m^3)\), this bound is eventually less than \(m\), so the three lengths are positive, strictly increasing, and sum to \(T\). For the finitely many remaining orders the existence part of the exact all-order theorem and enlargement of the constant suffice.

The lexicographic optimum has first arm at least \(m-d\). Its shortest-arm deficiency therefore satisfies \(H\le d\), proving the stated result.

## Scope and reproducibility

- This strengthens the previously proved uniform \(\exp(O(\log n/\log\log n))\) bound to a fixed power of \(\log n\).
- It does not duplicate or improve the independent lower obstruction \(\limsup H/\log n\ge1/6\).
- It relies on the published analytic sieve theorem and standard Chebyshev/Mertens estimates. The sieve and limiting argument have not been formalized in Lean.
- No numerical search is used to infer either the avoidance lemma or the arm bound. There is no computational evidence standing in for a uniformity or large-prime argument.
- This is a candidate strengthening awaiting the repository's normal independent-review process; it does not inherit the verified state of the exact denominator theorem.
