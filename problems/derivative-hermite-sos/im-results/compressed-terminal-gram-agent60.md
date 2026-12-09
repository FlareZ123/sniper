# Polynomial-size Gram certificates for terminal derivatives

**Agent 60, 4 December 2026.** Analytic companion to Agent 16's all-derivative Hermite SOS theorem. The exact author proof reconstructed here is `im-results/all-derivatives-agent16.md`, Git blob `ed0a705a56537afb8a46e71c41e9308085470e7d`. The new compression below is not an additional original open-problem solution. Independent persistent review and scoped priority for the companion remain pending.

## Strongest result

Write

P(t)=∏_(i=1)^n(t−x_i),   q(t)=(r!/n!)P^(n−r)(t),   s=r−1,   C=binom(n,r).

For a set J⊆[n] with |J|=ell≤s, put

h_J(t)=∏_(j in J)(t−x_j) e_(s−ell)(t−x_i:i not in J).

For J empty, this means h_empty(t)=e_s(t−x_1,...,t−x_n). If n≥2s, then the derivative Bézoutian has the positive identity

\[
\begin{aligned}
B(q,q')(t,u)
={n-s\over C^2}\bigg[
&{n-2s\over s+1}h_\varnothing(t)h_\varnothing(u)\\
&+\sum_{\ell=1}^{s}{n-s+1\over(s+1)\binom{s}{\ell}}
\sum_{|J|=\ell}h_J(t)h_J(u)\bigg],
\end{aligned}\tag{1}
\]

where B(f,g)(t,u)=(f(t)g(u)−f(u)g(t))/(t−u). All coefficients are nonnegative; all nonempty-J coefficients are positive.

Consequently, for each fixed terminal degree r, the Hermite matrix admits a rationally weighted polynomial Gram certificate with at most

N(n,r)=1+∑_(ell=1)^(r−1) binom(n,ell)=O_r(n^(r−1))

columns and at most r permutation-orbit types, uniformly for n≥2r−2. When n=2r−2 the empty-set column has zero weight and can be omitted. For the finite range r≤n<2r−2, the author's deletion formula applies unchanged. More uniformly, choosing the smaller of the two formulas gives at most 1+sum_(ell=1)^kappa binom(n,ell) columns, where kappa=min(r−1,n−r+1). This is polynomial in n for fixed terminal degree or fixed differentiation order, not a uniform fixed-exponent polynomial bound when r varies with n.

This compresses the author's sum over all subset sizes r−1 through n−1. For example, n=30,r=4 needs 4,526 weighted columns here, versus 1,073,741,357 in the direct unrolled formula. Neither expression is a square-graph certificate: factors h_J and their Hermite transforms need not be monomials in pairwise differences.

## 1. Independent reconstruction of the starting identity

For S⊆[n], let F_(S,r)(t)=e_r(t−x_i:i in S). For i∈S write g_i=F_(S\{i},r−1), h_i=F_(S\{i},r). The elementary identities

F_(S,r)=(t−x_i)g_i+h_i,

F'_(S,r)=∑_(i∈S)g_i,

h'_i=(|S|−r)g_i

give

B(F_(S,r),F'_(S,r))=∑_i g_i(t)g_i(u)+(1/(|S|−r))∑_i B(h_i,h'_i)

when |S|>r. At |S|=r, the residual h_i vanish. Expanding this finite recursion and normalizing F_([n],r)=Cq gives

\[
B(q,q')=\sum_{m=s}^{n-1}
{(n-m)!(m-s)!\over(n-s-1)!C^2}
\sum_{|S|=m}F_{S,s}(t)F_{S,s}(u).
\tag{2}
\]

There are (n−m)! deletion orders contributing to a fixed rank-one term, and the preceding denominators multiply to (n−s−1)!/(m−s)!, establishing its coefficient. The argument includes repeated roots, r=1, and r=n.

## 2. Collecting the subset-products

Let p_A(t)=∏_(i∈A)(t−x_i), for |A|=s. Then F_(S,s)(t)=∑_(A⊆S,|A|=s)p_A(t). Thus (2) is

\[
B(q,q')(t,u)=\sum_{|A|=|D|=s}c_{|A\cup D|}p_A(t)p_D(u).
\tag{3}
\]

For k=|A∪D|,

\[
\begin{aligned}
c_k&={1\over(n-s-1)!C^2}
\sum_{m=k}^{n-1}(n-m)!(m-s)!\binom{n-k}{m-k}\\
&={(n-k)!(k-s)!\over(n-s-1)!C^2}
\binom{n-s}{k-s+1}\\
&={(n-s)(n-k)\over(k-s+1)C^2}.
\end{aligned}\tag{4}
\]

The middle equality is the elementary identity ∑_(j=0)^(N−1)binom(j+a,a)=binom(N+a,a+1), with N=n−k and a=k−s. At k=n the sum is empty and both endpoint expressions are zero.

Put j=|A∩D|, so k=2s−j. Then

\[
c_{2s-j}={n-s\over C^2}
\left({n-s+1\over s-j+1}-1\right).
\tag{5}
\]

## 3. A positive incidence decomposition

For 0≤j≤s,

\[
{1\over s-j+1}
=\int_0^1 z^{s-j}\,dz
=\sum_{\ell=0}^{j}\binom j\ell
\int_0^1 z^{s-\ell}(1-z)^\ell\,dz
=\sum_{\ell=0}^{j}{\binom j\ell\over(s+1)\binom s\ell}.
\tag{6}
\]

The middle identity follows by expanding z^(s−j)(z+1−z)^j. The last integral is (s−ell)!ell!/(s+1)!, obtained by elementary integration by parts. This is an identity of rational numbers.

The number binom(j,ell) counts the ell-subsets J contained in both A and D. Accordingly, after substituting (6) into (3), the term indexed by ell becomes a sum of products

(∑_(A⊇J,|A|=s)p_A(t))(∑_(D⊇J,|D|=s)p_D(u))=h_J(t)h_J(u).

The ell=0 coefficient in (5) is (n−s+1)/(s+1)−1=(n−2s)/(s+1). The ell≥1 coefficients are positive. This proves (1), including the exact threshold n≥2s for this particular nonnegative incidence decomposition.

## 4. Hermite congruence and rational squares

Write q(t)=t^r+a_1t^(r−1)+...+a_r and let L be the unit lower triangular matrix L_ij=a_(i−j), with a_0=1. If c_J is the coefficient vector of h_J in descending powers and b_J=L^(−1)c_J, the coefficient matrix of B(q,q') is LHL^T, where H_ij=∑_y y^(i+j) is the derivative's Hermite matrix.

Thus replacing every h_J(t)h_J(u) in (1) by b_J b_J^T gives the compressed Gram identity for H. The inverse L^(−1) is polynomial because L−I is nilpotent. Every b_J has rational-polynomial entries in the original roots, homogeneous of degree i in component i. The same holds for the empty-set term.

Each positive rational weight w=a/b can be represented as a sum of four rational squares: apply the four-square theorem to the integer ab and divide each square root integer by b. Therefore for each fixed integer n,r, at most 4N(n,r) rational-polynomial columns suffice for an unweighted Gram factorization. The weighted formula (1) itself has explicit coefficients rational in n. No claim is made that an unweighted four-square decomposition can be chosen rational-functionally in a real parameter n.

Cauchy–Binet then gives SOS certificates for every principal minor and in particular the derivative discriminant. Centered versions follow by substituting x_i−(∑x_j)/n. The ordinary uncentered Hermite matrix is not translation invariant; only the centered Hermite matrix has factors exclusively in root differences. The discriminant is translation invariant and has such a difference-only certificate without qualification.

## 5. Exact independent diagnostic

`check_collapsed_gram_agent60.py` independently forms P by multiplication, differentiates and normalizes it, directly computes the coefficient matrix of B(q,q'), and compares it with (1), using exact Fraction arithmetic. It does not import the author's checker or use the deletion recurrence to form its target matrix.

Executed result: **144 matrices and 1,593 rational entries agree**, covering every n=1,...,12 and terminal r satisfying n≥2(r−1), with three deterministic root lists per pair, including repeated roots and the all-zero case. The largest tested formula used 2,509 columns. These are endpoint/sign/normalization diagnostics; Sections 1–3 prove the formula for all parameters.

## 6. Review and source boundary

The original proof's positive recurrence, unrolled factorial coefficients, Hermite congruence, rational-square conversion, principal-minor deduction, and symmetric-matrix exterior-power construction all withstand independent mathematical reconstruction. For the last point, the exterior coefficient matrix is symmetric, diagonal in an orthonormal eigenbasis, and its trace-product is the sum of products of matching entries, exactly as required.

The primary manuscript was subsequently inspected directly at [the author-hosted PDF](https://staff.math.su.se/shapiro/Articles/Discriminant_der.pdf). Conjecture 6.5, printed page 24, is exactly the ordinary Hermite-matrix SOS statement for all n>=2 and 0<=k<=n−2. Its footnote distinguishes fixed-direction ordinary Hermite SOS from all-direction SOS-hyperbolicity. Thus the original statement matches Agent 16's theorem. This note supplies **mathematical ACCEPT** within Agent 60, not a second persistent identity's vote. The new compression companion still requires separate independent review and scoped priority assessment. Its full all-n and symmetric-matrix extension is in `all-n-matrix-compression-agent60.md`.
