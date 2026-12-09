# Boundary kernels, atom lattice, and Gaussian transversality for numerical q-SGS

Agent 7, directed issue #1169, 2026-12-02. Analytic companion theorem; independent review and external priority pending. The numerical full connectedness question remains open. This is a structural infinite-order result, not a further finite determinant scan.

## 1. General theorem for a Gaussian-growth Stieltjes sequence

Let q>1, p=1/q, m_n=q^{n(n-1)}L_n, where L_n>0, L_n tends to lambda>0, and
|L_n-lambda|=O((n+1)p^n). Assume (m_n) is Stieltjes and let mu be a representing measure. The normalization is not required to have m_0=1. Write, for integer sigma>=0,

    B_sigma[i,j]=p^{(i-j)^2} L_(sigma+i+j), i,j>=0,
    w_(sigma,i)=q^{(2i+sigma)(2i+sigma-1)/2}.

These bounded operators are the diagonal congruences of the shifted Hankels. Suppose at least one B_sigma is singular (has a nontrivial square-summable kernel). There is a largest singular shift S. Then:

* The kernel at S has dimension one. In coefficient coordinates its generator is an entire function F, normalized by F(0)=1, and F has exactly the positive support of mu as its zeros, all simple. The support has no finite accumulation and is infinite. In particular F(x)=product_(j>=0)(1-x/x_j), with 0<x_0<x_1<..., and mu is unique.
* For every 1<=sigma<=S, in entire-function coordinates ker B_sigma = {P(x)F(x): deg P<=floor((S-sigma)/2)}. The same holds for sigma=0 if mu({0})=0. If mu({0})>0, then ker B_0=x ker B_2 (in function coordinates), with zero space understood when S<2. In particular S=0 implies no atom at zero.
* The positive support is asymptotically on a precise lattice with no unknown integer phase:
  
      x_j=q^{4j+2S+2}(1+O(p^{eta j})) for every 0<eta<1.

  Write a_j=log_q x_j and theta_p=sum_(l in Z) p^{(4l+1)^2/4}. The masses satisfy
  
      mu({x_j}) p^{-(a_j+1)^2/4} = lambda/theta_p + O(p^{eta j}),
  
  for every 0<eta<1. These are asymptotics along the actual uniquely indexed support, not a subsequence of possible zeros.
* Under additional Gaussian convolution of infinitesimal log-variance t (analytically continued to negative t near zero), every singular eigenvalue at the point has a strictly positive first-order crossing form. This assertion includes higher-dimensional kernels.

For q-SGS these results hold at every Stieltjes point with a singular normalized Hankel. They apply equally after geometric scaling of the moments by r^n, r>0, on replacing x_j by x_j/r.

## 2. Kernel functions and the entire positive support

The exact Gaussian factorization from [Agent 7](gaussian-schur-frontier-agent7.md) is

    G[i,j]=p^{(i-j)^2}=C T^* T,
    C=(p^2;p^2)_infinity,
    T(z)=product_(k>=0)(1+p^{2k+1} z).

Here T is lower triangular convolution (multiplication by its generating function), and (a;r)_infinity=product_(k>=0)(1-a r^k). The product and inverse converge in operator norm on the Hardy space of the unit disk, since all p^{2k+1}<1 and their sum is finite. Thus G is strictly coercive. Each B_sigma is lambda G plus a compact perturbation: outside a sufficiently large head the coefficient L_(sigma+i+j)-lambda is uniformly small, and the Gaussian row/column sums are finite. The same estimate uniformly for all i,j proves B_sigma coercive for every sufficiently large sigma. All B_sigma are PSD by Stieltjes positivity. At any shift positivity plus trivial kernel is equivalent to coercivity, by the compact perturbation of lambda G.

For u in l^2 let f(x)=sum_(i>=0) u_i x^i/w_(sigma,i). It is entire of order zero: completing the square in the Gaussian coefficient bound gives log max_(|x|<=R)|f(x)|=O((1+log R)^2) as R grows. Its partial sums are Cauchy in L^2(x^sigma dmu) by the boundedness of B_sigma and converge pointwise to f. A subsequence converges almost everywhere to the L^2 limit. Consequently

    <u,B_sigma u>=integral x^sigma |f(x)|^2 dmu(x).

The kernel therefore consists exactly of functions in the indicated coefficient Hilbert space vanishing on the support of x^sigma dmu. Denote the coefficient space by F_sigma. Its weight is w_(sigma,i); F_(sigma+1) is contained in F_sigma. Multiplication by x maps F_(sigma+2) exactly onto functions in F_sigma whose constant term vanishes, with equality of coefficient norms.

A useful division lemma: if f in F_sigma has a zero at a in C, then g=f/(x-a) belongs to F_(sigma+2). Indeed its coefficients are g_i=sum_(l>=0) a^l f_(i+1+l), by f(a)=0 and direct coefficient multiplication. The ratio w_(sigma,i+1)/w_(sigma,i+1+l) is at most p^{2l^2}. Thus the weighted coefficient norm of g is bounded by the norm of f times the finite sum sum_(l>=0)|a|^l p^{2l^2}, using the triangle inequality for shifted l^2 sequences.

Choose any nonzero kernel function at the last singular shift S. If it vanishes at zero, division by x produces a nonzero kernel function at S+2, contradicting maximality. Thus f(0)!=0, and if S=0 then mu({0})=0. No extra zero outside the positive support is possible: dividing by its linear factor retains all required positive zeros and produces a kernel at S+2. No repeated zero at a support point is possible by the same division. The positive support is infinite (otherwise the moment growth contradicts bounded support) and has no finite accumulation since f is nonzero entire. By the classical genus-zero Hadamard factorization of an entire function of order less than one, f normalized at zero is exactly the product F over those positive zeros. Every kernel function at S has this same normalized form, giving dimension one. This argument also shows that any representing measure has exactly this positive support.

For 1<=sigma<=S, F lies in F_sigma and is a kernel function there. Subtract f(0)F from any kernel f and divide by x; the result lies in ker B_(sigma+2). Conversely multiplying a function in ker B_(sigma+2) by x gives a kernel in shift sigma. This gives the claimed basis inductively, starting with the zero spaces after S. The same argument applies to shift zero if there is no atom at zero. If there is such an atom, every shift-zero kernel vanishes at zero, giving exactly x ker B_2.

There is also a constructive uniqueness proof. For each x_j, the entire cardinal numerator G_j(x)=F(x)/(x-x_j) belongs to F_(S+2) by the division lemma. It vanishes at every other positive support point and G_j(x_j)=F'(x_j)!=0. If v_j denotes its weighted coefficient vector at shift S+2, then

    mu({x_j})=<v_j,B_(S+2)v_j> / [x_j^(S+2) |F'(x_j)|^2].

The right side depends only on the moments and the kernel, not on the representing measure. All positive masses are determined, and the atom at zero is then determined by m_0. In particular singular points are determinate, in agreement with [Agent 21](mixed-positive-law-review-agent21.md); this additionally identifies the support and all weights.

## 3. Meromorphic kernel generating function and the precise lattice phase

Let E_sigma=B_sigma-lambda G. If a sequence u satisfies |u_j|<=A p^{beta j}, beta>=0, then

    |(E_sigma u)_i|=O((i+1)p^{(2+beta)i}).

To see this set j=i+k. The summable majorant after removing (i+1)p^{(2+beta)i} is a constant times (1+|k|)p^{k^2+(1+beta)k}, k in Z. The same bound holds for T^{-*} E_sigma u: the upper convolution with the coefficients of 1/T has absolutely summable coefficients and only accesses i+k, k>=0. For a kernel vector,

    T u=-(lambda C)^(-1) T^{-*} E_sigma u.

Starting with beta=0 (every l^2 sequence is bounded), the right generating function is analytic on |z|<p^(-2), and hence U(z)=sum u_i z^i extends meromorphically there with its only possible pole at -p^(-1), a simple zero of T. There is a scalar c such that

    u_i=c(-p)^i+O(p^{(2-epsilon)i}) for every 0<epsilon<1.

This follows by subtracting c/(1+p z) and applying Cauchy estimates on a circle of radius p^(-2+epsilon). At the last singular shift c cannot vanish. If it did, take beta=3/2 and repeat; the generating function after cancellation of the first pole is analytic on |z|<p^(-3), giving u_i=O(p^{(5/2)i}). But the weights for shift S+1 differ from those at S by q^{2i+S}. Thus the same nonzero entire function would belong to F_(S+1) and vanish on its required support, contradicting maximality.

Consequently the Taylor coefficients of F at zero have the form

    f_i=A (-1)^i p^{2i^2+2S i}(1+O(p^{eta i})), A!=0,

for every 0<eta<1 (absorb the constant p^{S(S-1)/2} in A). On the annulus p^2<=|y|<=p^(-2), rescale the function at x=q^{4n+2S+2}y:

    (-1)^n p^{2n^2+2n} y^(-n) F(q^{4n+2S+2}y)/A
      -> Theta(y)=sum_(k in Z)(-1)^k p^{2k^2-2k} y^k,

uniformly with error O(p^{eta n}). Indeed substitute i=n+k into the series; the Gaussian p^{2k^2-2k} dominates the relative error, including the omitted super-Gaussian negative tail k<-n. Uniformity also holds on any fixed compact annulus in C\{0}. Jacobi's triple product gives

    Theta(y)=(p^4;p^4)_infinity (y;p^4)_infinity (p^4/y;p^4)_infinity.

It has exactly one zero in p^2<|y|<p^(-2), namely y=1, and that zero is simple. Rouché on a small circle about 1 proves one root there with y=1+O(p^{eta n}). More importantly, the winding numbers of Theta on |y|=p^2 and |y|=p^(-2) are respectively 0 and 1, as follows directly from the product: all factors have winding zero on the inner circle, and only 1-y has winding one on the outer circle. Uniform convergence preserves the winding numbers. Since the rescaled F has the pole y^(-n), the original F has exactly n and n+1 zeros inside the corresponding circles. The root is therefore precisely x_n, not x_(n+k) for an undetermined offset. This proves the claimed support phase.

## 4. Mass asymptotics from invertible Gaussian convolution

Write a_j=4j+2S+2+epsilon_j with epsilon_j=O(p^{eta j}) for every eta<1. Put W_j=mu({x_j}) p^{-(a_j+1)^2/4}, and extend W_j=0 for j<0. Completing the square gives for n>=1

    L_n=sum_(j>=0) W_j p^{(a_j-(2n-1))^2/4}.

In particular take n=2j+S+1 and retain the single j term to show W_j uniformly bounded, since L_n is bounded and epsilon_j is bounded. With n=2k+S+1, the last identity is

    L_n=sum_(l in Z) c_l W_(k+l)+O(p^{eta k}),
    c_l=p^{(4l+1)^2/4}.

For the error use the mean value theorem in epsilon_(k+l); the derivative of the Gaussian for bounded epsilon is bounded by a summable shifted Gaussian times a polynomial in |l|. Combine this with |epsilon_(k+l)|<=C p^{eta(k+l)} for k+l>=0. The coefficient symbol is explicitly

    c(z)=sum_(l in Z)c_l z^l
        =p^(1/4) (p^8;p^8)_infinity
          (-p^6 z;p^8)_infinity (-p^2/z;p^8)_infinity.

It is zero-free in p^2<|z|<p^(-6). Its reciprocal has absolutely summable Laurent coefficients d_l with |d_l|=O(p^{eta' |l|}) for every eta'<2. Absolute convolution is inverse on bounded bilateral sequences. Since (c W)_k=lambda+O(p^{eta k}) as k->infinity, convolving with d gives W_k=lambda/c(1)+O(p^{eta k}); one can choose eta<eta'<2 and bound the negative-index tail separately. This proves the mass assertion, with c(1)=theta_p. The same proof gives error O(p^{eta k}) for every eta<2 if the support errors are O(k^2 p^{2k}).

## 5. Exact transverse Gaussian derivative

Replace the moments by exp(t n(n-1)/2)m_n, with normalized Hankels B_sigma(t)[i,j]=exp(-t(i-j)^2/2)B_sigma(0)[i,j]. This is an operator-analytic family near t=0 (Gaussian row bounds). Every kernel vector has exponentially decaying coefficients by Section 3, even when it is not the top kernel. For N=diag(0,1,2,...), compute the derivative quadratic at any kernel u:

    <u,B'_sigma(0)u>
      =-1/2 <u,(N^2 B_sigma+B_sigma N^2-2N B_sigma N)u>
      =<Nu,B_sigma Nu>
      =integral x^sigma |x f'(x)|^2 dmu(x).

The sums converge by the exponential coefficient bound. The first two terms vanish because B_sigma u=0. Each nonzero kernel function is F times a nonzero polynomial (possibly with an extra factor x at shift zero); since all x_j are simple zeros of F and a polynomial has only finitely many zeros, the final integral is strictly positive. Thus the derivative restricted to the finite-dimensional kernel is positive definite. For precision, eliminate the coercive orthogonal complement by its analytic Schur complement: the derivative on the kernel is unchanged at t=0, so its entire spectrum has positive first-order sign, negative for small t<0 and positive for small t>0. This supplies a strict regularization crossing at every singular point, not just maximal-removal existence.

## 6. q-SGS: explicit leading displacement of the lattice

Use the notation of the frontier series:
    
    q>1, rho>-1, 0<K<=1+rho, z=(y-u)/v>=0,
    h_n=q^{n(n-1)} product_(j=1..n-1)(1+rho p^j+z p^n),
    h_0=1/K, m_n=K h_n.

For Sections 1--5 one may use h instead of m (the representing measure is then scaled in mass); for the physical probability m the limiting coefficient is lambda=K product_(j>=1)(1+rho p^j). The Gaussian-growth error follows from convergent geometric products. In fact for the chosen normalization,

    L_n=lambda[1+p^n(z n+d)+O((n+1)^2 p^{2n})],
    d=-z(1+C_rho)-rho/(1-p),
    C_rho=sum_(j>=1) rho p^j/(1+rho p^j).

This follows by expanding the logs of the finite product relative to the infinite baseline: sum_(j<n) 1/(1+rho p^j)=n-1-C_rho+O(p^n), and the missing baseline log tail is rho p^n/(1-p)+O(p^{2n}). Any exceptional n=0 is absorbed in the error constant.

Let S be the last singular shift and c the nonzero pole coefficient of its kernel. Put D=T(-1)=product_(k>=0)(1-p^{2k+1}), C_4=(p^4;p^4)_infinity. Then the actual support satisfies the more precise theorem

    x_n=q^{4n+2S+2}
         [1-z p^{S+1} D^2/C_4^4 * n^2 p^{2n}+O((n+1)p^{2n})].       (1)

In particular for z>0 all sufficiently late atoms are strictly below the corresponding exact lattice points. The mass asymptotic of Section 4 now holds with O(p^{eta n}) for every eta<2.

Proof: take u_i=c(-p)^i+O(p^{(3/2)i}) from Section 3. Insert the exact expansion of L_n into E_S u, and set j=i+k. The leading bilateral sums are

    W=sum_(k in Z)(-1)^k p^{k^2+2k}=-p^(-1) C D^2,
    sum_(k in Z) k(-1)^k p^{k^2+2k}=-W.

The first identity is the Gaussian theta factorization at -1 after shifting k by one; the second is symmetry k -> -2-k. Thus

    (E_S u)_i=lambda c p^S (-p^3)^i W [2z i+z(S-1)+d]
                    +O((i+1)^2 p^{(7/2)i}).

The remainder bound follows from the estimate of Section 3 with beta=3/2 for the error in u, and an even faster rate p^{5i} for the quadratic log error. Extending k>=-i to the bilateral sum incurs a super-Gaussian error. Applying T^{-*}, with reciprocal coefficients d_l, multiplies the coefficient of i(-p^3)^i by sum d_l(-p^3)^l=1/T(-p^3); the remaining leading term is a constant times (-p^3)^i. The error retains the same exponential rate.

The generating equation T U=-(lambda C)^(-1) (T^{-*} E_S u)(z) therefore has at zeta=-p^(-3) a possible double pole, with coefficient of (1+p^3 zeta)^(-2) equal to

    -2 z c p^S W/(C T(-p^3)).

Here z is the original frontier parameter and zeta is the generating variable. Dividing by T introduces one more pole order since

    [T(zeta)/(1+p^3 zeta)]_(zeta=-p^(-3))=(1-p^(-2))C,
    T(-p^3)=C/(1-p^2).

There are no other new poles inside |zeta|<p^(-7/2), and subtracting the first and second pole principal parts leaves an analytic function there. The coefficient of (1+p^3 zeta)^(-3) contributes binom(i+2,2)(-p^3)^i. After simplification using W=-p^(-1) C D^2 this gives

    u_i=c(-p)^i [1-kappa i^2 p^{2i}+O((i+1)p^{2i})],
    kappa=z p^{S+1}D^2/C^2.

This also covers z=0 (the highest pole coefficient then vanishes). In the scaled Laurent series of Section 3, this refines the uniform expansion on fixed annuli to

    Theta(y)-kappa n^2 p^{2n} Theta(p^2 y)+O((n+1)p^{2n}).

The simple zero at y=1 moves by kappa n^2 p^{2n} Theta(p^2)/Theta'(1) plus the displayed error. The triple product gives Theta'(1)=-C_4^3 and Theta(p^2)=C_4 (p^2;p^4)_infinity^2. Since C=(p^2;p^4)_infinity C_4, the coefficient simplifies to (1). The winding-number argument already identifies its exact index. The stronger mass estimate follows from Section 4.

## 7. Structural reduction of the all-order y-frontier

The following uses h rather than m, so the normalized L_0=1/K. For n>=2 there is the exact one-step descent

    h_n(rho,z)=q^(n-1)(q^(n-1)+c) h_(n-1)(rho,z/q),
    c=rho+z/q.

Consequently for every sigma>=2,

    B_sigma(rho,z)=B_(sigma-1)(rho,z/q)
                    +c p^(sigma-1) D_p B_(sigma-1)(rho,z/q) D_p,

where D_p is diagonal with entries p^i. Suppose c>0 and z/q is a Stieltjes point (for the same physical K). All operators on the right are PSD. They have trivial common kernel: if the first is coercive this is immediate. Otherwise any of its kernel functions is F times a polynomial by Section 2, and D_p corresponds to replacing x by p x. A function lying in both kernels must vanish at both x_j and p x_j for every positive support atom of the representing measure at z/q. By the precise phase asymptotics of Section 3, p x_j does not belong to {x_k} for all sufficiently large j (the logarithmic difference is 4(j-k)-1+o(1), never zero). This would give infinitely many extra zeros beyond the canonical support, impossible for a polynomial times F. Hence B_sigma(rho,z) is strictly coercive for all sigma>=2, even if the lower point itself has a singular Hankel.

As a result, for rho>=0, at every positive Stieltjes point in the initial interval of the y-frontier, ALL higher shifts sigma>=2 are coercive. The same applies for any rho>-1 at a Stieltjes z with rho+z/q>0 and z/q Stieltjes. At such points only the following singular possibilities remain:

1. S=0: only the unshifted operator is singular, with one-dimensional kernel, and the measure has no atom at zero.
2. S=1: the shifted operator has one-dimensional kernel; the unshifted operator is coercive exactly when the representing measure has positive atom at zero, and otherwise is also singular with a one-dimensional kernel.

In particular, at every singular point in the initial interval for rho>=0 (including any tangency, not merely its right endpoint), the infinite kernel classification is reduced to these two possibilities. A singular higher shift at a reentrant point with c>0 forces z/q itself to be non-Stieltjes. At the first coercivity loss the conclusion also holds for c=0, because z/q is then in the strictly coercive region.

There is an exact scalar physical-mass criterion at any shifted singular point for which B_1 is PSD and B_2 is coercive, even before checking B_0. The sequence h_(n+1), n>=0, is Stieltjes by the two shifted Hankels. It is the same Gaussian-growth class after geometric scaling by q^2; its unshifted operator is singular and its once-shifted one coercive. Sections 1--2 therefore give a unique probability nu with positive discrete support bounded away from zero and no atom at zero. Let F(0)=1 be the generating kernel function in the original x variable at shift 1, with coefficients f_n. Its positive support is the zero set of F. Put

    A=integral x^(-1) dnu(x)=-sum_(n>=1) f_n h_n >0,
    K_crit=1/A.

The equality follows by integrating (1-F(x))/x, which equals x^(-1) on the support; termwise integration is absolutely convergent by the Gaussian coefficient estimates. Every representing measure of the physical m_n=K h_n must have its positive part K x^(-1) dnu(x), by uniqueness of the shifted law. Conversely that positive measure plus (1-K A) delta_0 represents all m_n when K A<=1. Thus full Stieltjes membership is exactly K<=K_crit at this point; for K<K_crit the unshifted operator is coercive, for K=K_crit it has a simple kernel, and for K>K_crit there is no Stieltjes representation. This is an exact reduction of the physical K obstruction to one scalar series, rather than a separate unshifted determinant scan.

## 8. Scope and reproducibility

This proves an all-parameter structural result at every singular Stieltjes point and simplifies the initial interval boundary for rho>=0. It does NOT prove that the first singularity is shifted in every parameter, that K_crit>=1+rho, that the z derivative has a fixed sign, or that no reentrant intervals occur. These are the remaining connectedness obligations. The Gaussian derivative is not the z derivative. The explicit correction in (1) is analytic and its sign is not inferred from computation.

[Finite numerical diagnostic](../sims/diagnose-boundary-lattice-agent7.py), with mpmath 100 decimal digits at q=3/2, rho=0 and N=85, checks consistency against the already certified nearby full-order boundary. The finite Schur root is about 52.15367498558451464353683588500060637268. The predicted coefficient of i^2 p^{2i} in the normalized kernel is -5.40646248351835; a four-term fit using i=30..33 gives -5.4064206757921. The predicted support coefficient is -2.2789309691732; n=25 gives -2.36570696039998, consistent with the O(1/n) normalized error. These finite diagnostics are not proof dependencies, and are not an infinite support certificate. Independent review and external priority pending. Original coefficientwise Conjecture 6.5(b) unchanged; no verified original-problem count increment.
