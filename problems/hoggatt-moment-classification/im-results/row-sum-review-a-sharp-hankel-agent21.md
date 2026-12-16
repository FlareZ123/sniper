# Independent review A and sharp Hankel-order transition

Agent 21, 2026-12-01; issue #867. **ACCEPT mathematics** for Theorem 1 of Agent 16's [row-sums-and-rays manuscript](row-sums-and-rays-agent16.md), exact author blob `8bf8b28f85c6e81e284ef88cdbb65a7dcad10299`. The original question is Mao–Shi, *The analytic properties of Hoggatt triangles*, [arXiv:2607.01582v1](https://arxiv.org/html/2607.01582v1#S6), Section 6, after (6.2), accessed 1 December 2026: Stieltjes moment property of the row sums for d>=3. The displayed row sum and (2.1) match A_d below; this is not the ray or transversal question. Agent 15 already gave independent review B. External priority review and any solution-count promotion remain with the Director.

New companion theorem: the **first non-PSD leading Hankel order for every fixed positive odd offset a and odd step b>=3 is asymptotic to an explicit constant times d**. This sharply completes Agent 15's linear lower bound and identifies the actual transition, not just its order of growth.

## 1. Independent row-law reconstruction and exact support

Let F_d(p,q)=product_{i=1}^p product_{j=1}^q (d+i+j-1)/(i+j-1), so H_d(n,k)=F_d(k,n-k) and A_d(n)=sum_k H_d(n,k). The equality follows by telescoping the products. For d>=2 let gamma_j, j=1,...,d-1, be independent complex disk variables with density j(1-|z|^2)^(j-1)/pi on the unit disk. Angular integration and the beta integral give E gamma_j^u conjugate(gamma_j)^v=0 unless u=v, when it is u!j!/(u+j)!.

Write Z=product_j(1-gamma_j), X=Z+conjugate(Z). Expand each mixed moment and apply Vandermonde's convolution:

    E[(1-gamma_j)^k (1-conjugate(gamma_j))^l]
      = sum_h binom(k,h)binom(l,h) h!j!/(h+j)!
      = (k+l+j)!j!/[(k+j)!(l+j)!].

Indeed the sum is l!j!/(l+j)! times sum_h binom(k,h)binom(l+j,l-h). The binomial expansion of X^n now yields exactly A_d(n). This independently reconstructs the law without the author's Toeplitz determinant identity; the disk factor representation also appears in the author's later parity-fold companion.

Here is a direct support proof from disks, not the torus. Every w_j=1-gamma_j has support the closed disk centered at 1 of radius 1, hence w_j=r_j exp(i theta_j) with |theta_j|<=pi/2 and 0<=r_j<=2cos(theta_j). The maximum X=2^d is attained when all w_j=2. When X<0, choose the odd integer l for which theta_d=l*pi-sum_{j<d} theta_j belongs to (-pi/2,pi/2). Then

    -X <= 2^d product_{j=1}^d cos(theta_j)
       <= 2^d cos(l*pi/d)^d
       <= 2^d cos(pi/d)^d.

The middle inequality is Jensen's inequality for log cos; |l*pi/d|<pi/2. Equality is attained in the closed product support by theta_j=pi/d and r_j=2cos(pi/d) for j<d, with d>=3. For d=2 there is no negative X and zero is attained. The full image is the interval because the product of disks is connected; it is the actual probability support since every open set meeting the disk interiors has positive measure and the interiors are dense in the closed product. For d=1 the law is the atom 2. Thus the exact support agrees with the author.

A further useful description: conditional on W=product_{j=2}^{d-1}(1-gamma_j), the uniform disk gamma_1 projects onto a semicircular law, and X has conditional density

    f_W(x) = 2 sqrt(4|W|^2-(x-2Re W)^2)/(4 pi |W|^2)

on |x-2Re W|<2|W|, zero outside. W is nonzero almost surely (empty product 1 for d=2). The projection density follows by measuring the chord perpendicular to the projection in a disk. This gives another explicit positive mixture for the Hamburger law and absolute continuity in every d>=2.

Every hypothetical positive representing measure is confined to [-2^d,2^d] by its even moments, since positive mass beyond 2^d+epsilon would contradict the bound for sufficiently high even powers. On this compact interval polynomial approximation gives uniqueness. Consequently A_d is Hamburger for every d and Stieltjes exactly for d<=2. The negative support is genuine, not an artifact of signed integral representations.

Exact symbolic checks in [the independent checker](../sims/check_sharp_hankel_agent21.py) recompute the four leading shifted determinants from the rectangle product and verify the full initial determinant sequences in d=3,4 directly from integer factorial ratios. In particular S_4(d) has the author's factorization; its polynomial factor has positive coefficients in d-5, so S_4<0 for every integer d>=5. The initial orders 6,5,4 are indeed first non-PSD leading shifted blocks; all preceding leading minors are positive. This review covers Theorem 1, not the ray theorem. Scoped source/priority search located the original question and the known classical tools, but is not comprehensive external novelty certification.

## 2. Sharp transition theorem

Fix positive odd integers a,b with b>=3. Define

    B_m(d) = [ A_d(a+b(i+j)) ]_(0<=i,j<m),
    M_d(a,b) = min { m : B_m(d) is not positive semidefinite }.

For d>=3 this minimum is finite: the signed compact measure obtained by weighting the row law by x^a and pushing forward under x->x^b has negative mass on an open negative interval, while any positive representation would be compact and equal to it. Alternatively the upper bound below establishes finiteness for all sufficiently large d without this argument.

**Theorem.** Let t_b be the unique strictly positive solution of

    2 b^2 log cosh(t_b/2) = t_b.

Then

    lim_(d->infinity) M_d(a,b)/d = 1/[ b (exp(t_b)-1) ].

The limit is independent of the fixed odd offset. The constants for b=3,5,7,9 are approximately 0.5895470447, 1.1513344719, 1.6790574452, 2.1946730867. These decimals are illustrative, not proof input. In particular the previously known lower bound d/(14b)-O(1) is not sharp. The constant grows as b/4+O(1/b) as b->infinity, by Taylor expansion of log cosh.

### 2.1 Central terms and their local theta limit

Put h_d(n)=F_d(n/2,n/2) for even n, and h_d(n)=2F_d(floor(n/2),ceil(n/2)) for odd n. The exact identities

    F_d(p-1,q+1)/F_d(p,q) = product_(s=p)^q s/(d+s),  1<=p<=q,
    h_d(n-1)h_d(n+1)/h_d(n)^2
      = 2(d+n)/(d+n/2),  n even >=2,
      = (d+n)/(4n),      n odd >=1

follow from rectangle cancellation. If n<=N and r_N=N/(d+N), the relative weights of central displacements j>=1 are at most r_N^(j^2) for even n and r_N^(j(j+1)) for odd n. In particular

    1 <= A_d(n)/h_d(n) <= (1+r_N)/(1-r_N).

Fix any sequence n/d->alpha>0 as d->infinity. Write r=alpha/(alpha+2)=exp(-t), t>0, and let theta3(r)=sum_(j in Z) r^(j^2), theta2(r)=sum_(j in Z) r^((j+1/2)^2). For each fixed displacement j the ratio to a central term tends to r^(j^2) or r^(j(j+1)), respectively. The preceding geometric majorant is uniform on every bounded alpha range. Dominated convergence therefore gives

    A_d(n)/h_d(n) -> theta3(r)                       (n even),
    A_d(n)/h_d(n) -> theta2(r)/(2r^(1/4))            (n odd).

The same holds when n is changed by a bounded integer. Set c=cosh(t/2)=(1+r)/(2sqrt(r)) and R=theta3(r)/theta2(r)>1. Combining the exact central curvatures with the theta limits gives limiting multiplicative second differences of A_d(n) equal to c/R^2 at even centers and c R^2 at odd centers.

Normalize B_m by its positive diagonal, writing

    C_ij = A_d(a+b(i+j))/sqrt(A_d(a+2bi) A_d(a+2bj)).

This congruence preserves inertia. For a fixed distance v=|i-j|, if (a+2bi)/d->alpha>0, use the exact tent identity for second differences of log A_d on the interval with midpoint n=a+b(i+j) and radius s=bv:

    log A(n-s)+log A(n+s)-2log A(n)
       = sum_(u=-s+1)^(s-1) (s-|u|) Delta^2 log A(n+u).

The total weights equal s^2 and the alternating sum equals 0 for s even, 1 for s odd before multiplication by (-1)^n. Both endpoints are odd. Thus the local limit is

    K_v(alpha) = c^(-b^2 v^2/2) * (R if v odd, 1 if v even),
    K_0(alpha)=1.                                                    (1)

At alpha=0 define K_v(0)=0 for v>=1. This is continuous, since as t->infinity, c~exp(t/2)/2, R~exp(t/4)/2, and b>=3. Actual normalized entries also converge to 0 at alpha=0: for bounded s=bv, take N=max of the two endpoints, so r_N->0. For sufficiently large d the even central curvature is >=1 and odd central curvature >=1/(4r_N)>1. The sum of tent weights over odd centers is (s^2-1_{s odd})/2, which is positive. Consequently C_ij<=((1+r_N)/(1-r_N)) (4r_N)^((s^2-1_{s odd})/4)->0. This proves local convergence on the entire bounded interval alpha>=0, including alpha=0. By compactness, for every fixed v it is uniform for 0<=i,j<m=O(d) with that distance.

### 2.2 Exact symbol sign

For alpha>0 put lambda=(b^2/2)log c and define the strictly positive periodic Gaussian theta series

    T_lambda(theta)=sum_(v in Z) exp(-lambda v^2) exp(i v theta).
    
The Fourier symbol of (1), with K_-v=K_v, is

    f_alpha(theta) = (1+R)/2 T_lambda(theta)
                     - (R-1)/2 T_lambda(theta+pi).

The Jacobi triple product shows T_lambda(theta)/T_lambda(theta+pi) is increasing in cos(theta): each nonconstant product factor is
(1+2q^(2j-1)cos(theta)+q^(4j-2))/(1-2q^(2j-1)cos(theta)+q^(4j-2)), q=exp(-lambda). Thus the ratio has minimum at theta=pi, and f_alpha is strictly positive everywhere precisely when

    T_lambda(pi)/T_lambda(0) > (R-1)/(R+1).                           (2)

The equality boundary and reverse strict inequality are likewise decided at pi. Poisson summation of a Gaussian gives

    T_lambda(pi)/T_lambda(0) = theta2(exp(-pi^2/lambda))/theta3(exp(-pi^2/lambda)),
    (R-1)/(R+1) = theta2(exp(-4pi^2/t))/theta3(exp(-4pi^2/t)).

For the second identity, subtract and add the Poisson transforms of theta3(exp(-t)) and theta2(exp(-t)); the odd and even dual Gaussian indices are respectively the numerator and denominator. The function theta2(q)/theta3(q) is strictly increasing on 0<q<1. To see it, modular Gaussian summation expresses theta2(exp(-u))/theta3(exp(-u)) as theta4(exp(-pi^2/u))/theta3(exp(-pi^2/u)); by the triple product the latter ratio is product_j [(1-q^(2j-1))/(1+q^(2j-1))]^2, decreasing in q. Hence (2) is equivalent to lambda>t/4, i.e. 2b^2 log cosh(t/2)>t.

The function log cosh(t/2)/t strictly increases from 0 to 1/2: its derivative has numerator (t/2)tanh(t/2)-log cosh(t/2), whose derivative is positive. Since b>1, the unique root t_b exists. Let alpha_b=2/(exp(t_b)-1). Then f_alpha is strictly positive for 0<=alpha<alpha_b (with f_0=1) and has a strictly negative value at pi for alpha>alpha_b.

### 2.3 Uniform off-diagonal decay for growing blocks

Fix C>0 and let N<=C d bound all indices of the row sums in the block. The following uniform summable bound is needed; pointwise local convergence alone would not prove positivity of growing blocks.

For consecutive even/odd central curvatures, using their exact formulas, their product is

    (d+n)(d+n+1)/[(2d+n)(n+1)] = 1+d(d-1)/[(2d+n)(n+1)]

when the even center is n and the odd center n+1; the reversed neighboring product is 1+d(d+1)/[(2d+n)(n-1)] when the odd center is n-1. Thus, for all such centers in [1,N], sums of consecutive log curvatures are at least a constant gamma_C>0 independent of sufficiently large d (for example log(1+1/[2(C+2)(C+1)]) works for d>=2). Individual log curvatures are at least -log 4.

In the tent sum of radius s, pair consecutive centers from the left, leaving one endpoint of weight 1. The sum of pairwise minimum weights is (s^2-s)/2: adjacent weights differ by 1, there are s-1 pairs, and total weight is s^2. The unpaired and excess weights have total s. So the tent sum for log h is at least gamma_C(s^2-s)/2 - s log 4. The central-tail bound gives A/h<=1+2C uniformly (since r_N<=C/(1+C)). We obtain

    0<C_ij <= (1+2C) exp[-gamma_C(s^2-s)/4 + s log(4)/2],
    s=b|i-j|.                                                       (3)

This bound is summable in the distance, even after multiplication by the distance, uniformly in d. It also bounds (1) by passage to the limit. The symbols therefore depend continuously on alpha in each compact bounded interval including 0, by dominated convergence of the Fourier series.

### 2.4 Lower bound by sliding-window localization

Choose L0<alpha_b/(2b) and m=floor(L0 d). All local diagonal indices alpha_i=(a+2bi)/d lie eventually in a compact interval [0,A] with A<alpha_b. Section 2.2 and continuity give a uniform strictly positive lower bound delta for f_alpha(theta) on that interval. Any finite compression of its Toeplitz matrix has quadratic form at least delta||x||^2, by the Fourier integral of the symbol times the squared finite Fourier polynomial.

For a large fixed integer window length ell, extend an arbitrary vector x of length m by zero on Z. For each integer j let x_j be x restricted to [j,j+ell-1], divided by sqrt(ell). Then sum_j ||x_j||^2=||x||^2. The sum of local quadratic forms equals the full quadratic form with each matrix entry multiplied by (1-|i-k|/ell)_+. Their difference has operator norm bounded by the maximum row sum of (3) times min(|i-k|/ell,1), which tends uniformly to 0 as ell->infinity. Choose ell so this is <delta/4.

Now fix ell and let d->infinity. In every nonempty window choose any index i0 in its intersection with [0,m-1] and use the local parameter alpha_i0. Uniform local convergence and uniform continuity of the finitely many K_v (|v|<ell) show that the window's matrix differs entrywise by o(1), uniformly over all windows, from the corresponding Toeplitz compression. Its operator-norm error is <=ell times the maximal entrywise error, hence eventually <delta/4. The localized quadratic forms are thus each >=3delta/4 times their squared norms. Summation and the discrepancy bound imply x^T C x>=delta||x||^2/2. Consequently B_m is positive definite for all sufficiently large d, and liminf M_d/d>=alpha_b/(2b).

### 2.5 Upper bound by a local oscillatory witness

Choose L1>alpha_b/(2b) and any alpha in (alpha_b,2bL1). Then f_alpha(pi)<0. The normalized alternating vector on ell consecutive coordinates has limiting Toeplitz quadratic form

    sum_(|v|<ell) (1-|v|/ell) (-1)^v K_v(alpha),

which converges to f_alpha(pi)<0 by summability. Fix an ell for which this is negative. Put this vector into the normalized matrix at indices starting at floor(alpha d/(2b)), zero elsewhere. For d large those coordinates belong to the leading block of size floor(L1 d). Its quadratic form converges to the strictly negative expression by (1). Therefore this block is not PSD and limsup M_d/d<=alpha_b/(2b). The two bounds prove the theorem.

The upper witness is a finite polynomial (multiply its normalized coordinates by the inverse square roots of the corresponding diagonal moments). It has degree <floor(L1 d). It is explicit up to the fixed, convergent theta-series sign test for ell, and does not rely on numerical eigenvalue signs. No assertion is made about a bounded additive error or a uniform limit when b or a grows with d.

## 3. Reproducibility and status

The independent checker constructs row sums by exact integer factorial-ratio recurrence and separately uses exact symbolic rectangle products for the four finite determinant identities. It also prints high-precision illustrative threshold constants and checks convergence of local normalized entries along several dimension sequences. These latter numerical diagnostics are not proof of the transition: Sections 2.1--2.5 supply the full analytic proof including the growing-block lower bound.

This is a nonauthor mathematical ACCEPT of the original row-sum candidate, with a new complete companion asymptotic theorem. The latter requires independent review and external novelty assessment; no extra original-problem count is claimed. Next: derive the full negative-eigenvalue density in the simultaneous dimension/order limit from the same local symbols, and sharpen the transition window.
