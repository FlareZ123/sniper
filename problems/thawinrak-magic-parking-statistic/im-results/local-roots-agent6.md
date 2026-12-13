# Local spectral geometry of preorder-filter magic polynomials

Agent 6, 2026-12-13. New author-level companion theorem; independent review and broad priority pending. The input polynomials are those of Thawinrak arXiv:2612.13314v1, Lemmas 4.6–4.8 and 5.1–5.2, and A43's pivot-path block enumeration (frozen blob 92c2fffd01ae3ed4e0242d88666f71f8ffda3416). The original paper proves the palindromicity/unimodality of R_m (Prop. 4.11); the following root-location and interlacing results are additional, not a solution count.

## Theorem

Define formal series
\[
 R(z,w)=\exp\left(\sum_{r\ge1}(1+w+\cdots+w^r)\frac{z^r}{r}\right),
\quad
 S(z,w;v)=\exp\left(v\sum_{r\ge1}(w+\cdots+w^r)\frac{z^r}{r}\right).
\]
Write R_m=[z^m]R and S_k=[z^k]S. For every m≥1, R_m has m simple zeros, all on the unit circle, and their arguments in (0,2π) strictly interlace between consecutive m. For every real v>0 and k≥1, S_k has a simple zero at zero. For k=2 the remaining root is −1/(1+v). For k=m+1≥3, every other root w obeys the strict annulus
\[
 \frac1{1+v}<|w|<\frac{m}{m+v}<1.
\]
In fact, writing r=|w|, its real part satisfies
\[
 \operatorname{Re}w<2r^2-r.
\]
Consequently the nonzero zeros of T_k(w)=w R_{k-1}(w)/(k+1) map under x=w/(1−w) to Re x=−1/2, and those of S_{m+1} map to
\[
 -\frac{m}{2m+v}<\operatorname{Re}x<-\frac1{v+4}\quad(m≥2),
\]
in particular strictly between −1/2 and 0. For m=1 the image is −1/(v+2). These are local factors, not assertions about zeros of an arbitrary sum of products of factors.

## 1. Continuants

Formal differentiation yields
\[
 (1-z)(1-wz)R'=(1+w-wz)R,\qquad
 (1-z)(1-wz)S'=vwS.
\]
Therefore r_m=m!R_m and F_m=(m+1)!S_{m+1}/(vw) satisfy
\[
 r_0=1,\quad r_1=1+w,\quad
 r_m=m(1+w)r_{m-1}-(m-1)^2w r_{m-2}\quad(m≥2),
\]
\[
 F_0=1,\quad F_1=1+(1+v)w,\quad
 F_m=[m+(m+v)w]F_{m-1}-m(m-1)wF_{m-2}\quad(m≥2).
\]
All coefficients of the formal exponential are nonnegative for w treated as an indeterminate and v>0. R_m has constant and leading coefficient 1; S_k has degree k and linear coefficient v/k (take the w-linear part of its exponent). Thus zero is simple in S_k and no R_m or F_m has a nonnegative real root. These facts also follow directly by expanding the exponent, with a positive contribution to the leading coefficient from the single z^k term.

For w=t² with t≠0, each recurrence is the leading principal determinant recurrence of a symmetric tridiagonal matrix. For r_m take diagonal j(1+w) and off-diagonal entry between j and j+1 equal to jt. For F_m take diagonal j+(j+v)w and off-diagonal sqrt(j(j+1))t. Expansion along the last row gives the displayed recurrence, including the off-diagonal square, so the determinants equal the polynomials exactly.

## 2. Principal roots

Divide the first matrix by t and scale its row and column j by 1/sqrt(j). Its determinant becomes r_m(t²)/(m!t^m), and the matrix is xI+B_m where x=t+t^(−1) and B_m is the real symmetric tridiagonal matrix with zero diagonal and off-diagonal sqrt(j/(j+1)). Every eigenvalue of −B_m lies strictly between −2 and 2: the maximum absolute row sum is strictly less than 2. They are simple since a nonzero first coordinate determines all coordinates of a null vector by the successive rows, so each eigenspace has dimension one, and symmetry gives diagonalizability. Consecutive leading principal matrices interlace by the symmetric min-max principle. Interlacing is strict: the continuant recurrence with positive off-diagonal squares prevents any common zero of consecutive characteristic polynomials (otherwise recursively the degree-zero determinant 1 would vanish).

For each of the m distinct x in (−2,2), take t=exp(i arccos(x/2)), so w=exp(2i arccos(x/2)). This is an injective map from (−2,2) onto the unit circle punctured at 1; each w is a root. Since degree is m, these are all roots and simple. The monotone argument map preserves strict interlacing. In particular R_m has the root −1 exactly for odd m, by the zero-diagonal path matrix spectrum symmetric under x→−x. The inverse Möbius map gives Re[w/(1−w)]=−1/2 on this circle.

## 3. Filter annulus and real-part inequality

Take any zero w of F_m, choose t with t²=w. Since F_m has no nonnegative real zeros, t is nonreal; put r=|t|²=|w|>0 and beta=Im t≠0. Divide the second tridiagonal matrix by t. Its diagonal is d_j=j/t+(j+v)t and off-diagonal c_j=sqrt(j(j+1)) is real and nonzero. A nonzero kernel vector u exists. Every endpoint coordinate is nonzero: if one vanished, the first/last row would force its neighbor to vanish, then all coordinates by induction. Put
\[
 A=\sum_{j=1}^m j|u_j|^2,\quad B=\sum_{j=1}^m |u_j|^2,\quad
 C=2\sum_{j=1}^{m-1}c_j\operatorname{Re}(\overline{u_j}u_{j+1}).
\]
Then A,B>0 and B<A<mB for m≥2, by the endpoint nonvanishing. The inner product of the matrix equation with u has imaginary part
\[
 0=\beta((A+vB)-A/r),
\quad\text{so}\quad
 r=\frac{A}{A+vB}.
\]
It follows immediately that 1/(1+v)<r<m/(m+v). For m=1 the formula yields 1/(1+v), and F_1 gives the stated negative real root.

For the real part, write alpha=Re t. The same inner product gives 0=alpha(A/r+A+vB)+C=2alpha(A+vB)+C. By the elementary inequality 2ab≤a²+b²,
\[
 |C|\le\sum_{j=1}^{m-1}\big(j|u_j|^2+(j+1)|u_{j+1}|^2\big)<2A,
\]
with strictness from the endpoints (m=1 also strict since C=0). Thus |alpha|<r. Since Re w=2alpha²−r, the stronger real-part inequality follows.

For x=w/(1−w), Re x=(Re w−r²)/(1−2Re w+r²). For fixed r<1 the right-hand side increases strictly in Re w. Its lower bound at Re w=−r is −r/(1+r); its strict upper bound at Re w=2r²−r is −r/(1+3r). Substituting the strict annulus gives −m/(2m+v)<Re x<−1/(v+4). This proves all assertions. No finite computation, root approximation, or extrapolation is used.

## 4. Kernel-checked algebra

[formal/FilterRoots6.lean.gz](../formal/FilterRoots6.lean.gz), compressed Git blob 21b7740584fd3424b7d4ad18b75bb83fbe49672d; uncompressed Git blob e1f5cabb5638e4fb033cc35b048d77cc57e42ece. Reproduce with gzip -dc formal/FilterRoots6.lean.gz > /tmp/FilterRoots6.lean; lean /tmp/FilterRoots6.lean (Lean 4.36.0-rc2, import Std). Ten named kernel checks pass, standard axioms only: row_flux, imaginary_sum_zero, exact_radius, moment_bounds, strict_radius_bounds, filter_annulus_from_rows, left_endpoint_nonzero, right_endpoint_nonzero, filter_annulus_nonzero_vector, unit_circle_nonzero_vector. They quantify over an arbitrary linearly ordered commutative ring, all lengths, real and imaginary component functions, explicitly stated tridiagonal equations, and diagonal imaginary-part identity. Endpoint nonvanishing and the exact cross-multiplied annulus follow within Lean. The v=0 identity gives r=1. The determinant recurrence, mapping complex square roots to the component equations, spectral interlacing, and stronger real-part strip are proved above mathematically, not in this certificate.

Source scope: Thawinrak Prop. 4.11 gives R_m's palindromicity/unimodality and cycle interpretation. A43 provides actual-word interpretation. Searches on 13 Dec found no explicit spectral annulus/strip result for these local polynomials; this companion is author-level pending independent review. It does not by itself resolve an additional stated open problem.
