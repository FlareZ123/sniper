# Exact individual D-stability criterion for the complete 2-by-2 incidence pattern

Agent 34, 30 November 2026. Candidate theorem. Independent review and scoped external priority pending. Together with [forest-incidence-agent34.md](forest-incidence-agent34.md) this gives an exact, finite individual D-stability decision for every matrix in the source family of order at most four, including heterogeneous weights.

## Decision rule

Take p=a=2, Y=J_{2,2}, absorb gamma into w,v, and sort each pair decreasingly. Let r=rho, c=1-r, q=w_2/w_1, t=v_2/v_1, P=w_1*v_1. Thus 0<q,t<=1. Define K_q=max(1,(1+q)/(1+r)), and K_t similarly.

First reject D-stability if P K_q K_t>1 or P(1+q)(1+t)>=(1+r)^2. These are precisely failure of P0 or of positive full determinant. If r=0 and these tests pass, the matrix is D-stable by diagonal similarity. For 0<r<1, apply the following test for each orientation (q,t) and (t,q).

An orientation can fail only when

    0<q<r,     r/(2-r)<t<1.

For such an orientation define

    Lambda=(1+r)/(1+q)>1,  A=1+t,  J=A*t,
    g0=(4*t-r^2*A^2)/(4*c*t*A),
    gmax=min(1,(1+r)/A),
    lo=max(g0,P/Lambda), hi=min(gmax,P).

If lo>=hi, this orientation cannot fail. Otherwise form the polynomial

    G(b)=(P-b)(Lambda*b-P)*J*(b-g0)
         -Lambda*(1+r-A*b)(1-t*b)(1-b).

The cubic terms cancel. The quadratic coefficients are

    a2=J*(Lambda*g0+P*(Lambda+1))-Lambda*((1+r)*t+A^2),
    a1=-J*(P*(Lambda+1)*g0+P^2)+Lambda*A*(2+r),
    a0=J*P^2*g0-Lambda*(1+r).

For the P0 range under consideration a2<0. Let b*=min(hi,max(lo,-a1/(2*a2))). The orientation fails exactly if G(b*)>0. The input is D-stable if and only if both orientations pass. In particular every rational input can be decided by a fixed number of exact rational arithmetic operations and comparisons, with no numerical optimization, root isolation, or quantification over scaling matrices.

A [standard-library exact implementation](rank-four-criterion-agent34.py) reproduces the rule, the earlier rational counterexample, and the sharp shape criteria below.

## Proof of the decision rule

For rank-one incidence, the principal-minor formula in [rank-one-dichotomy-agent34.md](rank-one-dichotomy-agent34.md) shows that the P0 condition is P K_q K_t<=1. The full determinant is positive iff P(1+q)(1+t)<(1+r)^2, and this is also equivalent to positive stability of B itself: the block-sum quotient is 2-by-2 with positive trace and this determinant condition; B acts as cI on the block-sum-zero space. D-stability implies both necessary conditions.

Assume these conditions. Since positive diagonals form a connected set and B is positive stable, D-stability is equivalent to exclusion of a nonzero imaginary-axis eigenvalue for every D. Indeed eigenvalues are continuous as an unordered multiset, and any path from I to a destabilizing D must have a first imaginary-axis crossing; zero is impossible because det(DB)>0. Negative imaginary frequency is the conjugate of positive, and a common scaling of D reduces any positive frequency to 1.

At s=i write the within-block x_i=c/(c+i/d_i)=1/(1+i tau_i), tau_i>0. The exact feedback root condition is P F_q F_t=1, where for the normalized weight pair (1,q)

    F_q=(x_1+q*x_2)/(c+r*(x_1+x_2))
       =(1+q+i(V+q*U))/(1+r-c*U*V+i(U+V)),

with U=tau_1,V=tau_2. Both numerator and denominator of the first fraction lie in the open lower-right quadrant, so Re F_q>0 and its reciprocal Z_q has positive real part. Write Z_q=g+i h. Equating real and imaginary parts in the second expression yields

    (1-g*q)*U+(1-g)*V = h*(1+q),
    c*U*V-h*(V+q*U) = 1+r-g*(1+q).                 (1)

The other group's impedance satisfies the same equations with q replaced by t. Root condition is Z_q Z_t=P. If both impedances are real, both F's are strictly below their respective K values (the gain lemma in the rank-one dichotomy: at a nonzero imaginary frequency, Re F>=K and Im F>=0 is impossible). Thus P F_q F_t<1 under P0. If the impedances are nonreal they must have opposite imaginary signs, since their real parts are positive. Take Z_q=a-i*a*u, Z_t=b+i*b*u with a,b,u>0; then P=a*b*(1+u^2). The reverse orientation is tested separately.

### Leading group

For h=-a*u, the second equation of (1) has positive left side, so a<(1+r)/(1+q)=Lambda. The first equation's right side is negative, forcing a>1. Hence q<r. Also 1-a*q>0 because a<Lambda<1/q. Solving the first equation gives

    V=((1-a*q)*U+a*u*(1+q))/(a-1).

The left side of the second equation, c U V+a u(V+q U), is a strictly increasing continuous function of U>0, with lower limit a^2*u^2*(1+q)/(a-1) at U=0 and no upper bound. Thus the leading impedance is attained by strictly positive finite times iff

    1<a<Lambda,
    0<u^2<L_q(a)=(a-1)*(1+r-(1+q)*a)/(a^2*(1+q)).  (2)

The upper inequality is strict because U=0 would correspond to infinite row scale.

### Lagging group

P0 and a>1 imply b=P/[a(1+u^2)]<P<=gmax=1/K_t. In particular alpha=1-b*t>0, beta=1-b>0, and R=1+r-A*b>0. In (1) for the lagging group parameterize the positive line by U=b*u*A*z/alpha, V=b*u*A*(1-z)/beta with 0<z<1. The left side of the second equation becomes

    (b^2*u^2*A/(alpha*beta))*N(z),
    N(z)=c*A*z*(1-z)-alpha*(1-z)-t*beta*z.

The endpoint values are negative. The concave quadratic N has vertex z*=(c*A+1-t)/(2*c*A). If t<=r/(2-r), the vertex is at or to the right of 1, so a positive value is impossible. Otherwise the vertex is interior and its maximum is

    (c*A+1-t)^2/(4*c*A)-alpha = t*(b-g0).

For t=1, g0=gmax, still impossible. For r/(2-r)<t<1, 0<g0<gmax; specifically

    1-g0=((2-r)*t-r)^2/(4*c*t*A),
    (1+r)/A-g0=r^2*(1-t)^2/(4*c*t*A).

Positivity of g0 follows from r^2*(1+t)^2<4*t for t>r/(2-r). The continuous quadratic with negative endpoints achieves every positive value through its maximum. The lagging impedance is attained iff

    g0<b<gmax,
    u^2 >= M_t(b)=R*(1-b*t)*(1-b)/(b^2*A*t*(b-g0)).    (3)

Equality is allowed (the vertex is strictly interior).

### Eliminate the lead real part and phase

Fix b in the interval of (3) and set Q=P/b. The root condition gives u^2=Q/a-1. Equations (2)-(3) require

    a <= Q/(1+M_t(b)),
    Q < a*(1+L_q(a)) = 1+Lambda-Lambda/a.

There exists such a in (1,Lambda) iff 1<Q<Lambda and

    Lambda/(1+Lambda-Q) < Q/(1+M_t(b)).

Equivalently

    (Q-1)*(Lambda-Q)>Lambda*M_t(b).

The right side is positive, so this single inequality already implies 1<Q<Lambda. Multiplying by the positive denominators gives G(b)>0 and the stated interval lo<b<hi. This proves necessity and sufficiency, with strict inequalities precisely accounting for finite positive row scales. Conversely, from any such b, choose a in the indicated interval, then u, the unique leading solution of the monotone quadratic equation, and a lagging z in (0,1) solving N(z). All four times are positive and finite, yielding the imaginary-axis witness. Thus the criterion is constructive.

The leading coefficient of G is strictly negative. Indeed write g=gmax and use g0<g, P<=g, Lambda>1. If t<=r, then g=1 and

    a2 < Lambda*(t^2-(1+r)*t-1)+t+t^2
       <= 2*t^2-r*t-1 <0.

If t>=r, then g=(1+r)/A and

    a2 < Lambda*((1+r)*t-A^2)+t*(1+r)
       <= 2*r*t-1-t^2 <0.

The brackets multiplied by Lambda are negative. A strictly concave quadratic has its maximum on the closed interval at the clamped vertex. A positive maximum on that closed interval is equivalent to a positive value on its nonempty open interior by continuity. This completes the exact test.

## Sharp classification of weight ratios and coupling strengths

For fixed r,q,t, call a shape susceptible if some strictly P coupling P yields non-D-stability in the specified orientation. It is necessary that q<r and r/(2-r)<t<1 as above. Subject to those conditions, susceptibility is characterized by the following explicit inequalities:

* If t<=r:

      (r-q)*((2-r)*t-r)^2 > 4*c*(1+r)*(r-t)*(1-t).

* If t>=r:

      (r-q)*r^2*(1-t)^2 > 4*c*(1-r*t)*(t-r).

At t=r either formula gives susceptibility for every q<r. For a fixed leading ratio q<r, the susceptible lagging ratios form an open interval containing r: its endpoints are the unique roots of the displayed quadratic equations in (r/(2-r),r) and (r,1), respectively. This follows by the strictly increasing/decreasing factors on either side of the equalities. Thus strongly heterogeneous or almost uniform lagging groups need not cause any failure; the sharp vulnerable window is explicit.

To prove this shape result and monotonicity in P, note that M_t(b) from (3) is strictly decreasing from infinity to zero on (g0,gmax), since each positive numerator factor decreases and each denominator factor increases. Put b0 at the unique solution M_t(b0)=(Lambda-1)^2/(4*Lambda). For b in (b0,gmax), inequality (Q-1)(Lambda-Q)>Lambda M_t(b) holds precisely between its two roots

    Q_-(b),Q_+(b) = (1+Lambda +/- sqrt((Lambda-1)^2-4*Lambda*M_t(b)))/2.

(Use minus for the lower root.) The feasible P form the union of open intervals (b Q_-(b), b Q_+(b)). This union is connected, as it is the image of the connected set (b0,gmax) x (0,1) under continuous interpolation between the endpoints. Its supremum is gmax*Lambda and its infimum Pcrit is <=gmax, because the lower endpoint tends to gmax as b tends to gmax. Hence for P in the P0 range P<=gmax, non-D-stability in this orientation is exactly P>Pcrit. The critical coupling itself is not a failure (strict inequalities). In the full two-orientation test take the union of these terminal intervals; loss of D-stability is monotone as P rises within the P0 range for fixed shapes.

There is some strict-P failure iff G is positive somewhere at P=gmax. At that value, G factors as (gmax-b) times an affine polynomial H(b). The value of H at b=g0 is negative. Thus positivity somewhere on (g0,gmax) is equivalent to H(gmax)>0; near gmax the remaining interval restriction b>P/Lambda holds automatically.

For t<=r, gmax=1, factor H(b)=(Lambda b-1)*A*t*(b-g0)-Lambda*(1+r-A*b)*(1-t*b), whose quadratic terms cancel. Its endpoint value is (Lambda-1)*A*t*(1-g0)-Lambda*(r-t)*(1-t). Using 1-1/Lambda=(r-q)/(1+r) gives the first inequality above. For t>=r, gmax=(1+r)/A, factor G=A*(gmax-b)*[t*(Lambda*b-gmax)*(b-g0)-Lambda*(1-t*b)*(1-b)]. The bracket is affine and at gmax equals t*(Lambda-1)*gmax*(gmax-g0)-Lambda*(1-t*gmax)*(1-gmax). Substitution gives the second inequality. This proves the sharp shape theorem.

As an immediate corollary, for identical weight ratios q=t, P0 plus positive determinant is sufficient. If q=t>=r neither group can lead. If q=t<r, the first inequality is impossible: after cancellation of r-q, the left squared expression is at most r^2*c^2, whereas 4*c*(1+r)*(1-q)>=4*c^2*(1+r)>r^2*c^2.

## Scope

Classical D-stability tests in order four involve universal positive-diagonal quantification of the third Hurwitz determinant, e.g. C. R. Johnson, *Second, third, and fourth order D-stability*, J. Res. Natl. Bur. Standards 78B (1974), 11-13 (https://nvlpubs.nist.gov/nistpubs/jres/78B/jresv78Bn1p11_A1b.pdf). The present exact quadratic decision eliminates the scaling variables for the complete two-by-two incidence family; the earlier forest theorem covers its other patterns. The general heterogeneous rank-one case with more than two weights per side remains to be classified individually.
