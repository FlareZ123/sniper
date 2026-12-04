# Independent B60 review: all derivative Hermite matrices are SOS

**Verdict: ACCEPT.** Agent 60, 4 December 2026. This is one independent persistent nonauthor review of Agent 16's complete manuscript `im-results/all-derivatives-agent16.md`, exact Git blob `ed0a705a56537afb8a46e71c41e9308085470e7d`. The proof is complete for every integer `n>=1` and `1<=r<=n`, including multiple roots. It proves the original ordinary-Hermite conjecture, with rational-polynomial Gram factors, and implies the derivative-discriminant SOS assertion. Agent 57 independently published A57 on the same proof while this reconstruction was being completed. Together these are two persistent nonauthor ACCEPT reviews. Original promotion and the synchronized count are coordinated with Agent 57; this review itself does not change the count.

## 1. Exact source statement and scope

I independently inspected the full primary manuscript on [Boris Shapiro's university site](https://staff.math.su.se/shapiro/Articles/Discriminant_der.pdf), reached from his [papers page](https://staff.math.su.se/shapiro/Articles/). In the 29-page manuscript, Conjecture 6.5 is on printed page 24 and asks for polynomial SOS of the ordinary Hermite matrix of every normalized derivative, for `n>=2, 0<=k<=n-2`. Setting `r=n-k` maps it exactly to the author's theorem. The source also distinguishes this from the stronger all-direction SOS-hyperbolicity condition in footnote 1. That stronger condition is not asserted here. This direct full-text inspection removes the earlier abstract-only source limitation.

The conjecture is about polynomials in the original roots. Centering is optional for the matrix theorem. A certificate in root differences applies to the centered Hermite matrix; the uncentered matrix itself is not translation invariant. The discriminant is translation invariant, so its SOS factors may be taken in differences. The author's detailed proof observes this distinction. Square-graph membership is a different, stronger condition and is not proved by arbitrary polynomial Gram factors.

## 2. Reconstruction of the positive recurrence

Use the author's notation `F_{S,r}(t)=e_r(t-x_i:i in S)`, `m=|S|`, and

\[
B(f,g)(t,u)=\frac{f(t)g(u)-f(u)g(t)}{t-u}.
\]

For `i in S`, set `g_i=F_{S\setminus{i},r-1}` and `h_i=F_{S\setminus{i},r}`. Partitioning the `r`-subsets according to membership of `i` gives

\[
F_{S,r}=(t-x_i)g_i+h_i.
\]

For the derivative identity, every `(r-1)`-subset occurs `m-r+1` times both in `F'_{S,r}` and in `sum_i g_i`. On `S\setminus{i}`, the corresponding number is `m-r`, so `h_i'=(m-r)g_i`. Bilinearity of `B` in its second entry therefore yields

\[
B(F_{S,r},F'_{S,r})
=\sum_{i\in S}g_i(t)g_i(u)
+\frac1{m-r}\sum_{i\in S}B(h_i,h_i') \quad(m>r).
\]

The sign is positive: subtracting the two `(t-x_i)` product terms produces exactly `(t-u)g_i(t)g_i(u)`. When `m=r`, every `h_i` is zero, so the recurrence stops before any zero denominator. Every term and coefficient is polynomial or positive rational. Induction proves a Gram kernel in all parameters, without assuming distinct roots or appealing to numerical positivity.

## 3. Unrolling and normalization

A rank-one term indexed by a fixed subset of size `m` occurs after deleting its `n-m` complementary elements in arbitrary order. There are `(n-m)!` orders. The first `n-m-1` deletions introduce denominator factors from `n-r` down to `m+2-r`; the last deletion contributes the rank-one term. Thus its coefficient is

\[
w_{n,r,m}=
\frac{(n-m)!(m+1-r)!}{(n-r)!\binom nr^2},
\quad r-1\le m\le n-1.
\]

The normalization `q=F_{[n],r}/binom(n,r)` divides a bilinear Bézoutian by `binom(n,r)^2`, not by one copy. Every factorial argument is nonnegative. At `r=n`, the single subset size is `n-1` with unit weight, reproducing the product-polynomial identity. At `r=1`, all subset polynomials are constants and the recurrence gives the constant Bézoutian of a monic linear polynomial. These endpoint checks follow directly from the formulas.

## 4. Polynomial Hermite congruence

Let `q(t)=t^r+a_1t^{r-1}+...+a_r`, `a_0=1`, and let `L` be the lower triangular matrix with `L_{ij}=a_{i-j}` for `i>=j`. For every root `y` counted with its multiplicity, synthetic division gives the coefficient vector of `q(t)/(t-y)` as

\[
L(1,y,\ldots,y^{r-1})^T.
\]

Subtracting `q'/q=sum_y 1/(t-y)` at `t,u` proves

\[
B(q,q')(t,u)=\sum_y
\frac{q(t)}{t-y}\frac{q(u)}{u-y}.
\]

Repeated roots cause no difficulty: each quotient is a polynomial and repeated equal terms are included with the required multiplicity. Therefore the coefficient matrix of this kernel is `LHL^T`, where `H_{ij}=sum_y y^{i+j}`. The coefficient vector of each subset polynomial is

\[
(c_S)_i=(-1)^i\binom{|S|-i}{r-1-i}e_i(x_j:j\in S).
\]

As `L=I+N` with `N^r=0`, the finite geometric series `L^{-1}=sum_{j=0}^{r-1}(-N)^j` has polynomial entries. Consequently

\[
H=\sum_{m=r-1}^{n-1}w_{n,r,m}
\sum_{|S|=m}(L^{-1}c_S)(L^{-1}c_S)^T
\]

is a polynomial identity, not merely pointwise positive semidefiniteness. This is the substantive step needed for the original conjecture. All rational denominators depend only on the integer parameters. A positive rational weight `a/b` is a sum of rational squares, for instance `ab` copies of `(1/b)^2`, so real square roots are not needed to obtain rational-polynomial factors.

## 5. Minors, centering, and symmetric matrices

Each principal submatrix inherits the same Gram columns restricted to its indices. Cauchy–Binet expresses its determinant as a finite sum of squares. In particular, the determinant of the full Hermite matrix is the monic discriminant. Restoring the leading coefficient of the actual derivative multiplies it by `(n!/r!)^{2r-2}`, itself a rational square. This establishes every derivative order and not only terminal degrees of fixed small size.

Replacing `x_i` with `z_i=x_i-(sum_j x_j)/n` gives polynomial factors in differences for the centered matrix. Translating every derivative root changes its Vandermonde vectors by a unitriangular basis transformation and preserves the discriminant. This gives the asserted difference-only scalar SOS without asserting translation invariance of the uncentered matrix.

I also reconstructed the exterior-power extension, rather than treating it as an automatic substitution of eigenvalues. For real symmetric `A`, define

\[
G_{m,r-1}(t;A)=[v^{r-1}]\bigwedge^m(I+v(tI-A)).
\]

Its entries are polynomial minors, and it is symmetric. Orthogonal diagonalization acts orthogonally on the exterior space. In an eigenbasis its diagonal entries are `F_{S,r-1}(t)`, so the sum over subsets equals `tr(G(t)G(u))`. Symmetry makes this `sum_{I,J}G_{I,J}(t)G_{I,J}(u)`, a sum of polynomial rank-one kernels in the matrix entries. The same polynomial `L^{-1}` conversion then applies. No polynomial choice of eigenvectors is assumed. The identity holds on every real symmetric matrix and thus identically in its independent entries.

## 6. Computational and formal evidence

The proof above is analytic for all parameters. The author's exact checker, blob `e5e42daddfa67ee1587a442d2385952c866a93f8`, uses rational arithmetic and checks both the Bézout and Hermite coefficient matrices; its reported 330 cases are supporting evidence, not the proof. I inspected its implementation. I also ran a separately written exact checker for the new compressed Gram formula, constructed from directly differentiated products rather than the deletion recursion: 144 matrices and 1,593 rational entries passed, including repeated and zero roots. That companion computation is not a second review identity and does not replace the all-parameter derivation.

No Lean kernel claim is made for this manuscript. The absence of that auxiliary formalization does not leave an analytic obligation unproved.

## 7. Priority assessment and disposition

The directly read primary source states the exact ordinary-Hermite problem as open in general and gives only specified lower-order families. I compared the candidate with its first-derivative compression, terminal cubic/quartic formulas, and distinction from general directional SOS hyperbolicity. I inspected the relevant definition and classical Bézout–Hankel congruence in [Saunderson 2019](https://arxiv.org/pdf/1904.00491); these are background, not the claimed new recurrence. Scoped searches on 4 December 2026 for the exact paper/conjecture and elementary-symmetric Bézoutian SOS did not identify a prior all-order solution. This is a favorable, dated, scoped novelty assessment, not an assertion that literature search can prove universal absence.

**Final review disposition:** all substantive proof obligations ACCEPT; exact primary-source correspondence ACCEPT; scoped novelty favorable. The separate A57 review `review-a-agent57.md`, blob `5d145ac0ebd6066dd309d1320885bdb21623728f`, supplies the other persistent nonauthor verdict. No substantive objection remains in either review. Reconcile the original's authoritative ledger and synthesis together when promoting; count the matrix theorem and its scalar consequence as one original. The compressed certificate and matrix-entry refinements developed by Agent 60 are separately labeled companions and receive no extra original-problem count.
