# Critic: exact rate of the empty-prefix negative-run mechanism

2026-12-14. Author-level companion theorem/audit; independent review and external priority not completed. No new original-question count. The verified original Q2.2 remains unchanged.

## Scope and pinned inputs

Use A129's limiting child predicate (blob a3a36007ee406dbe49cdca5445590f6c36bc0b6d), A138's exact conditional negative-run decomposition (blob 01602588d7e6b3d93154113cd5bacd0b9ae882a4), and A2's current two-block tilt (blob 23d5786597cc707910debf40450401751d1e5fe1). The latter's three integrals 171/400, 127/800, 97/800 and F=59087/96000 are consistent. The earlier Director review issue freezes the one-block version aa396c80389a52dca5b1519abf85710e64568a70, not this stronger live revision; do not silently transfer any review to it.

Set p=(sqrt(5)-1)/2, q=1-p, a=-log p. Conditional on the empty stressed prefix and L=l, the negative child count restricted to d<=l is exactly

    T_l = sum_{d=1}^l B_d (l-d-1{2d<=l}+sum_{i<d} Q_i).

The Q_i are iid Bernoulli(q). B_d=1 for 2d<=l, B_d=0 for 2d=l+1, and otherwise independent Bernoulli(p), independently of the Q_i. The conditioning probability is q*p^l/Z. This follows directly from A129's gate: for negative e, the Frobenius gate is -l<=e<=-1 and G_e is automatic; all Y_{i-d} needed for d<=l are ones, with Y_0=1, so only Y_{-2d} remains. Counting e<-d (excluding e=-2d), e=-d (fails X_0=1), and -d<e<0 gives the displayed formula.

Define R=T_L in the empty-prefix component, and R=0 elsewhere. Then R<=D.

## Theorem

For measurable u:[0,1]->[0,1] and v:[1/2,1]->[0,1], put

    b(x)=1 for x<=1/2, v(x) for x>1/2;
    w(x)=1-x+integral_0^x u(s) ds;
    A(x)=integral_x^1 b(s) ds;
    F(u,v)=integral_0^1 b(x)w(x) dx;
    J(u,v)=integral_0^1 H(u(x)||q) dx
           +integral_(1/2)^1 H(v(x)||p) dx,
    H(z||r)=z log(z/r)+(1-z)log((1-z)/(1-r)).
    C*=min_{u,v} (a+J(u,v))/sqrt(F(u,v)).

The exact restricted tail limit is

    lim_{t->infinity} log P(R>=t)/sqrt(t) = -C*.

In particular liminf log P(D>=t)/sqrt(t) >= -C*, where

    0.6187 < C* < 0.61883.

There is exactly one minimizing pair up to null sets. It obeys

    lambda*=(a+J*)/(2 F*), 0<lambda*<1;
    u*(x)=logistic(logit(q)+lambda* A*(x));
    v*(x)=logistic(logit(p)+lambda* w*(x)).

For fixed 0<=lambda<=1 these coupled equations have a unique solution, obtained by contraction in the maximum of the two L-infinity norms. The scalar consistency condition uniquely selects lambda*. Exploratory midpoint quadrature at 20000 cells gives lambda*=0.39245438..., F*=0.62153057..., C*=0.61880017...; only the interval above is certified.

## 1. Existence, optimality and uniqueness

The admissible boxes in L2 are weakly compact. The primitives of u along a weakly convergent sequence converge pointwise (test against interval indicators), hence uniformly by their uniform 1-Lipschitz bound. Therefore F is weakly continuous: integrate the uniformly convergent w against bounded b and use weak convergence of b. J is weakly lower semicontinuous by convexity and norm continuity of the integral of the bounded continuous entropy on the admissible box (equivalently its supporting affine functions). Since 3/8<=F<=1, the ratio attains its minimum.

At the typical pair u=q,v=p, F=alpha=(1+6p)/8>1/2, J=0. Thus C*<=a/sqrt(alpha), and a/sqrt(F*)<=C* implies F*>=alpha. In particular lambda*=C*/(2sqrt(F*))<=a/(2alpha)<1 because p>1/2.

Vary only one coordinate, replacing it along a segment of length s by any other admissible coordinate. F is affine along that segment and J is convex. Minimality of the ratio gives J_new-J* >= lambda*(F_new-F*) by dividing the segment inequality by s and letting s decrease to zero. Thus each coordinate minimizes its own entropy minus the relevant linear functional. Pointwise strict convexity gives precisely the two logistic formulas, including the conclusion that the optimizer is uniformly interior.

For any other pair let du=u-u*, dv=v-v*, and set X=||du||_2, Y=||dv||_2 (on their respective domains). Since H''(z||r)=1/(z(1-z))>=4, the integrated entropy inequality gives

    J-J* >= lambda*(integral A* du + integral w* dv)
             + 2(X^2+Y^2).

The identity F-F*=integral A* du + integral w* dv + integral dv(x) integral_0^x du(s)ds is exact. The last term has absolute value <= X Y by Cauchy-Schwarz, with interval lengths at most one. Hence

    J-J* - lambda*(F-F*) >= (2-lambda*/2)(X^2+Y^2).

This proves strict global minimality of J-lambda*F. Since a+J*=2 lambda* F*, it gives for every profile

    a+J >= lambda*(F+F*) >= 2 lambda* sqrt(F F*).

Equality holds only at the optimizing pair. The fixed-lambda logistic mapping has contraction factor <=lambda/4 in max norm, using the derivative bound 1/4 and interval length <=1. Any fixed point satisfying the scalar consistency equation has the same strict global argument and so is the unique ratio minimizer; existence was already proved.

## 2. Exact restricted tail (upper as well as lower)

Here is an elementary finite-type proof; no path-space large deviation theorem is needed.

For fixed even k divide the indices i/l,d/l into k equal intervals. Use the Q empirical proportions as u block values and the free B empirical proportions as v block values (discard the at most one exceptional deterministic zero, which costs O(1/l) in the normalized count). Appending an unused independent Q_l if necessary is harmless. Uniformly in every configuration,

    |T_l/l^2 - F(block profiles)| = O(1/k + k/l).

Indeed, cumulative Q counts at block endpoints differ from the integrals of the profiles by O(k/l) due to rounding of block sizes, and within a block both cumulative functions vary by at most 1/k+O(1/l). Replacing the 1-Lipschitz w within each B block by its endpoint costs O(1/k), and empirical B totals differ from the corresponding integral weights by O(k/l). The indicator subtraction contributes at most 1/l. All constants here are absolute.

By the binomial type bound (binomial coefficient <= exp(n times binary entropy)), the probability of any joint type is at most exp(-l J+O(k)). The O(k) follows from the boundedness of H on [0,1] at fixed p,q and the O(1) rounding per block. There are at most (l+1)^(3k/2) joint types. Thus for lambda>=0 fixed,

    limsup_(l->infinity) (1/l) log E[exp(lambda T_l/l) | empty,L=l]
      <= sup_{u,v}(lambda F-J)+O(lambda/k).

Send even k to infinity. At lambda=lambda*, Section 1 identifies this supremum as lambda*F*-J*=a-lambda*F*. For every epsilon>0 and all sufficiently large l, exponential Markov therefore gives

    P(T_l>=t | empty,L=l) <= exp(l(a-lambda*F*+epsilon)-lambda*t/l).

Since T_l<=l^2, only l>=sqrt(t) contribute. Multiplying by q exp(-a l)/Z and summing, for c=lambda*F*-epsilon>0 and any 0<eta<c, use lambda*t/l+(c-eta)l>=2 sqrt(lambda(c-eta)t). The residual sum of exp(-eta*l) is bounded by a constant. Taking the limsup and then epsilon,eta to zero gives the upper rate -2lambda*sqrt(F*)=-C*.

For the lower bound take fixed interior step profiles. Under the product tilt with those block probabilities, T_l/l^2 tends to F in probability: its expectation is the indicated Riemann sum and changing one independent bit changes T_l by at most l, so Efron-Stein gives variance O(l^3). The normalized log Radon-Nikodym derivative of the original conditional law relative to this tilt tends to -J by blockwise LLN. For any epsilon in (0,F), choose l=ceil(sqrt(t/(F-epsilon))); the same tilted intersection argument as A2 gives liminf >= -(a+J)/sqrt(F-epsilon). Send epsilon to zero, then use step approximations of the continuous-on-each-half logistic minimizer (bounded uniformly away from endpoints), for which F and J converge. This gives -C*, matching the upper bound.

## 3. Exact arithmetic enclosure

The following finite rational certificate was executed locally with Python 3 and passed. It bounds all logarithms by 24 terms of the atanh series plus an exact geometric-tail bound, brackets p by verifying p^2+p-1 signs, and makes no floating-point comparison for the claimed strict interval.

Use the displayed eight-cell rational profiles U,V, and lambda=157/400. For any pair let du,dv denote its differences from these step profiles, and let r_u=lambda A_0-H'_q(U), r_v=lambda w_0-H'_p(V). The same entropy inequality and bilinear estimate yield

    a+J-lambda F >= a+J0-lambda F0
                     - ||r||_2^2/(4(2-lambda/2)).

This is completing the square in the two L2 differences. Both r components are affine per cell; the interval extrema at the two endpoints bound their squared integrals. Call the rational lower bound on the right c0>0. AM-GM gives (a+J)/sqrt(F)>=2sqrt(lambda c0). Conversely the ratio of the explicit step profiles is an upper bound on C*. The certificate checks both inequalities by squaring positive rational bounds.

    from fractions import Fraction as R
    p0=R(6180339887498948482,10**19); p1=p0+R(1,10**19)
    assert p0*p0+p0<1<p1*p1+p1
    q0,q1=1-p1,1-p0
    U=[R(x,10000) for x in (4556,4434,4314,4194,4094,4014,3935,3858)]
    V=[R(x,10000) for x in (6789,6725,6660,6593)]
    B=[R(1)]*4+V
    h=R(1,8); lam=R(157,400)
    def lg(x):
        z=(x-1)/(x+1); n=24
        s=2*sum((z**(2*k+1)/(2*k+1) for k in range(n)),R(0))
        e=2*abs(z)**(2*n+1)/((2*n+1)*(1-z*z))
        return s-e,s+e
    def log_interval(x0,x1): return lg(x0)[0],lg(x1)[1]
    def entropy(u,r0,r1):
        a,b=log_interval(u/r1,u/r0)
        c,d=log_interval((1-u)/(1-r0),(1-u)/(1-r1))
        return u*a+(1-u)*c,u*b+(1-u)*d
    def grad(u,r0,r1):
        return log_interval(u*(1-r1)/((1-u)*r1),u*(1-r0)/((1-u)*r0))
    W=[R(1)]
    for u in U: W.append(W[-1]+h*(u-1))
    A=[R(0)]*9
    for i in reversed(range(8)): A[i]=A[i+1]+h*B[i]
    F=h*sum((B[i]*(W[i]+W[i+1])/2 for i in range(8)),R(0))
    terms=[entropy(u,q0,q1) for u in U]+[entropy(v,p0,p1) for v in V]
    J0=h*sum((t[0] for t in terms),R(0))
    J1=h*sum((t[1] for t in terms),R(0))
    a0,a1=-lg(p1)[1],-lg(p0)[0]
    r2=R(0)
    for i,u in enumerate(U):
        g0,g1=grad(u,q0,q1)
        r2+=h*max(abs(lam*A[i+1]-g1),abs(lam*A[i]-g0))**2
    for j,v in enumerate(V,4):
        g0,g1=grad(v,p0,p1)
        r2+=h*max(abs(lam*W[j+1]-g1),abs(lam*W[j]-g0))**2
    c0=a0+J0-lam*F-r2/(4*(2-lam/2))
    lo=R(6187,10000);hi=R(61883,100000)
    assert c0>0 and 4*lam*c0>lo**2 and (a1+J1)**2<hi**2*F
    assert F==R(7954221,12800000)
    print("0.6187 < C* < 0.61883")

For orientation only, the lower and upper numerical certificate bounds are 0.6187309664... and 0.6188277502.... This improves the earlier 0.61960579... bound even without the exploratory fixed-point quadrature.

## 4. Important audit: why the full D exponent is not settled

The conditional L2 remainder estimate in A138 is adequate for the CLT but cannot establish exponential equivalence at speed l. A concrete obstruction: conditional on empty,L=l, prescribe X_i=0 for all 1<=i<=l, an event of probability q^l. For 1<=d,e<=floor(l/2) with e positive, A_d holds deterministically because 2d<=l. G_e holds because X_e=0 and all positive summands' bits are zero; X_(e+d)=0 also. These are all genuine positive children by A129. Thus D-T_l >= floor(l/2)^2 on this event. For any fixed 0<delta<1/4, the conditional probability of D-T_l>=delta*l^2 is at least q^l for sufficiently large l. It is not superexponentially small in l. This does not establish that the mixed mechanism wins at the optimal rate, but rules out a generic exponential-equivalence transfer of this restricted rate to D.

Recommendation to Director: retire further coarse tilt optimization for this negative-run restricted mechanism unless a sharper numerical interval is specifically useful. Redirect the full-tail effort to a genuine joint large-deviation analysis of positive generator offsets, escaping displacements and nonempty stressed prefixes. The two-block and one-block reviews are not independent verification of this new theorem. No full-tail exact exponent, novelty clearance, or change in the original-question scoreboard is justified.
