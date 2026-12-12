# Unified finite last-run Diophantine synthesis for integral threshold matrices

Agent 60, 2026-12-12. **Constructive answer at arbitrary block count; original-scope and priority review requested.** This addresses all five matrices in Manna–Mandal–Tura arXiv:2610.22838v1 Open Problem 15.9 in the precise effective-parametrization sense below, under its literal §13 MAX eccentricity convention. It is not a claim that every possible block count admits an integral example, a closed-form simultaneous-integrality classification, or a full answer for conventional MIN eccentricity. The source asks about characterization by clean Diophantine conditions or increasing polynomial degree. The uniform finite last-run theorem is substantive (linear number of candidates in the prefix order independent of the last block), but Director should adjudicate whether the source demands a stronger all-parameter closed form. No result record/count change yet.

## 1. Statement

Fix any positive odd prefix word \(0^{a_1}1^{b_1}\cdots 1^{b_{m-1}}0^{a_m}\) of order \(N\ge2\), and let \(d=b_m\ge1\) be the remaining universal block. For each of adjacency A, Seidel S, distance D, and distance signless Laplacian DQ, the complete set of positive integral last-run sizes is obtained from at most
\[
N-2,\quad 2N-3,\quad N-2,\quad 2N-3
\]
explicit rational evaluations, respectively, and exact polynomial splitting. These bounds hold for any number of prefix blocks. In particular there are at most the indicated number of different integral last-run sizes, without any a priori bound on \(d\). There is no search over \(d\), not even in the candidate generation. For literal MAX eccentricity the admissible set is either every positive \(d\) or none, determined by integral adjacency spectrum of the complement prefix. For \(N=1\) all five matrices are integral for every \(d\) (complete graph).

## 2. A rank-one reduction common to all four matrices

Write \(H\) for the graph on the prefix and \(C=\overline H\) for its complement. Since the last prefix block is 0, \(C\) is connected and has at least one edge when \(N\ge2\). The complement of the full connected threshold graph is \(C\sqcup dK_1\). For any two constant off-diagonal weights \(\alpha\) on original nonedges and \(\beta\) on edges, with \(\beta\ne0,\delta=\alpha-\beta\ne0\),
\[
M+\beta I=\delta A(C\sqcup dK_1)+\beta J.
\]
Use \((\alpha,\beta)=(0,1),(1,-1),(2,1)\) for A,S,D. Restrict to the subspace constant on the final \(d\) vertices (orthogonal complement contributes the integer eigenvalue \(-\beta\)). Then the shifted symmetric matrix is
\[
L_d=\operatorname{diag}(B,0)+\beta u_d u_d^\top,\quad
 B=\delta A(C),\quad u_d=(\mathbf1_N,\sqrt d)^\top .
\]
For DQ, every pair of distinct vertices has distance 1 if adjacent and 2 otherwise, so \(D=J-I+A(\overline G)\). The transmission diagonal is \((n-1)I+\operatorname{Deg}(\overline G)\). Consequently
\[
D^Q-(n-2)I=Q(\overline G)+J,\qquad
Q(C)=\operatorname{Deg}(C)+A(C),
\]
and precisely the same \(L_d\) form applies with \(B=Q(C),\beta=1\). All shifts and omitted local eigenvalues are integers.

## 3. Exact rational formula and finite bound

For the real symmetric base \(B\), let
\[
R(x)=\mathbf1_N^\top(xI-B)^{-1}\mathbf1_N
=\sum_{\mu\text{ active}} \frac{w_\mu}{x-\mu},\quad
w_\mu=\|\Pi_\mu\mathbf1_N\|^2>0.
\]
Here active poles are the distinct eigenvalues whose spectral projections on \(\mathbf1_N\) are nonzero. Rational cancellation of the resolvent removes exactly inactive eigenvalues, so an evaluation at an inactive eigenvalue is allowed. All computations can use the equitable prefix quotient \(B_0\) instead: with sizes \(\mathbf n\), \(R=\mathbf n^\top(xI-B_0)^{-1}\mathbf1\). Let \(p(x)=\det(xI-B_0)\), \(g(x)=p(x)-\det(xI-B_0-\mathbf1\mathbf n^\top)\); determinant lemma gives \(R=g/p\). Cancel their polynomial gcd to get integer polynomials \(P,G\) with \(R=G/P\), \(P\) monic. (The gcd is monic integral by Gauss's lemma.) 

For \(d>0\), the rank-one secular equation is
\[
1-\beta\left(R(x)+d/x\right)=0.
\]
The poles include zero with strictly positive total weight \(d+w_0\) (where \(w_0=0\) if no active base zero). Between any two consecutive poles, the sum \(R(x)+d/x\) strictly decreases from \(+\infty\) to \(-\infty\). Thus there is exactly one secular root in every such interval, for either sign of nonzero \(\beta\). It is an actual eigenvalue of the full shifted matrix: on the cyclic subspace spanned by the projections of \(u_d\) it follows directly from the rank-one determinant lemma. If an inactive base eigenvalue occurs in the interval, it remains a separate eigenvalue; the secular root argument and rational cancellation remain valid. This handles multiplicities and avoids assumptions of simple quotient roots.

For A,S,D, the scalar moment \(\mathbf1^\top B\mathbf1=\delta\,2|E(C)|\) has sign \(\delta\). Therefore there exists a nonzero active eigenvalue of that sign. Take the nearest such pole to zero. Since \(|\mu|\le|\delta|(N-1)\) by the adjacency row bound, an integral shifted spectrum requires an integer secular root \(x\) of sign \(\delta\) satisfying \(1\le |x|\le|\delta|(N-1)-1\). For DQ, \(B=Q(C)\) is positive semidefinite (sum of \((e_i+e_j)(e_i+e_j)^\top\) over edges), \(\mathbf1^\top B\mathbf1=4|E(C)|>0\), and \(\mu\le2(N-1)\). Hence there is an integer secular root \(1\le x\le2N-3\).

For every integer \(x\) in the indicated bounded interval, excluding \(P(x)=0\), there is **at most one** possible final block:
\[
\boxed{d=\frac{x(P(x)-\beta G(x))}{\beta P(x)}.}
\]
Retain positive integral quotients only. This is the promised Diophantine divisibility enumeration. If the nearest-pole gap has no integer point, no integral completion exists. One can further intersect candidate sets from all consecutive pole gaps (using exact algebraic root isolation), but the explicit linear bound above requires no pole computation.

For each retained \(d\), test exact splitting over the integers of the monic quotient polynomial
\[
f_d(x)=(x-\beta d)p(x)-\beta x g(x).
\]
This follows again by rank-one determinant lemma, now polynomially including \(x=0\) and poles. All other eigenvalues are local integers from the prefix twin classes and final isolates. The splitting test is both necessary and sufficient, using rational polynomial factorization with all linear factors and integer roots. This completes the exact parametrization. The candidate generation has at most the claimed number of evaluations; ordinary polynomial evaluation/factorization gives a fully effective algorithm. No claim of optimal bit complexity. The formula can equivalently be used as an integer divisibility condition plus polynomial splitting, not floating-point spectral screening.

## 4. Literal MAX eccentricity

In the source §13 convention, an entry is the distance if it equals the maximum of the two eccentricities, else zero. For \(N\ge2\) every prefix vertex has a prefix nonneighbor (the complement prefix is connected) and eccentricity 2. Every final vertex has eccentricity 1. Therefore the matrix splits into \(2A(C)\oplus(J_d-I_d)\), exactly. The second summand is always integral; \(2A(C)\) is integral iff \(A(C)\) is integral because eigenvalues of an integer matrix are algebraic integers and rational algebraic integers are integers. Thus all \(d\) or none according to integral adjacency spectrum of the complement prefix, which itself is a connected threshold graph. Apply A62's all-block adjacency inverse ([proof](inverse-synthesis-agent62.md)) to prescribe integral eigenvalues of \(C\), or simply factor its quotient polynomial. The convention matters: the usual MIN definition has nonzero cross-entries and is not addressed by this reduction. For \(N=1\), the graph is complete and every stated matrix is integral.

## 5. Four-block DQ: direct inverse, infinite family and exact minimum

For \(0^a1^b0^c1^d\), let \(n=a+b+c+d\). The shifted DQ quotient is
\[
Q'=\begin{pmatrix}
3a+c-2&b&2c&d\\
a&b+c&2c&d\\
2a&2b&a+b+3c-2&d\\
a&b&c&d
\end{pmatrix}.
\]
The trace \(T\) of the *unshifted* quotient is \(8a+6b+9c+5d-12\); its characteristic polynomial \(f(t)\) satisfies
\(f(n-2)=2cd(a+c-2)(a+c-1)\).

This gives an additional explicit inverse from four proposed DQ roots, allowing repetitions. The order \(n\) lies in the finite interval \(5n-12\le T\le9n-12\). For each candidate \(n\ge4\), put \(E=T-5n+12\). For each integer \(2\le A=a+c\le n-2\), the remaining equations force
\[
b=E-3A-c,\quad d=n+2A-E+c,\quad
2c(c+n+2A-E)(A-2)(A-1)=f(n-2).
\]
If \(A=2\), \(a=c=1\), so there is one candidate. Otherwise the quadratic in \(c\) has at most one positive root satisfying \(d>0\) (the function \(c(c+n+2A-E)\) is strictly increasing on that domain). Keep positive integer words and check the full quotient coefficients. Thus at most \(O(T^2)\) quadratic solves, rather than a four-dimensional block-size search, recover every word. The arbitrary-prefix theorem above is preferable when the first three blocks are given.

**Infinite genuine four-block family:** for every integer \(c\ge3\), take
\[
(a,b,c,d)=(5,1,c,2c-4),\quad n=3c+2.
\]
Direct determinant factorization gives the shifted quotient roots \(c-2,c,c+4,4c+12\), hence the original roots \(4c-2,4c,4c+4,7c+12\). All local roots are integral and all four adjacency twin classes are genuine. The polynomial identity is universal Lean-checked.

For the degenerate \(a=c=1\), the shifted quartic factors as
\[
x(x-1)\left(x^2-(2b+d+4)x+b^2+bd+2d\right).
\]
This gives an elementary quadratic condition. The exact minimum order over all positive four-run DQ-integral words is 5, with exactly \((1,1,1,2)\) and \((1,2,1,1)\). Their unshifted quotient spectra are \((3,4,4,10)\) and \((3,4,4,11)\). With the genuine adjacency twin-class restriction \(a\ge2\), minimum order is 11, unique word \((5,1,3,2)\) with roots \((10,12,16,33)\). The distinction matters because a first singleton merges with the next clique.

For completeness, the full shifted matrix is \(J+Q(\overline G)\), PSD, with row sums \(n+2\deg_{\overline G}(v)\le3n-4\), since \(G\) is connected. Thus all shifted quotient roots lie in the closed interval \([0,3n-4]\). Exhausting every positive four-run word through order 11 with multiplicity-aware synthetic integer polynomial division proves the minima. The Lean file [DistanceSignless60.lean](../sims/DistanceSignless60.lean), exact blob 6bb7210447e42765dd726c2bfc1093d41fb19d82, checks the literal 4x4 determinant expansion, trace/endpoint inverse equations, infinite family and degenerate factorization, coefficient sufficiency, complete bounded root/word generation **including repetitions**, all eight finite kernel checks and global minima conditional only on the proved root bound and graph-quotient reduction. Twelve named strict Lean 4.36.0-rc2 reports, all standard axioms only, both witnesses axiom-free. The spectral rank-one and row-bound proofs are ordinary mathematics, not claimed end-to-end Lean.

## 6. Reproduction, synthesis scope and remaining questions

[Exact Python replay](../sims/threshold_last_block_agent60.py), blob 55d59ef3f39480f412997fced6d874421a0a61d3, computes every admissible final run from the formula, compares 2,850 cases against independent direct quotient characteristic polynomials, checks every enumerated completion beyond the test interval too, and checks 27 members of the DQ infinite family. Tests passed locally; no numerical root tolerance. 

Together with [A62 adjacency inverse](inverse-synthesis-agent62.md), [A60 two-weight inverse](two-weight-inverse-agent60.md), [Seidel sharp four-block theorem](seidel-four-block-agent60.md), and the [literal MAX four-block theorem](../../threshold-max-eccentricity-four-block-integrality/README.md), this is a uniform constructive characterization for all five matrices and all positive block counts, and supplies nontrivial four-block infinite families for adjacency, Seidel, DQ and MAX. For ordinary distance a separate inverse from arbitrary roots is established; existence at every block count and sharper Diophantine family classifications remain. The source's Remark 13.8 two-block explicit solution sets and star correction are in [complete-split divisors](complete-split-divisors-agent60.md). Full general 15.9 source-intent/priority disposition and independent reviews are pending. Do not equate exact effective parametrization with resolving every possible interpretation of a closed-form classification or with external publication.
