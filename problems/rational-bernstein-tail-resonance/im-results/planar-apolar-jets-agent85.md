# Sharp planar homogeneous collision-jet Bernstein bound from apolar length

**Status.** New author-level partial theorem for the arbitrary-center, fixed-width frontier of Nielsen P5.3.1(b). It proves the conjectured exponent for *all homogeneous polynomial collision jets* in dimension two and p=2, with no restriction on the directions, multiplicities or conditioning of their apolar roots. It does not assert the same bound for inhomogeneous jets or arbitrary finite translates. Independent mathematical review and scoped external priority remain pending; no original-problem count change.

## 1. Statement

Let N>1, Phi(x)=(1+|x|^2)^(-N) on R^2, s>0, 1/tau=1/2+s/2. Let P be a nonzero complex homogeneous polynomial of degree L in two variables, and put

    F = P(-i partial_x) Phi,
    A(P) = dim_C span {partial^alpha P : alpha in N_0^2}.

Then

    ||F||_{B^s_{tau,tau}} <= C(N,s) A(P)^(3s/4) ||F||_2.       (1)

Here the norm is the critical homogeneous annular Littlewood-Paley norm; the proof works for arbitrary smooth annular dyadic multipliers and all tau>0. If F is an L2 limit of sums of at most n fixed-width translates (with arbitrary complex coefficients and centers), then A(P)<=n. In particular (1) gives the conjectured n^(3s/4) bound for every homogeneous planar collision jet obtainable with n translates. The exponent is sharp already for limits of real equally spaced small-circle stencils of 2L+1 points. Translations and common dilations preserve the critical quotient.

The main new ingredient is a weighted finite-recurrence estimate, independent of coefficient and root separation. The roots are complex, their moduli may range from zero to infinity, and all multiplicities are admitted. It replaces a potentially ill-conditioned sum-of-beams decomposition by an estimate on the whole angular coefficient sequence.

## 2. Rank of the limit and binary apolar algebra

Write W(r)=hat Phi(xi) for r=|xi|, using the Fourier convention exp(-i x.xi). W is positive on r>0. For a finite translate sum F_e, hat F_e/W is an exponential sum E_e(xi)=sum_i a_i exp(-i b_i.xi) with at most n terms. If F_e -> F in L2, then E_e -> P in L2 on every compact annulus away from zero. Choose open bounded boxes U,V with U+V inside one such annulus. The kernel E_e(u+v) on U x V has rank at most n as an integral operator L2(V) -> L2(U). Indeed each exponential separates into an outer product. Moreover

    int_U int_V |E_e(u+v)-P(u+v)|^2 dv du
      <= min(|U|,|V|) int_{U+V}|E_e(w)-P(w)|^2 dw -> 0.

Rank at most n is closed in Hilbert-Schmidt norm (and operator norm), so P(u+v) has rank at most n. Taylor expansion in v expresses this polynomial kernel as sum_alpha (partial^alpha P)(u) v^alpha/alpha!. The monomials in v are linearly independent on V, and independent polynomial functions in u remain independent on U. Consequently its rank is precisely A(P). This proves the claimed rank constraint without distributional convergence of the signed atom measures, and without any assumption of uniformly bounded coefficients.

Use the invertible complex linear coordinates z=xi_1+i xi_2, w=xi_1-i xi_2. Write

    P(z,w) = sum_{j=0}^L B_j d_j z^j w^(L-j),   B_j=binom(L,j), c_j=B_j d_j.

On the real frequency plane, P(r,theta)=r^L sum_j c_j exp(i(2j-L)theta). The derivative-space dimension is invariant under this coordinate change. Let r0 be the least degree of a nonzero homogeneous constant-coefficient annihilator Q(partial_z,partial_w) of P (write r0=r below, reserving rho for spatial or frequency radius). Then

    1 <= r <= floor((L+2)/2),
    A(P) = r(L+2-r) >= r(L+1)/2.                         (2)

For clarity, these classical binary-apolar facts follow directly from the Hilbert function. Let I_k be the degree-k homogeneous annihilator space and H_k=k+1-dim I_k. The catalecticant is the map from order-k differential operators to degree-(L-k) derivatives. The nondegenerate pairing of degree-(L-k) forms with order-(L-k) operators shows that H_k=H_(L-k) (the two resulting matrices are transposes). Dimension gives a kernel when k>(L/2), hence the upper bound on r. For k<r, H_k=k+1. If I_k is nonzero, dim I_(k+1)>=dim I_k+1: multiplication by z and w (here the corresponding formal differential variables) preserves the ideal, and for a nonzero finite-dimensional homogeneous polynomial subspace W, zW and wW cannot be equal. To see the latter, choose a polynomial in W with the least power of z dividing it; w times that polynomial has strictly less z-divisibility than every element of zW. Hence H_k is nonincreasing from r onward, and H_r<=r. Symmetry and H_(L-r+1)=r force H_k=r for r-1<=k<=L-r+1, with the symmetric triangular ends. Summing gives (2). The L=0 case is immediate with r=1. This is equivalent to the classical complete-intersection description of a binary apolar ideal, but no classification theorem is needed here.

Write Q=sum_{k=0}^r q_k partial_z^k partial_w^(r-k). Since B_j d_j is binomial-normalized, QP=0 gives

    sum_{k=0}^r q_k d_(j+k)=0,    0<=j<=L-r.             (3)

Indeed the common coefficient of z^j w^(L-r-j) is L!/[j!(L-r-j)!]. Factor q(X)=sum q_k X^k=X^a q0(X), with deg q0=r-a-b, q0(0)!=0, and b>=0 counting the missing top powers. On the index interval [a,L-b], (3) is the order-r0 recurrence q0(T)d=0 with nonzero constant and leading coefficients, where (Td)_j=d_(j+1). If r0=0, d vanishes on [a,L-b]. If r0>0, the restriction has a two-sided extension satisfying the recurrence on Z, obtained recursively forwards and backwards from the first r0 entries. For all positive integers q, this extension also satisfies prod_{lambda}(T^q-lambda^q)d=0, with multiplicities, since q0(X) divides prod_lambda(X^q-lambda^q). Thus there is no simple-root or separation hypothesis.

## 3. Weighted recurrence concentration (log-free)

**Lemma.** Let B_j, c_j, d_j and (3) be as above. Put

    ell=ceil(sqrt(r(L+1))),
    J={0,L} union {L |lambda|/(1+|lambda|) : q0(lambda)=0}.

For every fixed integer k>=0,

    sum_{j=0}^L (1+dist(j,J)/ell)^(2k) |c_j|^2
      <= C_k sum_{j=0}^L |c_j|^2.                       (4)

The constants are independent of r,L,Q, all root multiplicities and all coefficients. If r0=0, the result follows since c is supported within r of the endpoints, and r<=ell. Otherwise use consecutive integer blocks of length ell (the final block may be shorter); choose an integer center j_* within each block. Let D=dist(j_*,J), m=min(j_*,L-j_*). Near blocks D<=C0 ell have bounded weight, for a sufficiently large absolute C0 chosen below. For a far block, D>C0 ell, so m>=D and the enlarged integer interval I=[j_*-3ell,j_*+3ell] is inside [a,L-b]; here a,b<=r<=ell. The block lies within ell of j_*.

Set t=j_*/(L-j_*), and introduce the tilted sequence

    u_j=B_(j_*) t^(-(j-j_*)) d_j.

The binomial adjacent ratio B_(j+1)/B_j=(L-j)/(j+1), summed over the enlarged interval, gives

    exp(-C ell^2/m)|c_j| <= |u_j| <= exp(C ell^2/m)|c_j|,  j in I.    (5)

Explicitly the logarithm of each adjacent ratio differs from -log t by at most C(|j-j_*|+1)/m; all arguments of logs are positive and comparable to their center values because m>C0 ell. Sum these errors, including the backward ratios. The recurrence for u has roots mu=lambda/t. For the peak position j_lambda=L|lambda|/(1+|lambda|), the function g(x)=log(x/(L-x)) satisfies g'(x)=1/x+1/(L-x). Integrating it along the first D/2 of the interval from j_* toward j_lambda gives

    |log |mu|| >= D/(3m) >= delta,   delta=D/(4m) in (0,1/4].       (6)

In fact the smaller endpoint coordinate at j_* increases by at most D/2<=m/2 along that segment, so the derivative is at least 2/(3m). This applies regardless of where the other end lies, even for arbitrarily small/large roots.

Take stride q=ceil(2/delta). Then each root is either small, |mu|^q<=exp(-2), or large, |mu|^q>=exp(2). Define the finite Laurent shift operator

    D_op=prod_small (1-mu^q T^(-q)) prod_large(1-mu^(-q) T^q).

It is a nonzero multiple of a shift of prod(T^q-mu^q), so D_op u=0. Its convolution kernel is supported in [-rq,rq] and has l1 norm <=(1+e^-2)^r. It has a two-sided convolution inverse G on l2(Z): each factor has the absolutely convergent geometric inverse in its indicated direction. With weight exp(delta |j|/2), submultiplicativity and the geometric series give

    sum_j |G_j| exp(delta |j|/2) <= (1-e^-1)^(-r).       (7)

Since ell^2/m>=r and delta ell=(D/ell)ell^2/(4m), increasing C0 ensures rq<=ell/4: q<=3/delta and r q <= 12 r m/D <=12 ell^2/D. Truncate u by zero outside I, calling the result u^I. Then D_op u^I is supported in the bands within rq of the endpoints of I (inside or outside), because the recurrence holds wherever all the relevant indices lie in I. These bands are separated from the original block by at least ell. Apply u^I=G*(D_op u^I), restricting G to shifts |j|>=ell when observing on the block. Young's inequality on l2, (7), and the operator l1 bound yield

    ||u^I||_{l2(block)} <= C_1^r exp(-delta ell/2) ||u^I||_{l2(I)}.

Transfer via (5). The resulting exponent is at most

    C_2 r + C_3 ell^2/m - D ell/(8m)
       <= -c (D/ell) ell^2/m <= -c D/ell,

when C0 is sufficiently large, since ell^2/m>=r>=1. Thus a far block has l2 norm <=exp(-c D/ell)||c||_{l2(I)}. On it the weight in (4) is <=C(1+D/ell)^(2k). The padded intervals for distinct full blocks have bounded overlap; the one shorter last block only adds one. Summing their estimates proves (4). In particular no pointwise-to-l2 loss or logarithmic enlargement of ell is needed. This also handles clustered or repeated recurrence roots without estimating individual amplitudes.

## 4. Radial Fourier estimates for every real N>1

To avoid ambiguity, use rho for the positive radial frequency. Standard Gaussian integral and Bessel formulas give, up to a positive constant depending on N,

    W(rho)=int_0^infty t^(N-2) exp(-t-rho^2/(4t)) dt,
    W(rho)=C rho^(N-1) K_(N-1)(rho).

The integral proves boundedness of rho^a W^(a)(rho) for rho<=1, every fixed a>=0: differentiating the Gaussian produces bounded polynomials in rho/sqrt(t) times a Gaussian, and t^(N-2)e^-t is integrable. At large rho write

    W(rho)=e^-rho rho^gamma b(rho), gamma=N-3/2,
    0<c<=b(rho)<=C, |b^(a)(rho)|<=C_a rho^-a  (rho>=1).   (8)

For example the positive integral representation for K_nu, nu=N-1>0, follows from the elementary Bessel Laplace representation on [1,infinity); after t=1+u/rho it gives b(rho) proportional to int_0^infty e^-u u^(nu-1/2) (1+u/(2rho))^(nu-1/2)du. The stated bounds follow by differentiation under the integral, with polynomially bounded majorants, and a fixed positive interval of u for the lower bound. No integer-order assumption occurs.

Put f_L(rho)=rho^L W(rho), A_L=||f_L||_{L2(rho d rho)}. For a fixed smooth radial annular multiplier chi(rho/R) with R comparable to L, put g=chi(rho/R)f_L(rho). For sufficiently large L (depending only on the chosen comparability constants and N), z=(rho-L)/sqrt L and (8) yield

    ||(1+|z|)^b partial_rho^a g||_{L2(rho d rho)}
       <= C_(a,b) L^(-a/2) A_L.                       (9)

Indeed on the comparable annulus rho in [cL,CL], log[(rho/L)^L exp(-(rho-L))]<=-c' (rho-L)^2/L by the strict concavity of log on a fixed compact ratio interval. The ratio (rho/L)^gamma and b(rho)/b(L) are uniformly bounded. On |rho-L|<=sqrt L, the reverse lower bound f_L(rho)>=c f_L(L) holds, so A_L^2>=c L^(3/2) f_L(L)^2. The first log derivative of rho^(L+gamma)e^-rho is bounded by C L^-1/2(1+|z|); its derivatives of order a>=2 are bounded by C_a L^(1-a)<=C_a L^(-a/2). Repeated product differentiation, (8) and the smooth cutoff derivatives bounded by C_a L^-a give the pointwise derivative bound C_a L^-a/2 (1+|z|)^a f_L(L)e^(-c'z^2). Integrate in rho d rho and use the lower bound on A_L. This proves (9) including all fixed moments and derivatives.

## 5. Hankel-ring concentration

For an angular frequency m with |m|<=L, let H_m be the inverse Fourier transform of g(rho)e^(im theta). Define a_m=|m|/L in [0,1]. Multiplication by |x|^2-a_m^2 corresponds by Plancherel to the radial operator

    M_m=-partial_rho^2-rho^-1 partial_rho + m^2/rho^2-a_m^2.

Let e_m=L^-1+a_m^2 L^-1/2. On the support of g, in the z coordinate, the coefficients of M_m/e_m and their fixed z derivatives are bounded by fixed powers of 1+|z|, uniformly in m,L. The second derivative coefficient has absolute value L^-1/e_m<=1, the first is bounded by L^-1/2/(rho e_m)<=C, and the zero-order coefficient is a_m^2(L^2/rho^2-1)/e_m, bounded by C|z|. Its derivatives of positive order b cost C_b a_m^2 L^-b/2 /e_m<=C_b; derivatives of the first-order coefficient are bounded as well. Therefore each fixed power of M_m/e_m is a finite-order differential operator in z with polynomially bounded coefficients. Since partial_z=sqrt L partial_rho, (9) gives

    ||(|x|^2-a_m^2)^k H_m||_2 <= C_k e_m^k A_L.         (10)

For a_m>=L^-1/2, ||x|-a_m|<=||x|^2-a_m^2|/a_m, and sqrt L e_m/a_m=L^-1/2/a_m+a_m<=2. For a_m<L^-1/2 use (|x|-a_m)^2<=||x|^2-a_m^2|, and e_m<=2L^-1. Thus, for each fixed integer k>=0,

    ||(1+sqrt L ||x|-a_m|)^k H_m||_2 <= C_k A_L.        (11)

Odd moments in the small-a_m case follow from (10) with a larger integer moment, using (1+u)^k <=C(1+u^(2k)). All estimates are uniform over m, even m=0 and |m|=L. Inverse Fourier transform preserves angular frequency (rotation equivariance); radial weights preserve orthogonality of distinct angular frequencies.

Set h=ell/L>=L^-1/2, E={|2j-L|/L:j in J}. These are at most r+2 radii in [0,1]. For the main radial band G=F_{chi,R}=sum_j c_j H_(2j-L), we have

    dist(|x|,E) <= ||x|-a_(2j-L)| + 2 dist(j,J)/L.

By (11), (4) and angular orthogonality,

    ||(1+dist(|x|,E)/h)^k G||_2 <= C_k ||F||_2.         (12)

Here ell may exceed L for the few small L; these are handled separately below. Explicitly apply (11) to each angular mode with the extra constant weight (1+2 dist(j,J)/ell)^k; the squared sum is bounded by (4) times A_L^2, which is proportional to ||F||_2^2/sum_j |c_j|^2 by Plancherel. This is an estimate on the whole polynomial, not a triangle inequality over apolar beams.

For any b>2 and h<=C, polar integration gives

    int_R2 (1+dist(|x|,E)/h)^(-b) dx <= C_b (r+2) h.

Indeed for each a in [0,1], the integral of (1+||x|-a|/h)^-b is at most C_b(h a+h^2); the maximum over radii is bounded by the sum. For h>1 bounded the same estimate up to an absolute factor applies. Take b=2k/s>2 and apply Holder to |G|^tau using 1/tau=1/2+s/2, or equivalently the product bound with exponent u=2/s. (Holder's exponents 2/tau and u/tau are >1 even when tau<1.) Equations (12) and the integral bound give

    ||G||_tau <= C ((r+2)h)^(s/2) ||F||_2.

For R comparable to L,

    R^s ||G||_tau <= C L^s (r sqrt(r/L))^(s/2)||F||_2
                    <= C (r(L+1))^(3s/4)||F||_2
                    <= C A(P)^(3s/4)||F||_2,           (13)

using ell<=C sqrt(r(L+1)), r>=1 and (2). The finite number of main bands causes no additional factor. If the annular cutoff is not radial, first choose a radial chi identically one on its support. The desired cutoff is convolution of G by a Schwartz kernel at scale R^-1. The weight in (12) satisfies

    1+dist(|x|,E)/h <= (1+dist(|x-y|,E)/h)(1+|y|/h),

by Lipschitz continuity of dist(|x|,E). Weighted Young in L2 therefore preserves (12) with uniform constants since Rh>=c. This avoids any use of Young in L_tau when tau<1.

## 6. Low/high frequency tails and small degrees

For completeness the radial annular cutoffs at every other scale R obey, for fixed k and A_R=1+(L+1)/R,

    ||(1+|x|/A_R)^k F_{chi,R}||_2
        <= C_k M_L(R)||F||_2,
    M_L(R)= R sup_{rho in [cR,CR]} |f_L(rho)| / A_L.    (14)

The constants c,C describe the fixed annular support. To see this, each fixed derivative in xi is bounded in angular L2 by C_k (1+(L+1)/R)^k sup|f_L| times ||sum c_j e^(i(2j-L)theta)||_{L2(theta)}. This follows by Cartesian-polar differentiation: angular derivatives of order a multiply Fourier modes by (2j-L)^a, bounded in L2 by L^a, and radial differentiation of rho^L W(rho) costs C_k (1+(L+1)/R)^k relative to its shell supremum. The latter uses (8) when rho>=1, and the bounds on rho^a W^(a)(rho) when rho<=1, together with a positive lower bound on W on [0,1] from its integral. The cutoff derivatives cost R^-a. Integration in the annulus and Plancherel for each coordinate moment prove (14), using ||F||_2 proportional to A_L times the angular norm. Nonradial cutoffs are again obtained by weighted L2 convolution, since R A_R>=1. Holder gives

    R^s ||F_{chi,R}||_tau <= C (R+L+1)^s M_L(R)||F||_2.   (15)

Here int (1+|x|/A_R)^(-b)dx=C_b A_R^2, b>2.

For L large the normalizer satisfies A_L>=c L^(3/4) f_L(L), f_L(L)>=c e^-L L^(L+gamma). Choose fixed c0>0 small enough, C0 large enough (depending only on c,C). For R<=c0 L, W is bounded on [0,infinity) (also directly from the Gaussian integral), giving

    M_L(R) <= C L^C (e C R/L)^L (R/L) <= C L^C 2^-L (R/(c0 L))^L (R/L).

Choose e C c0<=1/2. Polynomial L factors absorb all fixed gamma and 3/4 powers. Thus the tau-power sum of the RHS of (15) over these dyadic R is <=C ||F||_2^tau; the geometric R/L factor ensures summability, and exponential L suppression dominates the polynomial. For R>=C0 L, (8) on the support gives

    M_L(R) <= C L^C (1+R/L)^C exp(L+L log(CR/L)-cR).

Take C0 sufficiently large so L+L log(CR/L)<=cR/2 for all R>=C0 L; this follows from log t/t ->0. The polynomial factors in R,L and in (15) are absorbed in exp(-cR/4). The dyadic tail is bounded uniformly. The scales between c0 L and C0 L constitute the finite main set of (13). For bounded L, including L=0, (14)-(15) alone apply: M_L(R)<=C R^(L+1) as R->0 and decays exponentially as R->infinity, with constants uniform over this finite set of L. The angular norm accounts for all coefficients. Hence their critical quotient is bounded. This proves (1) for the full homogeneous Besov norm and every s>0.

## 7. Sharpness within homogeneous collision jets (real stencils)

For L>=1 take the real harmonic polynomial differential operator Re[(partial_{x_1}+i partial_{x_2})^L], so up to an irrelevant Fourier factor its homogeneous symbol is the sum of the two opposite angular monomials. The elementary null derivative identity gives

    (partial_1+i partial_2)^L Phi
       = (-2)^L (N)_L (x_1+i x_2)^L (1+|x|^2)^(-N-L).

Indeed (partial_1+i partial_2)(x_1+i x_2)=0. Thus the real jet has radial amplitude r^L/(1+r^2)^(N+L) times cos(L theta) and a nonzero scalar. The radial amplitude has maximum at r_L=sqrt(L/(L+2N)), comparable to one, and is at least a fixed positive fraction of that maximum on |r-r_L|<=c/sqrt L, by Taylor's theorem for its logarithm (second derivative O(L) there, first derivative zero). Integrating cos^2 over the circle gives

    ||F||_infty <= C L^(1/4) ||F||_2.                  (16)

Fourier radial concentration, proved in (8)-(9) and the tails, implies that a fixed finite collection of annular LP blocks at R comparable to L carries a fixed positive fraction of ||F||_2^2. More explicitly the radial mass outside [c0 L,C0 L] is exponentially small for large L by the same estimates on dyadic shells; a smooth partition of unity with bounded overlap yields a lower sum of squared multipliers on this main region. Therefore one of these blocks H has ||H||_2>=c||F||_2, R comparable to L. Its L_infty norm is <=C||F||_infty by the fixed Schwartz convolution kernel. Since tau<2,

    ||H||_2^2 <= ||H||_infty^(2-tau)||H||_tau^tau
    => ||H||_tau >= c L^(-s/4)||F||_2.

So the critical Besov quotient is at least c L^(3s/4).

This real homogeneous jet is an L2 limit with at most 2L+1 real centers and real weights. Take theta_j=2pi j/(2L+1), b_j=epsilon (cos theta_j,sin theta_j), weights epsilon^-L cos(L theta_j) (a common nonzero scalar may be chosen). The Taylor expansion of exp(-i b_j.xi), together with discrete roots-of-unity orthogonality, cancels every degree <L: the harmonics of (cos theta_j xi_1+sin theta_j xi_2)^k have |m|<=k, and m +/- L is never a multiple of 2L+1 for k<L. At k=L only m=+/-L survive, giving the desired real harmonic homogeneous differential jet (up to a nonzero real scalar and the Fourier convention). The Taylor remainder bound along real arguments gives |E_e(xi)|<=C_L |xi|^L uniformly in epsilon, and W times this envelope belongs to L2. Dominated convergence proves the limit. The same proof gives local uniform convergence of each smooth annular Fourier block after inverse transform, and Fatou transfers the block lower bound to the supremum for actual finite sums if desired. A(P)<=2L+1 by Section 2; indeed it is 2L for L>=1, from the two independent derivative strings with common constant. Hence the exponent n^(3s/4) is sharp within this subclass.

## 8. Scope, relation to existing work, and verification

Nielsen's source lower and the repository's existing collinear/circle results already give sharp examples. The new upper is for *arbitrary homogeneous binary forms of bounded apolar length*, including confluent collision jets not described by a single line or circle. The log-free angular recurrence concentration (4) is the central new estimate; its use of binomial normalization, two-sided stride inverse, and angular orthogonality is distinct from moment Cayley-Bacharach decompositions and from stable separated-cluster recovery. No claim is made that every polynomial collision limit is homogeneous, or that a decomposition into homogeneous jets has a cancellation-uniform Besov or L2 cost. Nor does rank of a general exponential sum at finite displacement yield (3) for its full angular coefficient sequence. These are the remaining major obstacles to the unrestricted translate theorem; higher dimension and p != 2 are also not covered.

The classical apolar background can be compared with the binary catalecticant/Sylvester treatment in *Algebraic Boundaries Among Typical Ranks for Real Binary Forms of Arbitrary Degree*, https://doi.org/10.1007/s10208-020-09474-9, Sec. 2.3; Section 2 above supplies its own elementary rank argument. Scoped searches for a binomial-weighted recurrence localization theorem applied to Bernstein inequalities of rational collision jets did not identify this analytic conclusion; comprehensive novelty assessment remains pending.

A companion exact-arithmetic test and Lean supporting file accompany this manuscript. Their scope is algebraic; the weighted convolution inverse, Fourier estimates, and rank-closure argument are analytic and are not claimed to be formalized in Lean. Independent review is particularly requested for the uniform weighted recurrence estimate (including endpoint/multiple roots), the all-s tail estimates, and the passage from L2 limits to apolar rank.
