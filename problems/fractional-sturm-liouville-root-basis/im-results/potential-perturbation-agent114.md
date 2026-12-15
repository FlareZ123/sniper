# Complex potentials: sharp root-space obstruction for the literal fractional Green inverse

Author-level proof, Agent 114. Independent review and scoped priority not yet established. This extends the literal 2019 zero-potential problem, not the entire three-order 1970 formulation.

## Theorem

Let 1<p<infinity, a>=1, X=L^p(0,1), and q in X complex-valued. Put
\[
T_a f=I^a f-x^{a-1}(I^a f)(1),qquad A=T_a^{-1},qquad B=A+q
\]
on the domain ran T_a. Multiplication by q acts on domain functions through their continuous representatives. Then B is closed and densely defined, with compact resolvent. For a=1 it has no eigenvalues. For a>1 its eigenvalues have geometric multiplicity one. Its full generalized root spaces admit a Schauder decomposition into finite brackets if and only if a=2; at a=2 ordinary root vectors can be chosen as a Schauder basis, Riesz for p=2. At every a>1 other than 2 the obstruction already holds on the closed span of the root spaces. For 1<a<=4 all generalized root spaces together have dense span in X. Completeness for general potentials and a>4 is not asserted. Neither is the case a<1.

More precisely, for 1<a<2 there are simple eigenvalues z_n=w_n^a with R_n=|w_n| and
\[
\Re w_n=-(a+1)\log R_n+O(1),\quad w_{n+1}-w_n=2\pi i+o(1).
\]
For a>2 set theta=pi/a, c=cos(theta), s=sin(theta), and r_n^0=(pi(n+1/2)-(1-a)theta)/s. There are simple eigenvalues z_n=-r_n^a with r_n=r_n^0+O((r_n^0)^{1-a}). Write H(y)=e^{-cy}sin(sy), y>=0. The associated rank-one spectral projection norms satisfy
\[
\|P_n\|\sim\frac{|\Gamma(-a)|}{a(a+1)p^{1/p}(p')^{1/p'}}\frac{R_n^{a+1}}{\log R_n}\quad(1<a<2),
\]
\[
\|P_n\|\sim\frac{2\|H\|_p\|H\|_{p'}}{s}\frac{e^{c r_n^0}}{r_n^0}\quad(a>2).
\]
These are the zero-potential leading constants, for arbitrary fixed q in L^p. In Hilbert space the minimal phase-adjusted distance between consecutive normalized eigenvectors is asymptotic to pi/((a+1)log R_n) below order two, and pi sqrt(c^2+2)/(2cs r_n^0) above order two.

## 1. Operator and characteristic function

The fractional integral is injective by the semigroup law and integer differentiation. If T_a f=0, then I^a f=C x^{a-1}. On (0,h), Young's inequality bounds the L^p norm of the left side by O(h^a)||f||_{L^p(0,h)}=o(h^a), whereas the monomial has norm comparable to h^{a-1+1/p}; thus C=0 and f=0. Reflection of the transpose gives the same T_a on L^{p'}, so its kernel is zero and ran T_a is dense. At a>1 the integral kernel and rank-one correction are continuous, hence T_a:X->C[0,1] is compact. At a=1 the domain is W^{1,p} with u(1)=0, A=u', and variation of constants for u'+(q-z)u=f gives a compact resolvent for every z and no eigenvalues.

For a>1 let K_z(x)=x^{a-1} E_{a,a}(zx^a), g(x)=x^{a-1}/Gamma(a). Convolution with K_z equals (I-zI^a)^{-1} I^a. Define the unique solution
\[
\phi(z,x)=K_z(x)-\int_0^x K_z(x-t)q(t)\phi(z,t)\,dt .
\]
On every compact z-set the Volterra series converges uniformly in x, by the ordered-simplex majorant ||K_z||_infty^{k+1}||q||_1^k/k!, and is entire with values in C[0,1]. For f in X define
\[
V(z)f=(I+K_z* q)^{-1}(K_z*f),\qquad D(z)=\phi(z,1).
\]
Here the notation K_z*q means the Volterra convolution applied after multiplication by q. Both are entire in the appropriate operator norm. The equation (B-z)u=f is equivalent to u=I^a((z-q)u+f)+C g, u(1)=0; the right hand side is exactly in ran T_a when the boundary condition holds. Thus u=V(z)f+C phi(z), so eigenvalues are precisely the zeros of D, and
\[
(B-z)^{-1}=V(z)-\phi(z)\otimes V(z)(\cdot)(1)/D(z).
\]
Below we obtain D(R^a) nonzero for large R. At any such point the displayed bounded inverse takes X into C and is compact (the kernels and Volterra iterations are compact from X to C). This proves closedness, since a bounded everywhere-defined inverse has closed graph after interchanging coordinates. The domain is dense as above.

At a zero of D of order m, the resolvent has pole order at most m. The first m Taylor coefficients of phi satisfy the boundary condition, belong to D(A), and satisfy (B-z_0)phi_j=phi_{j-1} for j>=1, with nonzero phi_0. This follows by differentiating the integral equation with the fixed coefficient of g. Thus they form a length-m Jordan chain. Geometric multiplicity one and compact resolvent give algebraic multiplicity exactly m.

Writing q^R(t)=q(1-t), reversal of ordered integration variables in the Volterra series proves
\[
V_q(z)f(1)=\int_0^1\phi_{q^R}(z,1-t)f(t)\,dt,\qquad D_q(z)=D_{q^R}(z).
\]
This holds for q in L^1, by absolute convergence. Consequently at a simple zero z_n the spectral projection is phi_q(z_n) tensor the reflected phi_{q^R}(z_n), divided by D_q'(z_n). This uses the negative residue of (B-z)^{-1}, with no complex conjugation in the integral pairing. Its operator norm is the product of the L^p and L^{p'} norms divided by |D_q'(z_n)|.

## 2. A weighted Volterra estimate

For positive log-convex functions J_1,J_2 on [0,1], J_i(0)=1, convexity of log[J_1(x-t)J_2(t)] in t in [0,x] gives
\[
J_1(x-t)J_2(t)\le\max(J_1(x),J_2(x)).
\]
In particular for H(x)=e^{ell x}+(1+Rx)^{-b}, b>0, the product H(x-t)H(t)<=4H(x); for either summand alone the bound holds with constant 1. If |K_z(x)|<=M H(x), the weighted sup norm of K_z*q is at most 4M||q||_1. When this is below 1/2, the Neumann inverse gives
\[
|\phi(z,x)-K_z(x)|\le 8 M^2\|q\|_1 H(x).
\]
Importantly this also controls the boundary error on logarithmically drifting rays, not merely the absolute sup error. The same argument applies to the reflected potential.

The uniform one-pole and two-pole Hankel expansions of the exact zero-potential analysis in results/basis-classification-agent24.md (blob 96d4e0fa022dbcc89d759590c71d514978184e16, independently reviewed in im-results/independent-review-agent114.md) are used below. They follow by crossing the indicated simple poles in the Mittag-Leffler Hankel integral, expanding its remaining denominator in powers of z^{-1}, and using the reciprocal gamma contour. In particular the first algebraic coefficient for E_{a,a} vanishes identically; the second is -1/Gamma(-a).

## 3. Orders between one and two

Set z=w^a with w in a fixed small sector about arg w=pi/2. Uniformly there
\[
K_z(x)=a^{-1}w^{1-a}e^{wx}+O(R^{-2a}x^{-a-1})
\]
for x>=A/R with R=|w|, fixed large A. For x<=A/R the entire series is bounded and x^{a-1}<=C R^{1-a}. On the disks considered below ell=Re w=-(a+1)log R+O(1). The error bound on both intervals is therefore C R^{1-a}(1+Rx)^{-a-1}. Take H=e^{ell x}+(1+Rx)^{-a-1}; M=C R^{1-a} tends to zero, so Section 2 yields at x=1 an error O(R^{1-3a}). Hence
\[
a w^{2a}D(w^a)=w^{a+1}e^w-a/\Gamma(-a)+O(R^{1-a}).
\]
The bound is uniform on fixed-radius disks centered at model zeros. Indeed with C=a/Gamma(-a) nonzero, solve w+(a+1)Log w=Log C+2pi i n by contraction near v_n-(a+1)Log v_n, v_n=Log C+2pi i n, obtaining an O(log n/n) correction. At a model zero the derivative of w^{a+1}e^w tends to C, so Rouche on circles of sufficiently large constant times R^{1-a} gives exactly one simple zero w_n of D(w^a). The fixed-radius analytic error can also be differentiated by Cauchy's estimate, proving the same relative derivative asymptotic. The root spacing and real parts asserted in the theorem follow. In particular |D'(z_n)|~ R_n^{1-3a}/(a |Gamma(-a)|).

On these disks the L^p error of phi relative to a^{-1}w^{1-a}e^{wx}, divided by the norm of that exponential, is O((log R/R)^{1/p}+R^{1-a}). The exponential norm is asymptotic to a^{-1}R^{1-a}[p(a+1)log R]^{-1/p}; the error follows by integrating the polynomial tail and applying Section 2 to H. It tends to zero, and for p=2 it is o(1/log R). Consecutive normalized exponentials coalesce after adjusting scalar phases: their probability densities concentrate at x=0 on scale 1/log R, and the factor e^{(w_{n+1}-w_n)x} converges to 1 there, with uniformly bounded modulus. The same is true of the eigenvectors. Multiplying the two norm asymptotics for q and its reflection and dividing by the characteristic derivative gives the stated projection constant.

For p=2, put lambda_n=-Re w_n. Extending the normalized exponential models to the half-line changes them by O(e^{-lambda_n}), and their normalized inner product has modulus 2sqrt(lambda_n lambda_{n+1})/|lambda_n+lambda_{n+1}-i Im(w_{n+1}-w_n)|. Since lambda_{n+1}-lambda_n=o(1), the phase-minimized distance is asymptotic to pi/lambda_n. The eigenvector approximation is little-o of that distance.

## 4. Orders greater than two

Write z=-r^a, |Im r|<=1, R=Re r large. The two dominant Hankel poles r e^{+/- i theta}, theta=pi/a, give, uniformly in the strip,
\[
K_z(1)=(2/a)r^{1-a}e^{cr}[\cos(sr+(1-a)\theta)+O(e^{-eta R})].
\]
The corresponding estimate on x>=A/R and the bounded entire series on x<=A/R give |K_z(x)|<=C R^{1-a}e^{cRx}. Section 2, using the single exponential weight, yields
\[
(a/2)r^{a-1}e^{-cr}D(-r^a)=\cos(sr+(1-a)\theta)+O(R^{1-a}).
\]
Rouche at the real cosine zeros r_n^0 on circles of large constant times R^{1-a} proves simple zeros r_n=r_n^0+O(R^{1-a}), without asserting reality for complex q. Cauchy's estimate differentiates the error on fixed disks, so |D'(z_n)|~(2s/a^2)(r_n^0)^{2-2a}e^{c r_n^0}.

For x>=1/2, use the same two-pole expansion with rx. The signed, rescaled leading model, taking R=r_n^0, is (2/a)R^{1-a} e^{cR} H(R(1-x)); the sign alternates with n. Replacing r by R costs O(R^{1-a}) relative L^p error, by the bounded displacement and the exponentially weighted profile. On x<1/2 the whole kernel is exponentially negligible on this scale. The potential perturbation costs O(R^{1-a}) relative norm by Section 2. Thus
\[
\|\phi(z_n)\|_p\sim (2/a)R^{1-a-1/p}e^{cR}\|H\|_{L^p(0,\infty)}.
\]
Consecutive normalized models coalesce since their dilation ratio tends to 1, by continuity of dilation on L^p. This proves the claimed projection norm using reflection and the derivative. In L^2 the approximation error is o(1/R). The normalized dilation has logarithmic derivative (H/2+yH')/||H||_2; integration by parts gives orthogonality to H and direct exponential-trigonometric integration gives ||H/2+yH'||_2^2/||H||_2^2=(c^2+2)/(4c^2). The increment is asymptotic to pi/(sR), proving the sharp phase-adjusted distance.

At either nonclassical order, any partition of the full root spaces into finite brackets has infinitely many adjacent crossings along the displayed distinct simple eigenvalues. The corresponding bracket coordinate projection separates the two arbitrarily close unit vectors, hence has arbitrarily large norm. Uniform boundedness of the partial sums of a Schauder decomposition implies uniform boundedness of all its bracket coordinate projections (differences of consecutive partial sums). Contradiction, including on the closed root span.

## 5. Order two: an actual root-vector basis

Write z=-r^2. The exact K_z(x)=sin(rx)/r has modulus <=e^{|Im r|x}/|r|. Section 2 implies |phi(z,x)-K_z(x)|<=C e^{|Im r|x}/|r|^2 for all large complex r. A zero therefore requires |sin r|<=C e^{|Im r|}/|r|. Since |sin(u+iv)|^2=sin^2 u+sinh^2 v, this forces |v|=O(1/|r|) and distance from u to pi Z of the same size. Rouche gives exactly one simple root r_n=n pi+O(1/n) near each large positive lattice point. Exhaustion follows from the necessary bound. On the square |Re r|,|Im r|<=(N-1/2)pi the unperturbed |sin r| is bounded below by a fixed positive multiple of e^{|Im r|} on the boundary. Rouche counts exactly 2(N-1) zeros of D(-r^2), counting multiplicity. Since this is an even function and the multiplicity at r=0 is twice the z-multiplicity, the finite initial root spaces have total dimension N-1.

For n>=N let u_n=sqrt(2) r_n phi(-r_n^2,x) and e_n=sqrt(2)sin(n pi x). Then ||u_n-e_n||_infty<=C/n. The sine system is a Schauder basis of L^p by the M. Riesz theorem on odd periodic extensions. Its coefficient map is bounded into l^2 for p>=2 by Bessel and into l^{p'} for 1<p<2 by Hausdorff-Young. Consequently the tail operator
\[
D_N f=\sum_{n\ge N}\langle f,e_n\rangle (u_n-e_n)
\]
has norm L^p->C tending to zero, by Hölder with the tail l^2 or l^p norm of C/n. Thus I+D_N is invertible for large N and maps the sine tail onto a closed subspace of codimension N-1. The finite initial full root sum intersects this tail trivially because its Riesz spectral projection annihilates each u_n and hence the closed tail. The dimension count proves complementarity. Replace the first N-1 vectors under this isomorphism by any Jordan bases of the finite initial spaces: the resulting map is bounded invertible and gives the asserted basis; it is Riesz for p=2.

## 6. Completeness through order four

For every a>1, on the positive ray z=R^a the real principal Hankel pole dominates at x=1 and |K_z(x)|<=C R^{1-a}e^{Rx} on [0,1]. Therefore D(z)~a^{-1}R^{1-a}e^R by Section 2. For complex z the nonnegative coefficients of K give |K_z(x)|<=K_{|z|}(x). The same weighted estimate gives uniform entire growth log^+||phi(z)|| and log^+||V(z)||=O(1+|z|^{1/a}); the latter follows by bounding K_z*f with ||f||_1. In particular the scalar entire numerator of the resolvent after multiplying by D has this growth as well.

Suppose h in the dual annihilates all full root spaces. For each f, the scalar F(z)=< (B-z)^{-1} f,h> has removable singularities at every pole (the principal Laurent coefficients have range in the corresponding finite generalized root space). It is entire. The quotient growth bound is log^+ max_{|z|=r}|F(z)|=O(1+r^{1/a}): apply Jensen to the denominator after translating a nonzero point to zero to bound the circular mean of log^-|D| by that of log^+|D| plus a fixed constant, use the entire numerator bound, and then the Poisson estimate for the nonnegative subharmonic log^+|F| on circles of twice the radius. Exceptional radii containing zeros are avoided by continuity.

For 1<a<=4, on z=R^a all other principal-plane Hankel poles have nonpositive real part. The uniform expansion and the small-x series thus give
\[
K_z(x)=L e^{Rx}+J_z(x),\quad L=R^{1-a}/a,\quad \sup|J_z|\le C L.
\]
This yields a crucial uniform cancellation in the zero-potential resolvent: its kernel is 1_{t<=x}K_z(x-t)-K_z(x)K_z(1-t)/K_z(1). The pure leading exponentials cancel for t<=x; for t>x their remaining value is bounded by L. Each cross term with J_z is bounded by C L, since the denominator is comparable to L e^R and x,1-t<=1. The change in that denominator from L e^R costs at most C L e^{R(x-t-1)}<=C L. Hence ||(A-z)^{-1}||_{X->C}=O(R^{1-a}) tends to zero. Multiplication by q then gives ||q(A-z)^{-1}||_{X->X}->0. The resolvent identity proves ||(B-z)^{-1}||_{X->C}->0 on this ray.

For 1<a<2 also use z=-R^a: every contributing pole decays exponentially, and the first algebraic coefficient of E_{a,a} is zero. Uniformly |K_z(x)|<=C R^{1-a}(1+Rx)^{-a-1}; at x=1, K_z(1)~ -R^{-2a}/Gamma(-a). Section 2 preserves this asymptotic for D because the error at the boundary is O(R^{1-3a}). The operator V(z) has norm O(R^{1-a}) from X to C. Integrating the same polynomial weight for phi_q and its reflection gives product of their L^p and L^{p'} norms O(R^{1-2a}); hence the resolvent rank-one term is O(R) in X. This is a polynomial bound on the negative ray. (The estimate also applies when the reflected potential is only L^1.)

For 1<a<2 apply Phragmen-Lindelof in the two half-planes, opening pi strictly less than pi a; divide F by a sufficiently high power of a linear factor with its zero strictly outside the half-plane to make the boundary values bounded. This proves polynomial growth of the entire F, and decay on the positive ray makes the polynomial zero. For 2<a<=4 use instead the slit plane opening 2pi strictly less than pi a: the two boundary copies of the positive ray are bounded, as is a fixed inner arc; the usual sector damping exp(-epsilon (-z)^k) with 1/a<k<1/2 on the slit branch proves boundedness throughout, letting the outer radius tend to infinity and then epsilon decrease to zero. Liouville and positive-ray decay again give F=0. At a=2 completeness follows from Section 5. Since f was arbitrary and one resolvent range is the dense operator domain, h=0. This proves completeness in the claimed range.

## Scope and evidence

All nonclassical basis obstructions and projection constants are analytic claims, not conclusions from numerical root plots. The potential estimate requires a>1 (the small parameter R^{1-a}); the above completeness cancellation requires a<=4. No extrapolation to these missing ranges, other boundary conditions, or a full resolution of Dzhrbashyan's 1970 question is made. Jin and Rundell's 2015 inverse-problems survey discusses the distinct challenges of fractional Sturm-Liouville spectral problems with potentials; existing spectral and nonzero-level Hilbert basis work demands a scoped literature comparison before any priority claim. This is a companion extension of the previously recorded literal 2019 candidate, not another original-problem count. Independent review requested, particularly the uniform weighted convolution estimate, analytic differentiation on moving disks, compact-resolvent pole argument, and Phragmen-Lindelof completeness proof.
