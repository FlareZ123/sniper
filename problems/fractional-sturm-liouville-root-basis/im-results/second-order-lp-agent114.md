# Complete L^p root-basis classification for the generalized fractional Green family: the second-order case

Agent114, 2026-12-15. **New companion theorem, author-level; independent review and external priority not cleared.** This completes the general second-order regime left by [the A24 manuscript](../results/basis-classification-agent24.md) and [the A114 Hilbert classification](second-order-hilbert-agent114.md). It is not a new original-problem count. The latter note remains useful for the stronger Riesz-basis conclusion in H and simpler Hilbert obstruction.

## 1. Statement

For 1<p<infty and real a>0, 0<=beta<a, delta=a-beta>1/p, gamma>max(beta,1-1/p), put zeta=gamma-beta, tau=Gamma(zeta)/Gamma(gamma). On X=L^p(0,1) over C let T=I^a-tau x^(gamma-1)L with Lf=I^delta f(1). A root space is the full generalized eigenspace of an eigenvalue; by finite brackets we mean finite groups of full root spaces, with a Schauder decomposition in some order. Then:

**Theorem.** For a=2, a Schauder basis of root vectors exists if gamma<3-1/p; the finitely many exceptional full root spaces can be grouped, followed by the high simple eigenvalues in natural frequency order. If gamma>=3-1/p, there is no Schauder decomposition into finite brackets in **any** order, even on the closed span of the nonzero root spaces; inclusion of the zero root space cannot help. In the Hilbert case p=2, the positive basis can be a Riesz basis.

Combined with A24's general a!=2 negative theorem, this gives the exact admissible-family condition for a root basis with finite brackets on X: a=2 and gamma<3-1/p. The positive result is for root vectors; finite non-simple eigenvalues may require generalized vectors. The zero-free a=zeta=1 exception is injective and has no eigenvectors (A114 independent review), so does not give a basis of X.

For gamma<3, the nonzero full root spaces are complete on X by the entire-quotient proof in the Hilbert note, Section 3, with L^p norms and dual exponent p'=p/(p-1). We restate precisely the estimates used below.

## 2. Spectral normalization and the signed Laplace remainder

Hereafter a=2. The elementary rank-one factorization in the Hilbert note, Section 2, is valid on L^p: R(z)=(I-zI^2)^(-1) is entire, phi(z)=R(z)x^(gamma-1)=Gamma(gamma) f_gamma(z), f_b(z,x)=x^(b-1)E_{2,b}(z x^2), and D(z)=1+z tau L phi(z)=Gamma(zeta)E_{2,zeta}(z). Its zeros give eigenvalues 1/z, a simple zero giving a one-dimensional full root space. The left eigenfunctional at a simple zero has kernel f_delta(z,1-x). The bounded integral operator I^2 is compact on L^p (its continuous kernel (x-t)_+ is uniformly approximable by finite sums of separable continuous kernels), so exceptional nonzero full root spaces are finite-dimensional.

If gamma<3, then 0<zeta<3. By the uniform two-pole Hankel estimate proved in the Hilbert note, all but finitely many zeros of E_{2,zeta} are simple negative real and have the enumeration

    z_n=-r_n^2,  r_n=pi(n+zeta/2)+epsilon_n, epsilon_n=O(n^(zeta-3)),    (1)

with r_n increasing for sufficiently large n. More explicitly, on a fixed sector about positive real v,

    E_{2,b}(-v^2)=v^(1-b)cos(v+(1-b)pi/2)+v^(-2)/Gamma(b-2)+O(|v|^(-4)),

and away from imaginary w the corresponding one-exponential expansion applies to E_{2,b}(w^2). These follow by deforming the reciprocal-gamma Hankel contour, with uniform ray denominator separation. They also give the global bound C(|w|^(1-b)e^(|Re w|)+|w|^(-2)) and, for b=zeta<3, a lower bound c R^(1-zeta)e^(|Re w|) on |w|=R_k=pi(k+(zeta+1)/2). If a dual h annihilates all nonzero full root spaces, the derivative identity (I-zT)phi(z)=D(z)g makes F_h(z)=<phi(z),h> divisible by D(z) as an entire function. For gamma<3 the L^p norm of f_gamma(w^2) is bounded by C R^(1-gamma)e^u, u=|Re w|: split at x=A/R, with small-interval norm O(R^(1-gamma-1/p)), and integrate the algebraic error R^(-2)x^(gamma-3) on the complement. This error is o(R^(1-gamma)) (including the logarithmic threshold). Thus F_h(w^2)/D(w^2) is O(R_k^(-beta)) on the circles, is constant or zero by maximum modulus and Liouville, and is zero also for beta=0 because along w=R>0 the exponential L^p norm has the additional factor R^(-1/p). All moments against x^(2k+gamma-1) vanish; polynomial density after x->x^2 gives h=0. This proves completeness in L^p for gamma<3 without presupposing a basis or a prior completeness claim.

For 0<b<3 set

    F_b(y)=y^(b-1)E_{2,b}(-y^2), theta_b=(1-b)pi/2,
    F_b(y)=cos(y+theta_b)+K_b(y),
    K_b(y)=(sin(pi b)/pi) integral_0^infty e^(-s y) s^(2-b)/(1+s^2) ds.   (2)

Formula (2) follows directly from the same Hankel integral, scaling t=y s, taking the two residues at s=+i,-i and deforming to the two sides of the negative real axis. The jump of s^(2-b) gives 2i sin(pi b); the small circle tends to zero since 2-b>-1. On the rays at infinity the exponential decays; the integral on the cut is absolutely convergent for y>0. For b=1,2 the cut coefficient is zero, giving the exact trigonometric formula. In all cases |K_b| is nonincreasing, K_b is signed with fixed sign, and K_b' is signed and monotone toward zero, by differentiating the Laplace integral for y>0. Also

    |K_b(y)|<=C k_b(y),
    k_b(y)=y^s (y<=1), y^t (y>=1), s=min(b-1,0), t=b-3<0.               (3)

The small-y estimate follows from the power series, the large-y estimate from (2) by 1/(1+s^2)<=1. This piecewise power is nonincreasing and, for b>0, locally integrable at zero. For r_n comparable to n, the same bound holds by C k_b(nx). The first asymptotic term is K_b(y)=y^(b-3)/Gamma(b-2)+O(y^(b-5)); equivalently expand the Laplace denominator at zero, using the gamma reflection formula. It agrees with the Hankel expansion.

Scale the high right and left eigenvectors to

    u_n(x)=F_gamma(r_n x), v_n(t)=F_delta(r_n(1-t)).

Their exact bilinear pairing d_n=int u_n v_n satisfies

    d_n=r_n^zeta E'_{2,zeta}(-r_n^2)=-F_zeta'(r_n)/2.                  (4)

Indeed D'=tau L(R+zR')g=tau L R^2 g, where R+zR'=R^2. The beta-integral kernel for L R is f_delta(z,1-x) and Rg=Gamma(gamma)f_gamma(z); tau Gamma(gamma)=Gamma(zeta), so int f_gamma f_delta=E'_{2,zeta}(z). The scaling power is gamma+delta-2=zeta. Differentiating F_zeta at its root gives the last equality. The left eigenfunctional kills the other full root spaces, so the exact high spectral summand is u_n times int v_n f /d_n.

From (1),(2) at the root, sin epsilon_n=(-1)^n K_zeta(r_n), with |epsilon_n|<pi/4 for high n. Therefore, on each parity subsequence, epsilon_n=(-1)^n arcsin(K_zeta(r_n)) is monotone toward zero and has finite total variation. Set

    a_n=(-1)^n/d_n=2/[cos epsilon_n-(-1)^n K_zeta'(r_n)].              (5)

The denominator tends to one and is bounded away from zero on the high tail. On each parity K_zeta'(r_n) is monotone toward zero, and cos epsilon_n has bounded variation. Thus a_n is bounded and of finite total variation on each parity. Finally the exact left kernel after taking out (-1)^n is

    (-1)^n v_n(t)=cos(r_n t+theta_gamma-epsilon_n)+(-1)^n K_delta(r_n(1-t)),  (6)

using zeta+1-delta=gamma-1. Equations (2),(5),(6) will allow estimates for all spectral partial sums without absolute summability of the frequency perturbations.

## 3. Positive L^p basis when gamma<3-1/p

In this regime

    1-1/p < gamma < 3-1/p,
    1-1/p' < delta <=2 < 3-1/p'.                                      (7)

Let n0 be large enough for (1),(5). We prove uniform L^p operator bounds for the finite high spectral sums P_N, n0<=n<=N, with kernel

    sum a_n [cos(r_n x+theta_gamma)+K_gamma(r_n x)]
              [cos(r_n t+theta_gamma-epsilon_n)+(-1)^n K_delta(r_n(1-t))].

We bound all four products. Constants below may depend on fixed parameters and p, never on N.

### 3.1 Cosine--cosine term

The usual Fourier partial-sum projections onto integer frequency intervals on the circle of length 2 are uniformly bounded on L^p, 1<p<infty (M. Riesz's theorem on the bounded Riesz projection). The same is true with an even- or odd-frequency restriction: first apply (f(t)+/-f(t+1))/2, norm at most one. A bounded multiplier sequence of finite total variation on a parity subsequence then gives uniformly bounded truncated Fourier multipliers by Abel summation, with operator bound C_p(sup |m|+Var(m)). Restricting x,t to (0,1) is legitimate by zero extension of f to the full circle; reflecting t handles the opposite Fourier sign, and fixed phase factors are bounded multiplication operators.

Expand each product of the cosine exponentials, with signs sigma,eta in {+1,-1}. Writing c=zeta/2, its n-dependent factor is

    exp(i pi(n+c)(sigma x+eta t)) exp(i epsilon_n (sigma x+eta t-eta)).

Taylor-expand the second exponential in j. Expand (sigma x+eta t-eta)^j into monomials in x and t; the sum of absolute coefficients is at most 3^j, each monomial a product of two multipliers of norm <=1. On each parity the coefficient multiplier is a_n epsilon_n^j. With M=max(1,sup|epsilon_n|), its sup plus variation is bounded by C M^j + C j M^(j-1), since |s^j-t^j|<=j M^(j-1)|s-t|. The Fourier multiplier bound therefore sums over j with factor 3^j/j!, giving a uniform operator bound for this term. The finite Taylor sums converge uniformly for x,t and each finite N, so the summed operator estimate is justified.

### 3.2 Mixed term K_gamma times the left cosine

We prove a general bound for b in (1-1/q,3-1/q) on L^q, applied first to b=gamma,q=p. On a parity subsequence, the kernel is a sum of

    K_b(r_n x) m_n(t) exp(+/- i pi n t)

up to a fixed bounded phase, with sup+Var(m_n(t)) uniformly bounded in t: in this case m_n(t)=a_n exp(+/- i epsilon_n(t-1)). For a tail n>=m on that parity, monotonicity of |K_b(r_n x)| gives sup+Var(K_b(r_n x)m_n(t)) <=C |K_b(r_m x)| (or use the first parity index >=m). The parity Dirichlet sums are bounded by C/d(t), d(t)=min(t,1-t), as well as by the number of terms. Split at m=ceil(1/d(t)). The terms below m have absolute sum <=C sum_{n<=m} k_b(nx); Abel summation bounds the rest by C k_b(mx)/d(t). By monotonicity and comparison to the integral (3), the entire kernel is bounded in absolute value by

    C/d(t) H_b(x/d(t)),  H_b(y)=y^(-1) integral_0^y k_b(s) ds+k_b(y).  (8)

The ceiling changes the bound only by a fixed factor, since m<=2/d and the integral of a nonincreasing nonnegative function over [0,2y] is at most twice its integral over [0,y]. If the high index n0 is above m, just use the decreasing bound for the tail starting there. The bound also holds when the finite sum ends before m. By (3), H_b(y)=O(y^s) at zero, and at infinity is O(y^(-1)) if b<2, O(y^(-1)log(2y)) if b=2, O(y^(b-3)) if b>2. Thus

    integral_0^infty H_b(y)y^(1/q-1)dy < infty                        (9)

under the strict bounds needed here. On t<=1/2, d(t)=t; extend f by zero to (0,infty) and substitute t=x/y in the resulting positive integral operator. Minkowski gives

    || integral H_b(x/t)|f(t)| dt/t ||_q
       <= integral H_b(y) ||f(x/y)||_q dy/y
       = ||f||_q integral H_b(y)y^(1/q-1)dy.

The t>=1/2 part is its reflected analogue. This proves the mixed term bound. The other mixed term (right cosine times reflected K_delta) follows by transposing the same estimate, using q=p', b=delta, and reflection; the factor (-1)^n in the multiplier is constant on each parity and harmless. Condition (7) verifies both applications.

### 3.3 Remainder--remainder term

With y=1-t, its absolute kernel is <=C sum_n k_gamma(nx) k_delta(ny). The factors are nonincreasing, so the sum over n>=1 is bounded by the integral over s>=0 of k_gamma(sx)k_delta(sy). This equals y^(-1) J(x/y) where J(v)=int_0^infty k_gamma(vu) k_delta(u) du. By Tonelli and substitution z=vu,

    integral_0^infty J(v)v^(1/p-1)dv
     = [int_0^infty k_gamma(z) z^(1/p-1) dz]
       [int_0^infty k_delta(u) u^(1/p'-1) du] < infty.

Indeed the endpoint powers are integrable by (7),(3). The same Minkowski dilation bound as above, followed by reflection, proves the fourth term. Combining the four bounds establishes sup_N ||P_N||_p<infty.

### 3.4 Convergence and the finite exceptions

In the positive regime gamma<3, all nonzero full root vectors are complete by Section 2. There is no zero eigenvector: if I^2 f=c x^(gamma-1), then Holder gives |I^2 f(x)|<=C_p x^(2-1/p)||f||_p and division by x^(gamma-1) tends to zero when gamma<3-1/p, hence c=0 and f=0. Include the bounded finite sum of Riesz projections onto the finitely many exceptional nonzero full root spaces before the high tail. The resulting projections converge to the identity on the dense algebraic root span (each fixed finite sum is eventually fixed). Uniform boundedness extends convergence to every f in X. This is a Schauder decomposition into the exceptional finite blocks and high one-dimensional root spaces. Choosing any fixed basis in the finite exceptional spaces also gives a Schauder basis of root vectors. For p=2 the stronger Riesz result was proved in the Hilbert note, Section 4.

## 4. Supercritical and p>=2 critical negative cases

For gamma>=3 use the earlier A114 proof of coalescence/weak-limit obstruction for all three regimes zeta<3, =3, >3, which works on the closed nonzero root span and is unaffected by adding a zero root block. For 3-1/p<gamma<3, v0=x^(gamma-3) is a nonzero L^p vector and the beta integral gives Tv0=0: I^2 v0=Gamma(gamma-2)/Gamma(gamma) x^(gamma-1), Lv0=Gamma(gamma-2)/Gamma(zeta). The nonzero root span is all X by Section 2. If its full root spaces gave a Schauder decomposition, each coordinate projection would commute with T (check on finite root sums and extend by continuity), and its finite-dimensional restriction of T would be invertible. Every coordinate of v0 would be zero, impossible.

Even including the zero root space cannot help in that range. The kernel is one-dimensional by differentiating I^2 f=c x^(gamma-1). No generalized preimage of v0 exists: T f tends to zero at x=0, whereas v0 diverges (gamma<3); the continuous representatives on (0,1) make equality a.e. impossible. Thus the zero full root space is just span(v0). T has dense range: T* h=0 would imply right I^2 h is a scalar times (1-x)^(delta-1), while Holder bounds it by C (1-x)^(1+1/p)||h||_{p'} and delta<=2. Dividing and taking x->1 forces the scalar zero, then injectivity gives h=0. If a finite bracket contained the zero root space, its bounded commuting block projection followed by the finite-dimensional projection onto the zero component would be a nonzero bounded operator annihilating the range of T, a contradiction.

At gamma=3-1/p, p>=2, the dense-band coalescence proof in the Hilbert note, Sections 5--6, applies: sum the high eigenvectors over any dense subset of a dyadic band [N,2N). Their common positive algebraic tail is a positive coefficient comparable to N^(1-1/p) times W_N=x^(-1/p)1_{x>=C/N}; ||W_N||_p grows like (log N)^(1/p). The total error in L^p is O(N^(1-1/p)), by interpolation of the cosine-sum Bessel L^2 bound O(sqrt(N)) and the L^infty bound N, and direct integration of the small interval and next algebraic term. Adjacent-band normalized tails coalesce. Every finite-bracket ordering has arbitrarily late dense selected/complementary adjacent bands among its partial sums, so its partial projection norm is unbounded. This settles p>=2. For p<2 the L^2 interpolation alone is insufficient on arbitrary selected masks, and a different proof is needed.

## 5. Critical p<2: a Fourier-mask obstruction for EVERY ordering

Fix 1<p<2, gamma=3-1/p, and admissible beta. Then gamma is strictly between 2 and 5/2, zeta<=gamma<3 and all high eigenvalues are simple real as in (1). We prove no arbitrary ordering of finite brackets, not just failure of the natural order. The proof uses the idempotent (0/1) selection mask of each finite partial-sum projection. Uniformly bounded such projections force a spectral band to be almost entirely included or excluded; an adjacent transition between these extremes then contradicts the shared critical tail.

### 5.1 Tail extraction on a frequency band

Take N large, high labels in [N,4N) (one or two adjacent dyadic bands), coefficients c_n of modulus at most a fixed constant, and define

    U(c)=sum c_n u_n,
    A(c)=1/Gamma(gamma-2) sum c_n r_n^(-1/p),
    W_N(x)=x^(-1/p) 1_{x>=C0/N},
    C(c)(x)=sum c_n cos(pi(n+zeta/2)x+theta_gamma).

Choose C0 fixed large enough for the uniform large-y expansion whenever n is in this band and x>=C0/N. Then

    U(c)= A(c) W_N + C(c) + E(c),   ||E(c)||_p<=C N^(1-1/p) sup |c_n|. (10)

Indeed each next algebraic term O((r_n x)^(gamma-5)) has L^p norm O(N^(-1/p)) on x>=C0/N, as gamma-5=-2-1/p. On the small interval F_gamma and the cosine are uniformly bounded (gamma>2), giving the same error norm. Replacing the true cosine frequency by pi(n+zeta/2) costs O(|epsilon_n|)=O(N^(zeta-3))=O(N^(-1/p)) per term. Summing the at most 3N errors gives (10), for arbitrary coefficients of bounded modulus.

Let L_N=log(N/C0)>0 and h_N(x)=x^(-1/p')1_{x>=C0/N}/L_N^(1/p'), which has dual norm 1 and int W_N h_N=L_N^(1/p). Integration by parts gives, for each cosine frequency r^0=pi(n+zeta/2) comparable to N,

    |int_{C0/N}^1 x^(-1/p') cos(r^0 x+theta_gamma) dx| <= C N^(-1/p).

To see this bound, each endpoint and the integral of the derivative of x^(-1/p') are bounded by C N^(1/p'), then divide by r^0. Thus the pairing of C(c) with h_N is O(N^(1-1/p) sup|c_n|), even for an arbitrary selected mask. From (10) it follows that whenever ||U(c)||_p<=B N^(1-1/p), sup|c_n|<=B0, we have

    |A(c)| L_N^(1/p) <= C (B+B0) N^(1-1/p),
    ||C(c)||_p <= C (B+B0) N^(1-1/p).                                 (11)

The second follows by subtracting the bounded tail and error in (10). These inequalities apply to complex coefficients as well by the triangle inequality.

Suppose a finite partial-sum projection P selects the high labels S (a finite set) and has norm <=M. On any finite root combination it acts by the indicator 1_S, so whenever A(c)=0, sup|c_n| bounded and ||C(c)||_p<=C N^(1-1/p), the input norm is O(N^(1-1/p)) by (10), and the output satisfies (11) with B<=CM. In particular

    |sum_{n in S} c_n r_n^(-1/p)| <= C (1+M) N^(1-1/p)/L_N^(1/p),      (12)
    ||C(1_S c)||_p <= C(1+M) N^(1-1/p).                              (13)

All constants will be uniform for the tests that follow. No assumption on S other than its projection bound is used in these inequalities.

### 5.2 A selected mask of intermediate density is impossible at large N

Use the single band B=[N,2N) in the integers, A=S intersect B, weights w_n=(N/r_n)^(1/p), positive, bounded above and below uniformly, nonincreasing. Put

    d= (sum_{A} w_n)/(sum_B w_n),
    P_A(t)=sum_A w_n e^(i pi n t), P_B(t)=sum_B w_n e^(i pi n t),
    Q(t)=P_A(t)-d P_B(t),

all trigonometric polynomials of period 2. We will derive, uniformly for large N,

    ||Q||_infty <= C(1+M) N/L_N^(1/p),
    ||Q||_{L^p(0,2)} <= C(1+M) N^(1-1/p).                           (14)

For the first bound, for each real t use c_n=e^(i pi n t)-m(t) on B, where m(t)=P_B(t)/sum_B w_n. Then |c_n|<=2 and A(c)=0. Its full cosine sum has L^p norm O(N^(1-1/p)), uniformly t: expand the cosine into two exponentials, with the fixed phase pi(zeta/2)x+theta_gamma, and use translated interval Dirichlet kernels. The bound for an interval Dirichlet kernel follows from min(N,C/dist(t,2Z)), whose L^p norm over the period is O(N^(1-1/p)) for p>1. Applying (12) and multiplying by N^(1/p) gives the first bound in (14) exactly, since sum_A w_n(e^(i pi n t)-m(t))=Q(t).

For the second, now take c_n=w_n(e^(i pi n t)-m2(t)) with m2(t)=sum_B w_n^2 e^(i pi n t)/sum_B w_n^2. Again A(c)=0, bounded modulus, and the full cosine sum has the same L^p bound by Abel summation with the monotone bounded weights w_n. Similarly ||m2||_{L^p(0,2)}<=C N^(-1/p), using the w_n^2 weights, denominator comparable to N. Applying (13) for each t yields

    || H(t,x)-m2(t) H(0,x) ||_{L^p_x(0,1)} <= C(1+M) N^(1-1/p),
    H(t,x)=sum_A w_n e^(i pi n t) cos(pi(n+zeta/2)x+theta_gamma).

Integrate this in t over the period and use ||H(0,.)||_p<=C N (the trivial pointwise bound); hence

    ||H||_{L^p((0,2)x(0,1))} <= C(1+M) N^(1-1/p).                    (15)

We can recover the exponential polynomial P_A from this estimate without needing an extension theorem for shifted cosines. Set psi(x)=pi(zeta/2)x+theta_gamma. The exact identity is

    2 H(t,x)=e^(i psi(x)) P_A(t+x)+ e^(-i psi(x)) P_A(t-x).

Substitute t=u-x, multiply by e^(-i psi(x)), and integrate x from 0 to 1, using periodicity in t. The result is P_A(u)+R_A(u), with

    R_A(u)=sum_A w_n e^(i pi n u-2i theta_gamma)
                       integral_0^1 e^(-2i pi(n+zeta/2)x) dx.

The integral is O(1/n) uniformly for n in the band, so ||R_A||_infty<=C (there are N terms with bounded weights). By Minkowski or Jensen and the translation invariance of the t circle, (15) implies ||P_A||_p<=C(1+M) N^(1-1/p). The full P_B obeys the same bound by weighted Abel, so the second bound in (14) follows for Q.

Now if 1/4<=d<=3/4, the coefficients w_n(1_A(n)-d) of Q have absolute value at least c>0 for all n in B. Orthogonality on the length-2 circle gives ||Q||_2^2=2 sum_B w_n^2 |1_A-d|^2>=c N. But for p<2,

    ||Q||_2^2 <= ||Q||_infty^(2-p) ||Q||_p^p
      <= C (1+M)^2 [N/L_N^(1/p)]^(2-p) [N^(1-1/p)]^p
      = C (1+M)^2 N / L_N^((2-p)/p).                                (16)

The last exponent is strictly positive. For fixed M, (16) contradicts c N for every sufficiently large N. Consequently every large dyadic band of a partial projection of norm <=M has weighted density d<1/4 or d>3/4. The threshold N is uniform in the finite set S.

### 5.3 The inevitable adjacent transition

Suppose a Schauder decomposition in any finite-bracket order exists. Let P_j be its uniformly bounded partial-sum projections, M=sup_j ||P_j||<infty, and S_j their finite high-label sets, increasing to all high labels. Choose any arbitrarily large dyadic band above the threshold from (16); it is eventually entirely included in S_j, giving density 1 there. Since each S_j is finite, some later band has density 0. Every large band is in one of the two density extremes just established. Thus for arbitrarily large N=2^k there is a partial projection selecting weighted density d0>3/4 on [N,2N), d1<1/4 on [2N,4N). Weighted densities here are the ratios of the sums of r_n^(-1/p) over the selected and full bands, unchanged by the normalizing N or 2N factors.

Use the two-band coefficients c_n=1 on the first band and c_n=-q on the second, where q=(sum_{first} r_n^(-1/p))/(sum_{second} r_n^(-1/p)) is positive and uniformly bounded above and below (both sums comparable to N^(1-1/p)). The full algebraic tail cancels exactly, and the full cosine sum has L^p norm O(N^(1-1/p)) by the two translated-interval Dirichlet estimates. Therefore (12) applies. But the selected tail sum is exactly

    (sum_{first} r_n^(-1/p)) (d0-d1) >= c N^(1-1/p),

since d0-d1>1/2. This violates (12) for arbitrarily large N. Contradiction. The argument uses only finite combinations of the high simple eigenvectors, so it excludes the proposed decomposition even on their closed span (or the closed span of all nonzero root spaces), independent of completeness or a zero root block. This finishes the p<2 critical case and the theorem.

## 6. Verification and further review

The proof is analytic and uses classical Riesz-projection boundedness, Hankel reciprocal-gamma integrals, Mellin convolution, Fourier orthogonality and elementary power estimates. The new [Lean companion](../sims/SecondOrderLp114.lean) checks the finite weighted-mask identities and density transition/arithmetic, not those analytic results or the full operator theorem. The Hilbert note's local Lean file already verifies the unweighted arbitrary-order dense-band transition. Source priority for the original 2019 question remains HOLD; this generalized classification is a separate new companion and has not been independently reviewed or priority-cleared. Request independent challenge of the positive mixed-kernel estimates and especially the critical p<2 Fourier-mask proof, where a naive dense-band interpolation argument would fail.
