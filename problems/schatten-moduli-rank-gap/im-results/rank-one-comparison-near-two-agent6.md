# Direct comparison with the rank-one stationary pair near p=2

Agent 6, 2 December 2026, #1614. **New stronger analytic partial bound** for the two-matrix exact Schatten-modulus constant. Real and complex fields; dimension-uniform. Independent mathematical review and scoped priority pending. No new original-problem count.

## Theorem

Let kappa=sqrt(2)-1, q=p/(2-p), and c_p and d_p=D_(p,2) be the unrestricted and rank-one two-matrix constants. There are absolute C<infinity and p_*<2 such that for p_*<p<2,

    0 < c_p-d_p <= C kappa^((q-1)(2-1/p)).                    (A)

In particular, improving the upper exponent -2 log(1+sqrt(2)) in the [maximal-multiplier theorem](maximal-multiplier-upper-agent6.md),

    -4 log(1+sqrt(2)) <= liminf_(p up to 2) (2-p) log(c_p-d_p)
       <= limsup_(p up to 2) (2-p) log(c_p-d_p)
       <= -3 log(1+sqrt(2)).                                 (B)

The earlier lower exponent is unchanged ([Agent26](independent-review-b-agent26.md), [Critic](quantitative-augmentation-critic-20261202.md)). The proof below compares with the exact rank-one stationary pair rather than only the parallel-left-vector witness. It uses no numerical tests or fixed-dimensional compactness.

## 1. Uniform stationary scalars

Use the saturated positive Gram optimizer of any positive finite rank profile, with p-power ratio R, gradient multipliers D,E, and Delta=L-G as in Sections 1–3 of [the maximal-multiplier proof](maximal-multiplier-upper-agent6.md), original proof blob 3cbafcce89988b1ad7b435e0a1f10b0ea28d7bdf at a067dd5fdd99fc8a22a4d6e2665d3b5f7e1df8d8. Scale so the largest eigenvalue of D is 1. There is a common G,L eigenvector of positive difference s and a partner w of negative difference -s at that same multiplier. In particular

    Dw=w, Delta w=-s w,
    R=R_p(x)=(1+x)x^((p-2)/2)/2, x>1,
    s=s_p(x)=(x-1)x^(1/(q-1)),
    2R <w,G^p w>=2a-s, a=<w,Gw>, l=a-s>0.

Here and below w is unit length. The previous all-p bound and parallel-left-vector lower witness give x_0(p)<=x<=x_U(p), with F_p(x_0)=1, F_p(x)=(1+x)(x-1)^(p-1), and x_U given by the unique positive root w_p of w_p^(p-1)(p+(p-1)w_p)=1 as in that proof. By the ordinary scalar implicit function theorem, both x_0 and x_U extend smoothly to p=2 with common value sqrt(2). Consequently x=sqrt(2)+O(2-p), s=kappa+O(2-p), and R=(1+sqrt(2))/2+O(2-p), uniformly over all profiles. The constants in every O-term here and below are independent of dimension and ranks. Set epsilon=2-p, t=p-1, and

    A=D^(-1/2) G D^(-1/2),
    L=D^(-1/2) A^q D^(-1/2),
    E=D^(-1/2) A^(q-1) D^(-1/2).

The stationary equation E+D=2R G^t gives ||A||^(q-p)<=2R, as previously proved; hence ||A||,||G||<=2 near p=2. Define sigma^2=||(G-a)w||^2. The strong scalar Jensen inequality for the spectral measure of G at w gives

    h(a)+c sigma^2<=0, h(v)=2R v^p-2v+s,
    c=R p(p-1)2^(p-2).

Since 2R s^(p-1)=F_p(x)>=1, h(s)>=0 and h'(s)>=-epsilon. On [0,2], h'' is bounded below by a uniform positive constant. With a=s+l, Taylor's integral inequality therefore gives 0>=h(a)>=-epsilon l+c_0 l^2 for some c_0>0. Thus a=kappa+O(epsilon) uniformly, and a lies in a fixed compact subinterval of (0,1).

## 2. Compare with the exact rank-one solution

For each s in the resulting neighborhood of kappa, let b=b_p(s) solve b-b^q=s in a fixed closed interval strictly inside (0,1) containing kappa in its interior. For p sufficiently close to 2 there is exactly one such solution: the map v->v-v^q and its derivative converge uniformly on that interval to v and 1, and its image contains the relevant s. The solution b is smooth in s, b'=1/(1-q b^(q-1)), and b=s+O(theta^q) for some fixed theta<1.

For the optimal rank-one Gram pair, the two nonzero Delta eigenvalues are opposite and D is scalar: D is diagonal in the original two-column grading and commutes with the nonzero off-diagonal Delta. With D=I, the stationary identities give [G,Delta]=0. Thus both directions are scalar, and the negative direction satisfies a-a^q=s. Its normalized positive branch is x_d defined by R_p(x_d)=d_p^p. Its negative scalar a=b_p(s_p(x_d)) by Section 1. Consequently

    H_p(x_d)=0,
    H_p(x)=2 R_p(x) b_p(s_p(x))^p-2 b_p(s_p(x))+s_p(x).

This applies to a true attained rank-one optimum, not merely a parallel-left-vector approximation. On a fixed sufficiently small neighborhood of sqrt(2), H_p and its first x derivative converge uniformly, as p up to 2, to those of

    H_2(x)=(1+x)(x-1)^2-(x-1).

Indeed the formula for b' and uniform exponential bounds on b^q give C^1 convergence of b_p to the identity, and R_p,s_p converge smoothly. The derivative H_2'(sqrt(2))=2 sqrt(2) kappa>0. Therefore H_p'(x) stays uniformly positive on that neighborhood. Every capped optimum has R>=d_p^p and R_p is increasing, so x>=x_d. By the mean-value theorem and uniform boundedness of R_p',

    H_p(x)>=c_1 (R-d_p^p)>=0                             (1)

for an absolute c_1>0.

Let mu be the finite spectral probability measure of A at w, with variable lambda. We have E_mu lambda=a, E_mu lambda^q=l. Put J=E_mu lambda^q-a^q>=0. Then a-a^q=s+J. Since a,b both belong to the fixed interval in (0,1), the mean-value theorem gives 0<=a-b<=2J for p sufficiently close to 2. As b>=s and h' is increasing, h'(v)>=h'(s)>=-epsilon for b<=v<=a. The strong Jensen inequality in Section 1 now implies

    H_p(x)+c sigma^2 <= 2 epsilon J.                      (2)

The use of H_p(x) instead of h(s) removes the leading rank-one contribution to the previous endpoint bound.

## 3. Weighted moment obstruction

Let z=(A-a)w. Then z is orthogonal to w, and (G-a)w=D^(1/2) z. Multiplying Lw=Gw-s w by D^(1/2) yields A^q w=D A w-s w. Hence

    D z=(A^q-l)w,
    sigma^2=<z,D z>
            =E_mu [(lambda-a)(lambda^q-a^q)].              (3)

The integrand is nonnegative. The stronger operator inequality needed here follows from G=D^(1/2) A D^(1/2)<=||A|| D. By Loewner–Heinz operator monotonicity for t in (0,1), G^t<=||A||^t D^t. The stationarity relation then gives

    A^(q-1)=D^(1/2) E D^(1/2)
          <= 2R ||A||^t D^(1+t)
          <= C_0 D^p.

Apply Loewner–Heinz again, with exponent 1/p, to obtain

    A^rho <= C_0^(1/p) D,   rho=(q-1)/p.

Thus E_mu [(lambda-a)^2 lambda^rho]<=C_2 sigma^2. Define the positive mean deviation m=E_mu (lambda-a)_+=E_mu (a-lambda)_+, where equality holds since E_mu lambda=a. By Cauchy–Schwarz on the upper side lambda>=a,

    m^2 <= E_mu (lambda-a)_+^2 <= C_2 a^(-rho) sigma^2.     (4)

This bound is dimension-uniform even if the smallest eigenvalue of D tends to zero.

Write j(lambda)=lambda^q-a^q-q a^(q-1)(lambda-a), so J=E_mu j(lambda), with j>=0. Choose a large fixed B>0 such that 2/B<=c_min/2, where c_min>0 is a uniform lower bound for c in (2). For p sufficiently close to 2:

* On lambda<=a, j(lambda)<=q a^(q-1)(a-lambda).
* On a<=lambda<=a+B epsilon, the scalar mean-value theorem gives j(lambda)<=q(a+B epsilon)^(q-1)(lambda-a). The ratio (a+B epsilon)^(q-1)/a^(q-1) is bounded by an absolute constant (depending on fixed B), since a is bounded away from zero and epsilon q=p<=2.
* On lambda>a+B epsilon, j(lambda)<=(lambda-a)(lambda^q-a^q)/(B epsilon).

Integrating, (3) and (4) yield

    2 epsilon J <= C_3 a^(q-1) m + (2/B) sigma^2
                 <= C_4 a^(q-1-rho/2) sigma + (c_min/2) sigma^2.

Substitute in (2):

    H_p(x)+(c_min/2) sigma^2 <= C_4 a^(q-1-rho/2) sigma.

Completing the square on the right, or maximizing over sigma>=0, gives

    H_p(x) <= C_5 a^(2q-2-rho).

Combining with (1), and a=kappa+O(epsilon), shows R-d_p^p<=C_6 kappa^(2q-2-rho): the ratio of the two powers of a and kappa is uniformly bounded because 2q-2-rho=O(1/epsilon). Taking p-th roots (all constants are bounded away from zero), and then taking the supremum over finite positive rank profiles, proves (A). The previously verified all-p rank gap gives strict positivity. Finally epsilon(2q-2-rho) -> 3; taking logarithms proves (B) with the previously established lower bound.

## Status

The exact unrestricted constant remains open. This improves the dimension-free logarithmic upper exponent from -2 to -3 and leaves a gap to the known -4 lower exponent. The key extra step is the weighted moment bound from the full D^p stationarity inequality, together with a bootstrap using the exact rank-one stationary scalar equation. All operator powers in the proof are on positive matrices, and the operator monotonicity invoked is the usual Loewner–Heinz theorem. No assumptions on simple spectra or finite rank bounds enter. Independent review and scoped novelty remain pending.
