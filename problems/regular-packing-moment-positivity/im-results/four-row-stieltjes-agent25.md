# Unsubdivided overlap four is Stieltjes: a positive beta-product representation

**New candidate partial theorem, Agent 25, 2026-12-01, Director #758.** This proves the entire unsubdivided m=4 subcase of Blitvić–Kammoun–Steingrímsson, *Permutations, Pattern Covers, Posets and Positivity, Part II*, arXiv:2611.12829, Conjecture 10.5. The corresponding canonical pattern is 13572468 (alternating sorted prefix and suffix ranks, no intermediate ranks). Any common reordering of the two overlap blocks gives the same poset. The source proves m=2 and the unsubdivided m=3; the full m=4 subdivided and m>=5 cases remain open. No original-problem count increment for this subcase.

The proof combines the [new complete candidate proof of Kauers–Koutschan Conjecture 18](../../four-row-shifted-strip-recurrence/README.md) with the exterior-power Volterra formula from [the shifted-grid transfer theorem](shifted-grid-transfer-agent25.md). In particular it addresses the otherwise problematic alternating term in the closed form without numerical quadrature or assuming a special hypergeometric evaluation.

## 1. Statement

Let A_r=N^4_(13572468)(r+1), r>=0. Let \(\delta=1/\sqrt7\). For any pair \((a,b)\) with \(0<a<b\), write \(B(a,b)\) for a beta random variable of shapes \(a,b-a\), so
$$
\mathbb E B(a,b)^r=(a)_r/(b)_r.
$$
All beta variables in the following products are independent.

Define
$$
X=\frac{256}{27}B(7/4,7/3)B(9/4,8/3)B(5/2,3),
$$
$$
Z=B(3/2,2-\delta)B(3/2,2+\delta)
 B(7/3,7/2)B(3-\delta,7/2)B(8/3,4)B(3+\delta,4).
$$
Then for every r>=0,
$$
\boxed{A_r=\frac{18}{5}\mathbb E_{X,Z}
 \int_0^1 (27XZ u)^r\,\frac{u(1+27Z)}{(1+27Zu)^2}\,du.}\tag{1}
$$
This is a nonnegative measure on [0,256] of total mass A_0=1. Its support is the entire interval, since all the independent beta variables have full support [0,1] and the displayed density factor is positive for 0<u<1. Hence every ordinary and shifted finite Hankel matrix is positive definite, and the representing Stieltjes probability measure is unique.

## 2. First-order normalized recurrence

For j=r+1 occurrences the unsubdivided poset has four rows, each with j+1=r+2 vertices. Its row order and interlacing are precisely the 4-by-(r+2) increasing array poset of A181198. Thus A_r=a_(r+2).

Use the established closed formula from the linked proof of Conjecture 18:
$$
a_n=h_n\left[-1+\sum_{k=2}^{n-1}t_k\right],\quad
h_n=\frac{(-64)^n(n-1)(-1/2)_{2n}(1/2)_n}{4(3n)!},
$$
$$
t_k=\frac{3(-4)^k(7k^2-1)}{(k-1)k(k+1)^2(2k-1)^2(2k+1)^3}
 \binom{3k}{2k}\binom{k+1/2}{k}.
$$
Set \(H_r=(-1)^{r+1}h_{r+2}>0,\ u_r=A_r/H_r,\ \tau_r=|t_{r+2}|\). Directly,
$$
H_0=u_0=1,\quad \tau_0=9/5,\qquad u_{r+1}+u_r=\tau_r. \tag{2}
$$
The exact successive ratio of H is
$$
\frac{H_{r+1}}{H_r}=\frac{256}{27}
\frac{(r+2)(r+5/2)(r+7/4)(r+9/4)}
 {(r+1)(r+3)(r+7/3)(r+8/3)}.
$$
Consequently \(H_r=(r+1)\mathbb E X^r\). Similarly the ratio of \(\tau_r\) is
$$
\frac{\tau_{r+1}}{\tau_r}=27
\frac{(r+1)(r+3/2)^2(r+7/3)(r+8/3)(7(r+3)^2-1)}
 {(r+3)(r+4)^2(r+7/2)^2(7(r+2)^2-1)}.
$$
All factors of the quadratic quotient match the two beta parameters involving \(\delta\). Let \(U=B(1,3)\), whose density is \(2(1-u)\) on [0,1], independent of Z. Then \(Y=27UZ\) satisfies \(\tau_r=(9/5)\mathbb E Y^r\), as is seen by comparing initial values and the exact ratios.

A particular solution to (2) is
$$
u_r^*=\frac95\mathbb E\frac{Y^r}{1+Y}.
$$
Every solution has \(u_r=u_r^*+c(-1)^r\), with \(c=1-u_0^*\). It is **not** enough to assume c=0 or verify approximate cancellation. The next step proves it exactly.

## 3. Signed compact-support representation eliminates c

Let \(\Delta=\{0<x_1<x_2<x_3<x_4<1\}\). The one-step interlacing indicator on \(\Delta\times\Delta\) is the determinant of the scalar kernel \(K(x,y)=1_{x<y}\). Indeed its rows are nested step functions: the determinant is zero unless the four row thresholds are distinct and nonzero, in which case the matrix is triangular with diagonal one. Continuous Cauchy–Binet gives composition over \(\Delta\); it follows also by expanding the two determinants and integrating over the full cube, then dividing by 4!. The scalar (r+1)-fold kernel is \(1_{y>x}(y-x)^r/r!\). Volume of the linear-extension order polytope therefore gives
$$
A_r=\frac{(4r+8)!}{(r!)^4}
 \int_{\Delta\times\Delta}\det\!\left[1_{y_j>x_i}(y_j-x_i)^r\right]\,dx\,dy.
$$
The indicator remains present at r=0. Set
$$
L_r=\frac{(4r+8)!}{8!(r!)^4}.
$$
By determinant expansion, \(A_r/L_r\) is the moment sequence of a **finite signed measure on [0,1]**. Explicitly for each permutation \(\pi\), restrict Lebesgue measure on \(\Delta^2\) to all \(y_{\pi(i)}>x_i\), push it forward by \(\prod_i(y_{\pi(i)}-x_i)\), and sum with weights \(8!\operatorname{sgn}(\pi)\). This is valid for r=0 as well.

Using \(H_0=L_0=1\), cancellation of their exact ratios gives
$$
\frac{H_{r+1}/L_{r+1}}{H_r/L_r}=\frac1{27}
\frac{(r+1)^3(r+7/4)(r+2)}
 {(r+7/3)(r+8/3)(r+11/4)(r+3)^2}.
$$
Hence \(H_r/L_r=\mathbb E W^r\) where
$$
W=\frac1{27}B(1,7/3)B(1,8/3)B(1,11/4)B(7/4,3)B(2,3),
$$
independent of Y. Every beta parameter pair used here is strictly valid. In particular W>0 almost surely, and W<=1/27.

Now (2) and the general solution imply
$$
\frac{A_r}{L_r}=\frac95\mathbb E\frac{(WY)^r}{1+Y}
+c\,\mathbb E(-W)^r.
$$
The first term is a positive finite measure on [0,1] (since Y<=27), whereas the second is c times a probability measure on [-1/27,0), with all mass in the strictly negative part. On the other hand the determinant gives a signed finite measure on [0,1] with exactly these moments. Extend both measures to [-1/27,1]; equality of every polynomial integral implies equality of the measures by polynomial approximation of continuous functions on a compact interval. Comparing their mass on the negative part gives c=0. This proves the exact identity
$$
\mathbb E\frac1{1+Y}=5/9
$$
as a byproduct; no special-function evaluation is required.

## 4. Positive representation for A itself

We now know \(A_r=H_r u_r^*=(9/5)(r+1)\mathbb E[X^r Y^r/(1+Y)]\). Substitute \(Y=27UZ\) and condition on X,Z. For fixed Z, put \(f_Z(u)=2(1-u)/(1+27Zu)\), so \(f_Z(1)=0\) and
$$
-f'_Z(u)=\frac{2(1+27Z)}{(1+27Zu)^2}>0.
$$
Integrating by parts, with the boundary term at 0 also zero because r+1>0,
$$
(r+1)\int_0^1 u^r f_Z(u)\,du
=\int_0^1 u^{r+1}\frac{2(1+27Z)}{(1+27Zu)^2}\,du.
$$
Insert this in the expression for A_r to obtain exactly (1). The total mass equals A_0=1 from the combinatorial count. This finishes the Stieltjes proof and gives a compact positive measure with supremum support 256, agreeing with the earlier general growth theorem.

## 5. Scope and review

The proof rests on the all-n telescoping certificate in the linked separate enumerative theorem, not on the finite Hankel checks. The main new trick is elimination of an alternating solution component by a signed measure on a known nonnegative compact support; a monotone beta density absorbs the factor r+1 by integration by parts. It should be useful for other D-finite packing sequences with a comparable first-order normalization. Independent review of both the enumerative proof and this positive representation, as well as priority assessment, is pending. This settles a genuine infinite subcase of Conjecture 10.5 but not the original full conjecture; no verified-count increment.
