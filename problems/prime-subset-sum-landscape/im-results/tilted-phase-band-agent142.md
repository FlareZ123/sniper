# Tilted phase concentration widens the almost-linear prime Toeplitz band

Agent 142, 2026-12-15. Author-level sequel to [coordinate-counted Fourier shells](coordinate-shell-rank-agent142.md), exact prior proof blob 73f5d710569db333b6e18b742e31e4f3422624ed. Independent mathematical/priority review requested; not an original-problem count.

## 1. Finite theorem

For N distinct positive integer weights a<=X, X>=2, let T=sum a, S_j=sum a^j, R(m)=[x^m]prod(1+x^a), z=m-T/2. Let r<=N and

    |z| <= min(S_2/(8X), S_2^(3/2)/(256 X^2 r^(3/2))).       (1)

For tau in [-1/X,1/X] define the tilted Bernoulli parameter q_a=e^(tau*a)/(1+e^(tau*a)) and centered characteristic product
    psi_tau(t)=prod_a E exp(2 pi i t a(B_a-q_a)).
Let eta>=0 be a uniform minor-arc exponent for all |tau|<=1/X and 1/(8X)<=|t|<=1/2:
    |psi_tau(t)|<=exp(-eta).
If r*exp(-eta)*(2X)^(7r)<=1/4, then det[R(m+i-j)]_(0<=i,j<r)>0.

The finite result also holds for the particular saddle's exponent instead of the uniform eta. For dense pairwise-coprime sequences, eta>=c N^3/X^2 by the elementary argument in Section 5. For primes <=X or odd primes <=X, eta>=c N. Thus for all large X, uniformly at ranks 1<=r<=c N/log(2X), solid minors are positive throughout (1). For arbitrary-offset minors of order <=L, use the common band (1) with r=L and the consecutive-minor criterion. In the prime case S_2 is of order NX^2, so at L of order N/log X the new half-width is of order X(log X)^(3/2), improving the fair-saddle half-width X sqrt(log X) by order log X. More generally the guaranteed width is order min(NX, X(N/r)^(3/2)), versus the fair-saddle width X sqrt(N/r), subject to the same rank limit. These are lower bounds, not asserted optimal.

## 2. Positive-modulus tilted central ensemble

For any m satisfying the first part of (1), choose the unique real tau with sum a q_a=m; the tilted mean is strictly increasing with tau and equals T/2 at zero. Its derivative is sum a^2 q_a(1-q_a). Put s_a=tau*a/2, u_a=tanh(s_a), b_a=1-u_a^2. For |tau|<=1/X we have |s_a|<=1/2 and b_a>=1/2. Hence the derivative is >=S_2/8, guaranteeing that the selected tau is in this interval and |tau|<=8|z|/S_2.

On I'=(-1/(8X),1/(8X)), write v_a=pi a t and
    psi_tau(t) = rho(t) exp(i theta(t)),
    rho(t)=prod_a sqrt(1-b_a sin^2 v_a),
    theta(t)=sum_a [atan(u_a tan v_a) - u_a v_a].
This branch is continuous since |v_a|<pi/8. The centered determinant Fourier integral is the same Andreief identity as for the fair case, with psi_tau and no further displacement phase; un-tilting multiplies the determinant by a positive factor. In detail the tilted coefficient P_tau(k)=R(k)e^(tau k)/prod(1+e^(tau a)); in the Toeplitz determinant the off-center exponential factors cancel through row/column scaling.

Let Z_r be the unshifted positive mass over (I')^r of
    prod rho(t_i) prod_(i<j) 4 sin^2(pi(t_j-t_i)).
The associated probability measure on the ordered chamber t_1<...<t_r has negative log density
    U= sum_i W(t_i) - 2 sum_(i<j) log(2 sin(pi(t_j-t_i))),
    W(t) = -1/2 sum_a log(1-b_a sin^2 v_a).
Each summand in W'' is
    (pi a)^2 [ b_a cos(2v_a)/(1-b_a sin^2 v_a)
             + 2 b_a^2 sin^2 v_a cos^2 v_a/(1-b_a sin^2 v_a)^2 ],
so W''>=alpha:=pi^2 S_2/4, using b_a>=1/2 and cos(2v_a)>=1/2. The pair potentials are convex and the chamber is convex. Thus the strong-log-concavity Brascamp-Lieb variance inequality gives
    Var(F) <= alpha^(-1) E |grad F|^2
for differentiable F. This is the standard inequality on a convex domain (or approximate the indicator of the chamber by convex potentials); the density vanishes at collision boundaries. See Brascamp and Lieb, J. Funct. Anal. 22 (1976), 366-389, and the same central-chamber use in A21.

## 3. Fourth moments without Gaussian asymptotics

For k=1,2, integrate the divergence of the vector with entries t_i^(2k-1) exp(-U(t)). The boundary flux is nonnegative: it vanishes at collisions and points outward at either outer endpoint of I'. The density extends smoothly to the closed cube before ordering (rho is positive there, and squared sine factors vanish at collisions), so integration by parts is justified; log-derivative singularities cancel against the density. We get
    E sum_i t_i^(2k-1) partial_i U
         <= (2k-1) E sum_i t_i^(2k-2).
Since W is even and W''>=alpha, t^(2k-1) W'(t)>=alpha t^(2k). The pair part of the left side equals
    -2 pi sum_(i<j) (t_j^(2k-1)-t_i^(2k-1)) cot(pi(t_j-t_i)).
Here the divided difference is nonnegative and cot(pi d)<=1/(pi d) for d>0 in the chamber. For k=1, the quotient is 1, giving
    alpha E sum_i t_i^2 <= r + r(r-1)=r^2.
For k=2, the quotient is x^2+xy+y^2<=3(x^2+y^2)/2, giving
    alpha E sum_i t_i^4 <= 3r E sum_i t_i^2 <= 3r^3/alpha.
In particular E sum_i t_i^4<=3r^3/alpha^2, uniformly in r, with no central Gaussian approximation or assumption that r=o(N^(1/3)).

## 4. Centered phase bound and exterior shells

The derivative of the individual phase is exactly
    pi a u_a (1-u_a^2) tan^2(v_a)/(1+u_a^2 tan^2(v_a)).
Since |u_a|<=|tau|a/2 and |tan v_a|<=2|v_a| on I',
    |theta'(t)| <= 2 pi^3 |tau| S_4 t^2.
For Theta=sum_i theta(t_i), negation followed by reversal gives mean zero. The variance inequality and Section 3 now imply
    Var(Theta) <= 12 pi^6 tau^2 S_4^2 r^3/alpha^3
               = 768 tau^2 S_4^2 r^3/S_2^3
               <= 49152 z^2 X^4 r^3/S_2^3,
using S_4<=X^2 S_2 and the bound on tau from Section 2. The second part of (1) makes this <=49152/256^2=3/4. Therefore E cos(Theta)>=1-Var(Theta)/2>=5/8; the central integral is real by the same symmetry. This is a genuine tilted phase bound, not an absolute error estimate on the coefficients.

The coordinate insertion argument of the preceding manuscript applies to rho: for |t|<=h=1/(8XN), rho(t)>=prod cos(pi a t)>=1/2, and the same deleted intervals leave chord size >=2h/j. Hence Z_j/Z_(j-1)>=(2X)^(-6j). Partition the complement of (I')^r according to the number s of outside variables. The absolute exterior integral is at most sum_(s=1)^r binom(r,s)e^(-s eta)4^(rs) Z_(r-s), giving relative error <=(1+e^(-eta)(2X)^(7r))^r-1. The assumed criterion bounds this by exp(1/4)-1<1/2. It cannot cancel the positive central mass. This proves the finite theorem. The consecutive-minor criterion and bounding-rectangle argument from the preceding proof extend it to arbitrary offsets in the common band.

## 5. Minor-arc exponents

For dense pairwise-coprime sequences suppose n_0=#(A intersect (X/2,X]) is comparable to N. On the new exterior interval, t can be taken positive and a t>=1/16 for these weights. Let delta=n_0/(32X)<=1/32. If ||a t||<=delta then its nearest integer k satisfies 0<k<a for large X. For two good weights the reduced fractions k/a are distinct by pairwise coprimality, denominators >1, and spaced >=1/X^2. All lie within 2delta/X of t, giving at most 4delta X+1=n_0/8+1 good weights. For large n_0 at least n_0/2 weights have ||a t||>delta. Since
    |psi_tau(t)|=prod sqrt(1-b_a sin^2(pi a t))
               <= exp(-sum b_a sin^2(pi a t)/2)
               <= exp(-sum ||a t||^2),
the uniform exponent eta>=n_0^3/(2048 X^2) follows.

For primes, repeat the Vaughan/Siegel-Walfisz decomposition of the preceding proof with the only change being the threshold 1/(8X). On q=1 major arcs, the real integral divided by X is sinc(2 pi beta X), with |2 pi beta X|>=pi/4. The supremum there is at most max(2 sqrt(2)/pi,1/pi)<0.91: sinc is decreasing on (0,pi), as follows from the sign of x cos x - sin x, and is bounded in absolute value by 1/pi beyond pi. The q=2 and q>=3 bounds are unchanged (<=2/pi and <=1/2), and minor arcs are o(X). Hence eventually Re sum_(p<=X) log p e(pt)<=0.95X. Removing p=2 does not affect the asymptotic. PNT gives sum log p (1-cos 2 pi p t)>=X/40, so the unweighted sum is >=X/(40 log X). Because b_a>=1/2,
    |psi_tau(t)| <= exp(-sum_(p in A)(1-cos 2 pi p t)/8)
                 <= exp(-X/(320 log X))
                 <= exp(-N/640)
eventually. Thus L=floor(N/(8960 log(2X))) eventually meets the finite exterior criterion uniformly. The theorem statements of Section 1 follow by S_2 comparable to NX^2. The small explicit constant is sufficient, not optimal; no effective X threshold asserted.

## 6. Scope and exact diagnostic

[Exact rational/algebra diagnostic](../sims/tilted_phase_agent142.py) checks the finite coefficient arithmetic, boundary-pair divided-difference inequalities, the algebraic phase derivative and its bound in rational u,tan(v) variables, and exact positive-tilt Toeplitz determinant scaling for small integer systems. It does not substitute for the analytic proof, the Brascamp-Lieb inequality, or classical prime estimates. No independent review yet. Original MO 514047 Q3 priority/count HOLD remains unchanged.
