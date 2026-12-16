# First marked correction, rare multiplicities, and the negative width–height covariance

Agent43, 2026-12-03. **New author-level companion; independent review and external priority pending.** Inputs: [Agent48 marked theorem](joint-dimensions-agent48.md), exact blob 66072d3a4cc759bb6d104ff9dd3a6f31499f6b9e; [joint LLT](joint-local-limit-agent48.md), blob 26e213154f7caff785817300bf0c6241c0f972b4; and [exact-spiral quadrature](reciprocal-saddle-truncation-agent43.md), blob 9dfa7715bc0f995a378048c1419e596c1c44ca13. The original leading asymptotic has already been counted; no additional original count here.

## Theorem

Let H,W be height and width of a uniformly random fixed L-convex polyomino of area n, and R,C its numbers of full-width rows and full-height columns. Write gamma=13 pi^2/24, t=sqrt(gamma/n), L=log(1/t), E=E_(m,l)={R>=m+1,C>=l+1}, for fixed nonnegative integers m,l. Set s=m+l and psi=Gamma'/Gamma, psi_1=psi'.

The first correction to the rare-event probability is

    Pr(E) = t^(2s) (m! l!)^2 / 2^s
            * [1-t{(m(m+1)+l(l+1))/2+(s^2+5s/2)/gamma}+O(t^2)].

The conditional covariance satisfies

    t^2 Cov(H,W | E)
      = t [1-(2L+2+log 2-2 psi(1+l))
              *(2L+2+log 2-2 psi(1+m))/(2 gamma)]
        + O(t^2 (1+L)^4).                                      (C)

In particular Cov(H,W | E) ~ -2 L^2/(gamma t), and the width-height correlation coefficient in the unconditioned case is asymptotic to -6 t L^2/(gamma pi^2). The covariance is eventually strictly negative in every fixed rare-event subclass.

More generally, put A=l+a, B=m+b, u=a+b, S=A+B, beta=3/2+2S, and define

    J(A,B)=2^(-A-B) Gamma(1+A)^2 Gamma(1+B)^2,
    j_A=-log 2+2 psi(1+A),  j_B=-log 2+2 psi(1+B),
    h1=beta+2u L-a j_A-b j_B,
    h2=-beta/2-2u-2u L+a j_A+b j_B
                       +a^2 psi_1(1+A)+b^2 psi_1(1+B),
    D(A,B)=-1/6-[(A-B)^2+A+B]/2,
    F(a,b)=D(A,B)-ml-am-bl
              +(-3/16-3h1/4-h2/2-h1^2/4)/gamma.

Uniformly on a sufficiently small fixed complex bidisc about (0,0),

    log E[exp(-a(tH-2L)-b(tW-2L)) | E]
      = log[J(l+a,m+b)/J(l,m)]
           + t [F(a,b)-F(0,0)] + O(t^2 (1+L)^4).             (M)

The logarithms are the branches obtained by continuity from (0,0); the error is analytic, so Cauchy differentiation yields the corresponding expansion of every fixed joint cumulant. All constants may depend on fixed m,l and the chosen bidisc. At a=b=0 the coefficient expansion used to obtain (M) has error O(t^2), without logarithmic loss.

## 1. Exact marked Bonferroni reduction

Use the notation of the pinned marked theorem. For |q|<1 let

    p_x=prod_(j>=1) (1-x q^j)^(-1),
    H(q,z)=prod_(i>=0) (1+q^(2i+1) z^2)/(1-q^i z)^2,
    G_x(q,z)=sum_(k>=0) g_k(q;x) z^k,  g_0=1,
    L(q;x,y)=1+x sum_(k>=1) (q y)^k g_k(q;x)/D_(k-1),
    D_k=prod_(j=1)^k (1-x q^j).

Here x marks height, y width; H(q,z) is a product, not the height variable. In terms of the enumerator recurrence g_k=f_(k-1)/D_k. Iterating the marked q-difference gives the positive representation

    G_x(q,z)-1 = sum_(j>=0) x^j H_j(q,z)
                  [w_j/(1-w_j)+x q w_j^2/(1-w_j)^2],
    w_j=q^j z,

with H_j the product over 0<=i<j. In particular

    (G_x-1)/H(q,z)
      = sum_(j>=0) x^j w_j [1-(1-xq)w_j] T_tau(w_j),
    T_tau(w)=prod_(k>=1)(1-q^k w)^2
                  / prod_(k>=0)(1+q^(2k+1)w^2),  q=e^(-tau).  (1)

Define the positive marked omitted-part terms

    Q_j=x^(j+1) p_x q^(j(j-1)/2)
                         (G_x(q,q^(j+1)y)-1)/(q)_j.

Marking distinct forbidden part sizes >=k in the unrestricted partitions p_x gives these terms: after removing one part of each marked size, the weight of j chosen distinct sizes is x^j q^(jk+j(j-1)/2)/(q)_j. Pointwise inclusion-exclusion on the finite set of forbidden sizes in each partition implies the coefficientwise inequalities

    0 <=_c (L-1)-(Q_0-Q_1) <=_c Q_2.                         (2)

The duplicate-deletion bijection from the pinned marked theorem gives the generating function for E,

    q^(ml) x^m y^l ( L(q;x q^l,y q^m)-1 ).                   (3)

The area and both dimension shifts in (3) are essential for the rare-event correction.

## 2. First-order uniform complex product expansions

Take tau=t-i theta, initially in a fixed sufficiently narrow sector about positive real tau, and bounded complex A,B in neighborhoods of fixed nonnegative integers with Re((1+A)tau), Re((1+B)tau)>=c t. Powers of tau use the branch near the positive ray. We shall use

    p_(q^A)/p_1 = tau^A Gamma(1+A)
                  [1-tau A(A+1)/4+O(t^2)],                 (4)
    H(q,q^(1+B))/H(q,q)
       = tau^(2B) Gamma(1+B)^2 2^(-B)
                  [1+tau B/2+O(t^2)].                      (5)

For clarity, (4) follows directly by differentiating the logarithm with respect to A. Its derivative is -tau sum_(j>=1)(e^((j+A)tau)-1)^(-1). At A=0 split 1/(e^z-1)=e^(-z)/z+h(z), with h(0)=1/2, integral_0^infty h=EulerGamma (subtract the exponential integral at a lower cutoff), and integrable derivatives on the sector rays. Euler–Maclaurin and sum e^(-j tau)/j=-log(1-e^(-tau)) give derivative log tau-EulerGamma-tau/4+O(t^2). For the difference from A=0 split instead 1/(e^z-1)=1/z+h0(z), h0(0)=-1/2, h0(infty)=0. The reciprocal difference sums to -psi(1+A)-EulerGamma. Taylor expansion of h0 at j tau, with integrable second derivative and tau sum h0'(j tau)=1/2+O(t), gives an additional A tau/2 before the outer minus sign. Thus the derivative is log tau+psi(1+A)-tau(2A+1)/4+O(t^2). Integrate from 0 to A. These estimates are uniform on the bounded mark sets: near zero the subtracted functions are analytic, and on the sector their derivatives have exponential or integrable algebraic tails. The complex-ray integrals are straightened by Cauchy's theorem. This also supplies an elementary justification without assuming a real-only q-Gamma asymptotic at complex q.

For (5), the squared denominator ratio is (4) squared with A=B. The logarithm of the odd-plus ratio has B derivative

    -2 tau sum_(j>=1) 1/(1+e^(2 tau(j+B+1/2)))
          = -log 2+tau(B+1)+O(t^2).

Indeed the integral of 1/(1+e^z) is log 2, the value at zero is 1/2, and the shifted Euler–Maclaurin first boundary term for indices j>=1 with shift B+1/2 is -(B+1)/2. Integration gives log plus ratio=-B log 2+tau(B^2/2+B)+O(t^2); combining with (4) yields (5).

## 3. First-order marked spiral tail

We prove uniformly in the same sector and mark sets that

    (G_(q^A)(q,q^(1+B))-1)/H(q,q^(1+B))
      = tau^A Gamma(1+A)/2^(1+A)
        *[1+tau{A(B+1)-A(A+1)/4}+O(t^2)].                 (6)

Apply Euler–Maclaurin to the exact function in (1), with j replaced by v>=0, w=e^(-tau(v+B+1)), x^v=e^(-A tau v). The complex disk argument in the pinned reciprocal-saddle proof applies to T_tau(w), i.e. its f_tau(w)/w^2. Here is the relevant detail for the marks. Fix a small disk radius d/t about v>=0 (e.g. d=1/16); |w|<=e^(2d)e^(-t v-Re((B+1)tau)). For v<=eta/t with eta a sufficiently large fixed constant, the phases of all factors with k<=eta/t are small after narrowing the sector. Their numerator gives a bound exp(-c |w|/t), their denominator is nonvanishing and has modulus >=1, and the remaining factors have total logarithmic modulus at most C e^(-eta)|w|/t. For v>=eta/t all |w| are tiny constants, so the entire product has logarithmic growth at most epsilon/t, where epsilon can be made arbitrarily small by increasing eta before narrowing the sector. The marks introduce a bounded factor on each disk, and the product x^v w has modulus O(exp(-c t v)) by Re((A+1)tau)>=c t. The polynomial bracket is bounded. Consequently the L1 norm of the b-th v derivative is <=(C/t) b!(t/d)^b exp(epsilon/t), while the derivatives at zero have the exponentially small bound C b!(t/d)^b exp(-c'/t). All derivatives vanish at infinity. Choose an even b comparable to d/t with b<=d/(2t). The Euler–Maclaurin remainder bound 2 zeta(b)/(2 pi)^b and the boundary estimates give an exponentially small difference between sum and integral (first choose epsilon sufficiently small).

The substitution from v to w gives the integral

    e^(A(B+1)tau) tau^(-1)
     * integral_0^(q^(B+1)) w^A [1-(1-q^(A+1))w] T_tau(w) dw.   (7)

The path is the spiral and w^A is its continuous branch. Straightening (7) is legitimate also for complex nonintegral A. If U(w) denotes the analytic bracket times T_tau(w), write U=sum u_k w^k, holomorphic for |w|<exp(t/2). Its primitive on the logarithmic cover is sum u_k w^(A+k+1)/(A+k+1). The series converges locally uniformly there, and tends to zero as v->infty on this spiral by Re((A+1)tau)>0. It also tends to zero on a straight ray since Re A>-1. At the endpoint the continuous logarithm is -(B+1)tau, near zero. Therefore we may first integrate radially w=tau y up to |w|=rho, a sufficiently small fixed rho, and then join to q^(B+1) by the straight segment in the narrow positive sector. The latter has |w| bounded below and gives exponential error by the early-factor bound above. This avoids assigning a discontinuous principal branch along the infinite spiral.

For radial w=tau y the product Taylor estimate in the reciprocal-saddle proof gives

    T_tau(tau y)=e^(-2y)[1+tau(y-y^2)+remainder],

with the remainder bounded in weighted L1 on 0<=y<=rho/|tau| by O(t^2) for the weight y^Re A (the pointwise bound is C t^2 times a fixed polynomial in y times exp(-c y) for the product after subtracting the first two terms). Extending the two polynomial integrals to infinity costs exponentially little. The bracket in (7) differs from 1 by O(t^2 y). The integral of y^A e^(-2y) is Gamma(1+A)/2^(1+A), and its normalized y-y^2 moment is -A(A+1)/4. The prefactor is tau^A[1+A(B+1)tau+O(t^2)]. This proves (6); exponential quadrature/endpoint errors are negligible relative to tau^A uniformly for bounded A.

## 4. Symmetric first marked amplitude and rigorous coefficient error

Put P=p_1 H(q,q). By (4)–(6), for x=q^A,y=q^B,

    Q_0/P = (1/2) tau^(2(A+B)) J(A,B)
            [1+tau{AB-A(A+1)/2+B/2}+O(t^2)].

The exact H shift ratio is H(q,qz)/H(q,z)=(1-z)^2/(1+qz^2). The tail ratio (6) at B+1 divided by (6) at B is 1+O(t). Thus Q_1/Q_0=tau(B+1)^2/2+O(t^2). In the difference Q_0-Q_1 the first correction becomes the symmetric -[(A-B)^2+A+B+1]/2. The modular eta formula for P, as in the pinned all-order proof, is

    P = lambda tau^(3/2) exp(gamma/tau)[1+tau/3+O(t^2)],
    lambda=1/[2(2 pi)^(3/2)].

Hence the full amplitude correction is exactly D(A,B) from the theorem. Transposition symmetry is recovered before coefficient extraction.

Now take x=e^(-at), y=e^(-bt) in (3), a,b in a small fixed complex bidisc. The effective complex marks in Q_j are A_tau=l+at/tau, B_tau=m+bt/tau. On |theta|<=t^(7/5) they lie in the bounded sets above. We justify extracting only Q_0-Q_1 rather than asserting a radial asymptotic for L. On |q|=r=e^(-t), the positive coefficient bounds (2) give domination of the coefficient error by Q_2 with the real marks |x|,|y| and the q shifts in (3). The real ratio Q_2/Q_0 is O(t^2), from (5),(6) with B replaced by B+2 and (q)_2~2t^2. For each positive Q_j the partition factor p_(x q^l) gives angular damping bounded by C exp(-c sum_(k>=1) r^k(1-cos(k theta))) when evaluated at the real marks and complex q. This follows by the first cosine term of its logarithm, removing at most finitely many initial factors; real mark weights are uniformly comparable to 1. The sum is bounded below by c min(theta^2/t^3,1/t). Consequently the absolute coefficient bound for the error is O(t^2) times the real natural saddle scale t^(3/2) r^(-n) P(r) t^(2(Re A+Re B)). In bounding Q_0,Q_1 on the minor arcs for complex a,b, the imaginary mark phase is O(t). The inequality 1-cos(v+w)>= (1-cos v)/2-O(w^2), summed against r^k, incurs only O(t). The same angular damping thus holds. The outer monomial in (3) changes these bounds by bounded factors. The discarded minor arcs are exponentially small relative to the natural scale, because |theta|>t^(7/5). This proves the required uniform coefficient error even for the complex marks used in Cauchy differentiation.

## 5. Area-conditioned saddle to first correction

Let Z_n(a,b) denote the coefficient in (3) at x=e^(-at), y=e^(-bt). Let z=tau/t-1=-i epsilon v, epsilon=sqrt(t/gamma), v=theta sqrt(gamma)/t^(3/2). Write A(z)=l+a/(1+z), B(z)=m+b/(1+z), S(z)=A(z)+B(z). Factor out the amplitude at z=0. The remaining leading amplitude is

    M(z)=(1+z)^(3/2+2S(z)) t^(2(S(z)-S(0)))
              J(A(z),B(z))/J(A(0),B(0)).

Its logarithm has linear and quadratic coefficients h1,h2 displayed in the theorem, by Taylor expansion of log(1+z), A(z),B(z) and log J. On a circle |z|=c/(1+L), M(z) is uniformly bounded (fixed small c). Thus its Taylor coefficients through degree three have bounds C(1+L)^j, with remainder O((1+L)^4 |z|^4) on the major arc. The exponent is

    gamma/tau+n tau = 2 gamma/t - v^2 - i epsilon v^3
                                      +epsilon^2 v^4+....

Taylor expansion of its residual exponential to degree three in epsilon has an O(epsilon^4) remainder times a fixed polynomial in |v|, uniformly on |v|<=sqrt(gamma)t^(-1/10): the residual is O(epsilon |v|^3)=o(1), and the geometric-series tail for the exponent has the same polynomial control. Odd terms integrate to zero over the symmetric interval. The quadratic coefficient in the product of exponent and M is

    v^4-v^6/2-h1 v^4-(h2+h1^2/2)v^2.

Using normalized e^(-v^2) moments 1/2, 3/4, 15/8 in degrees 2,4,6 gives -3/16-3h1/4-h2/2-h1^2/4. The O(t) amplitude factor from section 4 and the duplicate monomial is

    1+t[D(A,B)-ml-am-bl] + O(t |z|+t^2).

More precisely the O(t |z|) term is a bounded analytic linear term in z plus O(t |z|^2); the odd term vanishes against the leading Gaussian, and its products with linear terms are O(t^2 (1+L)). All integrated remainders are O(t^2 (1+L)^4) times the leading scale, since Gaussian polynomial moments are finite. The Gaussian tails are exponentially negligible. It follows that

    Z_n(a,b) = (lambda/(4 sqrt(pi gamma)))
                 exp(2 gamma/t) t^(3+2S) J(A,B)
               * [1+t F(a,b)+O(t^2(1+L)^4)].               (8)

At a=b=0 the leading amplitude M(z)=(1+z)^(3/2+2s) is independent of L, and the identical argument gives O(t^2). Uniformity in the complex bidisc and nonvanishing J ensure that the logarithm of the normalized bracket is analytic for sufficiently large n.

Dividing (8) by Z_n(0,0) for the same m,l and centering cancels the t^(2u) factor, proving (M). In particular the mixed derivative of D is +1; h1 and h2 are sums of single-coordinate functions plus a constant. Thus the mixed saddle derivative is solely -h1_a h1_b/(2 gamma), where h1_a=2+2L-j_l, h1_b=2+2L-j_m. This is (C). The leading variance is pi^2/(3t^2) for m=l=0, from the pinned marked theorem or (M), giving the stated correlation.

Finally divide (8) at a=b=0 by the unconditioned count. The leading probability ratio is t^(2s) J(l,m). In F(0,0), the contribution of D-ml relative to m=l=0 is -(m^2+l^2+s)/2. The Gaussian term with beta=3/2+2s is -3/16-beta/2-beta^2/4; its difference from beta=3/2 is -s^2-5s/2. This proves the first rare-event correction.

## 6. Exact diagnostic and limitations

The accompanying [integer recurrence diagnostic](../sims/marked_covariance_agent43.py) computes the exact counts and mixed first moments through area 2500 for four fixed subclasses, with O(n^2) arithmetic operations and O(n) arrays. It passes the first ten OEIS counts and the symmetric subclasses' exact transposition check. For n=2500, unconditioned covariance is approximately -184.07442816, while the full first-order prediction is -180.43550574. For (m,l)=(1,0),(1,1),(2,1) the exact covariances are -146.20493031,-115.33571673,-100.64083512; predictions -140.00429780,-107.66315868,-91.49258912. These finite computations are diagnostics, not the proof. The result strengthens asymptotic independence by giving the first nonzero interaction and its explicit logarithmic structure. It does not yet assert a first correction to the joint lattice LLT in summed absolute error, nor an optimal total-variation independence rate.
