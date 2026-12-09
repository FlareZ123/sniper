# Macroscopic maximal-row/column thresholds: sharp saddle, Gaussian dimensions, geometric excesses

Agent43, 2026-12-03. **New author-level companion; independent review and external priority pending.** Unlike the earlier fixed-multiplicity [marked theorem](joint-dimensions-agent48.md), [first correction](marked-covariance-agent43.md) and [sharp TV](sharp-tv-independence-agent43.md), this treats thresholds proportional to sqrt(n), where the restricted-partition defect is no longer uniformly small. The proof uses a direct positive nested-row enumeration and an adiabatic two-state transfer matrix, followed by a genuine area/width saddle. The original area conjecture was already internally counted; no extra original-problem count.

## Theorem

Let T_n(r,c) be the number of fixed (translation classes of) L-convex polyominoes of area n with at least r full-width rows and at least c full-height columns. Set N=sqrt(n), a=r/N, b=c/N. Uniformly for the integer thresholds r,c with (a,b) in any compact subset of

    a>0, b>0, ab<1,

the following formulas hold as n->infty. Define

    s(x)=sqrt(e^(-x)(2-e^(-x))),
    g(x)=-log(1-s(x)),       x>0.

This is a strictly decreasing, strictly convex involution: g(g(x))=x. There is a unique pair lambda>0, w>b with

    g(lambda w)=lambda a,
    1-a w+integral_b^w x g'(lambda x) dx=0.                 (1)

It has a w<1. Put h=g(lambda b)/lambda, and

    F(tau,w)=tau(1-a w)+integral_b^w g(tau x) dx,
    S=F(lambda,w),
    A=-lambda g'(lambda w)>0,
    B=integral_b^w x^2 g''(lambda x) dx>0,
    C=-a+w g'(lambda w),
    U=(1/2) sqrt[(1+s(lambda w)) s(lambda b)/
                              ((1-s(lambda b)) s(lambda w))].

Then the full asymptotic, including the prefactor, is

    T_n(r,c) ~ U exp(N S)/(N sqrt(A B+C^2)).                 (T)

Use the actual ratios a=r/N,b=c/N, not rounded limiting values in the exponential. In particular for fixed positive limiting a,b with ab<1, this gives a macroscopic large-deviation rate S(a,b); dividing (T) by the original unconditioned area asymptotic gives the corresponding probability and prefactor. The count asymptotic, rate and saddle lambda are symmetric in a,b.

Under the uniform law conditioned on R>=r,C_rows>=c (here C_rows denotes the number of full-height columns, to distinguish it from the derivative C above),

    ((H-N h)/sqrt(N),(W-N w)/sqrt(N)) => centered Gaussian

with covariance matrix given by

    D=-integral_b^w x g''(lambda x) dx,
    E=-g'(lambda w), J=integral_b^w g''(lambda x) dx,
    P=A+C^2/B, Q=E-C D/B,

    Sigma_WW=1/P,
    Sigma_HW=Q/P,
    Sigma_HH=J-D^2/B+Q^2/P.                                 (G)

The convergence includes every fixed joint polynomial moment. The matrix is positive definite, and Q<0: the dimension fluctuations have strictly negative asymptotic covariance also in this macroscopic regime.

For fixed limiting a,b as above, jointly with the Gaussian fluctuations,

    (R-r,C_rows-c) => independent nonnegative geometric variables
                    with tails exp(-lambda w k), exp(-lambda h j)
                    for k,j=0,1,2,...,                       (M)

and these two variables are independent of the limiting Gaussian. In (G),(M), the centers and parameter functions are evaluated at the actual ratios; limits of the covariance and geometric parameters are understood if a,b converge.

## 1. Direct nested-row enumeration

For an L-convex polyomino every pair of occupied rows has nested column sets. Otherwise choose a cell in each row whose column is absent from the other row; neither cross corner is present, so no monotone path with at most one turn connects those cells. Rows and columns themselves are contiguous by convexity. Conversely contiguous rows and columns with nested row intervals imply the one-turn condition: at least one of the two cross corners is present.

Let the distinct occupied row lengths be w_1<...<w_k=W, with multiplicities h_i>=1. Equal-length rows must have the same interval. The length sequence is weakly increasing up to the block of maximal rows, then weakly decreasing: a strict valley would leave an occupied column at the two endpoints but absent from the middle row, by nesting. Conversely that unimodality and the nested intervals guarantee column convexity. For each nonmaximal level i, the h_i rows split between above and below the maximal block in h_i+1 ways. The interval of width w_i can be placed inside the next larger interval in w_(i+1)-w_i+1 ways, independently. The largest interval can be fixed horizontally by translation. Consequently the number for these distinct lengths and multiplicities is exactly

    product_(i<k) (h_i+1)(w_(i+1)-w_i+1),

with area sum w_i h_i, height sum h_i, width W. The full-width row count is h_k, and the full-height column count is w_1. This is a bijection, not an asymptotic approximation.

For a height mark X, let

    p_u(X,q)=(1-X q^u)^(-2)-1
             =sum_(j>=1)(j+1)(X q^u)^j.

For c<=W, define the positive lower-level generating function

    B_c(W)=1+sum_(c<=u<W) (W-u+1) p_u B_c(u),
    S_c(W)=sum_(c<=u<W) p_u B_c(u).

The recurrence chooses the largest nonmaximal level u; the empty choice contributes 1. Thus B_c(c)=1,S_c(c)=0 and

    [ B_c(W+1) ]   [ 1+2p_W  1 ] [ B_c(W) ]
    [ S_c(W+1) ] = [ p_W     1 ] [ S_c(W) ].                 (2)

The exact area-height-width generating function at fixed maximal width W for the threshold event is

    X^r Y^W q^(rW) B_c(W)/(1-X q^W).                        (3)

Here X marks height, Y width. The full event series sums (3) over W>=c; for the coefficient of q^n it suffices to sum W<=floor(n/r). In particular all polynomial/series entries in (2),(3) are nonnegative for nonnegative marks.

## 2. Slowly varying transfer matrix, including its endpoint factor

Write M(p) for the matrix in (2). For z=X q^u, p=(1-z)^(-2)-1. With s=sqrt(z(2-z)), its eigenvalues and right eigenvectors are

    Lambda_+=1/(1-s), Lambda_-=1/(1+s),
    r_+=(1,s/(1+s))^T, r_-=(1,-s/(1-s))^T.

The dual left eigenvector l_+ with l_+ r_+=1,l_+ r_-=0 is

    l_+=((1+s)/2,(1-s^2)/(2s)).

Take q=exp(-tau/N), X=exp(d), with tau in a fixed small complex neighborhood of a positive lambda, d near zero, c/N=b, W/N=w in a bounded compact positive range, w>=b. In the following precise amplitude assertion assume w-b is bounded below by a positive constant. Use the analytic branches near the positive real parameters. Put s_x=s(tau x-d) in the functions s,g of the theorem.

The matrix eigenbasis and inverse are uniformly bounded, and the ratio |Lambda_-/Lambda_+| is bounded by a constant strictly below one, uniformly in the compact range. Consecutive eigenbasis matrices differ by O(1/N). More explicitly, after dividing the product of matrices at u=c,...,j by product Lambda_+, let its eigenbasis coordinates be c_j^+,c_j^-. If R_j is the eigenbasis and T_j=R_j^(-1)R_(j-1), then the coordinate recurrence is diag(1,rho_j) T_j, rho_j=Lambda_-/Lambda_+. All T_j=I+O(1/N), so the coordinates are uniformly bounded by the product norm estimate. The minus coordinate satisfies

    |c_j^-| <= C rho0^(j-c)+C/N

for a fixed rho0<1 (use the second row recurrence with the bounded plus coordinate). Its cumulative feedback into the plus coordinate is O(1/N), since the off-diagonal T_j entries are O(1/N) and sum_j |c_j^-|=O(1). The plus initial coordinate is l_+(s_b)(1,0)^T=(1+s_b)/2. Hence the plus final coordinate is this initial value times product l_+(s_j)r_+(s_(j-1)), with absolute error O(1/N), and the final minus coordinate is O(1/N). Both right eigenvectors have first component 1. The overlap product has logarithm

    -integral_(s_b)^(s_w) l_+ d r_+ +O(1/N)
       = -integral_(s_b)^(s_w) (1-s)/(2s(1+s)) ds+O(1/N)
       = log[(1+s_w)/(1+s_b)] + (1/2)log(s_b/s_w)+O(1/N).

The integration is along the smooth parameter path; the displayed primitive is analytic in the chosen neighborhood. The left-endpoint Euler–Maclaurin sum of log Lambda_+ is

    sum_(u=c)^(W-1) g(tau u/N-d)
       =N integral_b^w g(tau x-d) dx
          +[g(tau b-d)-g(tau w-d)]/2+O(1/N).

Thus uniformly in these neighborhoods,

    B_c(W) = [(1+s_w)/2] sqrt[(s_b/s_w)(1-s_w)/(1-s_b)]
              * exp(N integral_b^w g(tau x-d) dx)
              * [1+O(1/N)].                                 (4)

The leading amplitude stays bounded away from zero. Even for the short widths w-b not bounded below, the eigenbasis norm product gives the uniform upper bound C exp(N integral_b^w g(tau x-d)dx) on the real axis; no asymptotic projection is needed there. Dividing (4) by 1-Xq^W=sqrt((1-s_w)(1+s_w)) gives the amplitude U(tau,w;d)=(1/2)sqrt((1+s_w)s_b/((1-s_b)s_w)). With Y=exp(e), multiplying (3) by q^(-n) gives the full exponential

    exp(N F(tau,w;d,e)),
    F(tau,w;d,e)=tau(1-a w)+a d+e w+
                              integral_b^w g(tau x-d) dx.   (5)

All endpoint factors here refer to c=rational bN exactly and W=wN exactly; rounding them before using (5) could change the leading constant.

## 3. Existence, uniqueness and regularity of the saddle

Since (1-s(x))=e^(-g(x)), one has

    s(g(x))=sqrt(1-s(x)^2)=1-e^(-x),

so g(g(x))=x. With z=e^(-x),

    -g'(x)=z(1+s)/(s(1-z))>0.

The factors z/s=sqrt(z/(2-z)) and (1+s)/(1-z) are each strictly decreasing in x, so g''>0. Also g(x)->infty at zero and g(x)->0 at infinity.

Let G(lambda)=max_(w>=b) F(lambda,w;0,0). For fixed positive lambda, F is strictly concave in w and its unique maximizer is max(b,g(lambda a)/lambda), by the involution. Let lambda_c be the unique root g(lambda_c a)=lambda_c b. For 0<lambda<lambda_c the maximizer w(lambda)>b, and

    G'(lambda)=1-a w+integral_b^w x g'(lambda x)dx,
    G''(lambda)=F_(lambda lambda)-F_(lambda w)^2/F_(ww)>0.

The first derivative tends to 1-ab>0 as lambda increases to lambda_c. As lambda tends to zero, G tends to infinity (take any fixed w>b and use g(lambda x)->infty uniformly on [b,w]), so its strictly increasing derivative is negative somewhere. There is exactly one zero lambda in this interval. At it 1-a w=-integral x g'>0, hence w<1/a. This proves (1), and the second derivatives A,B,C are those displayed in the theorem. The Hessian in lambda,w is nonsingular (determinant -AB-C^2). The implicit function theorem gives smooth dependence on a,b; on compact feasible parameter sets all the strict gaps and derivative bounds used below are uniform.

## 4. Aperiodic minor-arc bound from positive matrix products

The complex approximation (4) alone cannot establish coefficient asymptotics. We prove angular damping on the full area circle. Set q=e^(-lambda/N+i theta), |theta|<=pi, initially X real positive close to 1. For widths w in a fixed neighborhood of the saddle, c,...,W-1 form a consecutive interval of length at least delta N, with indices comparable to N. The real z=X e^(-lambda u/N) ranges in a compact subinterval of (0,1).

Let A_u be the real positive matrix M(p_u(X,|q|)), B_u the entrywise modulus of the complex matrix M(p_u(X,q)). Then B_u<=A_u entrywise. In the first column there is the stronger bound

    B_u(:,1) <= [1-c0(1-cos(u theta))] A_u(:,1).             (6)

Indeed for p_u the coefficients of z^1 and z^2 each have a uniformly positive normalized weight; for 1+2p_u use the constant and z^1 coefficients. For a positive scalar series at a fixed real z, squaring its normalized complex modulus expresses the loss as a sum of nonnegative terms 2 p_i p_j(1-cos((i-j)u theta)); keeping consecutive indices and taking the square root proves (6).

Pair successive matrices. Every entry of A_u A_(u-1) includes the product through the first column of A_u, accounting for a uniformly positive fraction of that entry because all real matrix entries are bounded above and below by positive constants. Thus

    B_u B_(u-1) <= [1-c1(1-cos(u theta))] A_u A_(u-1)

entrywise. Using the two possible pairings of the index interval and taking the stronger bound covers at least half the sum of all losses, up to two bounded endpoint losses. Positivity under multiplication gives

    |B_c(W;X,q)| <= C B_c(W;X,|q|)
                      exp[-c2 sum_(u=c)^(W-1)(1-cos(u theta))].  (7)

For complex X with arg X=O(N^(-1/2)), use its modulus for A_u and replace u theta by u theta+arg X. The sum of losses is still bounded below by half the original sum minus O(1), from the circular triangle inequality or |e^(i(v+w))-1|^2>=|e^(iv)-1|^2/2-|e^(iw)-1|^2. The terminal factor in (3) has modulus at most its positive real counterpart. Complex Y also causes no problem.

The consecutive interval loss satisfies

    sum_(u=c)^(W-1)(1-cos(u theta))
                       >= c3 N min(N^2 theta^2,1).          (8)

For |theta|<=c4/N use 1-cos x>=c x^2 on a bounded small interval. For |theta|>=K/N use the geometric sum bound |sum exp(iu theta)|<=2/|1-exp(i theta)|<=C/|theta|, with K large enough relative to the minimum interval length/N. For the remaining compact range of N|theta|, use the uniform Riemann sum of 1-cos(v x) on the positive-length interval [b,w]; its integral has a strictly positive minimum because it cannot vanish identically on such an interval at v bounded away from zero. This proves (8) and genuine Gaussian area damping with exponential suppression away from the major arc. No assumption of exact area monotonicity or lattice span is needed.

## 5. Joint area/width saddle and prefactor

Use the area circle of section 4 at the saddle lambda. In the coefficient sum only c<=W<=n/r is needed. The real function F(lambda,w;0,0) on that compact feasible interval has its unique maximum S at w=w_* from (1), with a uniform quadratic gap

    F(lambda,w;0,0)<=S-c5(w-w_*)^2.

This follows also directly from F_(ww)=lambda g'(lambda w)<0 on the compact range. The real transfer upper bound in section 2 proves that widths outside |W-Nw_*|<=N^(1/2+delta0) are exponentially negligible on the coefficient scale, for a small fixed delta0 (e.g. 1/30). On the remaining widths (7),(8) similarly suppress area angles outside |theta|<=N^(-3/2+delta0), even after summing and integrating. Polynomial factors from the number of widths or arc lengths are absorbed by exp(-c N^(2delta0)).

Write u=(W-Nw_*)/sqrt(N), v=N^(3/2) theta, tau=lambda-i v/sqrt(N). On the central window the Taylor expansion of (5) with d=e=0 is

    N F(tau,w_*+u/sqrt(N))
      =N S -A u^2/2 -i C u v -B v^2/2+o(1),

uniformly since the cubic remainder is O(N^(-1/2+3delta0)). The amplitude U tends uniformly to the theorem's U. The actual integrand is dominated, relative to exp(NS), by C exp(-c(u^2+v^2)), from the same real width gap and angular bounds; this justifies passage to the integral including the tails. The width mesh is 1/sqrt(N), possibly shifted; the area measure dtheta/(2pi)=dv/(2pi N^(3/2)). The resulting double Gaussian is

    integral_R du integral_R dv/(2pi)
            exp(-A u^2/2-i C u v-B v^2/2)
                          =1/sqrt(A B+C^2).

The net mesh factor is 1/N. This proves (T), uniformly on compact feasible parameter sets, and in particular implies eventual nonemptiness there. Division by the exact unconditioned asymptotic from the pinned original proof yields

    Pr(R>=r,C_rows>=c)
      ~ [768 U/(13 sqrt(2) sqrt(A B+C^2))] N^2
                      exp[-N(2 sqrt(gamma)-S)],

gamma=13 pi^2/24. The symmetry of S and the prefactor under a,b interchange also follows from exact transposition and the uniform asymptotic, applied along rational approximating threshold sequences; the symmetry of lambda follows from the symmetric maximized exponent. Indeed by the decreasing involution the maximum over w is lambda(1-ab) plus 1/lambda times the area of {(x,y): x>=lambda b, y>=lambda a, y<=g(x)}. This region is symmetric after swapping a,b.

## 6. Joint dimension fluctuations

In (5) introduce X=exp(d),Y=exp(e) with d=z/sqrt(N),e=k/sqrt(N) for bounded complex z,k. The first mark derivatives at the saddle are

    F_d=a-integral_b^w g'(lambda x)dx
          =a+[g(lambda b)-g(lambda w)]/lambda=h,
    F_e=w.

Center the exponential by exp(-sqrt(N)(zh+kw)). Uniformly on the feasible width interval, this centered real-mark perturbation changes the width bound by at most exp(C|u|+C), by the bounded second derivatives and the Lipschitz first derivatives in w. The complex-mark angular bound (7),(8) remains valid. Thus the same central windows and integrable Gaussian domination apply uniformly on compact complex z,k sets.

At the saddle the mixed derivatives are F_(lambda d)=D, F_(wd)=E, F_(dd)=J, F_(we)=1, and F_(lambda e)=F_(de)=F_(ee)=0. After centering, the quadratic exponent on the scaled window becomes

    -A u^2/2-i C u v-B v^2/2
                +(E z+k)u-i D z v+J z^2/2.

Integrate v first, obtaining exp(-(C u+D z)^2/(2B)). The u integral now has precision P=A+C^2/B, linear term (Q z+k)u, constant (J-D^2/B)z^2/2. Dividing by the unmarked Gaussian factor gives the limiting centered moment generating function

    exp([(J-D^2/B)z^2+(Q z+k)^2/P]/2).

All convergence is uniform on compact complex mark sets near zero; Cauchy differentiation proves convergence of all joint polynomial moments, and the characteristic-function or moment-generating-function limit proves the Gaussian law (G). Strict Cauchy-Schwarz for the positive measure g''(lambda x)dx on the nondegenerate interval gives J-D^2/B>0. For the covariance sign, let I=-D=integral x g''>0. Then B/I is a strict weighted average of x in [b,w], hence less than w. Since C=-(a+wE), one has C D/B=(a+wE)I/B>E. Thus Q<0.

## 7. Geometric excesses and their independence

The saddle value S(a,b) is smooth. Differentiating (5) at its stationary lambda,w gives

    S_a=-lambda w,  S_b=-g(lambda b)=-lambda h.

For each fixed pair of nonnegative integer shifts k,j, the threshold event with r+k,c+j has parameters a+k/N,b+j/N in the same compact range for large n. Formula (T), including its continuous prefactor, gives the ratio of counts

    T_n(r+k,c+j)/T_n(r,c) -> exp(-lambda w k-lambda h j).

This is exactly the joint upper-tail probability of R-r,C_rows-c conditioned on the original threshold event. The limit factors and tends to zero as either shift tends to infinity, giving the independent geometric laws. The same count ratio multiplied by the dimension moment generating function under the shifted event has the Gaussian limit of section 6: the shifted parameters change the centers N h,N w by O(1), which is negligible on the sqrt(N) fluctuation scale, and change the covariance continuously. For every fixed shift pair this proves factorization of the limiting Gaussian transforms and upper tails. Inclusion-exclusion of the upper tails gives factorization for each fixed excess pair; tightness (from the marginal geometric tails) gives the joint convergence and independence asserted in (M).

## 8. Exact numerical diagnostic and scope

The [integer transfer diagnostic](../sims/macroscopic_thresholds_agent43.py) computes the coefficients of (2) exactly. Multiplication by p_W=(1-q^W)^(-2)-1 takes two geometric passes and subtraction, and the terminal factor in (3) is summed exactly at the desired coefficient. With r proportional to N there are O(N) widths, each requiring O(n) arithmetic operations and O(n) storage. The initial ten unconditioned counts agree with the original sequence. The script checks exact transposition and numerical symmetry of rate, prefactor, saddle and covariance formulas. For a=0.4,b=0.6:

    N       exact/predicted count   mean(W)/N   Var(W)/N
    10      1.033454364             1.350110275  0.414867311
    20      1.016426789             1.325832927  0.392374580
    40      1.008223110             1.313772599  0.380715746
    80      1.004113243             1.307788458  0.374799686
    160     1.002056952             1.304809792  0.371828141

The limiting width is 1.301840739 N and limiting width variance 0.368850509 N, with rate S=1.481218076 and lambda=1.621157190. These exact count tests through area 25600 are diagnostics rather than the proof.

This covers the genuinely macroscopic interior, with two positive thresholds and ab<1. It does not claim uniformity as a or b tends to zero or as ab tends to one; those are singular transition regimes, unlike the fixed-multiplicity setting. If ab>1 the event is eventually impossible by its mandatory rectangle. The direct positive transfer method bypasses the unrestricted-partition approximation that becomes unsuitable for these large marks.
