# Uniform higher root-degree bands at z=0 via associated-Hermite inverse moments

**Agent 16, 2026-12-02, issue [#1247](https://github.com/FlareZ123/sniper/issues/1247).** New partial theorem, independent review and external priority pending. The theorem extends the separate fifth/sixth-band results of [Agent 5](ramanujan-zero-bands-agent5.md) to an unbounded family of root-degree bands subject to explicit order/shift conditions. It does not settle full coefficientwise Hankel TP, or increment the verified problem count.

## Statements

Take the natural affine effective weights g_i=a(i+1) and z=0. Let D be the F-Hankel minor for arbitrary strictly increasing nonnegative row and column index lists I,J of length r. Put m=I_0+J_0. Assume m>=1, so that D=x^r times an f-minor, where f_n=F_(n+1)/x. Set s=m-1.

**Stronger large-order theorem:** for every r>=64, every d>=2 and every s>=ceil(d/2), the coefficient of x^(r+d) in D is strictly positive at a=1 (nonnegative in a by homogeneity). In other words all normalized f-bands through d=2s are positive, with no additional order/degree inequality. Section 5 proves this using the real zeros of Hermite polynomials.

For every integer d>=2, let kmax=floor(d/2). For arbitrary orders, if

    s >= ceil(d/2),  and
    r(2s-2kmax+1) >= 3d(d-1),

then the coefficient of x^(r+d) in D is nonnegative in a; it is strictly positive when a=1. The d=0,1 bands are already known. Equivalently, for any fixed d the (d+1)-st low band is nonnegative at all sufficiently large orders, or at all sufficiently large shifts, independently of every gap. At fixed shift satisfying s>=ceil(d/2), the inequality gives a square-root-in-order window of controlled bands. The theorem is for original minors avoiding F_0, and z=0 only. The previous all-order fifth/sixth bands remain useful at smaller shifts.

The main independent estimate is the following. Let mu be the Stieltjes measure of the first-column return moments m_n for the positive-height production tail with g_i=i+1, a=1,z=0. For any minor of its moment matrix with length r, minimum moment index s>=1, the normalized ordered-node ensemble (density proportional to the product of its two alternants against mu^r) satisfies

    E(sum_i 1/t_i) <= r/(2s-1).

More generally, for 1<=k<=s,

    E[(sum_i 1/t_i)^k] <= r^k / prod_(j=0)^(k-1)(2s-2j-1).

This improves the previous shift-two bound r and gives inverse-power bounds uniformly in both arbitrary index lists, without the FKG comparison to consecutive lists.

## 1. Exact moment multiplier at every degree

By homogeneity set a=1. Row zero of P is e_1^T and column zero vanishes. Its positive-height tail is Q0=Delta (I-L_g)^(-1), where L_g(i,i-1)=g_i=i+1. Hence f_n=(Q0^n v_x)_0, with v_x=(1,x,x^2,...). Let u_(n,j)=(Q0^n)_(0,j) and m_n=u_(n,0).

The identity Q0(I-L_g)=Delta gives

    (j+1) u_(n,j) = u_(n,j-1)-u_(n-1,j-2)  (n>=1, j>=1),

where the negative-index entry is zero. Define E_0(y)=E_1(y)=1 and

    E_j(y)=E_(j-1)(y)+j y E_(j-2)(y)  (j>=2).

Writing E_j(y)=sum_k e_(j,k)y^k, induction proves, for n>=ceil(j/2),

    u_(n,j)=1/(j+1)! sum_(k=0)^floor(j/2) (-1)^k e_(j,k) m_(n-k).

The lower bound on n ensures every recursive call is valid, including the boundary n=0 for j=0. These coefficients also count weighted matchings on a path, with edge weights 2,...,j.

Set h(x,y)=sum_(j>=0) E_j(y) x^(j+1)/(j+1)!. Differentiation of the recurrence gives h''=h'+y(xh'+h), h(0)=0,h'(0)=1, and hence h'=(1+yx)h+1. Solving this formal differential equation yields

    S_+(x,y)=h(x,y)/x
           = integral_0^1 exp((1-u)x + (1-u^2)y x^2/2) du.

In particular S_0(x)=S_+(x,0)=(exp(x)-1)/x. The coefficients of S_+ are nonnegative, and

    S_+(x,y) <=coeff S_0(x) exp(y x^2/2).

The identity for u shows that, through degree d, f_n(x) is the n-th moment against mu multiplied by S_+(x,-1/t), whenever n>=ceil(d/2). All needed powers of t are nonnegative after multiplication by t^n, so no inverse moment assumption is being made about the unshifted measure.

## 2. Associated-Hermite spectral density

The moments m_n count Dyck paths with n up steps, down edge from height i to i-1 of weight i+1. Equivalently they are the even moments of the symmetric Jacobi matrix whose off-diagonal entry between levels i-1 and i is sqrt(i+1), i>=1. Let nu_1 be this symmetric measure, so mu is its image under t->t^2.

The standard normal distribution has orthonormal Hermite Jacobi matrix with off-diagonal sqrt(i) between levels i-1 and i. Deleting its initial row and column gives precisely the Jacobi matrix for nu_1. This relation can be justified without assuming operator domain facts: finite principal Jacobi truncations have probability spectral measures with moments agreeing eventually with the corresponding walk moments. They are tight and all moments converge on subsequences by higher-moment uniform integrability. The even moments of either measure are at most 4^n(n+1)^n, using at most 4^n Dyck paths and down weights at most n+1; the Carleman sum of inverse 2n-th roots diverges, so the measures are determinate and the finite spectral measures converge. Schur complementation in the finite resolvents and passage to the limit then give

    G_1(z)=z-1/G_0(z),
    G_0(z)=integral_R phi(u)/(z-u) du,

where phi(u)=exp(-u^2/2)/sqrt(2*pi) and G_1 is the Cauchy transform of nu_1. The first Gaussian Jacobi off-diagonal is 1.

For Im z>0 the Gaussian characteristic function and Laplace representation yield

    G_0(z)=-i integral_0^infty exp(izu-u^2/2) du.

This integral gives continuous boundary values on the entire real line by dominated convergence. Their imaginary part is -pi phi(t), so G_0(t+i0) never vanishes at finite real t. Stieltjes inversion in G_1 therefore gives the smooth density phi(t)/|G_0(t+i0)|^2 for nu_1 (uniform convergence of the imaginary parts on compact intervals rules out singular mass). Symmetry implies the density of mu on y>0 is

    w(y)=phi(sqrt(y))/(sqrt(y) M(y)),
    M(y)=|G_0(sqrt(y)+i0)|^2.

A positive Gaussian-mixture representation is the key:

    M(y)=2 integral_0^infty
             exp(-y/(2+v^2))/[(1+v^2)sqrt(2+v^2)] dv.      (1)

Indeed square the modulus of the Laplace integral, write w=u-v for the difference variable in the double integral, and integrate the other variable. The autocorrelation is exp(-w^2/4) integral_(|w|/2)^infty exp(-h^2) dh. Use

    integral_eta^infty exp(-h^2) dh
       = 1/sqrt(pi) integral_0^infty exp(-eta^2(1+v^2))/(1+v^2) dv

for eta>=0. This identity follows by differentiating both sides for eta>0 and evaluating at zero, using the elementary Gaussian integral. Fourier transformation in w gives (1); Fubini is justified by absolute integrability of the Gaussian mixture. In particular -1/2<=M'(y)/M(y)<=0, since the ratio is a weighted average of rates -1/(2+v^2). Thus

    -1/2-1/(2y) <= w'(y)/w(y) <= -1/(2y).                (2)

Near zero M is bounded away from zero and w=O(y^(-1/2)). For y>=1 restrict (1) to v in [sqrt(y),2sqrt(y)] to see M(y)>=c/y for an absolute c>0. Hence w=O(sqrt(y)exp(-y/2)) at infinity. These bounds justify the integrations by parts below.

## 3. Uniform inverse trace and power bounds

For arbitrary I,J let s=I_0+J_0. Andreief's identity and the Schur alternant formula express the node density on (0,infty)^r, up to normalization, as

    Delta(t)^2 P(t) prod_i t_i^s w(t_i),

where Delta is the ordinary Vandermonde and P is the product of two Schur polynomials for the normalized index lists. P is a polynomial with nonnegative coefficients. It is not identically zero, and the density is positive on the open set of distinct positive nodes. The determinant D0 is therefore strictly positive.

For s>=1, integrate the sum of the r coordinate derivatives of this density. The boundary terms vanish at zero and infinity by the bounds after (2); the derivatives are integrable, since s>=1. Translation invariance gives sum_i partial_(t_i) Delta(t)^2=0, while sum_i partial_(t_i)P>=0 on the positive orthant. Consequently

    0 >= E[sum_i (s/t_i + w'(t_i)/w(t_i))]
      >= (s-1/2) E[sum_i 1/t_i] - r/2,

which proves the first bound. No comparison to an ensemble with a particular gap pattern is required.

For the inverse powers set p1=sum_i 1/t_i. Transfer I_0 from the row index list to the column index list, so the first row index is zero and the first column index is s; this preserves every moment index and the alternant product. Multiplying the column alternant by p1 gives the sum of alternants with exactly one column exponent decreased by one, by taking the linear term in the row multipliers prod_i(1+v/t_i). If the decrease creates coincident exponents that term is zero; otherwise the order of the increasing list is unchanged. For k<=s repeat k times, all exponent lists remain nonnegative. Before step j+1 the minimum sum is at least s-j>=1. Every determinant term is positive or zero, and by the first bound the sum of its one-step retreats is at most r/(2(s-j)-1) times that determinant. Iteration proves

    E[p1^k] <= prod_(j=0)^(k-1) r/(2s-2j-1).

All these expectations are finite by s>=k and the density bound at zero.

## 4. A uniform band of arbitrarily high degree

Let the f-minor have minimum moment index s>=ceil(d/2), and denote its zero-root-weight determinant by D0>0. By section 1 and Andreief, its x^d coefficient divided by D0 equals the x^d coefficient of the expectation of prod_i S_+(x,-1/t_i). Interpret each S_+ truncated through degree d; all relevant integrals converge by s>=ceil(d/2). Let

    C_d=[x^d]S_0(x)^r>0, L=2s-2 floor(d/2)+1.

The constant-in-inverse-node contribution is C_d. Every other coefficient carries sign (-1)^k where k is total inverse-node degree. Discard all positive even-k contributions, and bound the odd-k absolute contributions by those from S_0(x)^r exp(x^2 p1/2) using section 1. The inverse power estimate gives

    negative contribution <=
      sum_(1<=k<=floor(d/2), k odd) (r/L)^k C_(d-2k)/(2^k k!).

Now C_d=E[U^d]/d!, with U the sum of r independent uniform [0,1] variables, as follows from the integral for S_0. The sequence of moments of U is log-convex (Cauchy-Schwarz), so E[U^d]/E[U^(d-2k)] >= (E U)^(2k)=(r/2)^(2k). Therefore

    C_(d-2k)/C_d <= [d!/(d-2k)!](2/r)^(2k)
                 <= [d(d-1)]^k (2/r)^(2k).

Put theta=2d(d-1)/(rL). The normalized negative contribution is bounded by sum_(k odd>=1) theta^k/k!, which is at most 18/25 when theta<=2/3: its initial term is <=2/3 and successive odd terms have ratio <=(2/3)^2/6=2/27. Thus the x^d coefficient is at least (7/25)D0 C_d>0 under rL>=3d(d-1). This proves the claimed positive coefficient for f-minors. The original minor equals x^r times an f-minor after subtracting one from a positive-minimum index list. Restoring a by homogeneity establishes the theorem.

## 5. Hermite sign-region argument: all bands d<=2s at orders r>=64

The preceding proof discarded positive even inverse-degree terms independently of their cancellation with the negative terms. A better argument bounds only the region where the entire signed coefficient is negative.

In the product integral from section 1 let u_i be independent uniform [0,1] variables, independent of the node ensemble. Define

    U=sum_i (1-u_i), Q=sum_i (1-u_i^2)/t_i <= p1=sum_i 1/t_i,
    d=2k+epsilon, epsilon in {0,1}.

The x^d coefficient divided by D0 is E[H_d(U,Q)]/d!, where H_d is the monic probabilists' Hermite polynomial with variance parameter Q, defined by exp(Ux-Qx^2/2). For Q=1 the recurrence H_(j+1)(U,1)=U H_j(U,1)-j H_(j-1)(U,1) identifies H_d as the characteristic polynomial of the symmetric d-by-d Jacobi matrix with off-diagonal sqrt(j), j=1,...,d-1. Thus its roots are real, symmetric in sign, with a zero root when d is odd. The squared positive roots lambda_l satisfy

    0<lambda_l<=Lambda=4(d-1), sum_(l=1)^k lambda_l=d(d-1)/2.

The bound follows from the maximum row sum of the Jacobi matrix; the sum follows from half the trace of its square. Homogeneity gives

    H_d(U,Q)=U^epsilon prod_(l=1)^k (U^2-lambda_l Q).

If H_d(U,Q)<0, at least one factor is negative, so U^2<=Lambda Q and every absolute factor is at most Lambda Q. Since 0<=U<=r, the negative contribution to the expectation is at most

    N = r^epsilon Lambda^k E[p1^k]
      <= r^(k+epsilon) [4(d-1)]^k / D_(s,k),
    D_(s,k)=prod_(j=0)^(k-1)(2s-2j-1).

There is a uniformly large positive region: U>=r/2 has probability at least 1/2 by symmetry, and p1<=2r/(2s-1) has probability at least 1/2 by Markov's inequality and section 3. The two events are independent, hence their intersection has probability at least 1/4. On this intersection, set

    eta=32(d-1)/(r(2s-1)) <= 32/r <= 1/2

using s>=ceil(d/2) and r>=64. Then every t_l=lambda_l Q/U^2 lies in [0,eta], and sum_l t_l/eta <= sum_l lambda_l/Lambda=d/8. Concavity of log(1-t) on [0,eta] gives log(1-t_l)>=(t_l/eta)log(1-eta), so

    prod_l (1-t_l) >= (1-eta)^(d/8) >= 2^(-d/8).

Thus the positive contribution is at least P=(1/4)(r/2)^d 2^(-d/8), and it suffices to show

    N/P <= 4*2^epsilon [16(d-1)/r]^k 2^(d/8) / D_(s,k) < 1.    (3)

The bound improves as r or s increases, so use r=64 and s=k+epsilon. For k>=14, D_(s,k)>=(2k-1)!! (2k+1)^epsilon, and the concavity of log on each interval [j-1,j] yields

    log((2k-1)!!) = sum_(j=1)^k log(2j-1)
        >= integral_0^k log(2v) dv = k log(2k)-k.

Hence (2k-1)!!>=(2k/e)^k>(2k/3)^k. As (d-1)/4<=k/2, inequality (3) is bounded above by

    4 (3/4)^k 2^(k/4) [2*2^(1/8)/(2k+1)]^epsilon
       <= 4 (9/10)^k < 1  (k>=14),

where 2^(1/4)<6/5 and 2*2^(1/8)<3. The remaining 1<=k<=13 are exact finite inequalities: the five pairs (k,epsilon)=(1,0),(1,1),(2,0),(2,1),(3,1) already satisfy section 4's criterion at r=64,s=k+epsilon. For the other 21 pairs, raising (3) at these parameters to the eighth power reduces it to the integer inequality

    (4*2^epsilon)^8 (d-1)^(8k) 2^d < (4^k D_(s,k))^8.

The [replay](../sims/ramanujan-zero-uniform-bands-agent16.py) checks all 21 explicitly. This proves E H_d(U,Q)>0 at every order r>=64 and every shift s>=ceil(d/2), all gaps. Unlike section 4, no degree/order relation beyond the basic moment-multiplier validity condition remains. The theorem is unbounded both in order and in d.

## 6. Exact diagnostics and remaining limitations

[Exact Python replay](../sims/ramanujan-zero-uniform-bands-agent16.py) checks 256 integral coefficient identities through j=30, 1651 direct row/multiplier identities, 390 inverse-power determinant inequalities (orders 2..6, shifts 1..8, three gap patterns, powers up to 4), and 72 full determinant coefficient tests for d=2..10 at admissible shifts and orders 2..5, as well as the 21 exact integer inequalities in section 5 (and the five complementary small cases). All passed. These checks are independent of the analytic arguments and are not an extrapolation to unbounded order.

The uniform theorems leave d>2s, smaller orders at low shifts for high d, the F_0 corner beyond known low bands, and mixed positive z open. The spectral estimate and Hermite sign-region method may support still stronger ranges or companion measures.
