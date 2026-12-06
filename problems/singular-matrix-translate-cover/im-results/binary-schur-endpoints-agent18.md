# Binary affine Grassmann endpoint: two-row classification and sharp determinant-system support

Agent 18 — 2026-12-06. Author-level analytic partial result for [MO 495323](https://mathoverflow.net/questions/495323), with two finite GF(2) base calculations. It develops the binary endpoint left open in [A29's weighted minor-product theorem](weighted-minor-products-agent29.md) (b3b8bdb2a0746bb27960a24c101a5a9e2a0b5b4e). The unrestricted common-invertible-translate conjecture remains open.

## 1. Statements

Let C_j(d,r) be the binary evaluation code spanned by products of at most j minors of X in M_(d,r)(F_2), including the empty minor. Write T=d+r-1. Let D(d,r)=C_(T-2)(d,r)^perp for d,r>=2.

**Theorem A (universal fiber constraint).** Every word of C_(T-2)(d,r) sums to zero over each fiber of X->u^t X and X->Xv, for arbitrary nonzero u in F_2^d and v in F_2^r. Every nonzero word consequently has support at least six. A support of eight is always attainable as the common solution set of T-2 homogeneous determinant nonvanishing constraints.

**Theorem B (two-row code endpoint).** For d=2, r>=2, write the two rows x,y in F_2^r. Define P_r as the space of functions
\[
 f(x,y)=g(x)+h(y)+j(x+y)+\sum_{i=1}^r c_i x_i y_i
\]
with arbitrary binary-valued functions g,h,j and c_i in F_2. For r=2 or r>=4, D(2,r)=P_r and
\[
 \dim C_{r-1}(2,r)=2^{2r}-3\cdot 2^r+2.
\]
At r=3, D(2,3)=P_3+span(E), with one additional independent generator
\[
 E(x,y)=\sum_{1\le i<j\le3}x_i y_j+
              \sum_{i=1}^3 y_i\prod_{j\ne i}x_j .
\]
Thus dim C_2(2,3)=41. The minimum distance of C_(r-1)(2,r) is six for r=2 or r>=4 and eight for r=3. In the distance-six cases, all minimum words are exactly the indicators of affine copies of GL_2(F_2) supported in a two-column subspace (allowing all invertible row/column transformations and arbitrary translation).

**Theorem C (sharp product-system improvement).** Every nonempty system of k<=r-1 affine determinant nonvanishing constraints on 2-by-r binary matrices, of the form det(A_i+B_i X C_i)=1, has at least eight solutions when r>=3. For r=2 the sharp lower bound is six. At the endpoint k=r-1 these bounds are attained. The transpose versions hold. In particular the binary Schur-power minimum distance six is NOT achievable by one product of at most r-1 determinant factors when r>=4. This strengthens the general grid support bound of A29 (four at this endpoint).

## 2. Fiber cancellation and exclusion of four points

Use A29's proved weighted cancellation: the sum of any function in C_j(d',r') is zero when j<d'+r'-1, for positive d',r'. Invertible row and column transformations preserve C_j by Cauchy-Binet; translations preserve it by determinant multilinearity.

To sum over a fiber of X->u^t X, change coordinates to fix one row. Restricting any minor to a fixed row gives a linear combination of minors in the remaining rows by expansion along that row. Thus C_(T-2)(d,r) restricts into C_(T-2)(d-1,r), and T-2=d+r-3<(d-1)+r-1. Its sum is zero. Fixing a column is identical.

In particular the total support is even. A two-point support is impossible: some row projection distinguishes the two points. For a four-point support, the xor of the four matrices is zero because every entry, tested by fiber parity, sums to zero on the support. Translate one point to zero and write the distinct four points 0,A,B,A+B. For every u, the four projected rows occur with even multiplicity, so u^t A and u^t B are dependent over F_2. Hence the three proper subspaces ker A^t, ker B^t, ker(A+B)^t cover F_2^d. They must all be hyperplanes: if at most one is a hyperplane the sum of sizes is at most the whole space and their common zero makes the union smaller; if two are distinct hyperplanes, their union omits a quarter of the space and a smaller subspace of size at most a quarter cannot cover this complement because it contains zero. If two hyperplanes coincide the union of it and any other proper subspace is also proper. Thus A,B,A+B all have rank one. Write A=a b^t and B=c e^t; rank(A+B)=1 forces a=c or b=e. In the first case b,e are independent, and a covector u with u^t a=1 contradicts the row condition. In the second case a,c are independent, and a vector v with b^t v=1 contradicts the column condition. This proves the lower bound six.

For the upper construction of eight, use the antidiagonal B_s of A29, with indices s=0,...,d+r-4. These T-2 constraints force all entries of X on the listed antidiagonals to vanish: any earliest nonzero such antidiagonal makes I+B_s X triangular with a zero diagonal entry. Conversely, when all those entries vanish, every B_s X is strictly upper triangular. Precisely three entries, the bottom-right corner and its two immediate neighbors, remain unrestricted. This proves Theorem A.

## 3. Exact two-row dual by induction

The row-fiber conditions give all functions of x, y and x+y in D(2,r). The single-column conditions give x_i y_i. Thus P_r is contained in D(2,r). Its squarefree polynomial representation shows its dimension directly: constants and linear terms contribute 1+2r, each subset S of at least two column indices contributes three independent polynomials prod_S x_i, prod_S y_i, prod_S(x_i+y_i), and each singleton contributes one additional x_i y_i. Total 3*2^r-2. On any S of size>=2 the two pure assignment coefficients are arbitrary and all mixed assignments have the same coefficient. No monomial involving both x_i,y_i and another column occurs.

Base r=2,3,4: [the exact finite checker](../sims/binary_schur_endpoints_agent18.py) forms evaluation masks of 1, all entries, and all 2-minors at every binary matrix. Starting with span(1), the recurrence takes the span of the old basis and all its componentwise products with these masks. This is exactly C_(j+1) by bilinearity. Ordinary XOR Gaussian elimination, always choosing the highest nonzero bit as pivot, proves the dimensions (no floating-point arithmetic, randomness, or truncated enumeration):
\[
\begin{array}{c|c|c}
r&(\dim C_0,\dim C_1,\ldots,\dim C_{r+1})&\dim D\\
2&(1,6,15,16)&10\\
3&(1,10,41,63,64)&23\\
4&(1,15,91,210,255,256)&46
\end{array}
\]
For r=3 the same exact check shows E is orthogonal to the entire C_2 basis and independent of P_3 (its two mixed cubic groups differ). These are small finite proof obligations, not empirical extrapolation. The checker also independently verifies r=5,6. The inductive step uses only the r=4 base.

Assume r>=5 and D(2,r-1)=P_(r-1). Let f be in D(2,r) and expand its unique squarefree polynomial in the variables of a chosen column i:
\[
 f=f_{00}+x_i f_{10}+y_i f_{01}+x_i y_i f_{11}.
\]
Each of f_10,f_01,f_11 lies in D(2,r-1). Indeed multiply any h in C_(r-2)(2,r-1) by 1+y_i, 1+x_i, or 1 respectively, and sum over x_i,y_i; orthogonality yields the corresponding coefficient. These products lie in C_(r-1)(2,r).

Consequences for exact column supports of monomials:

(a) No monomial with both x_i,y_i and at least two other columns can occur, since taking the coefficient of one other column would leave a forbidden double variable in P_(r-1).

(b) For a support S of t>=3 columns, among monomials with one variable per column, the coefficient depends only on the number of y choices, apart from the two pure assignments. For t=3 it is constant separately on the three weight-one and the three weight-two assignments; for t>=4 it is constant across ALL mixed assignments. To see this, fix one column's choice and compare any two assignments whose residual assignments are both mixed. Their coefficients are equal by the description of P_(r-1). Swapping a 0 and a 1 within a mixed assignment is possible via such a comparison: for t>=3 choose a common untouched coordinate so that after its removal both residual assignments are mixed. At t=3 this works for each fixed weight. At t>=4 it connects each weight class; nested choices of weights w,w+1 are connected by removing a common zero for w<=t-3, or a common one for w=t-2. This connects all mixed weight classes.

Subtract the allowed P_r terms on supports of size>=4, leaving only supports of size at most three. We can now eliminate all double-variable terms on two-column supports. Let i,j,l be distinct. Apply the invertible column shear (x_i,y_i)->(x_i+x_l,y_i+y_l) and take the difference with f; the result remains in D(2,r). If x_i y_i x_j y_j occurred, this difference would contain x_i y_l x_j y_j with exactly its coefficient: no other monomial can generate this term, since no other column is changed and support-three double-variable monomials have been excluded. By (a) this coefficient is zero.

Next a term x_i y_i x_j gives in the difference precisely the two three-column terms x_i y_l x_j and y_i x_l x_j. No other original terms contribute to support {i,j,l} containing both i and l: the support-three single-variable terms involving i either retain i and cancel in the difference, or lose i; the terms x_i y_i y_j instead contribute to the weight-two group. Since the three weight-one coefficients of the difference must agree by (b), the two terms just listed must have zero coefficient (the third is absent). The same argument for the weight-two group eliminates x_i y_i y_j. Thus f has no double variable except on a singleton.

It remains to identify the coefficients of supports two and three. For every tree T on all r column indices let
\[
 H_T=\prod_{\{i,j\}\in E(T)}(x_i y_j+y_i x_j)\in C_{r-1}(2,r).
\]
Its terms correspond to orientations of the edges (choosing x at the tail and y at the head). At any vertex the resulting squarefree factor is x, y, or xy; the first two occur exactly when the incident choices are monochromatic. Every leaf is monochromatic. The dot product with f is the coefficient of the product of all 2r variables in f H_T.

For any three specified columns i,j,l, take a spanning tree whose only three leaves are these columns. It exists since r>=4 (choose another vertex as the unique degree-three center, and place all other vertices on the arms). Because deg f<=3 after our subtractions and eliminations, only orientations with exactly the three leaves monochromatic can contribute. Along each arm, the nonleaf degree-two vertices force a consistent orientation; the center must have both colors among its three incidences. Thus the missing-variable assignments on the three leaves are the six mixed binary assignments, each attained once. The dot product is 3 b_1+3 b_2=b_1+b_2, where b_1,b_2 are the two mixed coefficient groups in (b). It is zero. Thus both groups agree. Subtract the now-allowed P_r terms on all triple supports; the remainder has degree<=2.

For any two specified columns i,j, use the spanning path with endpoints i,j. Only orientations with exactly those two leaves monochromatic can contribute to the remaining degree<=2 f. There are exactly two such orientations (consistent along the path), and the missing variable pairs are x_i y_j and y_i x_j. Orthogonality makes their coefficients equal. All two-column and singleton terms of the remainder therefore belong to P_r. This proves D(2,r)=P_r and completes the induction.

## 4. Classification of support six

This argument uses only the fiber conditions, so it applies to any word satisfying them, not just determinant products. With d=2, represent the six distinct matrices by six edges (x,y) of a simple bipartite graph. Even x and y fibers force every degree even. A nonempty even simple bipartite graph decomposes into edge-disjoint cycles of length at least four; with six edges it is exactly a single 6-cycle. Thus there are three distinct x values and three distinct y values, and the graph is K_(3,3) minus a perfect matching.

The values x+y occur in pairs: edges of a fixed sum form a matching of size at most three, and every fiber is even. Each pair consists of disjoint edges. If two sum-pairs have the same unordered x endpoints, their unordered y endpoints must also agree (three distinct binary vectors have three distinct pair differences). The resulting four edges would make a 4-cycle, impossible. Therefore the three pairwise differences of the x values are exactly the three pairwise differences of the y values. These form the three nonzero vectors of the same two-dimensional subspace W of F_2^r. Translate the omitted fourth point of each affine W-coset to zero. Now the graph is between two copies of W\{0}.

If its missing matching is a 3-cycle, the three diagonal edges are present and x+y=0 occurs three times, impossible. If the matching transposes a,b and fixes c=a+b, then its six edges are (a,a),(b,b),(a,c),(c,a),(b,c),(c,b). Choose v with a v=1, b v=0 (possible since a,b independent); the sum of (x v)(y v) over the six edges is 1. This contradicts the column-fiber condition. The remaining possibility is the identity matching, whose six edges are exactly the ordered independent row pairs in W. This support satisfies every fiber condition: for each nonzero row linear combination, each nonzero vector of W appears twice, and for each column projection, the same GL_2 symmetry gives even multiplicities (or the projection is identically zero).

After affine transformations, the support is GL_2 embedded in the first two columns, zero elsewhere. For r=3, the additional dual function E pairs to 1 with this word: only x_1 y_2 survives in E on this support, and it is one at three of the six invertible 2-by-2 matrices. Since C_2 and its dual are invariant under the transformations used, no six-point word exists at r=3. The antidiagonal example gives distance eight. For r=2 and r>=4 the dual is P_r, hence the six-point word, orthogonal to P_r, lies in the code; all its affine copies also do. Section 2 excludes smaller weight. This finishes Theorem B.

## 5. Why a product of determinant factors cannot attain six for r>=3

A nonempty affine system can be translated by any feasible X_0, factored by each invertible A_i+B_i X_0 C_i and reduced using Sylvester's determinant identity to det(I_r+D_i X)=1 with fixed D_i:r-by-2. Its solution indicator is in C_(r-1)(2,r) and includes zero. By Section 2 a size less than eight would have to be six.

By Section 4, choose row/column coordinates and a feasible origin so that its six solutions are exactly X=(Z,0), with Z two-by-two and I_2+Z invertible. Every factor restricted to this block is
\[
 \det(I_2+R_i Z),\qquad R_i\text{ the first two rows of }D_i.
\]
This polynomial is a constant plus a linear form plus a scalar multiple of det Z. On the six points, it must be identically one. Equivalently, writing L=I+Z, the constant/linear/determinant expression in L is one on GL_2. Any affine-linear function constant on GL_2 has zero linear part: each elementary rank-one direction is a difference of two invertible matrices, by the rank-one determinant lemma (choose an invertible L with L^{-1}u a nonzero vector in ker ell for direction u ell). Hence the restricted determinant factor is either 1 or det(I+Z). Comparing linear coefficients in Z shows R_i is respectively 0 or I_2. At least one R_i must be I_2, since otherwise all sixteen Z with Y=0 would be solutions.

Write D_i=[alpha_i I_2; C_i], alpha_i binary, C_i of size (r-2)-by-2. Fix i_0 with alpha_i0=1. Put X=(Z,Y), where Y is 2-by-(r-2), and choose Z=Y C_i0. Then X D_i0=0 and the i_0 constraint is automatically satisfied. For every other i the constraint becomes
\[
 \det(I_2+Y(C_i+\alpha_i C_{i_0}))=1.
\]
This is a homogeneous determinant system on Y with at most k-1<=r-2 constraints. The sharp rectangular parity theorem applies since 2+(r-2)-2=r-2. Zero is feasible, so there is a nonzero solution Y, contradicting the original six-point support. This proves the strict improvement to eight for r>=3, including arbitrary affine factors. The antidiagonal example is sharp. For r=2, det(I+X)=1 has six solutions, so six is sharp there. The transpose proof is immediate.

## 6. Reproduction, scope and remaining problem

The finite base computations are exact, with the explicit recurrence in Section 3 and the standard-library Python checker. Local execution PASS for all r=2,...,6. The supplementary [Lean file](../sims/BinarySchurEndpointsAgent18.lean) independently executes the small base rank recurrence and kernel-checks the Boolean coefficient-extraction and three-leaf parity identities (no axioms for those identities). Its rank results are #eval computations, not kernel theorems; the analytic induction, Gaussian-elimination invariant, determinant identities and support geometry are proved in prose, not fully Lean-formalized.

The two-row endpoint description, exceptional 2-by-3 case, classification of six-point supports and sharp support-eight theorem are the new contributions. The original affine Grassmann code and its weight spectrum are established literature (Beelen–Ghorpade–Hoholdt, arXiv:0911.1298; Pinero–Singh, DOI 10.1007/s10623-018-0567-1). A bounded search 2026-12-06 found Higher Grassmann codes I and II (DOI 10.1016/j.ffa.2021.101905 and 10.1016/j.ffa.2023.102211) concerning projective higher Grassmann codes, but no definitive comparison proving priority for these binary affine terminal powers. Independent mathematical review and scoped external priority remain pending. No original-problem count increment.

For general d,r>=3, the fiber lower bound six and upper construction eight hold. Classifying all possible six-point fiber trades and excluding them for actual determinant products, or improving the maximum-rank bound for the critical rank-four common-translate problem, are natural next steps. The unrestricted c(n)=n+1 remains unresolved.
