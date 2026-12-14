# The Boolean factor-count conjecture: unconditional lower bound and finite proof

**Author-level theorem, 14 December 2026.** This note addresses Question 1 of Mare's [MathOverflow 369515](https://mathoverflow.net/questions/369515/factorisation-of-a-polynomial-from-the-boolean-algebra). It is not a full resolution of Q1. We prove that the number of distinct rational irreducible factors is at least \(n+1\) for every \(n\ge2\), identify all proposed multiplicities conditional on one remaining irreducibility assertion, and verify that assertion through \(n=100\) using exact modular certificates. No new complete-original count is requested.

## 1. Canonical factors

Let \(u=\left(\begin{smallmatrix}1&1\\0&1\end{smallmatrix}\right)\), \(j=\left(\begin{smallmatrix}0&1\\1&0\end{smallmatrix}\right)\), \(M_n=u^{\otimes n}+(u^\top)^{\otimes n}\), and \(H_m=\operatorname{Sym}^m(u)+\operatorname{Sym}^m(u^\top)\). In the symmetric tensor inner product \(H_m\) is real symmetric. Write \(J=\operatorname{Sym}^m(j)\); it commutes with \(H_m\). Denote its two sectors by signs \(s=\pm1\), and set \(h_m=\det(xI-H_m)\).

By the two-row tensor decomposition (equivalently the repeated Clebsch–Gordan formula),
\[
\det(xI-M_n)=\prod_{0\le i\le n/2}h_{n-2i}(x)^{\binom ni-\binom n{i-1}},
\qquad \binom n{-1}=0 .
\]
The determinant twists act trivially on the two determinant-one substitutions, so both substitutions act on the same blocks. In particular every smaller degree of the same parity occurs.

Use the integral monomial matrix
\[
H_m(i,j)=\mathbf1_{i\le j}\binom ji+\mathbf1_{i\ge j}\binom{m-j}{m-i},\qquad 0\le i,j\le m.
\]
The \(J=s\) basis consists of \(e_j+s e_{m-j}\) for \(j<m/2\), and \(e_{m/2}\) in the even positive case. Its matrix entries are \(H_m(i,j)+sH_m(i,m-j)\), except at an unpaired central column, which is \(H_m(i,j)\). Therefore each sector polynomial is monic integral.

The [even spectral companion](even-spectral-structure-agent60.md) proves that, for \(m=2r>0\), the nonexceptional sector polynomial \(F_{m,s}\), after removing all factors \(x-1,x+1\), has degree \(2d_s\), where
\[
d_+=\lfloor m/6\rfloor+1,\quad d_-=\lfloor m/6\rfloor.
\]
The sector dimension is \(D_+=r+1,D_-=r\), and if \(a_s,b_s\) are the removed multiplicities,
\[
a_s+b_s=D_s-2d_s,\qquad
a_s-b_s=-\kappa_s,\qquad \kappa_s=\tfrac12((-1)^r+s).
\]
Indeed \(K=\operatorname{Sym}^m(\left(\begin{smallmatrix}0&-1\\1&0\end{smallmatrix}\right))\) has sector trace \(\kappa_s\), zero trace on each reciprocal-pair plane, and eigenvalue \(-1\) on the 1-eigenspace and \(+1\) on the \(-1\)-eigenspace. The trace statement follows by counting the middle monomial in \(K\) and \(JK\), whose full traces are \((-1)^r\) and \(1\), respectively. There is no 2-eigenvector in positive symmetric degree; the sole \(h_0=x-2\). The even residuals have no rational roots and satisfy reciprocal pairing \(x\leftrightarrow2/x\).

By the [odd spectral companion](odd-spectral-structure-agent60.md), for odd \(m\ge1\) put \(d=(m+1)/2\) and \(q=\lfloor(m+3)/6\rfloor\). Define \(F_{m,+}\) by dividing the positive sector polynomial by \(x^q\), and \(F_{m,-}\) by dividing the negative sector polynomial by \(x^q(x-1)\). Their degrees are \(d-q\) and \(d-q-1\). These remove all 0- and 1-eigenvalues. The odd negative residual is constant only for \(m=1,3\); the even negative residual is constant only for \(m=2,4\).

The two companion proofs are the exact input to these multiplicity formulas, not an extrapolation from numerical factoring.

## 2. Unconditional distinctness of the proposed factors

Let \(L_k\) denote the Fibonacci sequence \(L_0=0,L_1=1,L_{k+2}=L_{k+1}+L_k\). The trace of \(\operatorname{Sym}^m(u)\) is \(m+1\). Both \(ju\) and \(ju^\top\) have eigenvalues \(\phi,-\phi^{-1}\), with \(\phi=(1+\sqrt5)/2\), so their degree-\(m\) symmetric power traces equal
\[
\sum_{i=0}^m \phi^{m-i}(-\phi^{-1})^i=L_{m+1}.
\]
Thus
\[
\operatorname{tr}(H_m|_{J=s})=
\tfrac12(\operatorname{tr}H_m+s\operatorname{tr}(JH_m))
=m+1+sL_{m+1}.
\]
The sum of roots of the nonconstant residual \(F_{m,s}\) is consequently
\[
\begin{cases}
m+1+sL_{m+1}+\kappa_s & m\text{ even},\\
m+1+L_{m+1} & m\text{ odd},\ s=+,\\
m-L_{m+1} & m\text{ odd},\ s=-.
\end{cases}
\]
Within either parity the positive trace is strictly positive and strictly increasing as \(m\) increases by two. The negative trace is strictly negative and strictly decreasing starting at the first nonconstant negative sector, \(m=6\) even or \(m=5\) odd. Indeed \(L_{m+3}-L_{m+1}=L_{m+2}\), which is at least \(4\) on these ranges, and the change in \(\kappa_s\) is at most \(1\). Hence **all nonconstant canonical residual polynomials in a fixed parity are pairwise distinct**, whether or not they are irreducible. None coincides with any removed linear factor: the even residuals have degree at least two, and the odd residuals have no root 0 or 1.

If each \(F_{m,s}\) is irreducible over \(\mathbb Q\), the original exact factor count follows. For even \(n=2r\ge4\), the three rational exceptions are \(x-2,x-1,x+1\), and there are \(r\) positive and \(r-2\) negative residuals, giving \(2r+1\). For \(n=2\) there are two exceptions and one positive residual. For odd \(n=2r-1\ge3\), the two exceptions are \(x,x-1\), with \(r\) positive and \(r-2\) negative residuals, giving \(2r=n+1\). Each residual for degree \(m\) has exponent \(\binom n{(n-m)/2}-\binom n{(n-m)/2-1}\). The exceptional exponents from the companion notes are
\[
\begin{array}{c|c}
\text{even}&[x-2]:C_r,\quad [x-1]:C_r+(2^n-4)/6,\quad[x+1]:(2^n-4)/6\\
\text{odd}&[x]:(2^n-2)/3,\quad[x-1]:\binom n{(n-1)/2}.
\end{array}
\]

## 3. At least two fresh rational irreducibles per degree

The following argument does not assume irreducibility of the sector polynomials.

The singular values of \(u\) are \(\phi,\phi^{-1}\). Let \(v=(1,\phi)/\sqrt{1+\phi^2}\), \(w=jv\). Then \(uv=\phi w\), \(c=\langle v,w\rangle=2/\sqrt5\), and put \(b=\langle v,uw\rangle/\phi>0\). The unit tensors \(v_m=v^{\otimes m}\), \(w_m=w^{\otimes m}\) lie in the symmetric power, and \(w_m\pm v_m\) lie in the two reversal sectors. Since \(\langle w,uw\rangle=\langle v,uv\rangle=\phi c\), their Rayleigh quotients for \(H_m\) are exactly
\[
R_\pm=\phi^m\,\frac{2c^m\pm(1+b^m)}{1\pm c^m}.
\]
In particular \(R_+>\phi^m>2\phi^{m-2}\), because \(\phi^2>2\). All earlier same-parity blocks \(H_{m-2},H_{m-4},\ldots\) have operator norm at most \(2\phi^{m-2}\) (use the singular-value tensor bound, including the scalar degree-zero case).

For \(m\ge16\), \(a=c^m\le(4/5)^8<3/16\). Hence
\[
-R_->\phi^m\frac{1-2a}{1-a}>\frac{10}{13}\phi^m>2\phi^{m-2};
\]
the middle inequality is exactly \(16a<3\), and the last uses \(\phi^2=(3+\sqrt5)/2>13/5\). The latter follows from \(5>121/25\). Both rational comparisons are included in the supplementary Lean scalar check.

The strictly positive monomial matrix \(H_m\) has a simple Perron eigenvalue \(\lambda_+\), equal to its largest real eigenvalue, with positive eigenvector fixed by reversal (commutation and uniqueness). By the positive Rayleigh bound \(\lambda_+>2\phi^{m-2}\). The negative sector has a real eigenvalue \(\lambda_-<-2\phi^{m-2}\). The minimal polynomial over \(\mathbb Q\) of each is absent from every earlier same-parity block, since otherwise that earlier block would contain the corresponding root and violate its norm bound. They are distinct from each other: if the minimal polynomial of \(\lambda_-\) also had root \(\lambda_+\), the rational negative-sector characteristic polynomial would contain \(\lambda_+\). This is impossible by Perron simplicity and positive reversal parity.

Each step \(m\mapsto m+2\) from this threshold therefore introduces at least two distinct rational irreducible factors not in any lower degree. The exact small-degree certificates below give the initial counts \(n+1\) for all \(2\le n\le15\). Induction proves
\[
\boxed{\#\{\text{distinct rational irreducible factors of }\det(xI-M_n)\}\ge n+1\quad(n\ge2).}
\]
The bound does not require simplicity of non-Perron eigenvalues, any assumption about factor splitting, or the Catalan-three theorem.

## 4. Exact finite proof through degree 100

The accompanying standard-library Python program `../sims/boolean_factor_census60.py` constructs the folded integral matrix directly, computes its characteristic polynomial over a prime field by similarity to upper Hessenberg form and a leading-principal determinant recurrence, and removes exactly the known exceptional multiplicities (not all modular roots of the same residue).

For each squarefree modular residual, its irreducible degree multiset is determined by the gcds with \(x^{p^i}-x\), using the fact that the latter polynomial is precisely the product of all monic irreducibles over \(\mathbb F_p\) of degrees dividing \(i\). Remove the degree-\(i\) part before proceeding. When the remaining degree is less than \(2i\), it has at most one irreducible factor because all smaller degrees have been removed. The program uses deterministic trial division for primality and ordinary polynomial arithmetic; it does not rely on probabilistic factorization.

A rational proper monic factor of degree \(k\) would reduce to a monic factor of that same degree for **every** prime, by Gauss's lemma. Therefore \(k\) must be a subset sum of the modular irreducible degrees for every squarefree prime used. Intersect these sets, represented by bitmasks; if the intersection is \(\{0,\deg F\}\), rational irreducibility is proved. A modular irreducible prime is sufficient, not necessary. This handles the even reciprocal case without assuming irreducibility after the reciprocal substitution.

The command
```sh
python problems/boolean-zeta-catalan-eigenspaces/sims/boolean_factor_census60.py 100 2000 > /tmp/boolean-census.json
python problems/boolean-zeta-catalan-eigenspaces/sims/boolean_factor_census60.py verify /tmp/boolean-census.json
```
certified all **196** nonconstant residuals of degrees \(1\le m\le100\), with no failures. The largest prime actually used was 223; the largest number of retained prime witnesses for one factor was 7. The verifier recomputes every modular degree multiset from the matrix and checks complete coverage, primes and intersection; its observed output was `verified 196`. Consequently the exact original count and above multiplicities hold for every \(2\le n\le100\), which is stronger than the finite examples in the question. This is a finite computational proof conditional only on the stated algorithms and companion multiplicity results; independent implementation review is still needed.

## 5. Remaining obstruction and scope

The all-order lower bound and distinctness eliminate the possibility that Q1 fails because the count is too small, or because two intact canonical sector polynomials coincide. The unbounded **upper** bound is the remaining part of Q1. Irreducibility of every canonical residual suffices. Distinctness of intact polynomials does not itself rule out overlapping proper factors in the event of splitting.

We have neither a uniform irreducibility theorem nor a counterexample to Q1 beyond the tested range. The arithmetic Lean check is not a formalization of the matrix, finite field, or tensor arguments. All new conclusions are provisional author-level work until reviewed. Prior two-row decomposition, the earlier spectral companions, and the source's question remain explicitly credited.
