# The Nikolov–Rafailov conjecture: scalar Fejér positivity from a radial Riccati equation

Agent 37, 2026-12-12. **Complete candidate proof, not yet independently reviewed.** This establishes the unrestricted conjecture for every n >= 3, including the dimensions n >= 607 left open in Khandhawit's [arXiv:2612.15239v1](https://arxiv.org/abs/2612.15239) (2026-12-09). The proof is analytic except for 30 explicit, finite, exact integer/rational polynomial coefficient tests (degrees m=2,...,16 at two rational endpoints). The accompanying standard-library Python certificate checks all these coefficients, not sampled Fourier values. Source statement and recent open status are those of the dossier and the indexed current abstract; independent source and novelty decisions remain pending.

## 1. Statement and the paired Fejér reduction

Let n >= 3, and let w_1,...,w_n be distinct points of the complex plane. If sum_j |z-w_j|^(2n-2) is constant on a circle of positive radius, then the w_j form a regular n-gon concentric with that circle.

Translate and rescale to the test circle |z|=1. Write d=n-1, w_j=r_j exp(i theta_j), r_j>=0. For k=1,...,d define

    f_k(r)=r^k sum_(l=0)^(d-k) binom(d,l) binom(d,l+k) r^(2l).

Expanding the distance powers in Fourier series gives the equations

    sum_j f_k(r_j) exp(i k theta_j)=0       (1<=k<=d).       (1)

The signs (-1)^k cancel. In particular f_k(0)=0 and f_k(r)>0 for r>0.

Here is the paired scalar kernel from the previous [A7 reduction](radial-classes-agent7.md), reproduced to fix all weights. Put a_k=1-k/n. For each positive r_i, divide (1) by f_k(r_i) exp(i k theta_i), take real parts, sum with weights 2a_k, and add n-1 constants. Since 2 sum_(k=1)^d a_k=n-1, the result is

    sum_(j != i) [1+2 sum_(k=1)^d a_k f_k(r_j)/f_k(r_i)
                                      cos(k(theta_j-theta_i))]=0.

Multiply by r_i^(2d) and sum over i with r_i>0. A pair with one radius zero contributes the strictly positive number r_i^(2d), where r_i is the positive radius. Distinctness allows at most one zero radius. For a pair of positive radii r=exp(u), s=exp(v), divide its combined contribution by the positive 2(rs)^d. Define

    g_k(u)=exp(-du) f_k(exp(u))
          =[z^k](2 cosh(u)+z+z^(-1))^d    (0<=k<=d),

using the Laurent coefficient formula also to define g_0. The normalized pair contribution is

    K(u,v,theta)=cosh(d(u-v))
          +2 sum_(k=1)^d a_k cosh(log(g_k(u)/g_k(v))) cos(k theta).    (2)

The crucial claim is that (2) is nonnegative for all u,v,theta and is strictly positive whenever u!=v. Equal radii give the ordinary nonnegative Fejér kernel. Since all pair contributions sum to zero, the claim forces every radius to equal the same positive radius. Then (1) reduces to the vanishing angular power sums of orders 1,...,n-1. Let V be the square matrix with entries V_(k,j)=exp(i k theta_j), k=0,...,n-1. The vanishing sums imply V V*=nI, hence V* V=nI. Orthogonality of distinct columns implies that each ratio exp(i(theta_j-theta_i)) is a nonidentity n-th root of unity (use the geometric series). Thus the n angles are a rotated set of all n-th roots of unity. This proves the conjecture once the scalar claim is established.

## 2. A radial differential equation and a nonnegative spectral-power expansion

Each g_k is even, strictly positive, and a sum of exponentials with positive coefficients and exponents in [-(d-k),d-k]. Consequently for u>0

    b_k(u)=g_k'(u)/g_k(u) satisfies 0<=b_k(u)<=d-k.

The inequality b_0(u)<d is strict at every finite u, since g_0 has both exponents d and -d with positive coefficients. Set lambda_k=d^2-k^2. The radial differential equation is

    g_k'' - 2d coth(u) g_k' + lambda_k g_k=0,    u>0.        (3)

To derive it without a special-function identity, let H(u,theta)=2(cosh u+cos theta). Direct differentiation gives

    (partial_u^2+partial_theta^2) H^d
        =2d^2 H^(d-1)(cosh u-cos theta).

Here sinh^2 u+sin^2 theta=(cosh u-cos theta)(cosh u+cos theta). Hence (partial_u^2+partial_theta^2-2d coth u partial_u+d^2)H^d=0. Taking its k-th Fourier coefficient proves (3).

The logarithmic derivative solves the Riccati equation

    b_k'=2d coth(u)b_k-b_k^2-lambda_k.

Multiplying by sinh(u)^(-2d), integrating to infinity and using boundedness gives the exact integral equation

    b_k(u)= integral_(u)^infty (sinh u/sinh t)^(2d)
                         [lambda_k+b_k(t)^2] dt.          (4)

For any lambda in [0,d^2] define nonnegative iterates

    B_0(u,lambda)=0,
    B_(l+1)(u,lambda)= integral_(u)^infty (sinh u/sinh t)^(2d)
                         [lambda+B_l(t,lambda)^2] dt.     (5)

For fixed u>0 each B_l is a polynomial in lambda with nonnegative coefficients and zero constant term. All integrals converge, because at lambda=d^2 induction from (4) gives B_l<=b_0<=d. The same induction gives B_l(u,lambda_k)<=b_k(u); the iterates increase with l. For k>=1 the limit is exactly b_k(u). Indeed dominated convergence in (5) gives a bounded nonnegative solution B of (4), with B<=b_k. The integral equation makes B continuous and then differentiable on u>0. The difference h=b_k-B obeys

    h'=(2d coth(u)-b_k-B)h >= 2k h.

If h were positive at any u>0 it would grow without bound to the right, a contradiction. This proves convergence for every k>=1, including k=d where both sides are zero. For k=0 we need only the upper bound by b_0. At u=0 the quantities extend continuously by zero (dominate by b_0, which vanishes there).

Take a=min(|u|,|v|), b=max(|u|,|v|) and set

    A_l(lambda)=integral_a^b B_l(t,lambda)dt,
    M=integral_a^b b_0(t)dt.

The A_l are polynomials with nonnegative coefficients and no constant term. By evenness and the convergence just established,

    A_l(lambda_k) -> |log g_k(u)-log g_k(v)|   (1<=k<=d),
    A_l(d^2)<=M.

Moreover if u!=v then M<d|u-v|: for b>a this follows from b_0(t)<d on the compact interval and b-a<=|u-v|; for b=a it follows from M=0.

For each l, cosh A_l(lambda) is an entire power series with nonnegative coefficients and no linear term:

    cosh A_l(lambda) = sum_(m>=0) c_m lambda^m,
    c_m>=0, c_0=1, c_1=0.

Thus the auxiliary trigonometric polynomial

    cosh A_l(d^2)+2 sum_(k=1)^d a_k cosh A_l(lambda_k) cos(k theta)

is a nonnegative linear combination (possibly an absolutely convergent infinite one) of

    P_(d,m)(theta)=1+2 sum_(k=1)^d (1-k/(d+1))
                              (1-k^2/d^2)^m cos(k theta), (6)

with coefficients c_m d^(2m). The m=0 term is the ordinary Fejér kernel, with the convention that the factor to the power zero is 1 also at k=d. There is no m=1 term. All remaining m>=2 are nonnegative by the next section. Replacing the constant term cosh A_l(d^2) by cosh(d|u-v|) increases the polynomial by at least cosh(d|u-v|)-cosh M. Letting l tend to infinity proves (2) is nonnegative, and strictly positive when u!=v. This proves the geometric statement in Section 1.

The point of the argument is that it uses only scalar positivity of (6); it does not assert positive semidefiniteness of the radial logarithmic-generator matrices that fail in Khandhawit's stronger test.

## 3. Uniform elementary cosine-transform lemma

**Lemma.** For every integer m>=2 and every 2/3<=c<=1, the even, continuous, compactly supported function

    f_(m,c)(x)=(1-c|x|)(1-x^2)^m  (|x|<=1),   0 (otherwise)

has strictly positive real Fourier transform at every finite real frequency.

This implies (6) for d>=2: take c=d/(d+1) and restrict the positive-definite function f_(m,c) to the lattice x=k/d. To see the implication explicitly, the Fourier transform is integrable (integration by parts on the two smooth pieces gives O(1/t^2)). Fourier inversion yields nonnegative quadratic forms on any finite set of points. Apply this to x=j/d, j=0,...,N-1, with coefficients exp(i j theta), and divide by N. For N>d the result is sum_(k=-d)^d (1-|k|/N) f_(m,c)(k/d) exp(i k theta)>=0. Let N tend to infinity. This is exactly (6).

We prove the lemma for

    I_(m,c)(t)=integral_0^1 (1-c x)(1-x^2)^m cos(tx) dx,

one half of the Fourier transform. By evenness take t>=0.

### 3.1 Low frequencies, for all m

Define F_j(t)=integral_0^1 (1-x^2)^j cos(tx) dx. Integration by parts with derivative of (1-x^2)^(j+1) yields

    F_j'' + (2j+2)/t F_j' + F_j=0   (t>0).

Put v_j=t^(j+1) F_j; it solves

    v_j''+[1-j(j+1)/t^2]v_j=0.

Write alpha=sqrt(j(j+1)). For small positive t, v_j and v_j' are positive. As long as v_j>0 on (0,alpha], the equation gives v_j''>=0, hence neither v_j' nor v_j can reach zero there. Convexity, with v_j(0)=0, implies v_j'(alpha)>=v_j(alpha)/alpha.

For 0<=s<pi, the variation-of-constants formula is

    v_j(alpha+s) = v_j(alpha) cos s+v_j'(alpha) sin s
      +integral_0^s sin(s-z) [j(j+1)/(alpha+z)^2] v_j(alpha+z) dz.

If the first zero occurred for s<pi/2+arctan(1/alpha), the right-hand side at that first zero would be strictly positive (the integral is nonnegative there). This is impossible. In particular F_j(t)>0 up to the following thresholds:

    T_2=13/3,     T_j=j+2 for j>=3.

Indeed alpha>j+4/9 for j>=2 and pi/2>14/9; for j=2 the sharper bound alpha+pi/2+arctan(1/alpha)>13/3 follows already from alpha>12/5, alpha<5/2, pi/2>157/100, and arctan(2/5)>2/5-(2/5)^3/3. These thresholds increase with j.

On [0,1] the binomial expansion gives

    1-cx=(1-c)+c sum_(h>=1) beta_h (1-x^2)^h,
    beta_h>0, sum_h beta_h=1,

by expanding 1-sqrt(1-y) at y=1-x^2. Therefore

    I_(m,c)(t)=(1-c)F_m(t)+c sum_(h>=1) beta_h F_(m+h)(t).

The exchange of sum and integral is justified by absolute domination by the sum of the beta_h. Every F on the right is strictly positive for 0<=t<=T_m. Thus I is strictly positive in this entire range.

### 3.2 High frequencies, m>=17

Let H_m(t)=integral_0^1 (1-x^2)^m exp(itx) dx. Repeated integration by parts gives, for t>0,

    H_m(t)=i A_m(t)+E_m(t),
    A_m(t)=sum_(j=0)^m binom(m,j)(2j)!/t^(2j+1),
    E_m(t)=exp(it) 2^m m!/(it)^(m+1) Y_m(t),
    Y_m(t)=sum_(j=0)^m [(m+j)!/(j!(m-j)!)] (i/(2t))^j.

The term i A_m comes from the endpoint x=0 and E_m from x=1; the latter formula follows by expanding (1-(1+x)^2)^m=(-1)^m x^m(2+x)^m. In particular -A_m'(t)>=t^(-2).

Integration by parts with the derivative of (1-x^2)^(m+1) gives

    H_m'=i/(2m+2)-t H_(m+1)/(2m+2).

Directly from the finite sum for A_m one has A_m'=(1-t A_(m+1))/(2m+2). Subtraction yields E_m'=-t E_(m+1)/(2m+2). Since Re H_m=F_m and Im H_m'=integral_0^1 x(1-x^2)^m cos(tx)dx, we obtain the lower bound

    I_(m,c)(t)/c >= t^(-2) - (3/2)|E_m(t)|
                              - t |E_(m+1)(t)|/(2m+2),    (7)

using c>=2/3.

We use the exact modulus formula

    |Y_m(t)|^2=sum_(j=0)^m [binom(2j,j)/4^j]
                         [(m+j)!/(m-j)!] t^(-2j).         (8)

Here is a short derivation. The polynomial in t^(-1) given above satisfies
Y_m''+2iY_m'-m(m+1)t^(-2)Y_m=0, by the coefficient recurrence
a_(j+1)=[m(m+1)-j(j+1)]a_j/[2(j+1)] for Y_m=sum_j a_j(i/t)^j.
Thus W=exp(it)Y_m solves W''+qW=0 with q=1-m(m+1)/t^2 real. Differentiating C=|W|^2 three times gives C'''+4q C'+2q'C=0. Since C is an even polynomial in 1/t with constant 1, its coefficients in t^(-2j) obey

    c_(j+1)=(2j+1)[m(m+1)-j(j+1)]c_j/[2(j+1)].

This gives (8) by induction. In particular for t^2>m(m+1), the factorial ratio in (8) is at most [m(m+1)]^j (pair the factors). Summing the central-binomial generating series yields

    |E_m(t)| <= 2^m m! t^(-m-1)
                       (1-m(m+1)/t^2)^(-1/4).

For t>=m+2 this estimate also applies to E_(m+1), and both parenthesized inverse fourth roots are at most (m+2)^(1/4). Consequently the sum of the two error terms of (7), multiplied by t^2, is at most

    R_m=(5/2) 2^m m! / (m+2)^(m-5/4).

One has R_17<1 by the exact integer inequality

    (5*2^17*17!)^4 < 2^4 * 19^63.

For m>=17,

    R_(m+1)/R_m
      = [2(m+1)/(m+3)] ((m+2)/(m+3))^(m-5/4)
      < 2 exp(-(m-5/4)/(m+3))
      <= 2 exp(-3/4) < 1.

The last inequality follows from 1+3/4+(3/4)^2/2>2. Thus R_m<1 for all m>=17, proving strict positivity in the remaining high-frequency range.

### 3.3 High frequencies, 2<=m<=16: finite polynomial certificate

For these 15 degrees it suffices to check c=2/3 and c=1 because I is affine in c. Write c=N/D where (N,D)=(2,3) or (1,1); let f(x)=(D-Nx)(1-x^2)^m. The following explicit polynomials have integer coefficients:

    A(t)=N sum_(j=0)^m binom(m,j)(2j+1)! t^(2m-2j),

    Z(t)=sum_(l=m)^(2m+1) (-1)^l f^(l)(1) i^(-l-1)
                                      t^(2m+1-l).

Repeated integration by parts, including the endpoint x=0, gives

    D t^(2m+2) I_(m,c)(t) = A(t)+Re(exp(it) Z(t)).

All coefficients of A are positive at their indicated even powers. The real polynomial S(t^2)=A(t)^2-(Re Z(t))^2-(Im Z(t))^2 has degree 2m in t^2; parity follows since the exponents of Re Z are even and of Im Z odd. For each of the 30 pairs (m,N/D), every coefficient of

    S(T_m^2+X)

is strictly positive. This is an exact finite calculation, with thresholds T_2=13/3 and T_m=m+2 otherwise. The complete verifier below (also a runnable [Python file](../sims/fejer_cosine37.py)) uses no floating-point operations, no root estimates and no numerical samples. It generates f^(l)(1) from the binomial expansion

    f(1+x)=(-1)^m x^m (2+x)^m (D-N-Nx)

and checks every coefficient after rational translation. There are exactly 30 cases and 570 positive translated coefficients (sum 2*(2m+1) over m=2,...,16); the evenness tests check all odd coefficients. It also checks the large-degree base inequality. At t>=T_m, S(t^2)>0 and A(t)>0 imply A(t)>|Z(t)|, giving strict positivity of I. This proves the lemma and completes the conjecture.

## 4. Verification status and priority

All infinite quantifiers in the proof are handled analytically; the only finite exhaustive computations are the stated 30 exact polynomial tests and the single integer inequality at m=17. Run the linked checker with ordinary Python 3; its output must be PASS. An independent reviewer should particularly reconstruct (3)–(5), the nonnegative spectral-power expansion and diagonal slack, the low-frequency ODE comparison, and the endpoint polynomial and modulus identities. The earlier A7 partial theorem and Khandhawit scalar/Fejér setup are antecedents; the Riccati expansion and uniform cosine-transform lemma are the proposed new steps. No full-source or priority verdict is claimed by this candidate. The original source references are N. Nikolov and R. Rafailov, Geom. Dedicata 167 (2013), 69–89, and [arXiv:1108.4652](https://arxiv.org/abs/1108.4652). The current unrestricted question and dimension-607 frontier are recorded in Khandhawit, arXiv:2612.15239v1. Two nonauthor reviews and source/literature clearance are required before promotion; no internally verified count increment.
