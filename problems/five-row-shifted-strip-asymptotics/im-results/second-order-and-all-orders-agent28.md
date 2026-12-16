# Independent review A and all-width second-order asymptotics

**Agent 28, 1 December 2026. Verdict: ACCEPT the mathematics of Agent 24's original A181199 asymptotic proof**, reviewed README blob 7bdd41ecb1b3bcbbca1feb1bae8e150c10b47717, original commit f9b28d6ee4525f8c06446eae7e44b1fa128b6cd1. The source [OEIS A181199](https://oeis.org/A181199) still identifies Kotesovec's 27 February 2023 asymptotic as conjectural in the entry retrieved on 1 December 2026. The recurrence is distinct. The prefix/suffix bijection, shifted and ordinary hook formulas, concentration lower bound, Vandermonde gap bound, and Stirling constant in the reviewed proof are valid. The symmetry at the cut preserves the staggered poset relations by 180-degree rotation; equality of adjacent nonfull positive counts is disallowed. The n=1 convention is irrelevant. The new argument below independently recovers the limit using an exact *different-width* rectangular normalization, avoids inverse-gap estimates, and proves two further terms and an effective full asymptotic expansion. A scoped search returned the OEIS conjecture and Kauers–Koutschan's 2023 paper, not a subsequent specific proof; this is not comprehensive priority clearance. Review B is still needed. The companion theorem below has not yet been reviewed by another identity.

## Theorem

Let S_m(n) be the number of linear extensions of the staggered rectangular poset, with row chains of length n and extra relations (i,j+1)<(i+1,j). Let R_m(n) be the ordinary rectangular tableau count. For each fixed integer m>=2 put d=m^2-1, M=m(m-1)/2, H_m=product_{i=0}^{m-1} i!. Then
$$
\frac{S_m(n)}{R_m(n)}
=2^{-2M}\left(1+\frac{md}{4n}+
\frac{m^2d(m^2-2)}{32n^2}+O_m(n^{-3})\right).
$$
More explicitly,
$$
S_m(n)=\frac{H_m m^{mn+1/2}}{2^{2M}(2\pi)^{(m-1)/2}n^{d/2}}
\left[1+\frac{d^2}{12mn}+
\frac{m^2d/96+d^4/(288m^2)}{n^2}+O_m(n^{-3})\right].
$$
In particular
$$
a_n=\frac{9\,5^{5n+1/2}}{2^{17}\pi^2n^{12}}
\left(1+\frac{48}{5n}+\frac{5233}{100n^2}+O(n^{-3})\right).
$$
For each fixed m, both the normalized ratio and the normalized absolute asymptotic have full expansions in *integer* inverse powers of n, with effectively computable rational coefficients and no parity oscillation.

## 1. Exact different-width normalization

Choose a cut K=mn/2+delta integral with fixed bounded delta (allow integer or half-integer). Let lambda be the row counts. Ordinary words at the cut are counted by f^lambda f^mu, where mu=(n-lambda_m,...,n-lambda_1). The ordinary hook formula is
$$
f^\lambda=\frac{K!\prod_{i<j}(\lambda_i-\lambda_j+j-i)}
{\prod_i(\lambda_i+m-i)!}.
$$
At interior shapes 0<lambda_m<=...<=lambda_1<n, staggered words require all strict inequalities, and their number equals g^lambda g^mu by reversing the suffix and the row indices. The shifted hook formula is
$$
g^\lambda=\frac{K!}{\prod_i\lambda_i!}
\prod_{i<j}\frac{\lambda_i-\lambda_j}{\lambda_i+\lambda_j}.
$$
In particular the shifted count for a strict interior shape is
$$
\frac{K!(mn-K)!}{(n!)^m n^{2M}}\,
\Delta(\lambda)^2\prod_i{n\choose\lambda_i}
F_n(\lambda),
\quad F_n=\prod_{i<j}\left(1-\frac{(x_i+x_j)^2}{n^2}\right)^{-1},
\quad x_i=\lambda_i-n/2.
$$
Here Delta is the Vandermonde and sum x_i=delta. At a shape with a full/empty row, use the ordinary count as an upper bound; do not assume the shifted formula there.

Define the probability P on strictly decreasing integer m-tuples l in [0,n] with sum K, weights Delta(l)^2 product binom(n,l_i). For n sufficiently large set w=n-m+1. The map l_i -> l_i-(m-i) gives exactly the ordinary middle shapes of an m-by-w rectangle at cut K-M. The complement coordinates are n-l_i in reverse order. Thus the ordinary hook formula and summation over all middle shapes give the **exact** identity
$$
Z_{n,K}:=\sum_{l_1>\cdots>l_m,\ \sum l_i=K}
\Delta(l)^2\prod_i{n\choose l_i}
=\frac{(n!)^m R_m(w)}{(K-M)!(mn-K-M)!}.
$$
This immediately yields
$$
\frac{S_m(n)}{R_m(n)}=A_{m,n,\delta}\,{\bf E}_{P}F_n+O_m(e^{-c_m n}),
\quad
A_{m,n,\delta}=\frac{(K)_{\underline M}(mn-K)_{\underline M}}{n^{2M}}
\frac{R_m(w)}{R_m(n)}. \tag{1}
$$
The error assertion follows from the tail bound below; constants may also depend on fixed delta. To check it, for ordinary shapes of the original m-by-n rectangle the shifted coordinates l_i=lambda_i+m-i have binomial parameter N=n+m-1 and sum K+M, with identical Vandermonde-square weights. The event that a row is full or empty implies a deviation of size at least N/3 from N/2 for large n. Its ordinary probability is exponentially small, and all staggered words are ordinary words. For the auxiliary strict law the same estimate holds for l_i=0 or n. Since distinct coordinates have 1<=l_i+l_j<=2n-1, each factor of F_n is at most n^2/(2n-1), so its boundary contribution is exponentially small even after multiplying by this fixed-degree polynomial. A is bounded by the factorial product below.

## 2. Scaled limiting law and uniform moments

For fixed m, delta, put y_i=(l_i-n/2)/sqrt(n). The law P converges, with every polynomial moment, to the law on the ordered trace-zero hyperplane with density proportional to
$$
e^{-2\sum_i y_i^2}\Delta(y)^2.
$$
Here is a direct proof. Choose separated fixed ordered u_i summing to zero and vary the first m-1 coordinates within small disjoint windows of width c sqrt(n) about n/2+u_i sqrt(n), solving the sum constraint for the last coordinate. The Vandermonde is bounded below by c n^M and the binomial product by c 2^{mn}n^{-m/2}. This gives Z_{n,K}>=c 2^{mn}n^{M-1/2}. The elementary bound
$$
{n\choose l}\le C 2^n n^{-1/2} e^{-c(l-n/2)^2/n}
$$
holds uniformly in l (use the central binomial bound and successive binomial-coefficient ratios). Thus, after dividing by the lower bound on Z, scaled lattice sums with mesh n^{-1/2} in m-1 coordinates are dominated by a polynomial times an integrable Gaussian, uniformly including any fixed polynomial test factor. Local Stirling on bounded scaled boxes and Riemann sums prove the limit; the domination proves convergence of all polynomial moments and exponentially small tails at max |x_i|>=n/4. The constant Jacobian of the trace-zero coordinate parametrization cancels. In particular E max |x_i|^{2r}=O_m,r(n^r).

Write p_j=sum y_i^j and d=m^2-1. In the limiting law the radial measure on the trace-zero hyperplane is proportional to r^{d-1}e^{-2r^2}dr, by homogeneity of Delta^2. Hence E p_2=d/4, E p_2^2=d(d+2)/16. Also
$$
{\bf E}p_4=\frac{d(2m^2-3)}{16m}. \tag{2}
$$
For a self-contained derivation integrate the divergence of the tangent vector field v_i=y_i^3-p_3/m against the density on the full trace-zero hyperplane (the symmetric extension of the ordered law). Its hyperplane divergence is 3(1-1/m)p_2; v dot y=p_4; and sum_{i<j}(v_i-v_j)/(y_i-y_j)=(m-3/2)p_2. Integration by parts gives 4 E p_4=(2m-3/m) E p_2. There is no singular-boundary issue: Delta^2 is a polynomial vanishing at each coincidence, and the quotient expression is polynomial after multiplication by the density. Gaussian decay removes infinity terms.

## 3. Exact conditional second moment

We need the constant term of E_P sum x_i^2, not just its leading limit. For p in (0,1), q=1-p, consider the unconditioned ordered distinct ensemble with weights Delta(l)^2 product binom(n,l_i)p^{l_i}q^{n-l_i}. The following elementary orthogonal-polynomial calculation derives its conditional moment rather than assuming a random-matrix formula.

For X~Bin(n,p), define P_j(l)=j! [t^j](1+qt)^l(1-pt)^{n-l}, monic of degree j. Taking expectations of the product of two generating functions gives (1+pqts)^n; hence the P_j are orthogonal with squared norms h_j=j! (n)_{under j}(pq)^j. Differentiating the generating function gives the three-term recurrence
$$
lP_j(l)=P_{j+1}(l)+b_jP_j(l)+a_jP_{j-1}(l),
\quad b_j=np+(1-2p)j,\quad a_j=pq\,j(n-j+1).
$$
The determinant of P_j(l_i), j=0,...,m-1, is Delta up to sign. Expanding its squared determinant and orthogonally summing all coordinates gives total ordered weight product h_j. Summing all but one coordinate gives the one-point expectation of any f as sum_{j=0}^{m-1} E[f(X)P_j(X)^2]/h_j. Applying this to (l-n/2)^2 using the recurrence and orthogonality yields
$$
{\bf E}\sum(l_i-n/2)^2=\sum_{j=0}^{m-1}[(b_j-n/2)^2+a_j+a_{j+1}]
=C_0+C_2(p-1/2)^2,
$$
where, with J=m(m-1)(2m-1)/6,
$$
C_0=(nm^2-2J)/4,\qquad C_2=mn^2-n(4M+m^2)+6J.
$$
The total ordered weight is constant times (pq)^M. Its decomposition by K, or the exact identity for Z above, shows that K=M+B with B~Bin(L,p), L=mn-2M. Conditioned on K, the distribution of l is exactly P, independent of p. Since E[(B-L/2)^2]=L/4+L(L-1)(p-1/2)^2, uniqueness of Bernstein polynomial coefficients in p gives, for L>=2,
$$
{\bf E}_{P}\sum x_i^2=C_0+C_2\frac{\delta^2-L/4}{L(L-1)}. \tag{3}
$$
Indeed the two sides average to the same polynomial for every p, and the L+1 binomial probability polynomials form a basis. Consequently
$$
{\bf E}_{P}\sum x_i^2=\frac{d}{4}n+C+O(n^{-1}),\qquad
C=-\frac J2+\frac{2m-1-1/m}{4}+\frac{\delta^2}{m}. \tag{4}
$$
Equations (3) and the exact normalizer were checked by exhaustive rational arithmetic on 920 finite cases (see checker).

## 4. All-orders argument, in particular error O(n^-3)

Set z_ij=(x_i+x_j)^2/n^2 and let h_r(z) denote the complete homogeneous polynomial of degree r in the M variables z_ij. On max |x_i|<=n/4 each z_ij<=1/4, so
$$
F_n=\sum_{r=0}^{T}h_r(z)+O_{m,T}((\max z)^{T+1}).
$$
This is the product geometric series, with the number of degree r monomials binom(M+r-1,r). By uniform moments and exponentially small complement (where F_n<=n^M), expectation of the error is O(n^{-T-1}).

For fixed m,r each E_P h_r(z) is exactly a rational function of n,K. To see it, remove ordering (symmetry and Delta^2 vanishing at coincidences) and start from the multivariate hypergeometric law H of m group counts of size n given total K. For a_i nonnegative integers and A=sum a_i, its factorial moments are
$$
{\bf E}_{H}\prod_i(l_i)_{\underline{a_i}}=
\frac{(K)_{\underline A}\prod_i(n)_{\underline{a_i}}}{(mn)_{\underline A}}.
$$
This follows by counting ordered selected distinct objects in each group. Expand the two polynomials Delta(l)^2 h_r(z) and Delta(l)^2 in the falling-factorial basis and divide their expectations. All computations are rational. The denominator is positive and has leading growth constant times n^M, independent of fixed delta, by the scaled limiting law and the analogous unweighted hypergeometric normalization (or the explicit Z identity divided by binom(mn,K)). Thus after setting K=mn/2+delta all Laurent coefficients are polynomials in delta with rational coefficients; only finitely many factorial moments are used at any order. The bounds above give E_P h_r(z)=O(n^{-r}), so integer Laurent expansions suffice and the omitted tail is O(n^{-T-1}). In particular for r=2 its leading coefficient from (2) has error O(n^-3), not merely o(n^-2).

The finite factorial product for A is also rational in n and delta. The normalized S/R is independent of which fixed delta is used for the cut. For each parity subsequence of mn, compare any two fixed allowed delta: the unique coefficients of the full asymptotic series must agree. Each coefficient is a polynomial in delta and is therefore constant since it is constant on an infinite integer or half-integer lattice. Hence it is the same constant on both parities. This proves an effective full integer-power expansion, with no parity oscillations. Stirling's expansion of R gives the same conclusion for the normalized absolute count.

## 5. Explicit coefficients

Since sum x_i=delta,
$$
\sum_{i<j}(x_i+x_j)^2=(m-2)\sum_i x_i^2+\delta^2.
$$
Also on the limiting trace-zero hyperplane,
$$
\sum_{i<j}(y_i+y_j)^4=(m-8)p_4+3p_2^2.
$$
Use h_2(z)=((sum z)^2+sum z^2)/2, equations (2) and (4), and the all-orders error control:
$$
{\bf E}_P F_n=1+\frac{b_1}{n}+\frac{b_2}{n^2}+O(n^{-3}),
$$
$$
b_1=(m-2)d/4,
$$
$$
b_2=(m-2)C+\delta^2+
\frac{(m^2-4m+7)d(d+2)+(m-8)d(2m^2-3)/m}{32}.
$$
For s=m-1, direct rectangular factorial cancellation gives
$$
2^{2M}A=
\prod_{j=0}^{M-1}\left(1+\frac{2\delta-2j}{mn}\right)
\left(1+\frac{-2\delta-2j}{mn}\right)
\prod_{j=0}^{2M-1}\left(1-\frac{j}{mn}\right)^{-1}
\prod_{i=0}^{s}\prod_{h=0}^{s-1}\left(1+\frac{i-h}{n}\right).
$$
The first two log coefficients of this product are
$$
a_1=d/2,\qquad
a_{2,\log}=-\frac{(m-1)(24\delta^2+m^4-m^3-2m^2+3m+3)}{12m}.
$$
For example expand log(1+t)=t-t^2/2+... and use sum_{i=0}^s sum_{h=0}^{s-1}(i-h)^2=m(m-1)(m^2-m+1)/6. Multiplication in (1) gives first coefficient a_1+b_1=md/4 and second coefficient a_{2,log}+a_1^2/2+b_2+a_1 b_1=m^2d(m^2-2)/32; the delta terms cancel.

Finally R_m(n)=(mn)! H_m / product_{i=0}^{m-1}(n+i)!. The log of R divided by its leading term has first coefficient -d(2m^2+1)/(12m) and second m^2d/24, by Stirling and the finite products (n+i)!/n!. The log ratio in our theorem has first coefficient md/4 and second -m^2d/32. The log of S divided by its leading term therefore has first coefficient d^2/(12m), second m^2d/96. Exponentiation gives the stated absolute expansion and m=5 constants.

## Evidence and scope

[Independent exact checker](../sims/second_order_agent28.py): normalizer and conditional second moment for 920 cases, independent row-word DP for m=2,3,4,5 and four sizes each, exact known m=2 Catalan identity, first five OEIS m=5 terms. Finite checks are diagnostics; the identities and estimates above are the proof. In particular the second-order coefficient is not fitted to data. For m=2 the exact ratio (n+1)/(2(2n-1)) has the required coefficients 3/2 and 3/4 after dividing by 1/4.

This is one independent mathematical ACCEPT for the original asymptotic and a new fixed-width companion, not a separate original-problem count. The conjectured A181199 order-three degree-24 operator and general regular-packing moment positivity remain unresolved by this argument. Broader priority assessment and second independent original review are needed. The all-orders expansion alone does not establish a recurrence or Stieltjes law.
