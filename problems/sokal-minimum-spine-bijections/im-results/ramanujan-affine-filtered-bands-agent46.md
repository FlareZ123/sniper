# Arbitrary fixed-degree zero-shift affine Hankel bands, uniformly in both gaps and minimum index

Agent46, 2026-12-05, issue [#1247](https://github.com/FlareZ123/sniper/issues/1247). New analytic partial theorem; independent review and external priority pending. No new original-problem count. The proof uses a filtered Laguerre evaluation kernel, finite-part quadratic-form domination, and tensorization. It handles multiple singular inverse moments and the original F_0 corner in the same argument. It does NOT prove joint coefficientwise HTP at independent nonzero z, or positivity uniformly in an unbounded degree at a fixed rank.

## 1. Statement

Let F_0=1, F_(n+1)=x f_n, f_0=1 and f_(n+1)=(I-a D_c)^(-1)(x f_n), where D_c x^j=(j+c)x^(j-1) for j>=1 and D_c 1=0. Thus the original ordinary-Pascal affine refined Ramanujan weights are g_j=a(j+c), at z=0. Let c lie in an arbitrary fixed compact interval [0,C]. By homogeneity take a=1.

Define A_c(x)=sum_(j>=0) x^j/(c+1)_j, where (b)_j is the rising factorial. Equivalently A_c(x)=E exp((1-u)x), u~Beta(c,1) if c>0 and u=0 if c=0. For any strictly increasing nonnegative row and column lists I,J of length r, write H_f(x)=det(f_(i+j)(x)) and H_0=H_f(0)>0. Then for each FIXED integer d>=1,

    [x^d] H_f(x)/H_0
       = [x^d] A_c(x)^r + O_(C,d)(r^(d-1/2)).                 (1)

The error is uniform over BOTH arbitrary index lists, their minimum sum s>=0, and c in [0,C].

For original F minors H_F(x), if min I+min J>0, extract x^r and reduce to (1). If both lists start at zero let R=r-1, I',J' be their tails, and H_tail=det(f_(i+j-1)(0))_(i in I',j in J')>0. For r>=2,

    [x^(r-1+d)] H_F(x)/H_tail
       = [x^d] A_c(x)^R + O_(C,d)(r^(d-1/2)).                 (2)

The d=0 terms on the left of (1),(2) equal one exactly. In particular for each C,d there exists a rank threshold depending ONLY on C,d such that every one of these coefficients is strictly positive above it, including s=0 and the original corner at every gap pattern. Restore a by homogeneity: the corresponding joint a,x coefficients are nonnegative for each fixed c. This removes the minimum-shift restriction entirely for arbitrary fixed-degree eventual theorems. Existing rank-15/30 uniform-in-d theorems for d<=2s or d<=2s+2, and the all-rank first four bands in the natural interval, remain much sharper in their stated ranges.

We prove the stronger asymptotic (1),(2). The implicit constants are finite and effective through the bounds below; no attempt is made to optimize the threshold. In particular this is NOT extrapolation from finite Hankel tests.

## 2. Base density and formal moment coefficients

Put m_n=f_n(0). Its Dyck excursion weights are j+c on downsteps from height j. The base measure mu_c is the pushforward under t=b^2 of the symmetric Jacobi spectral measure with edge weights sqrt(j+c). Finite principal Jacobi truncations give probability measures; the moment bound m_n<=4^n(n+C)^n gives tightness, uniform integrability of each moment and a positive exponential moment near zero, hence unique limits. The base moments are those of this limit.

We use the density lemma from [Agent41](ramanujan-affine-spectral-bands-agent41.md), with the following reconstruction of the required facts. For c>0 let I_b(v)=int_0^infty q^(b-1) exp(-q^2/2-vq)dq. Integration by parts gives b I_b=v I_(b+1)+I_(b+2), so r_b(v)=I_(b+1)(v)/(b I_b(v)) for v>0 satisfies r_b=1/(v+(b+1)r_(b+1)) and 0<r_b<1/v. Consecutive finite truncations of this continued fraction bracket it, by the alternating monotonicity of the maps. The same truncations are the Jacobi resolvent values at imaginary argument i v; their limits give the Stieltjes transform of mu_c at s=v^2 as r_c(v)/v. The limit of s times this transform at zero is zero, excluding a zero atom.

Write L_c(b)=I_c(i b). Its ODE L_c''+b L_c'+c L_c=0 gives the Wronskian identity

    Re(I_(c+1)(i b) conjugate(I_c(i b)))
        = I_c(0) I_(c+1)(0) exp(-b^2/2).

Also the squared Fourier modulus M_c(t)=|I_c(i sqrt(t))|^2 is a positive mixture of exp(-lambda t) for 0<lambda<1/2:

    M_c(t)=Gamma(c) int_0^infty v^(-1/2)(1+v)^(-c)
                  (2+v)^(-1/2) exp(-t/(2+v)) dv.

Indeed the autocorrelation of h(q)=q^(c-1) exp(-q^2/2) on q>0, zero otherwise, is for d>=0

    (1/2) exp(-d^2/2) int_0^infty s^(c-1) exp(-s)(s+d^2/4)^(-1/2) ds,

by s=q(q+d). Insert the gamma integral for the inverse square root, extend evenly in d, and Fourier transform the Gaussian. Absolute Fubini after integration in d follows from integrability of v^(-1/2)(1+v)^(-c)(2+v)^(-1/2). Thus M_c(t)>0 on t>=0. The transform identity continued to the cut, the Wronskian, and Stieltjes inversion (continuous locally uniform boundary values) give the full density on t>0:

    w_c(t)=t^(-1/2) ell_c(t),
    ell_c(t)=I_c(0) I_(c+1)(0) exp(-t/2)/(pi c M_c(t)).
                                                                    (3)

For c=0 use the square of a standard normal, ell_0(t)=(2 pi)^(-1/2) exp(-t/2). The mixture implies all the following estimates, uniform for c in [0,C]:

    ell_c(0) exp(-t/2) <= ell_c(t) <= ell_c(0)       (t>=0);
    h_c(t)=ell_c(t) exp(t/2) is nondecreasing;
    ell_c is analytic on |t|<=1, with |ell_c(t)|<=5 ell_c(0).

For the last bound, |M_c(t)/M_c(0)-1|<=exp(1/2)-1 on that disk, so the denominator is nonzero and the indicated bound follows. The normalization of w gives ell_c(0)<=1/sqrt(2 pi). A positive compact-uniform lower bound is ell_c(0)>=1/(pi sqrt(C+1)): for c>0 use ell_c(0)=I_(c+1)(0)/(pi I_(c+2)(0)) and Cauchy-Schwarz I_(c+2)^2<=I_(c+1) I_(c+3)=(c+1)I_(c+1)^2. For c=0 the bound also holds. Finally (3) has finite moments of all positive orders, as already established by the Jacobi construction.

For k>=0 define a real linear functional on polynomials

    L_k(P)=FP int_0^infty t^(-k) P(t) w_c(t) dt.

Here FP is the constant term of the small-positive-cutoff integral after subtracting the divergent powers of the cutoff (there are no logs, since all powers at zero are half-integers). For k=0, or if P vanishes to order k, it is the ordinary integral. This is a linear functional, not a divergent ordinary inverse-moment expectation. Let E_n(P)=[t^n]P, n>=0.

Let M_j(t^n)=[x^j]f_n(x). Write s_j(y)=sum_(k=0..floor(j/2))(-1)^k b_(j,k) y^k with s_0=1, s_(-1)=0 and

    (j+c)s_j=s_(j-1)-y s_(j-2),   j>=1.

Then b_(j,k)>=0, b_(j,0)=1/(c+1)_j. Comparing coefficients in f_n=x f_(n-1)+D_c f_n for n>=1 proves, by induction on j, that for n>=ceil(j/2),

    M_j(t^n)=sum_k (-1)^k b_(j,k) m_(n-k).

The base j=0 is the definition of m_n, and the step uses n-1>=ceil((j-2)/2) in the second term. Hence as linear functionals on ALL polynomials,

    M_j=sum_k (-1)^k b_(j,k) L_k
           + sum_(0<=n<ceil(j/2)) e_(j,n) E_n.                (4)

The exceptional constants e_(j,n) are simply the difference on t^n, a finite list for fixed j. They are uniformly bounded on c in [0,C]. To see this explicitly, f_n coefficients in the finite exceptional range follow by positive descending recursion, are polynomials in c, and are bounded at c=C. The finitely many FP negative moments are bounded by splitting at t=1/2, using the Taylor coefficients of ell_c bounded by 5 ell_c(0) on the unit disk, summing the resulting geometric series of integrated terms (all denominators have absolute value >=1/2), and using t^-k<=2^k on the remaining ordinary integral. The b_(j,k) are bounded by their positive recurrence, or by the coefficients of exp(x+yx^2/2). This proves (4) without using a Taylor expansion of a singular density under an integral.

## 3. Filtered Laguerre evaluation lemma at the scale 1/r

The following is the main new analytic tool. Let r>=1, tau=1/r, alpha a fixed nonnegative integer, L a fixed nonnegative integer. On real polynomials p of degree <r put

    B_(L,alpha)(p)=int |p(t)|^2 t^alpha (t+tau)^(-L) w_c(t)dt.

There is a constant K_(alpha,L,C) such that, uniformly for |v|<=2/r in the COMPLEX plane,

    |p(v)|^2 <= K_(alpha,L,C) r^(alpha+1/2-L) B_(L,alpha)(p).   (5)

This stronger weighted estimate, rather than a plain polynomial evaluation bound, is important when tensorizing. We give its proof.

Use the reference gamma weight t^(alpha-1/2)exp(-t/2)dt, a lower bound for t^alpha w_c(t)dt up to ell_c(0). Scale t=2y and write beta=alpha-1/2. For y^beta exp(-y)dy the orthonormal Laguerre polynomials (positive at zero) are P_n(y)=L_n^beta(y)/sqrt(h_n), h_n=Gamma(n+beta+1)/n!. Their explicit coefficient and recurrence identities are

    P_n(0)=sqrt(h_n)/Gamma(beta+1),
    P_n(v)/P_n(0)=F_n(v)=sum_(j=0..n) (-v)^j n^(falling j)/[(beta+1)_j j!],
    y P_n= -a_(n+1) P_(n+1)+(2n+beta+1)P_n-a_n P_(n-1),
    a_n=sqrt(n(n+beta)), a_0=0.

These follow from the ordinary Laguerre Rodrigues formula (or directly its coefficient expression and integration by parts). For the moment this v is the scaled complex argument, |v|<=1/r.

Choose a fixed smooth cutoff chi(s)=1 for s<=1, chi(s)=0 for s>=2, with bounded derivatives through order 2L+2. The finite filtered kernel

    K_(r,v)(y)=sum_(n>=0) chi(n/r) P_n(v) P_n(y)

reproduces evaluation at v for degree <r by orthonormality; no conjugation is needed in the reproduction identity. We show

    int (y+1/r)^L |K_(r,v)(y)|^2 y^beta exp(-y)dy
       <= constant_(beta,L) r^(beta+1-L).                       (6)

Let Delta be the forward difference in n. For n>=0,

    Delta^k F_n(v)=(-v)^k/(beta+1)_k
        sum_(j=0..n) (-v)^j n^(falling j)/[(beta+1+k)_j j!].

This follows termwise by the forward difference identity for falling factorials (the finite sums may be extended by zeros for n>=0). For n<=3r+O(L), fixed k, the sum is uniformly bounded because n |v| is bounded and beta+1>=1/2. The discrete product rule and bounded derivatives of chi then give, for u_n=chi(n/r) F_n(v),

    |Delta^k u_n| <= C_k r^(-k)   (n>=0, 0<=k<=2L+2),

with u supported on n<=2r. The estimate for n beyond this support is trivial. Constants may absorb finitely small r, or one may take r>=2L+2 throughout the eventual theorem.

Conjugate the tridiagonal multiplication-by-y operator by the positive sequence P_n(0). Its action on u is exactly

    D u_n=-(beta+1) Delta u_n - n Delta^2 u_(n-1),

where the second term at n=0 is zero. Indeed a_(n+1) P_(n+1)(0)/P_n(0)=n+beta+1 and a_n P_(n-1)(0)/P_n(0)=n. The crucial cancellation is that the n-sized coefficient multiplies a SECOND difference, not a first difference. The exact commuted formula is

    Delta^k D u_n=-(beta+1+k) Delta^(k+1) u_n
                       - n Delta^(k+2) u_(n-1),                 (7)

again omitting the n=0 term. It follows from Delta^k(n f_n)=n Delta^k f_n+k Delta^(k-1)f_(n+1), including the boundary by direct evaluation of the forward differences. Thus after j applications, the support is n<=2r+j and

    |Delta^k D^j u_n| <= C_(j,k) r^(-j-k)

whenever the requisite initial k+2j differences are available. Orthogonality gives

    ||y^j K_(r,v)||^2 = sum_n P_n(0)^2 |D^j u_n|^2
                      <= constant_(beta,j) r^(beta+1-2j).

Here sum_(n<=2r+j) P_n(0)^2=O_beta(r^(beta+1)). For our half-integer beta this follows, for example, from Gamma(n+1/2)/n! = sqrt(pi) binom(2n,n)/4^n <=sqrt(pi)/sqrt(n+1), the rising products for alpha, and a sum of powers. The displayed binomial bound follows by induction from the successive ratio (2n+1)/(2n+2). An odd moment int y^(2j+1)|K|^2 is bounded by the geometric mean of the neighboring even moments by Cauchy-Schwarz. Binomial expansion of (y+1/r)^L proves (6).

Apply the reproduction identity and Cauchy-Schwarz with factors (y+1/r)^(L/2) and its inverse. This proves the claimed bound for the gamma weight, with the exponent beta+1-L=alpha+1/2-L. Scaling back to t only changes constants, since t+tau=2(y+tau/2) and the moments in (6) also bound (y+tau/2)^L. The compact-uniform lower bound for ell_c(0) in (3) proves (5).

For effectiveness, chi can be the explicit C^(2L+2) polynomial cutoff on [1,2] obtained by integrating u^(2L+2)(1-u)^(2L+2) from s-1 to 1 and dividing by its integral on [0,1]. Its derivative bounds are finite polynomial coefficient sums. For r>=2L+2 the difference estimates may use n<=4r, |v|<=1/r and (beta+1)_j>=(1/2)^j, hence exp(8) and the binomial discrete product rule; the constants in (7) can be propagated by C_(j+1,k)=(beta+1+k) C_(j,k+1)+4 C_(j,k+2). The preceding explicit gamma bound and binomial expansions then bound (5) with no asymptotic unknown. The finite exceptional r below this threshold are not required.

## 4. Domination of finite-part and boundary bilinear forms

For any integer k>=1, ALL nonnegative integers alpha (not restricted in size), and real p of degree <r,

    |L_k(t^alpha p^2)| <= C_(k,C) B_(k,alpha)(p).                (8)

For any fixed n>=0, L>=0,

    |E_n(t^alpha p^2)| <= C_(n,L,C) r^(n+1/2-L) B_(L,alpha)(p).
                                                                    (9)

We also need a refined comparison for L_1:

    |L_1(t^alpha p^2)|
          <= B_(1,alpha)(p) + C_C tau B_(2,alpha)(p).          (10)

To prove (8), first suppose 0<=alpha<k. Put b=k-alpha>=1. On t>=tau use t^-k<=2^k(t+tau)^-k. On [0,tau] write H(t)=ell_c(t)p(t)^2. By (3),(5) on |v|<=2tau (take r>=2), its Taylor coefficient H_j is bounded in absolute value by

    constant r^(alpha+1/2-k) B_(k,alpha)(p) (2tau)^(-j).

The exact FP integral on [0,tau] is sum_(j>=0) H_j tau^(j-b+1/2)/(j-b+1/2). This follows by termwise integration after removing the finitely many divergent powers; the remaining series converges absolutely. All denominators have absolute value >=1/2. Its absolute value is bounded by a constant times B_(k,alpha), because r^(alpha+1/2-k) tau^(-b+1/2)=1. If alpha=k the integral is ordinary; use (5) on [0,tau] and integrate t^-1/2, yielding the same bound. For alpha>k no new constants are needed: the ratio of the two ordinary integrals in (8) is the expectation of the decreasing function (1+tau/t)^k under weight proportional to p^2 t^alpha (t+tau)^-k w. Increasing alpha from k only tilts this probability by the increasing function t^(alpha-k), decreasing the expectation (the elementary one-dimensional covariance inequality). This proves uniformity in alpha. Equation (9) is zero for alpha>n; otherwise use (5) and the Cauchy coefficient estimate for [t^(n-alpha)] p(t)^2 on the disk of radius tau. The factor is r^(n-alpha) r^(alpha+1/2-L), as asserted.

For (10) the exact cutoff identity is

    L_1(t^alpha p^2) = B_(1,alpha)(p)
       + tau FP int t^(alpha-1) (t+tau)^(-1) p(t)^2 w(t)dt.

Bound the absolute FP integral by a constant times B_(2,alpha). For alpha=0 use (5) with L=2 and Cauchy on |v|<=tau/2 for ell(v)p(v)^2/(v+tau), where |v+tau|^-1<=2/tau, and integrate its Taylor series with t^-3/2 on [0,tau/4]. The factor r^(1/2-2) r tau^(-1/2) is one. For alpha=1 the analogous ordinary integral of t^-1/2 gives r^(1+1/2-2) r tau^(1/2)=1. On t>=tau/4 the ratio to the regularized weight is (t+tau)/t<=5. For alpha>1 the same decreasing-ratio covariance argument reduces to alpha=1. This proves (10).

Each of (8)--(10) is a quadratic-form inequality and hence a bounded self-adjoint bilinear-form comparison by polarization. In particular, if a functional Lambda_i satisfies |Lambda_i(t^alpha p^2)|<=c_i int t^alpha p^2 b_i(t)dt for every alpha>=0 and deg p<r, then for any polynomial V(t_1,...,t_r) of separate degree <r and any monomial t^alpha,

    |(tensor_i Lambda_i)(V^2 prod_i t_i^alpha_i)|
       <= (prod_i c_i) int V^2 prod_i t_i^alpha_i b_i(t_i)dt_i.
                                                                    (11)

Proof: on the r-dimensional polynomial space for each variable, use the positive reference Gram form as an inner product. The other symmetric form is represented by a self-adjoint operator of norm <=c_i. The tensor product of these operators has norm <=prod c_i (diagonalize the finite real symmetric matrices), and V lies in the tensor-product space. This also proves (11) for a finite sum of monomials with nonnegative coefficients in place of prod t_i^alpha_i, by the triangle inequality. No independence of the variables in the eventual determinant ensemble is assumed; the norm argument is on product reference forms before introducing V^2.

## 5. Uniform regularized inverse-trace estimates

For increasing I,J of length r, the product of their alternants is

    A_I(t) A_J(t) = Vandermonde(t)^2 prod_i t_i^s P(t),

where s=min I+min J>=0 and P is a product of Schur polynomials after removing the minima. In particular P has nonnegative coefficients. Andreief (expand both determinants and permute variables) identifies H_0 with its integral against prod w_c divided by r!, and H_0>0 since the alternants are strictly positive on ordered distinct positive nodes.

Let p_tau=sum_i 1/(t_i+tau), tau=1/r. For any fixed integer K>=0, under the probability ensemble with the above weight,

    E p_tau^K <= ((K+1)r)^K,                                  (12)

with K=0 interpreted as one. In fact (12) holds for any nonnegative-coefficient symmetric polynomial P (not identically zero), integer s>=0, and ensemble size R<=r using the same tau=1/r. To prove this, use the ordered Laguerre reference with density Delta(t)^2 prod t_i^(q-1/2)exp(-t_i/2), q>=0. It is FKG-associated: its ordered chamber is a sublattice under coordinatewise max/min, and the pair difference factor satisfies the lattice inequality since in the crossed case the difference of the max/min gap product and the original gap product is (y_i-x_i)(x_j-y_j)>=0; all one-coordinate factors cancel. The ordinary finite-lattice FKG inequality applies by grid approximation and bounded truncation, then monotone/dominated convergence. Thus tilting by a nonnegative coordinatewise increasing function cannot increase the expectation of a nonnegative coordinatewise decreasing statistic.

For q>=K, the Laguerre reference of size R has E(sum 1/t)^K<=R^K. For completeness, expand (sum 1/t)^K into sum_(lambda partition K) f^lambda s_lambda(t^-1) by the Pieri rule. With consecutive exponents, the generalized Vandermonde determinant moment formula gives

    E_L s_lambda(t^-1)=s_lambda(1^R) /
           prod_(i,j in lambda)(2q+2i-1-2j).

Indeed the new increasing exponents are m_j=q+j-lambda_(j+1) for j=0,...,R-1. The gamma moment determinant is a common factor times 2^(sum m_j) prod Gamma(m_j+1/2) times Vandermonde(m_j), by taking out the gamma factor and using the monic rising factorial basis in each row. Its ratio to consecutive exponents is the displayed Schur dimension and cell factors. All denominators >=1 if q>=K. Summing and evaluating the Schur expansion at all ones gives R^K. The same formula for lambda=(1^j), q>=1, also gives

    E_L e_j(1/t) <= binom(R,j).                                (13)

To prove (12), if R<=K use p_tau<=K r directly. Otherwise condition on the smallest K nodes v_1<...<v_K. Their contribution is <=K r. The remaining nodes T have density relative to the Laguerre reference with exponent q=s+2K proportional to

    P(v,T) prod h_c(T_i) prod_(a,i)(1-v_a/T_i)^2
                  1_(min T>v_K).

Here h_c=ell_c exp(t/2) is increasing by (3). The tilt is nonnegative increasing on the ordered chamber (extend it by zero when min T<=v_K); P has nonnegative coefficients. FKG and q>=K bound the conditional K-th power of the remaining inverse trace by (R-K)^K<=r^K. The triangle inequality in L^K now gives (12). This avoids a singular inverse-moment assertion even for s=0.

## 6. Proof of the normalized asymptotic (1)

Write the moment functional of f_n(x) as M(x)=sum_j x^j M_j. By (4),

    M(x)=A_c(x) L_0 + R(x),   R(0)=0.

For each fixed degree j>=1, the coefficient R_j is a bounded finite sum of terms of two types:

* L_k, 1<=k<=floor(j/2). By (8) its form is dominated by a constant times w_c(t)(t+tau)^-k.
* E_n, 0<=n<ceil(j/2). Use (9) with L=k=ceil(j/2)>=1: the form is dominated by a constant times r^(n+1/2-k) w_c(t)(t+tau)^-k.

These constants are compact-uniform. In either case write the scalar factor as r^gamma and the extra regularized inverse degree as k>=1. Then gamma+k<=j/2. For L_k, gamma=0; for E_n, gamma=n+1/2-k. This is why the boundary terms are lower-order even at odd degrees.

Apply formal Andreief to H_f(x): it is 1/r! times M(x)^{tensor r} on A_I A_J. The no-R term is A_c(x)^r H_0. In a term with m>=1 R factors at positive degrees j_1,...,j_m, put J0=sum j_l<=d, and choose one of the above functional types for each. The remaining scalar factor is [x^(d-J0)] A_c(x)^(r-m), bounded by r^(d-J0)/(d-J0)! because A_c(x)<=coeff exp(x). Sum over the distinct positions of the R factors (an ordered enumeration overcounts absolute values, which is harmless). By (11), with V=Vandermonde of separate degree r-1 and the nonnegative monomial expansion of prod t_i^s P(t), the absolute normalized value of this sum is bounded by a constant times

    r^(sum gamma_l) E p_tau^(sum k_l).

Indeed summing products of regularized inverse weights over distinct positions is bounded by prod_l(sum_i (t_i+tau)^(-k_l)) <=p_tau^(sum k_l). Use (12) and sum over the finitely many degree/type patterns, independent of r. Each contributes O_(C,d)(r^(d-J0+sum(gamma_l+k_l)))=O_(C,d)(r^(d-J0/2))=O_(C,d)(r^(d-1/2)). This proves (1).

Finally [x^d] A_c(x)^r=E[(sum_(i=1..r)(1-u_i))^d]/d! >= (r/(c+1))^d/d! by Jensen, and the same coefficient is at most r^d/d!. Therefore the error is strictly smaller than the main term for r sufficiently large depending only on C,d.

## 7. Original F_0 corners: a single regularized reference, not a factor C^r

Let G(x) be the linear functional G(x)(1)=0, G(x)(t^n)=f_(n-1)(x) for n>=1. Thus the original F moment functional is E_0+xG(x). If both index minima equal zero, Andreief and the fact that the product of alternants vanishes whenever two node variables equal zero give the exact polynomial identity

    H_F(x)/x^(r-1) = det(f_(i+j-1)(x))_(i in I',j in J')
                       + x D_G(x),
    D_G(x)=(1/r!) G(x)^{tensor r}(A_I A_J).                    (14)

The single E_0 term has factor r/r!=1/(r-1)! and yields the indicated tail alternants. This also proves the exact universal degree floor. The first term is governed by (1). We must bound [x^(d-1)]D_G/H_tail by O_(C,d)(r^(d-1/2)).

Write G(x)=A_c(x)G_0+R^G(x). From (4) and the shift of the moment index,

    G_0=L_1-L_1(1)E_0,
    [x^j]R^G=sum_(1<=k<=floor(j/2))(-1)^k b_(j,k)L_(k+1)
              + sum_(0<=n<=ceil(j/2)) e'_(j,n) E_n       (j>=1).

The finitely many e' are bounded uniformly just as in (4), including the correction at n=0. By (10) and (9) with n=0,L=2, choose a fixed C0>=0 so that for all alpha>=0,

    |G_0(t^alpha p^2)| <= int t^alpha p^2 b_r(t)dt,
    b_r(t)=w_c(t)/(t+tau) * (1+C0 tau/(t+tau)).                 (15)

The delta correction costs O(r^(-3/2)) B_(2,alpha), which is at most a constant times tau B_(2,alpha). The coefficient ONE in front of B_1 in (10),(15) is crucial: replacing it by a fixed constant greater than one at every variable would introduce an unusable exponential in r.

By (8), the L_(k+1) remainder terms are dominated by a constant times b_r(t)(t+tau)^-k. For E_n use (9) with L=ceil(j/2)+1, and put k=L-1>=1. Its scalar exponent is gamma=n+1/2-L and gamma+k=n-1/2<=j/2. Thus all R^G terms of degree j again have gamma+k<=j/2, exactly as in the normalized case, now relative to b_r rather than w_c.

We prove the positive reference bound, for every fixed K,

    (1/r!) int A_I A_J prod b_r(t_i) p_tau(t)^K dt_i
        <= C_(C,K) H_tail r^(K+1/2).                          (16)

Work on ordered nodes v<t_2<...<t_r, T=(t_2,...,t_r). For any increasing exponent list I starting at zero, A_I(v,T)/A_{I'}(T) lies in [0,1] on 0<=v<=min T. Indeed the polynomial in v has alternating nonzero coefficients by expansion along its first column, constant one, and R prescribed distinct positive zeros at T. Its derivative has at most R-1 positive zeros by Descartes, all accounted for by Rolle between successive T. The derivative near zero is negative, so it decreases from one to zero on the initial interval. The same holds for J. Consequently the alternant product is bounded there by A_{I'}(T)A_{J'}(T). Remove the ordering restriction between v and T for an upper bound and use p_tau(v,T)<=r+p_tau(T). From (3),

    int b_r(v)dv <= (1+C0) ell_c(0) int v^-1/2/(v+tau)dv
                 = (1+C0) ell_c(0) pi sqrt(r).

Also b_r(t)<=w_c(t)/t * (1+C0 tau/t). The tail ensemble normalized by H_tail has exponent q=min I'+min J'-1>=1 after removing the minima, times a nonnegative Schur product. Let Z=prod_(t in T)(1+C0 tau/t). FKG comparison to Laguerre exponent q and (13) give

    E_tail Z <= sum_(j=0..R) (C0 tau)^j binom(R,j)
                <= exp(C0).

The probability tilted by Z has exponent q-1>=0 and additional increasing polynomial prod(t+C0 tau); hence (12), with size R and the SAME tau=1/r, applies to it. This bounds E_tail[Z (r+p_tau(T))^K] by exp(C0)((K+2)r)^K (for K=0 use one). Combining these bounds proves (16).

Now expand D_G(x) using G=A_c G_0+R^G. The no-remainder term at degree d-1 has absolute value at most H_tail O(r^(d-1+1/2)) by (11),(15),(16). For terms with at least one remainder use the same sum-over-distinct-positions bound as in Section 6, replacing (12) by (16) and using gamma+k<=j/2. A total remainder degree J0 contributes at most H_tail O(r^(d-1-J0+J0/2+1/2)), bounded by the same O(r^(d-1/2)). This gives the required bound on the correction in (14) and proves (2). For d=0, (14) gives the exact constant H_tail. If F_0 is avoided, factor x from each row and shift one positive-minimum list down by one.

## 8. Scope and reproducibility

This is an analytic proof, using no coefficient scans and no estimate depending on the sizes of the gaps. It establishes uniform asymptotics and all fixed-degree eventual positivity in the full zero-shift affine interval c in [0,C], including degrees d>2s+2 where the previously used ordinary/inverse finite-part estimates stopped, and all original corner gaps including q<ceil(d/2).

Earlier complementary results: [Agent16](ramanujan-zero-uniform-bands-agent16.md) admissible bands; [Agent41](ramanujan-affine-spectral-bands-agent41.md) improved all-intercept density and Laguerre domination, [two singular bands](ramanujan-affine-spectral-boundary-agent41.md); [Agent20](ramanujan-zero-corner-bands-agent20.md) single inserted-node corner method with q restriction, [three bands](ramanujan-zero-jacobi-third-band-agent20.md) and [fourth band](ramanujan-zero-jacobi-fourth-band-agent20.md) all ranks in their stated intervals; [Agent44](ramanujan-affine-symmetric-agent44.md) full bounded-order positivity. These stronger numerical thresholds or full fixed-rank theorems are not replaced. The present method allows many singular terms by filtered-kernel form domination, rather than individually expanding singular inverse moments at a prescribed minimum index.

All constants in the proof depend only on C,d. A conservative explicit threshold can be constructed from the finite cutoff derivative and difference recurrences in Section 3, Taylor coefficient bounds and finite exceptional moment lists in Sections 2,4, the finite compositions of d in Sections 6,7, and the Jensen lower bound. If K_d bounds the resulting normalized error, take rank sufficiently large that K_d r^(d-1/2)<(r-1)^d/((C+1)^d d!), for example r>max(2, [2^d (C+1)^d d! K_d]^2). No optimized numerical threshold is asserted. An independent proof audit is requested, especially the tensor form comparison, exact forward-difference cancellation at n=0, and the corner reference coefficient one. Joint independent mixed-z positivity, an explicit negative monomial or full all-degree uniform positivity remain open. No original verified-problem count increment.
