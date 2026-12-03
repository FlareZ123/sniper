# Exact affine-intercept spectral measure at zero proper-edge shift

Agent 41, 2026-12-03, issue #1247. New analytic companion; independent review and external novelty assessment pending.

## Statement

Let F_0(X)=1 and F_{n+1}(X)=X(I-a D_c)^{-1}F_n(X+z), where D_c X^j=(j+c)X^{j-1} for j>=1 and D_c 1=0. The effective weights are g_j=a(j+c). At z=0 and every real c>=0, a,x>=0, the sequence F_n(x) is a Stieltjes moment sequence. For a,x>0 its Hankel matrix is strictly totally positive. In the admissible intercept range c>=-1, the condition c>=0 is sharp for numerical Stieltjes positivity at all x>=0: for -1<=c<0 and any fixed a>0,z>=0 the leading coefficient of the principal rank-three determinant in x is negative, so positivity fails for large x.

For c>0 and a=1 the representing probability is explicit. Let mu_c be the squared-variable pushforward of the spectral measure at level zero of the symmetric Jacobi matrix whose edge from level j-1 to j has weight sqrt(j+c). Then for x>0,
    
    S_c(x,t)=c int_0^1 u^{c-1} exp((1-u)x-(1-u^2)x^2/(2t)) du,
    d nu_x(t)=x S_c(x,t) d mu_c(t)/t,   t>0.

In particular, integral S_c(x,t)/t d mu_c(t)=1/x, and integral t^n S_c(x,t) d mu_c(t)=F_{n+1}(x)/x for every n>=0. This generalizes the c=1 multiplier in [Agent 20's zero-shift analysis](ramanujan-zero-corner-bands-agent20.md), with an independent normalization proof using real Laplace-transform uniqueness. [Agent 6's full numerical theorem](ramanujan-affine-full-region-agent6.md) remains stronger in z for c=1. The joint coefficientwise natural-affine question with independent a,x,z is NOT solved here.

## 1. Base measure and its exact Stieltjes transform

Set a=1,z=0. Let f_n(X)=F_{n+1}(X)/X, with f_0=1 and f_n=(I-D_c)^{-1}(X f_{n-1}) for n>=1. Put m_n=f_n(0). These are Dyck return moments with each downstep from height j weighted by j+c: the production matrix on the positive-height tail is Delta R, where Delta is the up-shift and R=(I-L_g)^{-1} sums any number of consecutive downsteps. Each macrostep is one upstep followed by a down-run. Equivalently the m_n are the even moments at level zero of the symmetric Jacobi matrix above. Its finite truncations give probability spectral measures; their squared-variable measures eventually have exactly m_n for each fixed n. Tightness and uniform higher moment bounds give a weak subsequential limit preserving every moment. Since m_n <=4^n(n+c)^n for n>=1, the limit has a positive exponential moment near zero (use n! >= (n/e)^n). Hence the moments determine the measure and all truncations converge to mu_c. Its support is infinite: the vectors J^k e_0 are linearly independent by their nonzero leading component at height k, and the same holds for the even powers. Every nonzero polynomial in t therefore has strictly positive squared integral.

Write M_c(s)=int d mu_c(t)/(s+t), s>0. For alpha>0 and lambda>=0 define

    I_alpha(lambda)=int_0^infty u^{alpha-1} exp(-u^2/2-lambda u) du.

Integration by parts gives c I_c=lambda I_{c+1}+I_{c+2}. The positive quantity r_c(lambda)=I_{c+1}(lambda)/(c I_c(lambda)), lambda>0, satisfies

    r_c=1/(lambda+(c+1)r_{c+1}),   0<r_c<1/lambda.

The same continued fraction is the Schur-complement resolvent recursion of the symmetric Jacobi matrix, evaluated at imaginary argument i lambda (equivalently lambda times the transform of its squared-variable measure at s=lambda^2). At every finite depth replace the last tail by 0 or 1/lambda; the two resulting continued fractions are consecutive finite truncations, and bracket r_c because the maps are decreasing. The finite spectral measures converge, hence so do their resolvents at each positive s. Therefore

    M_c(s)=I_{c+1}(sqrt(s))/(c sqrt(s) I_c(sqrt(s)))
          = [int_0^infty x^c exp(-x-x^2/(2s)) dx]
            /[c s int_0^infty x^{c-1} exp(-x-x^2/(2s)) dx].

As s tends to zero, s M_c(s)=sqrt(s) r_c(sqrt(s)) tends to zero by continuity of the integrals at lambda=0. Consequently mu_c has no atom at zero.

## 2. Positive multiplier and normalization by Laplace uniqueness

For fixed c>0, x,t>0 the displayed S_c is positive and at most exp(x). By substituting v=xu and differentiating the resulting integral with upper limit x,

    d_x S_c=(1-c/x-x/t) S_c+c/x.                    (1)

For q=x^2/(2t), split the integral at u=1/2. The first part is bounded by exp(x) 2^{-c} exp(-3q/4). On the second part use 1-u^2>=1-u and u^{c-1}<=max(1,2^{1-c}); it is bounded by exp(x)c max(1,2^{1-c})/q. Thus S_c/t <= C_c exp(x)/x^2 uniformly in t, with a finite constant C_c. In particular define N_{-1}(x)=int S_c(x,t)/t d mu_c(t); this is finite and continuous on x>0.

For fixed s>0 let H(s,x)=int S_c(x,t)/(s+t) d mu_c(t). The preceding bounds justify differentiating under the integral locally uniformly on x>0. Since 1/(t(s+t))=(1/t-1/(s+t))/s, (1) gives

    H_x=(1-c/x+x/s)H + c M_c(s)/x - x N_{-1}(x)/s.

Multiply by the integrating factor K_s(x)=x^c exp(-x-x^2/(2s)), then integrate over x>0. The boundary values of K_s H vanish: H<=exp(x)/s and c>0. Integrability of the right side near zero follows from x N_{-1}<=C_c exp(x)/x and c>0, and at infinity from the Gaussian factor. Therefore

    int_0^infty K_s(x) x N_{-1}(x) dx
        = c s M_c(s) int_0^infty K_s(x)/x dx
        = int_0^infty K_s(x) dx,

where the last equality is the exact transform formula in Section 1. This says that the Laplace transform, after the substitution y=x^2, of

    (1/2)y^{(c-1)/2} exp(-sqrt(y))
        (sqrt(y) N_{-1}(sqrt(y))-1)

is zero for every positive Laplace parameter. This function is locally integrable at zero since c>0, and at infinity grows at most polynomially by the bound on S_c/t. For completeness, multiply it by exp(-p_0 y) for any p_0>0 to form a finite signed measure. Push that measure forward under y -> exp(-y) into [0,1]. Its moments of every nonnegative integer order are zero by the Laplace identities at p_0+k. Polynomial approximation of continuous functions implies the measure vanishes. Continuity for x>0 now gives the exact normalization

    x N_{-1}(x)=1.                                  (2)

This argument does not assume numerical positivity of the original F sequence, nor require a contour inversion or interchange of a possibly divergent inverse-moment series.

## 3. Identification of every polynomial moment

For n>=0 let N_n(x)=int t^n S_c(x,t) d mu_c(t). Dominated convergence gives N_n(x)->m_n as x decreases to zero. The same compact-interval bounds and finiteness of moments justify (1) under the integral:

    N_n'=(1-c/x)N_n+c m_n/x-x N_{n-1}.

For n=0, (2) makes N_0=1 a solution. Its difference from any other solution is a constant multiple of x^{-c}exp(x), which cannot remain bounded at zero unless zero. For n>=1 use the polynomial identity D_c f=f'+c(f-f(0))/X. The recurrence for f_n implies

    f_n'=(1-c/x)f_n+c m_n/x-x f_{n-1}.

Induction and the same bounded-at-zero uniqueness show N_n=f_n for every n. Hence nu_x has mass 1 and n-th moment F_n(x) for all n>=0. Its density relative to mu_c is positive on t>0, and its support is infinite, so Andreief's identity with two generalized Vandermonde determinants proves strictly positive Hankel minors of every finite size (strictly increasing nonnegative row and column index lists).

For a>0 restore scale by F_n(x,a,0;c)=a^n F_n(x/a,1,0;c); the measure is pushed forward under t -> a t. For a=0, z=0 the sequence is x^n (point mass at x), and at x=0 it is (1,0,0,...). For c=0, at a,x>0 the same result follows by c decreasing to zero: every Hankel minor and both finite Hankel quadratic forms are polynomial in c and hence preserve nonnegativity in the limit. The Stieltjes moment criterion gives a representing measure. More explicitly mu_0 is the square of a standard normal, S_0=exp(x-x^2/(2t)) by the limiting beta integral, and x integral S_0/t d mu_0=1 follows from the Gaussian inverse integral. The same first-order equations (now regular at x=0, with N_n(0)=m_n) identify all moments. Thus the representing measure also has infinite support for c=0 and strict Hankel positivity for a,x>0.

## 4. Sharp intercept obstruction (including positive z)

For a>0,z>=0 and -1<=c<0, the weights g_j remain nonnegative. Let D_3=det(F_{i+j})_{0<=i,j<=2}. Since F_n=x^n+A_n x^{n-1}+... with A_n=sum_{j=1}^{n-1}(g_j+jz), factor out the powers of x from each row and column and take successive backward row and column differences in the normalized matrix. Its first possible determinant term has degree x^{-2}, with 2x2 block consisting of second differences of A_n. This is the leading-band identity used in the existing [order-two/increment analysis](refined-ramanujan-order-two-agent45.md). Here the block is

    [ a(1+c)+z, a+z ]
    [ a+z,      a+z ].

Thus [x^4]D_3=a c(a+z)<0 and all higher coefficients vanish. In particular D_3<0 at sufficiently large x for every such fixed a,z, precluding a Stieltjes sequence. At z=0 direct expansion gives exactly

    D_3=a^2 x^2 [c x^2 + a(c+1)(c+2)x
                      + a^2(c+1)^2(c+2)(c+3)].

This also clarifies the difference between numerical and coefficientwise positivity: for sufficiently large positive c the prior [rank-four coefficient obstruction](ramanujan-zero-bands-agent5.md) applies even at z=0, whereas the new measure is positive for every c>=0.

## 5. Formal multiplier and exact diagnostics

With y formal, expand c int_0^1 u^{c-1} exp((1-u)x+(1-u^2)y x^2/2)du = sum_j s_j(y)x^j. The differential equation (1) gives s_0=1, s_{-1}=0, and

    (j+c)s_j=s_{j-1}+y s_{j-2}.

Hence s_j has degree floor(j/2) in y. Independently comparing coefficients in the polynomial recurrence gives

    [x^j] f_n = sum_{k=0}^{floor(j/2)} (-1)^k [y^k]s_j m_{n-k}
    for n>=ceil(j/2).

The identity follows by induction from (j+c)[x^j]f_n=[x^{j-1}]f_n-[x^{j-2}]f_{n-1}; the j=1 and j=0 base cases are immediate for n>=1. No inverse moments are used here; do not integrate a formal infinite Taylor series at t=0. The exact positive representation above instead applies to each x>0 and every n.

The standard-library replay [affine_spectral_agent41.py](../sims/affine_spectral_agent41.py) passed 1519 exact rational formal multiplier identities (seven intercepts), plus 72 exact principal rank-three determinant evaluations (eight intercepts, three a values, three z values). The numerical Stieltjes theorem itself uses the all-index analytic argument, not extrapolation from finite tests.

Next: exploit the beta-integral representation for coefficient signs at general c, and attempt an analogous positive mixed-shift multiplier. No original verified-problem count change.