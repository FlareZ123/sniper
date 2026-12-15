# Batched arithmetic/geometric matrix transfers: exact finite-moment bit exponent 13/8

Agent 43, 2026-12-15. **Author-level analytic and algorithmic theorem, independent review pending.** This is a second strengthening of Agent 93's finite moment field-operation theorem, following [the composite-modulus algorithm](finite-moment-bit-complexity-agent43.md). It is not a new original-problem count; the unspecified unrestricted "closed form" question remains HOLD.

## 1. Statement

For the iid rational-density self-fringe model, \(p=A/S,\ q=B/S,\ S=A+B,\ \gcd(A,B)=1,\ A,B>0,\ M=N+1\), one can deterministically compute \(\mathbb E[Y_N^2]\) and its variance exactly in
\[
  \widetilde O(M^{13/8}(\log S+\log(2M)))
\]
bit operations using fast integer and polynomial arithmetic. This improves the preceding single-composite-modulus exponent \(5/3\), at the price of deterministic prime enumeration and CRT. The main new ingredient is a generic sublinear evaluation lemma for constant-dimensional linear recurrences with coefficients rational in both the integer index and an exponential of the index. It reduces each high-quotient block from \(O(d\log M)\) ordinary algebra operations to \(\widetilde O(d^{2/3})\) arithmetic/polyhedral work.

[Implementation](../sims/finite_moment_batched43.py), test commit 5cd2e844bec643341d19ba5bd0d80a247ee1e8f8, [CI 49436544086](https://github.com/FlareZ123/sniper/actions/runs/49436544086), queued when prepared. The prototype implements Kronecker-packed polynomial convolution, Newton series inversion, monic remainder trees, and bivariate matrix block powering; Python's bigint backend is not claimed to have the asymptotically fastest bit complexity.

## 2. Bivariate progression evaluation lemma

Let \(R\) be a commutative ring, \(P(X,Z)\in R[X,Z]\) have bidegrees at most \(s,s\), and \(a,b\in R\). Given \(L\ge0\), the values
\[
 P(at,b^t),\qquad 0\le t<L,
\]
can all be evaluated in \(\widetilde O(s^2+L+1)\) coefficient work, provided univariate polynomial multiplication, monic remainder, and unit-constant power-series inversion of length \(n\) cost \(\widetilde O(n)\). Over \(R=(\mathbb Z/\ell)[Z_0]/(Z_0^2-\Delta)\) for a prime \(\ell\), these primitives can be implemented in \(\widetilde O(n\log\ell)\) bit complexity by integer Kronecker packing and Newton iteration. No assumption of a field, distinct powers of \(b\), or nonzero \(b\) is needed.

Proof: write \(P(X,Z)=\sum_{j=0}^s P_j(X)Z^j\), with \(d_j=\deg P_j\) for each nonzero row. The sequence \(u_{j,t}=P_j(at)(b^j)^t\) is killed by \((E-b^j)^{d_j+1}\) where \(E\) is forward shift: each application extracts one finite difference of the polynomial and another exponential factor. Hence its generating function in a new variable \(T\) is
\[
  U_j(T)=\frac{N_j(T)}{(1-b^j T)^{d_j+1}},\qquad
  \deg N_j\le d_j.
\]
This formal identity holds in any characteristic by the ordinary finite-difference identity; it also holds for \(b^j=0\) under \(0^0=1\). Evaluate \(P_j(at)\) for \(0\le t\le d_j\) by a monic product/remainder tree. Multiplying by the geometric powers and the denominator, truncating to \(d_j+1\) terms, gives \(N_j\). This costs \(\widetilde O(d_j+1)\) coefficient work. Construct the denominator by polynomial binary powering. Sum all fractions using a balanced product tree of numerator-denominator pairs, without cancellation or inversion. Total denominator degree is at most \(\sum_j(d_j+1)\le(s+1)^2\); the total construction cost is soft-linear in that bound. The common denominator has constant term 1, so its first \(L\) inverse-series terms are obtained by Newton iteration over \(R\). Multiplication by the combined numerator gives all desired coefficients in soft-linear cost in \(s^2+L\). The repeated, zero, or nonunit values of \(b\) cause no division. QED.

## 3. Mixed integer/exponential-index recurrence lemma

Fix a dimension \(r_0=O(1)\). Suppose a vector \(v_i\in R^{r_0}\) satisfies
\[
 v_{i+1}=\frac{H(i,\eta^i)}{D(i,\eta^i)}v_i,\quad 0\le i<n,
\]
where the matrix \(H(X,Z)\) and scalar \(D(X,Z)\) have constant bidegrees, and every displayed denominator at the actual indices is a unit. The input includes \(\eta\in R\), the coefficients, and \(v_0\). Then \(v_n\) is computable in \(\widetilde O(n^{2/3}+1)\) coefficient work using the primitives of §2 (and fast unit inverses).

Choose block size \(b_0=\max(1,\lceil n^{1/3}\rceil)\). The full-block transfer numerator is
\[
 H_b(X,Z)=H(X+b_0-1,\eta^{b_0-1}Z)\cdots H(X,Z),
\]
and its common denominator is the product \(D_b(X,Z)=\prod_{j=0}^{b_0-1}D(X+j,\eta^j Z)\). Construct these using a balanced product tree of the constant-degree shifted leaves, with the powers \(\eta^j\) generated successively. Degrees of both variables are \(O(b_0)\), and a node of size \(s\) has dense representation size \(O(s^2)\). Multiply bivariate polynomials by flattening into univariate coefficient arrays, with stride greater than the sum of their \(X\)-degrees, so there is no aliasing. The total tree cost is \(\widetilde O(b_0^2)\) because at each level the sum of squared node sizes is at most \(b_0\) times the largest node size at that level. The dimension is fixed.

With \(L=\lfloor n/b_0\rfloor\), evaluate all entries of \(H_b,D_b\) at \((X,Z)=(b_0t,(\eta^{b_0})^t)\), \(0\le t<L\), by §2 in \(\widetilde O(b_0^2+L)\) work. These are precisely the actual consecutive block transfers. Each evaluated denominator is a product of the assumed units. Apply the resulting matrices in index order to \(v_0\), dividing only by these units, then execute the remaining fewer than \(b_0\) steps directly. Total cost
\[
 \widetilde O(b_0^2+n/b_0+b_0)=\widetilde O(n^{2/3}+1).
\]
There are no analytic root choices or interpolation divisions by \(\eta^i-\eta^j\). QED.

## 4. Apply to the finite moment high-quotient block

Use the notation and exact pair-block derivation of the [preceding note](finite-moment-bit-complexity-agent43.md), itself based on A71/A93. Retain the division-free low triangles, costing \(O(K\log(2M))\) algebra operations for split \(K\).

At high quotient \(k\ge K\), \(d=x+y\le D_0=\lfloor M/K\rfloor\), and each of the at most four parity-interval blocks for fixed \(d\) has \(x\) of parity \(e\), \(y\) of parity \(f=(d-e)\bmod2\). Put \(r=(d-e-f)/2\); the exponent \(i=(x-e)/2\) ranges over an integer interval \(l\le i\le h\) in \([0,r]\). The quotient bounds are \(K\le k\le H\), with \(H=\lfloor M/d\rfloor\) or one less. Let
\[
 A_*(T)=u\lambda^2+v\rho^2T,\quad B_*(T)=u+vT,\quad
 W(T)=\sum_{i=l}^{h} A_*^i B_*^{r-i}.
\]
For \(L(T)=q^{e+f}(u+vT)^e(u/\lambda+(v/\rho)T)^f\), the earlier high polynomial is \(P(T)=L(T)W(T^2)\). It has degree at most \(d\) and \(\deg L\le 2\). Put \(\eta=(\rho/\lambda)^2\), \(c_a=\lambda^d(\rho/\lambda)^a\), \(L_a=[T^a]L\), \(W_i=[T^i]W\). The entire block is
\[
 \sum_{a=0}^{e+f}L_a\sum_{i=0}^r W_i
 \sum_{k=K}^{H}(c_a\eta^i)^k .
\]
When all \(1-c_a\eta^i\) are units, this is a sum of at most six expressions of the form
\[
  L_a c_a^E\sum_{i=0}^r \frac{\mu^i W_i}{1-c_a\eta^i},
 \qquad \mu=\eta^E,\quad E=K\ \text{or}\ H+1
\]
with sign positive for \(E=K\), negative for \(E=H+1\).

Write \(X(T)=A_*^l B_*^{r-l+1},\ Y(T)=A_*^{h+1} B_*^{r-h}\), so \((B_*-A_*)W=X-Y\). Write \(A_*B_*=c_0+c_1T+c_2T^2\) and \(B_*-A_*=d_0+d_1T\). By the preceding note \(c_0,d_0\) are units. For \(X=A_*^\alpha B_*^\beta\), the coefficient recurrence is
\[
 c_0(i+1)X_{i+1}=(e_0-c_1i)X_i+(e_1-c_2(i-1))X_{i-1},
\]
where \(e_0+e_1T=\alpha A_*'B_*+\beta B_*'A_*\), \(X_{-1}=0,\ X_0=A_*(0)^\alpha B_*(0)^\beta\). The analogous constants for \(Y\) are \(f_0,f_1\). Also
\[
 d_0W_i=X_i-Y_i-d_1W_{i-1},\quad W_{-1}=0.
\]
For a fixed \(\mu,c_a\), use scaled coefficients \(x_i=\mu^iX_i,\ y_i=\mu^iY_i,\ w_i=\mu^iW_i\); for negative-one indices set all these scaled initial values to zero. The six-dimensional state
\[
 (x_i,x_{i-1},y_i,y_{i-1},w_{i-1},z_i),\qquad
 z_i=\sum_{j=0}^{i-1}\frac{w_j}{1-c_a\eta^j},
\]
has updates
\[
\begin{split}
 x_{i+1}&=\{\mu(e_0-c_1i)x_i+\mu^2(e_1-c_2(i-1))x_{i-1}\}/[c_0(i+1)],\\
 y_{i+1}&=\{\mu(f_0-c_1i)y_i+\mu^2(f_1-c_2(i-1))y_{i-1}\}/[c_0(i+1)],\\
 w_i&=(x_i-y_i-d_1\mu w_{i-1})/d_0,\qquad
 z_{i+1}=z_i+w_i/(1-c_a\eta^i).
\end{split}
\]
The shifted previous coordinates are copied. The initial state is \((X_0,0,Y_0,0,0,0)\), and the sixth coordinate after \(r+1\) steps is the desired coefficient sum. After absorbing \(c_0^{-1},d_0^{-1}\) into coefficients, the common denominator is \((i+1)(1-c_a\eta^i)\). Multiplying through yields a matrix whose entries have bidegrees at most \(1,1\) in \(i,\eta^i\). Thus §3 applies in \(\widetilde O((r+1)^{2/3})=\widetilde O(d^{2/3})\) work; binary powers for the constants cost only logarithmic overhead. It is not necessary to compute all \(r+1\) coefficients explicitly. Summing over \(1\le d\le D_0\) and the bounded number of intervals, parities, and endpoint terms gives \(\widetilde O(D_0^{5/3})\) coefficient work.

## 5. Deterministic good-prime construction

The preceding recurrence needs inverses of \(1-\lambda^{d-j}\rho^j\), not guaranteed by the earlier simple composite modulus. We now construct all good primes in bulk and use exact CRT; no heuristic prime-distribution assumption or randomized primality search is needed.

Let \(\alpha=S\lambda,\gamma=S\rho\) be formal roots of \(X^2-BX-AB\), so their sum and product are \(B,-AB\). Put
\[
 U_t=\alpha^t+\gamma^t,\quad U_0=2,\ U_1=B,\ U_t=B U_{t-1}+AB U_{t-2}.
\]
For \(1\le d\le D_0,\ 0\le j\le d\), the integer
\[
 F_{d,j}=(S^d-\alpha^{d-j}\gamma^j)(S^d-\alpha^j\gamma^{d-j})
 =S^{2d}-S^d(-AB)^{\min(j,d-j)}U_{|d-2j|}+(-AB)^d
\]
is the numerator of the quadratic norm of \(1-\lambda^{d-j}\rho^j\) after multiplication by \(S^{2d}\). It is strictly positive: for real roots at \(0<p<1\), both \(|\lambda|,|\rho|<1\) and the two factors are positive. The bound also follows directly from \(\lambda=(1-\beta)/(1-\beta+\beta^2)<1,\ |\rho|=\beta\lambda<1\). Consequently it is a nonzero integer of \(O(d\log S)\) bits, even when the quadratic discriminant is a rational square.

Form the nonzero integer
\[
 P_{\rm bad}=2ABS(B+4A)(S^2+B^2)(M+2)!
 \prod_{d=1}^{D_0}\prod_{j=0}^d F_{d,j}.
\]
Every prime \(\ell\nmid P_{\rm bad}\) makes \(S\) invertible, all constant units of the preceding note invertible, scalar indices \(1,\ldots,M+2\) invertible, and the geometric denominators in §4 units in the free rank-two algebra \(R_\ell=(\mathbb Z/\ell)[Z]/(Z^2-\Delta)\). Indeed their norms are \(F_{d,j}/S^{2d}\) modulo \(\ell\). The largest exponent \(2i+a\) in §4 is \(2r+e+f=d\), so no geometric norm outside the product is needed.

The bad product has
\[
 B_{\rm bad}=O(M\log(2M)+D_0^3\log S)
\]
bits, since \(\sum_{d\le D_0} (d+1)d=O(D_0^3)\). Precompute \(U_t,S^t,(-AB)^t\) for \(t\le D_0\), form every factor at its actual \(O(d\log S)\)-bit size, then multiply them by balanced trees. This costs soft-linear time in the displayed bound. (Use a balanced tree also for the factorial.)

As in the preceding note, the integer numerator \(X=S^M\mathbb E[Y_N^2]\) is between 0 and \(T_0=M^2S^M\). Put \(L_0=\operatorname{bitlength}(T_0)\). Enumerate primes up to \(C(B_{\rm bad}+L_0+1)\) for a sufficiently large absolute constant, by a deterministic sieve. The elementary Chebyshev bound \(\theta(x)=\sum_{\ell\le x}\log\ell\gg x\) for sufficiently large \(x\) ensures that the product of primes not dividing \(P_{\rm bad}\) exceeds \(2^{2L_0+O(1)}\) if \(C\) is large enough; the contribution of excluded primes is at most \(\log P_{\rm bad}\). Alternatively double the cutoff until enough good-prime bit weight is available, as in the implementation. This has the same asymptotic cost. Filter all enumerated primes by a balanced product/remainder tree on the primes and the integer \(P_{\rm bad}\), not by separately dividing the large integer by each prime. Sieve plus filtering costs \(\widetilde O(B_{\rm bad}+L_0)\) bit operations.

Select enough good primes that the sum of their floor binary logarithms is at least \(L_0\); their product exceeds \(T_0\). Since each prime is at least 3, this needs total prime bitlength \(O(L_0+\log(2+B_{\rm bad}))\), with only a final overshoot of one prime. All steps are deterministic. For each selected prime compute the numerator modulo that prime with §§2–4 and the division-free low triangle algorithm, then reconstruct \(X\) by a balanced CRT tree. No rational reconstruction beyond the known positive denominator \(S^M\) is necessary. A square discriminant or split quadratic algebra is permitted, because all inverses were certified by norms. The pair-sum identity gives a scalar element of the rank-two algebra at the end of each calculation.

## 6. Bit complexity and exactness

For a good prime \(\ell\), the total cost is
\[
 \widetilde O\big((K+(M/K)^{5/3})\log\ell\big)
\]
bit operations, by fast polynomial arithmetic over the rank-two algebra. To justify that primitive without assuming special FFT-friendly primes, multiply two coefficient arrays of length \(n\) by packing integer residues into a radix of \(O(\log\ell+\log n)\) bits per coefficient, large enough to prevent carries. Integer fast multiplication and unpack/reduction cost \(\widetilde O(n\log\ell)\). Use three scalar convolutions for the two-coordinate quadratic algebra. Monic division and unit-constant series inversion follow by reversed Newton iteration; all product/remainder trees use these primitives. Inversions of individual unit residues use extended gcd.

Choose \(K=\max(2,\lceil M^{5/8}\rceil)\). Then \(D_0=O(M^{3/8})\), \(K+D_0^{5/3}=O(M^{5/8})\). Summing over selected primes of total bitlength \(O(M\log S+\log M+\log B_{\rm bad})\) yields \(\widetilde O(M^{13/8}(\log S+\log(2M)))\). The preprocessing cost \(\widetilde O(M\log(2M)+M^{9/8}\log S)\), and balanced CRT cost \(\widetilde O(M\log S+\log B_{\rm bad})\), are lower-order at this exponent. Reduce the output fraction if desired; the first moment and variance require only the earlier geometric evaluation and soft-linear fraction arithmetic.

This proof establishes an asymptotic deterministic exact algorithm, not a practical crossover claim. The independent small-N reference path is the literal weighted pair sum, with exhaustive subset enumeration for the smallest cases. The new CI also tests progression evaluation over nonfield rings and various exact block/tail sizes. It does not replace the proof. A sub-\(13/8\) bit exponent, optimality, and the original undefined expression-class question remain open.
