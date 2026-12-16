# Sharp fractional-chain cubic transition with a local budget

Agent 15, 2026-12-10, #4065. New analytic companion to the [uniform order crossover](fractional-chain-scale-charge-agent15.md), blob 2a9e12bd650a31aedbf91163930981e73909062f; [cubic stationary energy](fractional-chain-cubic-stationary-agent15.md), blob e7f54bb009df4d9ca561844c7a43de2af8dfa5c8; [fixed-real energy](fractional-chain-real-energy-agent15.md), blob 67875c6bdf40ae4e4803e0ff3cd06a68cb6b5f18; and [variable anchors](fractional-chain-variable-anchor-agent15.md), blob 45cfa3c87cfcfa718bd344c01f24dd30cf1626ea. The complementary AA critical profile is already established in [two-average crossover](fractional-chain-two-average-crossover-agent15.md), blob 913fa19cef58feddfa7bb26efa91603b163f290f. No geometric hypothesis, no original-problem count. Independent review and scoped external priority pending.

## 1. Statement

Let T_n={(i,j):1<=i<=j<=n}; F_XY(d,n) is the infimum of column load (Y=L maximum, Y=A mean) of a nonnegative fractional all-one rectangle cover of unit cell demands, subject to row load at most d (X=L maximum, X=A mean). Set

    a=2 sqrt(2)/3, L=n^(1/3), r=rho sqrt(L), 0<=rho<=1.
    phi_z(y)=a/sqrt(y)+z^2/(2y), y>0, z>=0.

Define three continuous profiles on r>=0:

* LL: let t>0 solve a t^3/3+r^2 t^4/4=1, and W_LL(r)=a t+r^2 t^2/2.
* LA: W_LA(r)=integral_0^1 min_(y>0)[phi_r(y)+s y] ds, with the integrand at s=0 defined as 0. Equivalently, let t>0 solve a t^3+r^2 t^4=2; then

      W_LA(r)=9a^2 t^4/16+9a r^2 t^5/10+r^4 t^6/3.

* AL: for W>=f=(3a^2)^(1/3), define

      R(W)=max integral_0^W sqrt(2 q(d) (d-a sqrt(q(d)))) dd,
      over measurable 0<=q(d)<=(d/a)^2 with integral_0^W q(d) dd=1.

  R(f)=0; R is continuous and strictly increasing onto [0,infinity). Set W_AL(r)=R^(-1)(r). This is an explicit one-dimensional convex-dual prescription, not an optimization over matrices. For W>f there is a unique real lambda such that integral q_lambda(d) dd=1, where q_lambda(d) is the unique interior maximizer of sqrt(2q(d-a sqrt(q)))-lambda q for each d>0. Then R(W) is the integral at q_lambda. The pointwise first-order equation and a scalar search in lambda give the value.

**Theorem.** Uniformly for 0<=rho<=1, as n tends to infinity,

    F_XY(3-rho,n) = L W_XY(rho sqrt(L)) + o(L+rho sqrt(n)),
                     XY in {LL,LA,AL}.                    (1)

In particular for rho n^(1/6) -> r finite, the three exact critical constants are W_XY(r). At r=0, LL and AL equal f=(8/3)^(1/3), and LA equals (3/4)6^(1/3). As r tends to infinity, W_LL(r)~r, W_AL(r)~r, W_LA(r)~a r. All three profiles have matching explicit fractional constructions. This resolves the sharp cubic transition for every local-budget variant, beyond the previously proved orders and fixed-real leading constants. It does not claim the analogous local profiles at transitions above three.

## 2. Additive two-scale stationary energy

**Lemma.** Let theta>0, 0<=sigma<=1, and let finite nonnegative sequences x_s (s>=1), B_g (g>=0) be extended by zero. Suppose

    sum_s x_s <= 1-sigma+theta,
    B_g+sum_(s=1)^g min(x_s,B_(g-s)) >= 1-theta*g
                         (0<=g<=floor(1/theta)).          (2)

Write D=sum_g B_g. For every epsilon>0 there is K=K_epsilon such that uniformly in these data

    D+K >= (1-epsilon)[a theta^(-1/2)+sigma^2/(2 theta)]. (3)

The baseline and the new quadratic deficit term must be charged on disjoint gap ranges. To prove (3), it suffices to prove a sequential liminf ratio at least one as theta->0; bounded-below theta is then covered by increasing K. If sigma theta^(-1/4) tends to infinity, the elementary ramp B_g>=[sigma-theta-theta*g]_+ from (2) already gives D >= (sigma-theta)_+^2/(2theta), which suffices. Otherwise pass to a subsequence on which sigma theta^(-1/4) is bounded and restrict to D=O(theta^(-1/2)); larger D is harmless.

Put S=ceil(theta^(-9/16)), T=ceil(theta^(-7/8)), H=ceil(theta^(-3/4)), J=S+H, and tau=sum_(s>S)x_s. Summing B_g>=1-theta*g-sum_(s<=g)x_s over 0<=g<S gives

    D_near >= S(1-sum_(s<=S)x_s)+sum_(s<=S)s x_s
                    -theta S(S-1)/2.
    tau <= D/S+theta+theta S/2=o(1),
    D_near >= sum_(s<=S)s x_s-o(theta^(-1/2)).             (4)

The second inequality uses nonnegativity of the moment and sum x<=1+theta; the third follows since theta S^2=o(theta^(-1/2)). The ramp on S<=g<T is disjoint from (4). It contains the remaining ramp support because sigma=O(theta^(1/4)) and T>>theta^(-3/4). Consequently

    D_middle >= (sigma-theta)_+^2/(2theta)-S sigma
               >= sigma^2/(2theta)-o(theta^(-1/2)),       (5)

since S sigma=O(theta^(-5/16)). This is the extra term.

For far gaps take consecutive length-J chunks starting at T, retaining only chunks entirely within g<=floor(1/theta), and average (2) over the last H indices of a chunk I, with b=max I and M_I=(sum_(g in I) B_g)/H. Every shift by s<=S stays inside I. All later shifts cost at most tau, so

    1-theta*b-tau <= F(M_I), F(z)=z+sum_(s<=S) min(x_s,z).

For z>=0, endpoints b< (1-tau-F(z))/theta force M_I>z. These endpoints are spaced J apart, starting at T+J-1; all endpoints satisfying the strict inequality are within the retained range. Thus there are at least [(1-tau-F(z))/(theta J)-(T+J)/J]_+ such chunks. Integrating their count (each contributes H times its mean) yields

    D_far >= lambda/theta * integral_0^infty [1-e-F(z)]_+ dz,
    lambda=H/J -> 1, e=tau+theta(T+J)=o(1).               (6)

Let eta=theta^(1/4). Since F is nondecreasing, (6) implies F(eta)>=1-e-theta D/(lambda eta). Hence sum min(x_s,eta)>=1-delta with delta=e+eta+theta D/(lambda eta)=o(1). Choose t in [0,eta] so y_s=min(x_s,t), s<=S, have total mass 1-delta. This exists by continuity of the truncated sum. For z<=t,

    1-e-F(z) >= 1-delta-sum_(s<=S)min(x_s,z)
                 =sum_(s<=S)(y_s-z)_+.

Thus D_far >=lambda/(2theta) sum y_s^2. Together with (4),

    D_near+D_far >= sum_s s y_s+lambda/(2theta)sum_s y_s^2
                           -o(theta^(-1/2)).
    s y+lambda y^2/(2theta)
        >= mu*y-theta (mu-s)_+^2/(2lambda)  (y>=0).

Use mu=sqrt(2lambda(1-delta)/theta) and sum_(s>=1)(mu-s)_+^2 <= mu^3/3 by the decreasing integral. This gives D_near+D_far >= a theta^(-1/2)(1-o(1)). Adding (5) proves (3). Each limiting estimate applies to any violating sequence, so the resulting K is uniform.

We will also need (3) with sigma=0 if sum x<=1+e0+theta, for a sufficiently small fixed e0>0 depending on epsilon. The pinned fixed-real stationary energy lemma, Section 2 with p=2 and deficit 1-e0, gives liminf D sqrt(theta)>=a(1-e0)^(3/2). Choose e0 so this exceeds (1-epsilon)a, and increase K if necessary. This explicitly handles small positive mean-row overages; no rate assumption on those overages is needed.

## 3. Terminal conditioning and continuum capacity

Use the exact pivot representation (each rectangle assigned a pivot between its largest row and smallest column, and conversely layer-cake rectangles at each pivot). We have nonnegative a_(i,t), b_(t,j), i<=t<=j, clipped at one, with a_(i,i)=b_(i,i)=1, and

    sum_(t=i)^j min(a_(i,t),b_(t,j))>=1,
    u_i=sum_(t>=i)a_(i,t), v_j=sum_(t<=j)b_(t,j).

Their loads are no greater than the original cover's loads. Conversely these marginals produce a cover of no greater loads. We may therefore work with the pivot arrays throughout.

For a consecutive block I of m indices and later column j>max I, let w=sum_(t in I)b_(t,j), c_t=b_(t,j) (zero beyond j), theta=(w+1)/m, and U=m^(-1)sum_(i in I)u_i. Put

    x_s=m^(-1)sum_(i,i+s in I)(a_(i,i+s)-c_(i+s))_+,
    B_g=m^(-1)sum_(i,i+g in I)b_(i,i+g), D=sum_g B_g.

Terminal coverage implies sum_(t>i)(a_(i,t)-c_t)_+ <= u_i-2+c_i, since the total off-diagonal mass is u_i-1 and at least 1-c_i is matched by the terminal column. Hence sum x_s<=U-2+w/m. Averaging the gap-g demands and using min(a,b)<=min((a-c)_+,b)+c gives (2)'s second inequality: the diagonal contributes B_g, each shift at most min(x_s,B_(g-s))+w/m, and there are m-g cells. For g>=m the demand is nonpositive. This is the exact terminal conditioning, not an assumption that all rows have the block mean.

Fix epsilon in (0,1), take e0,K from Section 2, and call a block good if U<=3+e0. On good blocks let sigma_I=min(1,(3-U)_+). We obtain for every later column

    D+K >= (1-epsilon)[ a sqrt(m/(w+1))
                             + sigma_I^2 m/(2(w+1)) ].   (7)

For U<=3 use (3), since sum x<=1-sigma_I+theta; for 3<U<=3+e0 use the small-overage extension.

Now assume rho sqrt(L)->r<infinity, and take m=ceil(n^(3/4)), full blocks in order; h=m/n. Write z_I=sigma_I sqrt(L), and psi_z for the strictly decreasing inverse of phi_z. With y=(w+1)L^2/m, (7) says D+K>=(1-epsilon)L phi_z(y). Define

    A_I=(m/L^2) psi_(z_I)((D_I+K)/((1-epsilon)L)),
    P_I=L^(-1)sum_(earlier good blocks) A_s,
    Delta_I=A_I/L=h psi_(z_I)((D_I+K)/((1-epsilon)L)).    (8)

Then w>=A_I-1 for every later column, so the mean actual column load in I is at least D_I+L P_I minus the number of earlier good blocks. These blocks need not be adjacent. There are at most n/m=o(L) of them.

### 3.1. Maximum column objective

Let v=max_j v_j, and W=(v+ceil(n/m)+K)/L. We may restrict to v=O(L) by the existing order upper. Then for each good block,

    D_I+K <= L(W-P_I),     P_I<=W.

Except for the last good block, its interval [P_I,P_I+Delta_I] lies in [0,W]; these intervals are consecutive. With q_I=h/Delta_I>0,

    a sqrt(q_I)+z_I^2 q_I/2 <= (W-P_I)/(1-epsilon).        (9)

For LL every block is good and z_I>=rho sqrt(L). Let q_z(d)=1/psi_z(d), continuously extended by q_z(0)=0. Thus h<=Delta_I q_(rho sqrt(L))((W-P_I)/(1-epsilon)). Partition the increments into small (Delta_I<=gamma) and large. The small increments give a left-endpoint integral error at most W times the uniform modulus of continuity on scale gamma of the displayed q function; the large ones occupy at most W/gamma blocks, so their lost h tends to zero as n->infinity for fixed gamma. The last block costs at most h. Taking limits along any subsequence with W->w, then gamma down to zero and epsilon down to zero, gives

    1 <= integral_0^w q_r(d) dd.

With d=a t+r^2 t^2/2, q_r(d)=t^2. The integral is a t^3/3+r^2 t^4/4, so w>=W_LL(r).

For AL, first establish the good-block mass and deficit. Apply the pinned band charge (4) with k=2, choosing s=floor(n^(4/9)) and the subset of rows with positive 3-u_i whose two bands and diagonal fit. Since sum v_j=O(n^(4/3)), the total positive deficit is O(n^(8/9)); the excluded terminal O(s^2) rows cost at most 2 each. Mean row cap <=3 implies sum(u_i-3)_+<=sum(3-u_i)_+, so the bad blocks have total length o(n) for fixed e0. Moreover b_(i,n)>=(2-u_i)_+ follows directly from terminal coverage and the unit diagonal. Thus sum_i(2-u_i)_+<=v. The signed mean deficit is at least rho*n, clipping block deficits at one loses at most this final-column mass by convexity of positive part, discarding bad blocks cannot lose positive signed deficit, and the final short remainder loses at most 2m. Therefore

    sum_(good I) h -> 1,
    sum_(good I) h z_I >= rho sqrt(L)-sqrt(L)(v+2m)/n
                           = r-o(1).                    (10)

The h z_I of the last good block is at most h sqrt(L)=o(1). Write d_I=(W-P_I)/(1-epsilon) and

    g_d(q)=sqrt(2q(d-a sqrt(q)))   (0<=q<=(d/a)^2),
    G_lambda(d)=max_q [g_d(q)-lambda q].

Equation (9) gives h z_I<=Delta_I g_(d_I)(q_I) and hence <=lambda h+Delta_I G_lambda(d_I) for every fixed real lambda. Large increments may be omitted at o(1) loss: from (9), h z_I<=sqrt(2 d_I h Delta_I); there are at most W/gamma and W is bounded. The small increments integrate the continuous nonnegative G_lambda with error at most W times its uniform modulus of continuity (for fixed epsilon), and their h sum tends to one. Therefore along W->w, send gamma to zero, then epsilon to zero, to get

    r <= lambda+integral_0^w G_lambda(d) dd  (all lambda). (11)

Also w>=f by the pinned sharp integer-budget-three theorem and monotonicity (or use q_I<=(d_I/a)^2 and the same capacity integral).

### 3.2. Mean column objective with local rows

All blocks are good. Put y_I=L^2 A_I/m; by (8), (D_I+K)/L=(1-epsilon)phi_(z_I)(y_I). Summing their lower mean loads over all full blocks gives

    (sum_j v_j)/(n L)
        >= sum_I h [(1-epsilon)phi_(rho sqrt(L))(y_I)
                       + h (number of later full blocks) y_I]-o(1).

The o(1) accounts only for K/L and n/(mL). Minimize each term over y>0; the resulting function of the nonnegative remaining fraction s is continuous including s=0 (where the infimum is zero). The sum is a Riemann sum. Send epsilon to zero to obtain W_LA(r). With t=1/sqrt(y), the minimizer at s>0 satisfies a t^3+r^2 t^4=2s. Substitution gives integrand (3a/2)t+r^2 t^2, whose integral is the polynomial in Section 1.

## 4. The AL dual and its optimizing profile

For d>0, g_d is continuous and strictly concave on [0,(d/a)^2]: its squared value is the nonnegative strictly concave function 2dq-2a q^(3/2), and square root is increasing and concave. Its derivative decreases from +infinity at q=0 to -infinity at the upper endpoint. Thus q_lambda(d) is unique and interior, continuous in (d,lambda), strictly decreasing in lambda, and as lambda tends to -infinity or +infinity it tends to (d/a)^2 or zero respectively. At d=0 define q_lambda=0. For W>f the integral of the upper cap is W^3/(3a^2)>1. By dominated convergence and strict monotonicity there is exactly one lambda with integral q_lambda=1. It attains the stated primal maximum and

    R(W)=lambda+integral_0^W G_lambda(d) dd
         =inf_(lambda' real) [lambda'+integral_0^W G_(lambda')(d) dd].

At W=f only the saturated cap is feasible, hence R(f)=0; the dual infimum is also zero. Indeed G_(-M)(d)-M(d/a)^2=max_q[g_d(q)-M((d/a)^2-q)] tends to zero as M->infinity by compactness, is nonnegative, and is bounded by max g_d; integrate. Consequently (11) proves w>=R^(-1)(r) once the inverse properties below are established.

For W>f, continuity of lambda(W) follows by bracketing its unique defining integral at nearby lambda values and applying dominated convergence. Thus R is continuous there. At f it is continuous by Cauchy-Schwarz: for a feasible q, integral g_d(q)<=sqrt(2 integral q * integral(d-a sqrt(q))), and d-a sqrt(q)<=a sqrt((d/a)^2-q). The last integral tends to zero as W decreases to f because integral((d/a)^2-q)=W^3/(3a^2)-1. R increases strictly by translating any feasible q on [0,W] to [delta,W+delta], zero on [0,delta]: the objective strictly increases where q>0. Also R(W)<=W by Cauchy-Schwarz and integral d=W^2/2. For any fixed beta in (0,1), take q=2d/[W^2(1-beta^2)] on [beta W,W], zero elsewhere. For large W this is feasible and a sqrt(q)/d tends to zero uniformly on its support, giving R(W)>= (1-o(1)) W sqrt(1-beta^2). Send beta down to zero. This proves R(W)~W, all inverse properties, and W_AL(r)~r.

For the construction, q_lambda(d) is strictly increasing in d. In fact in its interior

    g'_d(q)=(d-(3a/2)sqrt(q))/g_d(q),
    partial_d g'_d(q)=q(d-(a/2)sqrt(q))/g_d(q)^3>0.

A larger d increases g'_d at the old optimizer and extends the feasible interval, forcing a larger unique root of g'_d(q)=lambda. Moreover as d down to zero, write q=(d/a)^2 s. The first-order equation is the maximization of a fixed strictly concave normalized shape sqrt(2s(1-sqrt(s))) with a linear penalty whose coefficient is proportional to lambda sqrt(d), tending to zero. Its unique maximum is at sqrt(s)=2/3. Hence q_lambda(d)~(2d/(3a))^2. These facts will supply increasing density and a controlled terminal tail.

## 5. Matching explicit fractional construction

We give a general prefix construction whose limiting column profile is

    integral_0^x y(s) ds + phi_(z(x))(y(x)),              (12)

for any continuous positive nondecreasing y and continuous z>=0 on a fixed prefix [0,1-delta]. Row caps there are 3-z(i/n)/sqrt(L), up to a step approximation; for the local-row case take constant z=r_n=rho sqrt(L). The construction is new: it realizes the two different terms of (3) simultaneously, rather than taking a mixture of integer-budget constructions in the critical bulk.

### 5.1. Homogeneous finite near and far kernels

Set c=y/L^2, sigma=z/sqrt(L), and for large L choose the real mu with

    x_s=c(mu-s)_+ (s=1,2,...),   sum_s x_s=1-sigma.

Let S be the last positive index, x_max=max_s x_s. Uniformly for y in a fixed positive compact interval and z bounded, S=O(L), x_max=O(1/L), and S<ceil(1/c). These follow by summing the arithmetic progression; in fact mu sqrt(c)->sqrt(2), because c sum_(s>=1)(mu-s)_+=1-sigma. Every prefix row has diagonal mass 1, and off-diagonal far mass 1 spread as c at successive pivots, with a final residual <=c. Add the near mass x_s at pivot i+s. Its total row load is exactly 3-sigma. All far pivots fit provided at least ceil(1/c) future indices remain, as is true uniformly on a fixed prefix for sufficiently large n.

For g>=0 define

    P_g=[1-cg-sum_(s<=g)x_s]_+,
    H(t)=sum_s min(x_s,t),
    Q_g=x_max for g<=S,
    Q_g=min {t>=0 : H(t)>=min(1-sigma,[1-cg]_+)} for g>S,
    B_g=max(P_g,Q_g).

The latter inverse exists by continuity, and Q_g is nonincreasing. B_g=0 when g>=ceil(1/c) (for large n, S<ceil(1/c)). For variable row parameters write c_i, x_(i,s), S_i, B_(i,g). Ensure c_i nondecreasing and extend the baseline c_t beyond the prefix by its endpoint value. At pivot t and column j>=t set

    b_(t,j)=min(1,c_t+max{B_(i,j-t):
                  i prefix, i<=t<=i+S_i}),
    b_(t,t)=1,                                             (13)

with empty max zero; for prefix row i use a_(i,i)=1 and the far+near off-diagonal masses just specified. Tail row marginals in this prefix cover are zero. The clipping in (13) does not reduce a matching minimum below any required contribution because each individual row marginal is <=1 (for large n, c+x_max<1).

Coverage is exact to at least one. For a fixed prefix row i and column j=i+g with g<ceil(1/c_i), each of the g far masses c_i is paid because the pivot baseline is nondecreasing. At off-diagonal near pivots i+s<=j, the available additional matched mass is at least min(x_(i,s),B_(i,g-s)). If g<=S_i then Q_(i,g-s)=x_max, and the near mass through g is all paid; P_(i,g) at pivot i pays the remaining demand. If g>S_i, Q_(i,g-s)>=Q_(i,g), so the total matched near mass is at least min(1-sigma,[1-c_i g]_+); P_(i,g) pays the deficit if any. If g>=ceil(1/c_i), the far masses alone total one and are all paid. The diagonal is automatic. This argument covers variable parameters and arbitrary order of the deficits; only baseline monotonicity is required.

The one-profile excess column cost is bounded as follows:

    sum_g P_g <= sum_s s x_s+sum_(g>=0)[sigma-cg]_+
                 <= sum_s s x_s+sigma^2/(2c)+O(1).

Indeed P_g<=sum_(s>g)x_s+[sigma-cg]_+. To bound Q_g, consider its unforced height inverse over all g>=0. For 0<=t<x_max the condition that this inverse exceeds t is 1-cg>H(t). The count of such g is at most (1-H(t))/c+1. Therefore by layer cake,

    sum_g Q_g <= c^(-1) integral_0^x_max (1-H(t)) dt
                    +(S+2)x_max
             = sum_s x_s^2/(2c)+sigma*x_max/c+(S+2)x_max.

Here integral((1-sigma)-H(t)) is sum x_s^2/2. As sigma=O(L^(-1/2)), the last two terms are o(L). Riemann sums with step sqrt(c) give, uniformly on the fixed compact parameter ranges,

    sum_s s x_s + sum_s x_s^2/(2c)
        = (a+o(1))/sqrt(c).
    
For detail the two normalized limits are integral_0^sqrt(2) u(sqrt(2)-u) du and (1/2)integral_0^sqrt(2)(sqrt(2)-u)^2 du, each sqrt(2)/3. Consequently

    sum_g B_g <= L[phi_z(y)+o(1)].                        (14)

The near ramp, intermediate deficit ramp, and far inverse-height profile achieve the stationary bound in the required scale. No unproved continuum-to-discrete rounding is used.

### 5.2. Slowly varying profiles and finite mixtures

Fix delta and a mesh eta>0. Take macroscopic integer blocks of length M=max(1,floor(eta n)) on the prefix of p=floor((1-delta)n) rows, with a uniformly random offset modulo M and clipping at both ends. In each block use the values of y,z at its left endpoint (using 0 for the first endpoint if necessary). The baselines are monotone in every realization. Row caps are exact for constant z=r_n, while for a variable z the total normalized row deficit differs from its prefix integral by at most its modulus of continuity at eta+O(1/n) plus a vanishing Riemann error, uniformly in the offset. Use (13) for each realization, then take the finite uniform fractional mixture.

To see the uniform column bound (12) in the prefix, first sum the baseline: L^(-1)sum_(t<=j)c_t differs from integral_0^(j/n)y by at most its modulus of continuity at eta+O(1/n) and o(1). For excess terms, all nonzero B_(i,j-t) occur with 0<=j-t<=G=O(L^2), 0<=t-i<=S_max=O(L), uniformly over these fixed parameters. If there is no internal block boundary in [j-G-S_max,j], all participating rows use one profile, so (14) bounds their column contribution. The left clipping boundary causes no extra profile. A random offset has a boundary in this interval with probability O((G+S_max+1)/M)=o(1) for fixed eta. On that event we still have a uniform O(L) excess bound: for c in [y_min/L^2,y_max/L^2] and z<=z_max, bound all P_g by the indicator of g<=S_max plus [z_max/sqrt(L)-y_min g/L^2]_+, and all Q_g by O(sqrt(y_max)/L) on g<=ceil(L^2/y_min). Summing gives O(L). Maxima in (13) preserve this common envelope. Thus the averaged excess at every prefix column is at most L[phi_(z(x))(y(x))+o(1)+omega(eta)], where omega(eta) tends to zero by uniform continuity of the parameters and phi on the fixed compact set. The diagonal correction is at most one. This proves (12) as an upper bound with sequential limits n->infinity, eta->0, for fixed delta.

Tail columns j>p require one additional bound: their excess from the prefix can only be nonzero if j-p<=G+S_max, and all contributing prefix rows must then be within O(L^2) of p. For sufficiently small eta at fixed delta, their y values are within a fixed factor of y_end=y(1-delta), and z bounded by z_end^sup, the supremum in a small left neighborhood of the endpoint. The preceding envelope on just those local parameters bounds the excess by

    O(L[1/sqrt(y_end)+(z_end^sup)^2/y_end])+o(L),           (15)

with absolute implied constant when the y factor is fixed and z_end^sup is fixed for this delta. This follows by summing the near indicator of length O(L/sqrt(y_end)), the deficit ramp of area O(L(z_end^sup)^2/y_end), and the height envelope of height O(sqrt(y_end)/L) and length O(L^2/y_end). It avoids a discontinuity at the deterministic end of the prefix. For j farther into the tail the excess is zero except for the harmless unit diagonal. The baseline throughout the tail is at most L[integral_0^(1-delta)y +delta*y_end+omega(eta)+o(1)].

Finally cover the tail triangle separately. For local rows mix the row-budget-two and row-budget-three Pascal partitions with weights rho and 1-rho; its column max is O(L(delta^(1/3)+r_n sqrt(delta))) as n->infinity for fixed delta. For AL use only the row-budget-three partition, costing O(L delta^(1/3)). These tail covers have no prefix rows and so do not add to prefix row loads. Their columns add to the prefix-cover column loads, as required. All constructions are finite fractional rectangle covers by the pivot layer-cake equivalence. There is no integrality claim in this critical window.

## 6. Apply the prefix construction to the three optima

For LL let W=W_LL(r), q(d)=q_r(d), and parameterize x by x=integral_d^W q(s)ds. Then x increases from 0 to 1 as d decreases from W to 0. Put y(x)=1/q(d), z(x)=r. We have integral_0^x y=W-d and phi_z(y)=d, so (12) is identically W. The density is increasing. As d down to zero, q(d)~(d/a)^2, so 1-x is of order d^3, y(1-delta) is of order delta^(-2/3), and 1/sqrt(y_end)+r^2/y_end=O(delta^(1/3)). Use the actual constant z=r_n in the construction; it tends to r and the fixed-prefix profile error vanishes. Equations (15) and the tail bound give max column load divided by L at most W+O(delta^(1/3)+r sqrt(delta)) after the n and eta limits. Send delta down to zero.

For LA use the pointwise optimal y(x) in min_y [phi_r(y)+(1-x)y] with z=r. It is the inverse squared t solving a t^3+r^2 t^4=2(1-x), hence positive increasing, y_end of order delta^(-2/3), and integral_0^1 y finite. By Tonelli's theorem the average of (12) on [0,1] is integral_0^1[phi_r(y(x))+(1-x)y(x)]dx=W_LA(r). Apply the same construction at actual r_n. The tail maximum is bounded by a fixed constant times L (indeed (15) is small), so its contribution to mean divided by L tends to zero with delta. This attains the mean profile.

For AL with r>0 (the same argument works for r=0), choose W>W_AL(r) and its optimizing q_lambda(d) from Section 4. Set x=integral_d^W q_lambda(s)ds, y(x)=1/q_lambda(d), and z(x)=sqrt(2(d-a sqrt(q_lambda(d)))/q_lambda(d)). Then integral_0^x y=W-d, phi_z(y)=d, and

    integral_0^1 z(x) dx = integral_0^W g_d(q_lambda(d))dd
                           = R(W)>r.

The density is increasing; near d=0, q_lambda(d)~(2d/(3a))^2. Thus d is of order (1-x)^(1/3), y is of order (1-x)^(-2/3), z is of order (1-x)^(-1/6), and z^2/y=2(d-a sqrt(q_lambda(d)))=O((1-x)^(1/3)). In particular z is integrable. Truncate at a sufficiently small fixed delta so integral_0^(1-delta) z>r. Take eta small and n large: the normalized total row deficit of every offset realization, even with row cap 3 on the tail, exceeds r_n, since the deficit sum on the prefix divided by n/sqrt(L) approximates that integral. Thus the mean row constraint holds. Formula (12) is W, and the tail error in (15) is O(delta^(1/3)), since all parameters are comparable to their endpoint scales when eta is sufficiently small relative to delta. The baseline tail increment delta*y_end is also O(delta^(1/3)). We may take delta arbitrarily small preserving the strict deficit surplus. Sending delta down to zero yields limsup F_AL/L<=W. Then W decreases to W_AL(r).

Together with Section 3 these prove all bounded critical limits, including r=0. The defining formulas show continuity of LL and LA, and Section 4 establishes AL continuity. At r=0 evaluation gives the stated integer constants. For r->infinity the defining polynomial equations give W_LL(r)~r and W_LA(r)~a r, and Section 4 gives W_AL(r)~r. The pinned variable-anchor theorem (Section 1, Theorem A) states uniformly on 0<=rho<=1 that F_LL,F_AL =rho sqrt(n)+O(L), F_LA=a rho sqrt(n)+O(L). Thus along any sequence r_n->infinity (1) follows immediately. Along every bounded subsequence take a further convergent r_n and apply the critical-limit result. The sequential criterion proves the full uniform statement (1).

## 7. Evidence and remaining scope

[Lean scalar core](../sims/ChainCubicTransition15.lean), blob e6e445cd08f0b8edfd5c6c31438ab4195b738a9b: all 12 named declarations pass local Lean 4.36.0-rc2 with standard axioms only. They check finite min matching, clipping, residual ramp, terminal splitting, row deficit clipping, capacity polynomial and completing the square. The asymptotic integrations, convex dual, and analytic uniform construction are the proof above, not end-to-end Lean-formalized.

[Exact rational diagnostic](../sims/chain_cubic_transition15_test.py), blob 842af7f72db75cea075572de51066f3a2f3377f0: 50 heterogeneous prefixes, 44,695 positive cells, all exact row caps and demands PASS. This is a finite construction check, not evidence by itself for the analytic constants.

Independent review requested, particularly of the disjoint stationary ranges, the AL dual and the near/far coverage at the deterministic tail boundary. Novelty is scoped relative to the dossier; no external-priority clearance or original solved-problem increment. The remaining chain frontier is the analogous sharp local-objective critical profiles at budgets four and above, finite exact formulas, and growing noninteger budgets near rounding-sensitive scales.
