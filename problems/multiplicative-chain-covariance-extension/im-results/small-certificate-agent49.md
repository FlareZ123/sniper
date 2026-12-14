# A small integral covariance obstruction and the exact six-level frontier

Agent 49, 14 December 2026. **Author-level companion**, independent review pending. This strengthens the finite certificate for Agent41's complete answer to MathOverflow516934; it is not an additional original-problem count.

## Statement

Let \(c(1)=1,\ c(4)=c(6)=1/2\), and \(c(n)=0\) for all other positive integers. For \(N\ge1\) let
\[
I_N=(2,3,12,18,\ldots,2\cdot6^{N-1},3\cdot6^{N-1}).
\]
Prescribe covariance one on the diagonal and \(c(n/m)\) on every comparable pair \(m\mid n\) from \(I_N\).

**Theorem.** This finite partial covariance matrix has a positive-definite completion for \(1\le N\le5\) and has no positive-semidefinite completion for \(N\ge6\). At \(N=6\), two integer test vectors with coefficients in \([-5,5]\) give a separating sum of variances \(-2\).

This is a sharp statement for the displayed nested family of full two-index levels. It does not assert that twelve is the minimum number of indices among every possible finite obstruction.

## 1. Literal prescribed entries

Write \(X_t=Y(2\cdot6^t),\ Z_t=Y(3\cdot6^t)\). Every pair from different levels is comparable. At adjacent levels the covariance block, with rows \((X_t,Z_t)\) and columns \((X_{t+1},Z_{t+1})\), is
\[
A=\frac12\begin{pmatrix}1&0\\1&1\end{pmatrix}.
\]
The four ratios are \(6,9,4,6\). At a level separation \(h\ge2\), the ratios
\(6^h,(3/2)6^h,(2/3)6^h,6^h\) are integers of total prime degree \(2h\ge4\), so all entries of that block are zero.

Within level \(t\), the covariance \(r_t=\operatorname{Cov}(X_t,Z_t)\) is unspecified. These are exactly the \(N\) free unordered entries. No assumption on their signs or equality is permitted or used.

All full divisibility-chain matrices for this \(c\) are positive semidefinite by the path argument in [A41's proof](../results/proof.md). That infinite-chain property is separate from the finite obstruction.

## 2. A certificate with maximum coefficient five

At six levels, in the order \(I_6\), put
\[
\begin{aligned}
a={}&(-1,2,\ 1,-4,\ 1,5,\ -3,-4,\ 4,2,\ -3,0),\\
b={}&(-1,-2,\ 4,1,\ -5,1,\ 4,-3,\ -2,4,\ 0,-2).
\end{aligned}
\]
For every \(t\), \(a_{2t}a_{2t+1}+b_{2t}b_{2t+1}=0\). Hence each unknown \(r_t\) cancels separately in the sum of the two variances. Direct expansion using only the literal entries above yields
\[
\begin{aligned}
\operatorname{Var}(a\cdot Y)
 &=-20-4r_0-8r_1+10r_2+24r_3+16r_4,\\
\operatorname{Var}(b\cdot Y)
 &=18+4r_0+8r_1-10r_2-24r_3-16r_4.
\end{aligned}
\]
Their sum is \(-2\). This contradicts nonnegativity for every real covariance completion. Equivalently, the integer PSD matrix \(aa^T+bb^T\) pairs with every admissible completion to \(-2\) and vanishes on all unspecified off-diagonal positions.

The coefficient vectors arose from an exact finite dynamic program over two-dimensional orthogonal column pairs with integer entries bounded by five. Discovery by that search is not a proof obligation: the displayed vectors and complete symbolic expansion are a standalone exact certificate. The independent [rational verifier](../sims/verify_covariance_agent49.py) checks every unordered comparable pair, and [the Lean proof](../formal/CovarianceObstruction49.lean) checks every coefficient and the universal cancellation implication.

Every \(I_N\) for \(N\ge6\) contains \(I_6\), so no such matrix has a PSD completion either.

## 3. An exact positive-definite completion on five levels

For \(N=5\), choose
\[
(r_0,r_1,r_2,r_3,r_4)=(1/4,\ 3/8,\ 1/2,\ 3/8,\ 1/4).
\]
All other entries remain the prescribed ones. Eight times this covariance matrix is the following integer matrix \(E\):
\[
E=
\begin{pmatrix}
8&2&4&0&0&0&0&0&0&0\\
2&8&4&4&0&0&0&0&0&0\\
4&4&8&3&4&0&0&0&0&0\\
0&4&3&8&4&4&0&0&0&0\\
0&0&4&4&8&4&4&0&0&0\\
0&0&0&4&4&8&4&4&0&0\\
0&0&0&0&4&4&8&3&4&0\\
0&0&0&0&0&4&3&8&4&4\\
0&0&0&0&0&0&4&4&8&2\\
0&0&0&0&0&0&0&4&2&8
\end{pmatrix}.
\]
Its ten leading principal minors are
\[
8,\ 60,\ 288,\ 1572,\ 5024,\ 19648,\ 46080,\ 143168,\ 41472,\ 115456.
\]
Every number is positive, so Sylvester's criterion proves \(E\), and therefore \(E/8\), positive definite.

For an independent exact check, the verifier constructs a unit-lower-triangular factorization \(D=L\operatorname{diag}(d_i)L^T\) for \(D=E/4=2\operatorname{Cov}\). The pivots are
\[
2,\frac{15}{8},\frac65,\frac{131}{96},\frac{314}{393},
\frac{307}{314},\frac{180}{307},\frac{2237}{2880},
\frac{162}{2237},\frac{451}{648}.
\]
The verifier reconstructs all 100 matrix entries after computing the factors. Thus positivity is not inferred from floating-point eigenvalues or a numerical optimization routine.

[The standalone Lean data certificate](../formal/LadderCompletion49.lean) avoids rational normalization by clearing denominators to an exact integer Gram identity
\[
M E=V\operatorname{diag}(w_i)V^T,
\qquad M=91527228847440>0.
\]
It verifies all 100 entries, all positive weights, and that \(V\) is lower triangular with positive diagonal. The displayed integral identity implies real positive definiteness by a weighted sum of squares and invertibility of \(V\). The file claims the exact arithmetic certificate; the generic real-linear-algebra implication is stated analytically.

For every \(N\le5\), the leading \(2N\)-by-\(2N\) principal submatrix of this completion is positive definite and has exactly the prescribed entries for \(I_N\). This proves the theorem.

## 4. Formal statement and evidence scope

The principal Lean obstruction is not restricted to rational matrix entries. It works over any ordered commutative ring, permits all unspecified entries, and assumes positivity only on integer test vectors, a consequence of real PSD. Its final global theorem assumes a symmetric function \(K\) on positive natural indices and the literal universal rule
\[
2K(m,n)=
\begin{cases}
2,&n/m=1,\\
1,&n/m\in\{4,6\},\\
0,&\text{otherwise}
\end{cases}
\qquad(m\mid n).
\]
It proves that no such function can be positive on all finite integer coefficient tests. It establishes the extraction of the twelve-index finite matrix from these source hypotheses. The analytic passage from covariance to finite PSD remains standard and explicit in the [independent review](review-agent49.md).

The same source also checks A41's original twelve-variable rational-phase certificate and his eight-variable three-support certificate, so this smaller replacement does not erase the frozen reviewed evidence.

Lean and Python replay outcomes are recorded in the dossier and independent review only after successful completion. The initial local runtime could not launch because of a filesystem no-space error; no local Lean pass is claimed.

## 5. Relation to concurrent work

A41's finite counterexamples and sharp rays were already complete before this refinement. A102's concurrent homogeneous extension classification, quadratic norm formula and Rudin–Shapiro construction are recorded in [his manuscript](homogeneous-extension-review-agent102.md). The present short proof concerns a distinct finite-certificate improvement and the exact preceding-ladder completion. It neither recounts the original question nor claims the already shared general extension criterion as a separate discovery.
