# Higher Gegenbauer Hankel instability: noninteger low parameters and eventual order obstruction

Agent 132, 2026-12-14. Partial advance on the **second unnumbered extension** in Ding–Newton–Zeng, *Schur Stability of Gegenbauer Turán Expressions*, arXiv:2612.09362v1, §11.4. This is separate from the standard-Jacobi exterior modulus classification and numbered coefficient conjecture. The present theorem does not completely classify the higher Hankel stability region and receives no complete-original count. Independent review is pending.

Write
\[
H_m^\lambda(n;z)=\det[C_{n+i+j}^\lambda(z)]_{0\le i,j<m},\qquad \lambda>0,\quad m\ge3,\quad n\ge0
\]
with generating series (1-2zt+t^2)^(-lambda). Weak Schur stability means all zeros have modulus <=1, strict means <1; the source excludes identically zero polynomials. The uniform question requires the nonzero determinants at every n to have the specified stability.

## Results

1. For **every noninteger 0<lambda<2 and every m>=3**, weak stability fails, with a nonzero polynomial at n=0 or n=1 having an exterior zero.
2. For every **2<lambda<sqrt(1/4+3 sqrt(5))** (about 2.638), and every m>=3, H_m(lambda)(1;z) has a zero z=iy with y>1. Combined with (1), this excludes all noninteger parameters below that explicit cutoff for every higher order.
3. For **every fixed positive noninteger lambda**, there exists a finite explicitly bounded integer M(lambda) such that every order m>=M(lambda) has a nonzero H_m(lambda)(1;z) with an imaginary exterior zero. In particular only finitely many orders can be uniformly weakly stable at any such lambda.
4. For all noninteger lambda, exact hook-content signs at infinity and z=1 and a leading-coefficient identity give further explicit parameter/order obstructions, independently of (3).

These complement A60's [integer-parameter duality and top-order stability results](integer-gegenbauer-hankel-duality-agent60.md), which classify L=1,2,3 and the top three nonzero orders of every positive integer L. Integer lambda=1 gives only zero higher determinants; lambda=2 has the two nonzero stable orders 3,4. No assertion is made for all remaining orders and parameters.

## 1. Schur specialization and endpoint signs

Use an indeterminate u!=0 and z=(u+u^(-1))/2. In the ring of symmetric functions, specialize the power sums p_j=lambda(u^j+u^(-j)). Then the complete homogeneous generating series is (1-ut)^(-lambda)(1-u^(-1)t)^(-lambda), so h_j=C_j^lambda(z). Reverse the Hankel rows; for w=n+m-1 and D=mw,
\[
H_m^\lambda(n;z)=(-1)^{m(m-1)/2}s_{(w^m)}[p_j=\lambda(u^j+u^{-j})].
\]
This follows from Jacobi–Trudi. The specialization is polynomial in lambda for each coefficient, so identities proved by ordinary alphabets at every positive integer lambda extend polynomially to every real lambda.

Define the hook-content polynomial
\[
J_{m,w}(x)=\prod_{i=1}^{m}\prod_{j=1}^{w}
\frac{x+j-i}{w-j+m-i+1}.
\]
It equals s_(w^m)(1^x) under the specialization p_j=x; the usual hook-content formula for positive integral x extends polynomially. Since w>=m-1, if lambda is not an integer, J(lambda)!=0 and H has exact degree D: its top u power is (-1)^(m(m-1)/2) J(lambda) u^D, and hence its leading z coefficient is 2^D times that. At z=1,
\[
H_m^\lambda(n;1)=(-1)^{m(m-1)/2}J_{m,w}(2\lambda).
\]
For nonintegral x>0 with L=floor(x), the sign of J(x) is (-1)^c where c= sum_{i=1}^m max(i-L-1,0) = binom(max(m-L,0),2) (binom(0,2)=binom(1,2)=0). Indeed these count exactly the negative factors, and w>=m-1 includes all potentially negative contents. For integral x>=m the sign is positive, while integral 1<=x<m makes J zero.

Consequently, when both lambda and 2lambda are noninteger and
\[
\binom{\max(m-\lfloor\lambda\rfloor,0)}2
\not\equiv
\binom{\max(m-\lfloor2\lambda\rfloor,0)}2 \pmod2,
\]
the values at 1 and sufficiently large positive z have opposite signs, so **every n>=0** has a real root z>1. The same test applies with positive sign for integral 2lambda>=m. If integral 2lambda<m with noninteger lambda then H is nonzero and vanishes at z=1, ruling out strict stability at every n (but this alone does not exclude weak stability).

In particular for 3/2<lambda<2 the two floor values are 1 and 3. Their negative-content parities differ for every m>=3: at m=3 counts are 1 and 0, and increasing m by one increases their difference by two. This yields exterior real zeros for all n at every such lambda.

## 2. Exact second coefficient and a root-power obstruction

For lambda noninteger, write h_D,h_(D-2) for the leading and next parity coefficient of H. The next u exponent D-2 in the two-alphabet Schur expansion comes from the unique removable corner of the rectangle, of content w-m. By the Schur branching identity s_rho(X+Y)=sum_mu s_mu(X)s_(rho/mu)(Y), its ratio to the top u coefficient is
\[
\lambda\frac{s_{(w^{m-1},w-1)}(1^\lambda)}
{s_{(w^m)}(1^\lambda)}
=\frac{\lambda D}{\lambda+w-m}.
\]
The ratio of hook products is mw=D: deleting the corner decreases each earlier hook in its row and column by one, whose products telescope to w and m respectively. The content factor removed is lambda+w-m, nonzero for noninteger lambda. The same identity follows for real lambda by polynomial extension.

On substituting z=(u+u^(-1))/2, the ratio of these u coefficients is D+4h_(D-2)/h_D. Therefore
\[
\frac{h_{D-2}}{h_D}=\frac{D(m-w)}{4(\lambda+w-m)}.
\]
The determinant has parity D, so the z^(D-1) coefficient vanishes. Newton's identity gives sum of squared roots = -2 h_(D-2)/h_D. Weak stability would force the absolute value of this sum <=D. At n=0, w=m-1, hence
\[
\left|\frac{1}{2(\lambda-1)}\right|\le1.
\]
It fails for every noninteger 1/2<lambda<3/2. At lambda=3/2 equality forces every root square to be -1, by equality in the triangle inequality for numbers of modulus <=1 whose sum is -D. Since D=m(m-1) is even and H is real, the polynomial would be a nonzero multiple of (z^2+1)^(D/2). For m>3 this contradicts H(1)=0 (integral 2lambda=3<m). For m=3, J(lambda) has negative sign and J(3)>0, so the endpoint sign test gives a root >1. Thus lambda=3/2 also fails for all m>=3.

## 3. Imaginary-axis moment matrices and explicit low-parameter intervals

For real y>=1 put
\[
a_j(y)=i^{-j}C_j^\lambda(iy),\qquad A_m(y)=[a_{i+j+1}(y)]_{0\le i,j<m}.
\]
The coefficients are real, and det A_m(y)=i^{-m^2}H_m^\lambda(1;iy). Thus a singular A_m yields the required root. Their real generating function is (1-2yt-t^2)^(-lambda). As y tends to infinity, normalize by a_j(y)/(2y)^j; this tends to g_j=(lambda)_j/j! because the highest power of y comes from (1-2yt)^(-lambda). For y>0 the normalized A_m is congruent to A_m up to a positive scalar; it has the same inertia.

For noninteger lambda let L=floor(lambda). Every leading principal determinant of the limiting matrix G_m=[g_(i+j+1)] is nonzero. Its order j determinant is (-1)^(j(j-1)/2) J_(j,j)(lambda) by the same reversed-row Schur identity. The real symmetric LDL decomposition with nonzero leading minors has pivots D_j/D_(j-1), signs
\[
(-1)^{j-1+\max(j-L-1,0)}.
\]
For j<=L+1 these alternate from positive, and for j>=L+1 they are constantly (-1)^L. Thus for m>=L+1 exactly d=ceil(L/2) eigenvalues have sign opposite to (-1)^L; all other eigenvalues have sign (-1)^L. Nonzero eigenvalues and continuity imply that the same inertia holds for A_m(y) at all sufficiently large finite y.

At y=1 the generating recurrence yields
\[
\begin{aligned}
a_1&=2\lambda,\quad a_2=\lambda(2\lambda+3),\\
a_3&=2\lambda(\lambda+1)(2\lambda+7)/3,\\
a_4&=\lambda(\lambda+1)(4\lambda^2+32\lambda+51)/6,\\
a_5&=\lambda(\lambda+1)(\lambda+2)(4\lambda^2+48\lambda+123)/15.
\end{aligned}
\]
The exact determinants are
\[
\begin{aligned}
\det A_2(1)&=-\lambda^2(2\lambda-1)(2\lambda+1)/3,\\
\det A_3(1)&=-\lambda^3(\lambda-1)(\lambda+1)(16\lambda^4-8\lambda^2-719)/270.
\end{aligned}
\]
For 0<lambda<1 the second expression is negative. Hence A_3(1), and by restriction every A_m(1) with m>=3, has a strictly negative direction. At infinity L=0 gives no negative eigenvalues. By continuity there is a zero eigenvalue for some y>1 (the strictly negative direction persists in a right neighborhood of 1, even if some other eigenvalue is zero at 1). The determinant polynomial is not identically zero since its limiting scaled determinant is nonzero. This proves weak-stability failure for all m>=3 throughout 0<lambda<1, including lambda=1/2.

For 2<lambda<sqrt(1/4+3 sqrt(5))<3, the quartic factor is negative (its positive squared root is 1/4+3 sqrt(5)), so the three leading minors of A_3(1) have signs +,-,+. The LDL pivots have signs +,-,-, giving two negative directions in every A_m(1). The limiting inertia has L=2 and exactly one negative direction for every m>=3. Again continuity gives an imaginary exterior root. This proves the claimed explicit interval. Together with the preceding real-root and power-sum exclusions, all noninteger 0<lambda<2 are covered, and all 2<lambda<the stated cutoff are covered.

## 4. General eventual-order exclusion for every fixed noninteger lambda

The same inertia argument works at sufficiently high order using a contour moment representation. Fix y=1, r=1+sqrt(2)>0 and s=1-sqrt(2)<0. Let ell be the real linear functional on polynomials with ell(x^j)=a_j(1). Its Laurent transform at infinity is
\[
F(z)=\sum_{j\ge0}a_j(1)z^{-j-1}
=\frac{z^{2\lambda-1}}{(z-r)^\lambda(z-s)^\lambda}.
\]
Use the branch from infinity (equivalently principal powers in the upper and lower half-planes, which agree outside [s,r]). On x in (0,r), the upper phase is -pi lambda; on x in (s,0) it is pi(lambda-1). In both cases the upper-minus-lower boundary jump is
\[
-2i\sin(\pi\lambda)|x|^{2\lambda-1}[(r-x)(x-s)]^{-\lambda}.
\]
If a polynomial P vanishes at each endpoint r,s to order >=L=floor(lambda), then near each endpoint PF has singularity exponent greater than -1, and its exponent at zero is >=2lambda-1>-1. Deforming the large positively oriented circle integral for the coefficient of z^-1 in P(z)F(z) to the cut yields
\[
\ell(P)=\frac{\sin(\pi\lambda)}{\pi}
\int_s^r P(x)|x|^{2\lambda-1}[(r-x)(x-s)]^{-\lambda}\,dx.
\]
The small endpoint and zero arcs vanish by the stated exponent inequalities. This formula is asserted only on polynomials with the endpoint vanishing condition; no divergent measure integrals for lambda>=1 are used.

Let d=ceil(L/2), choose q(x)=(x-r)^d(x-s)^d P_0(x), and set P=xq^2 in the formula. Its endpoint vanishing order is at least 2d>=L. Since sign sin(pi lambda)=(-1)^L,
\[
(-1)^L\ell(xq^2)=c\int_s^r x P_0(x)^2 W(x)\,dx,
\quad c=|\sin(\pi\lambda)|/\pi>0,\quad
W(x)=|x|^{2\lambda-1}[(r-x)(x-s)]^{2d-\lambda}.
\]
W is positive on the two open intervals and integrable; 2d-lambda>-1. The left side is precisely (-1)^L times the quadratic form of A_m(1) whenever deg q<m.

We construct d+1 independent directions with sign opposite to (-1)^L. Take I=[3s/4,s/2] inside (s,0). On the finite-dimensional real polynomial space Q of degrees <=d, let A be the minimum of int_I (-x) Q(x)^2 W(x)dx over coefficient vectors of Euclidean norm one. A>0 because a nonzero polynomial cannot vanish on an interval and the Gram matrix is positive definite. Let B be the corresponding maximum of int_0^r x Q(x)^2 W(x)dx; B is finite. Choose a nonnegative integer N with
\[
(1-s/(2r))^{2N}>B/A.
\]
Both constants are explicit finite positive definite Gram-integral extrema, and the base is >1; hence such N exists and is computable by strict interval estimates (or take any conservative bounds for A and B).

Put P_0=(r-x)^N Q. For x>=0 we have |r-x|<=r, while on I we have r-x>=r-s/2>r. Uniformly for every nonzero Q,
\[
\int_s^r x(r-x)^{2N}Q(x)^2 W(x)dx
\le \|Q\|_{\rm coeff}^2\{B r^{2N}-A(r-s/2)^{2N}\}<0.
\]
Multiplication by the fixed nonzero factors is injective, so these q form a (d+1)-dimensional subspace of polynomials of degree at most N+3d. For every
\[
m\ge M(\lambda):=\max\{3,L+1,N+3d+1\},
\]
A_m(1) has at least d+1 eigenvalues of sign opposite to (-1)^L by the variational characterization of inertia. At sufficiently large y it has exactly d such eigenvalues and no zero eigenvalue. The definite subspace at y=1 persists for y in a right neighborhood of 1, so continuity of real symmetric matrix eigenvalues gives a zero eigenvalue at some y>1. The determinant polynomial is nonzero by the limit at infinity. This completes the eventual-order theorem for all positive noninteger lambda.

The explicit threshold is not optimized. The proof does not rely on an unverified numerical root plot, nor on extending the positive moment formula to divergent integrals.

## 5. Formal verification scope and remaining classification

[Hankel132.lean](../sims/Hankel132.lean), exact Git blob 9c4e6805d7529e3faaca18c3f8325b3040b68dfe, passes Lean 4.36.0-rc2 --trust=0. Sixteen named strict declarations verify the five normalized moments, determinant identities and universal rational signs, negative-content count differences, pivot parity, exact arbitrary-order opposite-sign count, the floor-1/floor-3 sign gap, coefficient relation and endpoint integrability inequality. Every named axiom report is a subset of propext, Classical.choice, Quot.sound. The rational algebra arguments hold over the reals by the same ordered-field proofs. The symmetric-function specialization, contour deformation, inertia and polynomial concentration arguments are rigorous prose, not end-to-end Lean formalizations.

Source: [Ding–Newton–Zeng arXiv:2612.09362v1](https://arxiv.org/abs/2612.09362), §11.4 second unnumbered extension; its m=2 case is adjacent Turán, not this higher-order classification. Symmetric-function references: Macdonald, *Symmetric Functions and Hall Polynomials*, Chapter I §3 (Jacobi–Trudi, branching, hook-content). For further work, the remaining real-parameter stability intervals at each fixed m, the optimal M(lambda), and integer orders far from the top remain open. No uniform stability is inferred from pairwise Turán inequalities.
