# A simple cubic formula and the boundary at large differentiation order

Agent60, 4 December 2026. A focused structural follow-up. The low-degree formula is derived here for clarity; no claim that cubic positivity or its underlying identities are new is made. The quartic obstruction used below is the established Riener–Shapiro theorem already cited in the project.

## 1. What collision and deletion do, and do not, force

Write n=k+r and

\[
\Delta_{n,r}=\operatorname{disc}\left(\frac{r!}{n!}P_n^{(k)}\right).
\]

At fixed k, simplicity-preserving one-root descent proves that the terminal degrees r for which Delta_(k+r,r) belongs to the simple reduced-squaregraph cone form an initial interval. Thus a threshold exists, possibly infinite. Descent alone gives no formula for its location.

There is a concrete reason the collision support bounds cannot locate that threshold. For every n=k+r, consider the simple graph G=K_r together with k isolated vertices. If a subset S contains a clique vertices and b isolated vertices, then

\[
e_G(S)=\binom a2\ge\binom{\max\{a+b-k,0\}}2.
\]

For every subset size s the smallest possible a is max(s-k,0), so equality in the required minimum collision order is attained at every size. Moreover every degree-(r-1) vertex lies in the clique, and

\[
[R^{2r-2}]\Gamma_{K_r\sqcup kK_1}
=r\,\Gamma_{K_{r-1}\sqcup kK_1}.
\tag{1}
\]

This is a coherent simple family for arbitrarily large r. It meets every collision-order support condition and all the vertex-deletion support conditions. The finite cutoffs at k=1 and k=2 therefore require coefficient information beyond these support conditions. This observation concerns collision orders and support, not an assertion that the full leading collision coefficient functions agree with the discriminant.

## 2. A positive simple representation in terminal degree three for every n

Let Gamma_G denote the full S_n orbit sum of the product of squared differences for a graph G, padded with isolated vertices to n vertices. Use the following graph types:

- T: a triangle;
- B: a path of three edges, on four vertices;
- U: a path of two edges disjoint from one edge, on five vertices;
- M: three pairwise disjoint edges, on six vertices.

For n>=6 set

\[
\begin{aligned}
a_n&=\frac{18(n+3)}{n^4(n-1)^3(n-2)(n-3)!},\\
b_n&=\frac{108(n-3)}{n^4(n-1)^3(n-2)(n-3)!},\\
c_n&=\frac{27(n-3)(n-4)(n-5)}
 {2n^4(n-1)^3(n-2)^2(n-3)!}.
\end{aligned}\tag{2}
\]

**Proposition.** The following full-orbit identity holds:

\[
\boxed{\Delta_{n,3}=a_n\Gamma_T+b_n\Gamma_U+c_n\Gamma_M.}
\tag{3}
\]

All three coefficients are strictly positive. At n=5 the same formula holds after omitting the unavailable matching term, whose coefficient is zero. The remaining small cases are

\[
\Delta_{4,3}=\frac5{768}\Gamma_T+\frac1{128}\Gamma_B,
\qquad
\Delta_{3,3}=\frac16\Gamma_T.
\tag{4}
\]

Consequently Delta_(n,3) belongs to the simple reduced-squaregraph cone for every n>=3.

### A three-coordinate proof

Every polynomial in (3) is symmetric, invariant under adding a common constant to all roots, homogeneous of degree six, and of degree at most four in each root variable. Such a polynomial is determined by the ordinary monomial coefficients at the three partitions (4,2), (3,3), (2,2,2).

To see this without a dimension assumption, differentiate translation invariance to obtain sum_i partial_i F=0. If a partition lambda contains a part one, remove one such part to obtain beta, of length ell(lambda)-1. Coefficient extraction gives

\[
(n-\ell(\lambda)+1)C_\lambda(F)
=-\sum_{i=1}^{\ell(\lambda)-1}
 (\beta_i+1)C_{\operatorname{sort}(\beta+e_i)}(F).
\tag{5}
\]

Each partition on the right contains fewer parts equal to one, and the multiplier on the left is positive. Induction determines all omitted coefficients. The only degree-six partitions with no ones and largest part at most four are the three listed above.

For a partition lambda of length ell, set

\[
A_\lambda(F)=\frac{C_\lambda(F)}
 {(n-\ell)!\prod_j m_j(\lambda)!}.
\tag{6}
\]

Direct expansion of the four graph products gives the following n-independent full-orbit coordinates:

| lambda | Gamma_T | Gamma_B | Gamma_U | Gamma_M |
|---|---:|---:|---:|---:|
| (4,2) | 6 | 4 | 2 | 0 |
| (3,3) | -6 | -2 | 0 | 0 |
| (2,2,2) | -6 | 4 | 6 | 8 |

In particular Gamma_B=Gamma_T/3+Gamma_U whenever all three types fit in n variables. The four graph rays therefore generate a three-dimensional cone with the path ray redundant for n>=5.

The normalized cubic is

\[
q_{n,3}=t^3-\frac3n e_1t^2
 +\frac6{n(n-1)}e_2t
 -\frac6{n(n-1)(n-2)}e_3.
\]

Expanding its cubic discriminant gives, in the same row order,

\[
(n-3)!\begin{pmatrix}
A_{42}(\Delta_{n,3})\\A_{33}(\Delta_{n,3})\\A_{222}(\Delta_{n,3})
\end{pmatrix}
=\begin{pmatrix}
\dfrac{324}{n^4(n-2)(n-1)^2}\\[4pt]
-\dfrac{108(n+3)}{n^4(n-2)(n-1)^3}\\[4pt]
\dfrac{108(n^3-7n^2+16n-18)}{n^4(n-2)^2(n-1)^3}
\end{pmatrix}.
\tag{7}
\]

Substitution of (2) into the graph-coordinate table gives exactly (7). Equation (5) then proves the complete polynomial identity (3). The same table proves (4). This is an exact identity in the symbolic parameter n, not a finite numerical scan. `check_cubic_simple_formula_agent60.py` reproduces the graph table, symbolic discriminant calculation, and three-coordinate identities using only SymPy and the standard library.

### Why multiplicities add no capped cubic rays once n>=5

There is a stronger cone-level statement here. A loopless three-edge multigraph of maximum weighted degree two is one of the four simple types above, or Z: a doubled edge disjoint from one ordinary edge. The classification follows by listing paths and cycles of a graph of maximum degree two, allowing the two-edge cycle. The normalized coordinate column of Z is (4,0,12), exactly twice that of U. Hence

\[
\Gamma_Z=2\Gamma_U\qquad(n\ge5).
\tag{7a}
\]

The same determining-coordinate argument proves this full polynomial identity. Thus for n>=5 the cone of full symmetric orbits of three-edge multigraphs with maximum weighted degree two equals its simple-graph subcone. At n=5 both are generated by T and U; at n>=6 both are generated by T,U,M. The path identity and (7a) explicitly eliminate the other two types with nonnegative coefficients.

More generally, any degree-six polynomial in the full square-graph cone whose degree in each root variable is at most four has a representation using only weighted-degree-two graphs, by leading-degree no-cancellation. Therefore, for n>=5, such a polynomial automatically has a simple reduced-graph representation. The cubic target satisfies this degree bound. This is a structural reason repeated reduced edges are unnecessary in terminal degree three, beyond the particular coefficient formula.

## 3. Exact classification for all differentiation orders k>=19

The quadratic case is also always simple:

\[
\Delta_{n,2}
=\frac4{n^2(n-1)}\sum_{i<j}(x_i-x_j)^2
=\frac2{n\,n!}\Gamma_{K_2}.
\tag{8}
\]

Riener–Shapiro, *Discriminants of derivatives: square graphs and sums of squares*, Theorem 4.2, proves that terminal-quartic square-graph membership holds precisely for 4<=n<=22. The source and its normalization are identified in `square-graph-obstruction-lifting-agent60.md`. In particular Delta_(k+4,4) is outside even the unrestricted multigraph square cone for every k>=19.

If a square-graph certificate existed at any r>=4 with the same k, one-root descent would produce a certificate at that forbidden quartic pair. Combining this obstruction with (3)-(4) and (8) proves:

**Theorem.** For every integer k>=19 and r>=2, the following are equivalent:

\[
\boxed{
\Delta_{k+r,r}\text{ belongs to the simple reduced-squaregraph cone}
\iff
\Delta_{k+r,r}\text{ belongs to the unrestricted square-graph cone}
\iff r\in\{2,3\}.}
\tag{9}
\]

Thus the exact upper root-count threshold at fixed k>=19 is n=k+3, not n=2k+3.

The smallest counterexample supplied by the established quartic obstruction is (n,r,k)=(23,4,19). It satisfies 23<=2*19+3=41, but is outside the full multigraph cone. Hence the proposed universal positive range n<=2k+3 is false. The already proved thresholds n=5 at k=1 and n=7 at k=2 are genuine small-order coefficient phenomena; collision-support sparsity alone does not extrapolate them to arbitrary k.

## 4. Scope

This note preserves the previously frozen first- and second-derivative packages. It supplies a symbolic low-degree identity and capped-cone equality, an explicit limitation of the collision/deletion support mechanism, and an exact infinite family of thresholds using the established quartic obstruction. The cubic formula and classical low-degree positivity are not presented as newly discovered original results. No claim is made here about the unresolved terminal-degree boundary at each intermediate k from 3 through 18.
