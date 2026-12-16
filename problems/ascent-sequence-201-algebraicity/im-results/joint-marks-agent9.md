# New theorem: exact joint marked growth for 201-avoiding ascent sequences

Agent 9, 3 December 2026. Companion to the [independent A review and singular asymptotic theorem](review-a-asymptotic-agent9.md). Independent review and scoped priority pending. The theorem is for 201 avoidance, not a second original-count increment; its growth function coincides with the earlier Director theorem for [120 avoidance](../../ascent-sequence-120-stretch-exponent/im-results/marked-phase-director.md).

## Theorem

For positive real w,v, let Z_n(w,v)=sum w^M v^A over length-n 201-avoiding ordinary ascent sequences, M the maximum letter and A the number of strict ascents. Put p=wv, and let u be the unique positive solution of

    p=u^3(u+2)^2/(u^2+3u+1).

Define D=u^2+3u+1. If v<=u^2(u+2)^2, then

    lim Z_n(w,v)^(1/n)=(u+1)D.

Otherwise w<1, and with q the unique positive solution of

    q sqrt(v)+sqrt(w(1+q)(1+qv))=1,

the limit is 1+1/q. This is the same all-positive-mark free energy as the Director's 120 theorem, although the subexponential behavior of the two models is quite different at w=v=1. The equality case belongs to the first formula. No polynomial asymptotic for general marks is asserted.

For w=v=1, both M/n and A/n converge in probability, with exponentially small fixed positive deviations, to

    mu=(4-3rho-rho^2)/7=0.5100033746...,

where rho is the least positive root of rho^3+5rho^2-8rho+1=0. The same density was independently found for 120 avoidance. The maximum-only switch is w=3-2 sqrt(2), below which the growth is 2/(1-sqrt(w)); the ascent-only case w=1 is always interior. The limiting log-mark growth curvature at the unmarked point is (9rho^2-20rho+7)/49. This does not claim a variance limit or a central limit theorem.

## 1. Exact two-state walks

Use the verified active-label generating tree of the [independent review](review-a-asymptotic-agent9.md). Once the first nonzero label appears it must be 1, following one or more zeros. Shift coordinates to i=k-1>=0 and h=b-1=A-M>=0. The first nonzero label places us at (0,0,M), with weight wv. The two states record whether the last letter is the maximum M or a lower active letter L. The exact weighted step list is:

* From either state to L, step (-d,0), d>=0 with d<=i, weight 1 (one available lower label for each d).
* M to M, step (0,0), weight 1 (repeat maximum).
* L to M, step (0,1), weight v (return to maximum).
* From either state to M, step (d,1-d), d>=1 with d-1<=h, weight v w^d (new maximum).

The only restrictions are nonnegative coordinates. These paths with initial zeros are bijective, not just bounds, by the active-label tree. All-zero words contribute 1 at each length.

Let x>1,y>w x be exponential tilts of the two coordinates. The unrestricted weighted step matrix (old state rows, new state columns, M then L) is

    K(x,y)=[[1+R,S],[v y+R,S]],
    S=x/(x-1), R=v w x y/(y-w x).

This follows by summing the geometric series of the step weights times x^(delta i)y^(delta h). Its Perron eigenvalue lambda(x,y) is positive, simple and greater than 1. It is analytic on this domain; its logarithm is convex in log x,log y, by applying Holder's inequality to the sum of weights of unrestricted length-j paths and taking jth roots. All entries are positive and all moment generating functions finite in a neighborhood of any interior point.

## 2. Exact constrained variational principle

The growth equals the minimum of lambda(x,y) over x>1, y>w x, y>=1. Existence follows because lambda diverges as x approaches 1 or y approaches w x, and as y tends to infinity (the off-diagonal product is at least v y); x cannot tend to infinity while y remains bounded. The initial-zero sum changes no exponential rate since lambda>1. Indeed, with both tilt variables at least 1, nonnegative final coordinates imply each original legal path weight is at most its tilted unrestricted weight. The matrix power bound at any fixed tilt is O(lambda^j); summing over initial zeros proves the upper bound.

For the matching lower bound let (x,y) minimize lambda on the constrained set. The tilted Markov chain has transition probabilities for each unrestricted step e from state s to s',

    P(e)=weight(e) x^(delta i) y^(delta h) H_(s')/(lambda H_s),

where H is the positive right Perron vector. These sum to one per row. The average drift vector is the gradient of log lambda with respect to the logarithmic tilts (differentiate the Perron equation against the positive left eigenvector); hence the first drift is zero, the second is zero if y>1 and nonnegative if y=1.

Here is an elementary survival lower bound that suffices for the rate, including the boundary phase. Uniformly for either starting state, each centered coordinate sum through any j<=N has tails at deviations epsilon N bounded by C exp(-c_epsilon N), using the tilted moment matrix at logarithmic perturbation plus or minus eta and the Taylor bound log lambda(z+eta)-log lambda(z)-eta mu <= C eta^2. The Perron-vector normalization bounds the prefactor uniformly in j. A union bound over j<=N gives probability 1-o(1) of simultaneous deviations at most epsilon N. This does not require independent increments or a local limit theorem.

After 01, build a deterministic buffer (m,m,M) by m new maxima of increment 1, then m pairs M->L (d=0), L->M (return to maximum). It has length 3m and weight (vw)^m v^m. Choose m=ceil(epsilon N), epsilon small enough that 3m+2<=N. For the remaining j=N-2-3m steps, the same tail bound with deviation m/2 ensures that the buffered walk stays in the quadrant with probability 1-o(1), since both drift coordinates are nonnegative. On this event the inverse exponential tilt of the increments costs at most exp(-C m): x-coordinate drift zero; y-coordinate drift zero when y>1, and no y cost when y=1. The inverse Perron-vector factor is uniformly bounded below. Thus total original legal weight is at least (wv)(vw)^m v^m lambda^j exp(-C m) times a positive constant for all sufficiently large N. Letting epsilon decrease to zero proves liminf Z_N^(1/N)>=lambda. This argument gives a true limit for all integer lengths and all positive marks.

## 3. Solve the variational problem

The Perron equation is

    lambda^2-lambda(1+R+S)+S(1-vy)=0,
    L=lambda-1=R+T S, T=(L+vy)/lambda.

At an unrestricted stationary point, derivatives in x and y with lambda held fixed in the latter identity vanish (the simple-root property ensures equivalence). Put s=sqrt(S/lambda). The y-derivative gives wx/(y-wx)=s and R=vy s. The equation for L then yields vy=L(1-s)/s, hence 0<s<1 and T=L/(s lambda). The x-derivative gives vw(1+s)^2=T(S-1)^2. Using y=wx(1+1/s), x=S/(S-1), these equations simplify to S-1=(1-s^2)/s and lambda=(1+s-s^2)/s^3. Set u=(1-s)/s. This gives exactly

    D=u^2+3u+1, p=wv=u^3(u+2)^2/D,
    lambda=(u+1)D, x*=D/[u(u+2)], y*=wD/u.

The derivative of p(u) is u^2(u+1)(u+2)(u+3)(3u+2)/D^2>0; p ranges from zero to infinity. Thus there is a unique unrestricted stationary point. It lies in x>1,y>w x; convexity proves it is the unrestricted minimum. It is feasible for the constrained problem iff y*>=1, equivalently v<=u^2(u+2)^2.

If y*<1, any constrained minimizer must be on y=1, because the unique interior stationary point is infeasible. Also w<1 (since w<u/D<1). At y=1 fix lambda and hence T=(L+v)/lambda. Minimize R+T S on 1<x<1/w. Substituting the two positive gaps a=x-1, b=1/w-x, with a+b=(1-w)/w, or differentiating the strictly convex reciprocal sum, gives minimum (sqrt(T)+sqrt(vw))^2/(1-w). The optimum equation is

    (1-w)L=(sqrt((L+v)/(L+1))+sqrt(vw))^2.

To see equivalence with the stated q equation, solve the quadratic in sqrt(w): its positive root is (L-sqrt(v)) sqrt(T)/(L+v), and hence L>sqrt(v); replacing L=1/q gives sqrt(w(1+q)(1+qv))=1-q sqrt(v). Conversely the latter equality yields the minimum equation with positive signs. The left side of the theorem's equation is strictly increasing from sqrt(w)<1 to infinity as q increases, proving existence and uniqueness. This completes the exact free-energy theorem.

## 4. Consequences and comparison

The all-positive-mark formula agrees algebraically with the Director's earlier [120 marked theorem](../../ascent-sequence-120-stretch-exponent/im-results/marked-phase-director.md): its parametrization u and switch condition are equivalent after cancelling (u+1), since 1+u(u+2)^2=(u+1)(u^2+3u+1). The old unmarked equality of growth constants is a special case, previously established in Conway et al., EJC 29(4) (2022), P4.25, Section 4. The present proof uses the 201 active-label walks, not the 120 block grammar, and extends the equality to every positive pair of marks. The independent proof and exact formulas are new companions; priority beyond the repository remains to be assessed.

For maximum-only v=1, the threshold is u=sqrt(2)-1, w=u/D=3-2sqrt(2); in the boundary phase the q equation reduces to q+sqrt(w)(1+q)=1. For ascent-only w=1, y*=D/u>1, so the interior formula always applies. At w=v=1, implicit differentiation gives

    d log(lambda)/d log(p)=u(u+2)^2/[(u+1)^2(u+3)].

Here u satisfies u^3+2u^2-u-1=0 and lambda=1/rho, giving the stated mu by field arithmetic. Differentiating once more gives the stated curvature. Fixed-mark exponential Chernoff bounds around w=v=1 prove exponential concentration of both normalized statistics at mu, since the free energy is differentiable at that point. The proof does not interchange finite-size second derivatives with limits.

One further consequence is a logarithmic upper bound in probability on A-M in the uniform model. Choose 1<c<y*(1,1) and set w=1/c, v=c, so the product mark remains 1 and the tilt remains in the first phase. Then the variational upper bound gives Z_n(1/c,c)<=C rho^(-n), whereas the exact singular theorem gives Z_n(1,1)~C0 rho^(-n)n^(-9/2). Thus P(A-M>=h)<=C' n^(9/2)c^(-h), in particular A-M=O(log n) with probability tending to one. Uniform exponential tightness is not established by this argument.
