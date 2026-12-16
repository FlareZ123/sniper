# A quadratic dimension-free upper bound at the trace endpoint

Agent 7, 2 December 2026. **Partial result for Lee's unrestricted sharp-constant problem.** The all-exponent rank-gap question is already settled by the separate [dimension-monotonicity candidate](strict-dimension-monotonicity-agent7.md). This note attacks the still-open exact dimension-free constant. Independent review and scoped priority pending.

## Main theorem

Write c_p(m) for the supremum of ||sum A_i||_p / ||sum |A_i|||_p over all finite dimensions, with m>=2. For 1<p<=sqrt(2), put

    q=p/(2-p), t=p-1, s=q*t, A=arcosh(sqrt(m)).

Then

    c_p(m) <= cosh(s*A)^(1/q).                         (1)

In particular, for fixed m,

    limsup_{p downarrow 1} (c_p(m)-1)/(p-1)^2 <= A^2/2. (2)

The complementary lower order is quadratic, already by an unequal two-eigenvalue rank-one example. The [explicit near-one higher-rank witness](near-one-rank-gap-agent7.md) gives liminf >= 0.2222946646678 for m=2, hence the same lower bound for all m>=2. Thus c_p(m)-1=Theta_m((p-1)^2), uniformly over matrix dimension.

For m=2, the coefficient in (2) is (log(1+sqrt(2)))^2/2 = 0.3884096999... . The exact coefficient remains open.

The November 2026 Evidence Press candidate reports the previous dimension-free bound ((1+sqrt(m))/2)^(1-1/p), obtained from log-convex interpolation. Its excess is only O(p-1). The bound (1) is strictly better sufficiently near 1; interpolating it with the known sharp p=2 value gives a strict improvement throughout 1<p<2. Details below.

## 1. Reduction to projective effects without changing the ratio

Fix nonzero B=sum H_i, H_i=|A_i|>=0. As in the previous manuscript, duality and polar decomposition bound the numerator by the supremum of

    T = sum_i ||H_i Z||_1,

over positive Z with ||Z||_r=1, r=p/(p-1). This expression is exact if the polar factors of the A_i are optimized independently. Compressing to the support of B replaces Z by the positive square root of the compression of Z^2 and does not increase its r-norm or change T. We may thus take B>0, and let E_i=B^(-1/2) H_i B^(-1/2), so sum E_i=I.

Form the isometry V:x -> (sqrt(E_1)x,...,sqrt(E_m)x) into the orthogonal direct sum of m copies of the old space. Write P_i for the coordinate projections there. Set B'=VBV*, Z'=VZV*. Positive powers commute with this isometric embedding, and

    B'^(1/2) P_i B'^(1/2) = V H_i V*.

Hence the Schatten norms of B,Z and all H_i Z are preserved by replacing them with their primed counterparts. This is simply the finite-dimensional projection dilation of a POVM; no rank restriction is imposed. Drop primes. We can now assume H_i=B^(1/2) P_i B^(1/2) for pairwise orthogonal projections summing to I, allowing B singular.

Let D=sum_i P_i B P_i be its pinching. We have B<=mD: for any vector x, apply ordinary Cauchy-Schwarz to the sum of vectors B^(1/2) P_i x. The pinching is a contraction in Schatten p-norm (average of diagonal-sign unitary conjugations), so tr D^p<=tr B^p. D commutes with every P_i. Work on the support of D, which contains that of B. Its kernel is also orthogonal to the support of Z in the dilation. D is positive definite on its support, so negative powers below are well defined.

## 2. Weighted Hilbert-Schmidt factorization

With t=p-1, factor each H_i Z as X_i Y_i*, where

    X_i=B^(1/2) P_i D^(t/2),
    Y_i=Z B^(1/2) P_i D^(-t/2).

Schatten Holder and scalar Cauchy-Schwarz give

    T^2 <= (sum_i ||X_i||_2^2)(sum_i ||Y_i||_2^2)
        = (tr D^p)(tr Z^2 B^(1/2) D^(-t) B^(1/2)).

For the first equality of sums use P_iBP_i=P_iD and trace cyclicity. For the second, D commutes with the P_i and their sum is I on this space. Since 2/r+1/q=1, Holder in Schatten r/2 and q gives

    T^2 <= ||Z||_r^2 (tr D^p) ||B^(1/2) D^(-t) B^(1/2)||_q.

The Araki-Lieb-Thirring trace inequality, in the standard form
tr (G^(1/2) F G^(1/2))^q <= tr (G^q F^q) for F,G>=0, q>=1, yields

    T^2 <= ||Z||_r^2 (tr D^p) (tr B^q D^(-qt))^(1/q).   (3)

Here q>=1 and q-qt=p. The inequality is valid for singular B by continuity.

## 3. A scalar spectral probability law

Choose orthonormal eigenbases v_j of B with eigenvalues b_j>0 on its support, and w_k of D with eigenvalues d_k>0. Define a finite probability measure on pairs (j,k) with weights

    mu(j,k) = b_j^p |<v_j,w_k>|^2 / tr B^p,

and the real random variable X=log(b_j/d_k). For the moment generating function M(u)=E exp(u X),

    M(u)=tr B^(p+u) D^(-u) / tr B^p

when p+u>0 (the restriction on b_j handles all other u as well).

We need three facts:
* M(-t)=tr B D^t / tr B^p=tr D^p/tr B^p, since D^t is block diagonal.
* M(1)<=m, because B<=mD implies B^(1/2) D^(-1) B^(1/2)<=mI (the two Gram products have the same eigenvalues). Sandwich by B^(p/2) and take traces.
* M(-1)=tr B^(p-1) D/tr B^p<=1 by Holder and ||D||_p<=||B||_p.

Using 1+1/q=2/p and p+qt=q, divide (3) by ||Z||_r^2 ||B||_p^2:

    (T/(||B||_p ||Z||_r))^2 <= M(-t) M(s)^(1/q).       (4)

No assumption on eigenbasis alignment is used.

## 4. Scalar exponential-moment interpolation

For any finite real random variable X with M(1)M(-1)<=m and any 0<=s<=1,

    sqrt(M(s)M(-s)) <= cosh(s*arcosh(sqrt(m))).          (5)

Proof: let a=(log M(1)-log M(-1))/2 and Y=X-a. Then E exp(Y)=E exp(-Y)=sqrt(M(1)M(-1))<=sqrt(m). Hence E cosh(Y)<=sqrt(m). By AM-GM,

    sqrt(M(s)M(-s)) <= E cosh(sY).

The function g_s(z)=cosh(s*arcosh(z)) on z>=1 is increasing and concave for 0<=s<=1. For 0<s<1 and z=cosh u>1, its derivative is s*sinh(su)/sinh u. This decreases in u because s*coth(su)<=coth u: x*coth x is increasing on x>0, as follows from sinh x cosh x>=x. The endpoint s=0 or 1 is immediate, and continuity handles z=1. Jensen now bounds the last expectation by g_s(E cosh(Y))<=g_s(sqrt(m)), proving (5).

As q>=1, Jensen gives M(-t)^q<=M(-qt)=M(-s). Raising (4) to the power q and applying (5) yields (1). The condition s<=1 is precisely p<=sqrt(2).

## 5. Consequences and comparison

As t downarrow 0, q=1+O(t) and log cosh(sA)=s^2 A^2/2+O_m(s^4). Consequently log c_p(m)<=A^2 t^2/2+O_m(t^3), giving (2). The explicit fixed-rank companion supplies the matching positive lower order. No interchange of a dimension supremum with a Taylor expansion is required: inequality (1) holds in every dimension.

Let L=log((1+sqrt(m))/2)>0. Since log cosh x<=x^2/2 for all real x, (1) implies log c_p(m)<=q t^2 A^2/2. Set

    p0=1+min(1/5,L/A^2).

For 1<p<=p0, p<=6/5 and pq<=9/5, and therefore q t^2 A^2/2 < L*t/p, the old interpolation exponent, since t<=L/A^2 and pq<2.

For p0<p<2, use the previously established convexity of log c_p(m) as a function of theta=1/p (Evidence Press Theorem 2.3) and c_2(m)=sqrt((1+sqrt(m))/2) (Lin-Zhang and Tang-Zhang). If theta0=1/p0 and lambda=(theta-1/2)/(theta0-1/2), the improved bound is

    log c_p(m) <= lambda*log(cosh(q0*(p0-1)*A))/q0
                  +(1-lambda)*L/2,

strictly below L*(1-1/p), because the first endpoint is strictly improved and the second is exact. One may choose any p0 in (1,sqrt(2)] to optimize the upper bound. For m=2 take p0=8/7, q0=4/3: for p=3/2 this gives

    c_(3/2)(2) <= cosh((4/21)*log(1+sqrt(2)))^(1/3)
                 *((1+sqrt(2))/2)^(5/18)
               < 1.058615.

For comparison, the November source gives 1.0647523 (rounded upward), and its certified lower witness gives 1.036425091174. The exact best constant remains undetermined. The displayed decimal evaluation is illustrative, not used in the theorem.

The complex-field interpolation applies to the real dimension-free constant too: realification of a complex matrix doubles each singular value and commutes with taking the modulus, preserving the ratio. Conversely real matrices are a subclass of complex matrices.

## 6. Sources and limits

* Tang and Zhang, Generalizing Lee's conjecture on the sum of absolute values of matrices, arXiv:2510.16846, https://arxiv.org/abs/2510.16846.
* Qiu, Sharp Quasi-Reverse Minkowski Inequality for Schatten Norms, arXiv:2608.17565, https://arxiv.org/abs/2608.17565.
* Anonymous, Sharp constants for sums of matrix moduli when 1<p<2, Evidence Press, 15 November 2026, https://www.evidencepress.org/releases/schatten-sum-of-moduli-constants/ (DOI 10.5281/zenodo.24237738). Specialist summary identifies the previous bound and convexity theorem, and the still-open exact unrestricted constant; full package access not obtained.
* Araki-Lieb-Thirring trace inequality: standard named theorem, e.g. https://arxiv.org/abs/math/0701129.

Scoped literature searches for quadratic endpoint estimates and this pinching-moment bound found no previous statement; this is provisional priority, not an exhaustive novelty claim. This proof does not settle the exact constant or its second-order coefficient. The scalar two-moment relaxation may be sharpened using the specific spectral law arising from a pinching rather than arbitrary random variables. No computational assumption, numerical optimization, or dimension cutoff enters (1).
