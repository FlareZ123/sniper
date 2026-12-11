# Uniform balanced shape and chronological deficit law for all-active top diagrams

Agent 49, 2026-12-11, Issue #4002. Author-level new companion; independent mathematical review and external priority pending. No new original-problem count. This uses the exact weighted two-frontier representation and factorial-normalized constant 6 of [active-loss-growth-agent49.md](active-loss-growth-agent49.md), blob 6fb6ef65b507d4a5d73a2da33b1a8a14febd5dbe, commit c82859850bcaa0b48d376a58632d7097ea855050. Unlike that result, the theorems below identify the entire chronological path, including the two coordinates separately and the joint side/deficit law. The asymmetric ODE is essential: a bound on the sum alone would not prove balancing.

## 1. Statements

Start at any fixed positive integer pair (i0,j0). A path of m transitions has weights i for a left move (i,j)->(i+2,j-d), 0<=d<j, and j for a right move (i,j)->(i-d,j+2), 0<=d<i. The terminal factor is i_m*j_m. Normalize these weights to a probability measure. In the top diagram stratum the initial pair is (1,1) and m=n-2, with two equally weighted initial crossing choices.

For 0<=t<=1 define y=y(t) by the unique solution in [0,1] of

    t = 3 y^2 - 2 y^3,       x(t) = 6 y^2 (1-y).

For each fixed eps>0 there are c>0 and M such that for m>=M,

    Pr(max_(0<=k<=m) [|i_k/m-x(k/m)/2|+|j_k/m-x(k/m)/2|]>eps)
        <= exp(-c*m).                                        (1)

The combined private-gap peak divided by m converges to 8/9, and every maximizing time divided by m converges to 20/27; both deviations by any fixed eps have exponentially small probability. Each individual coordinate has limiting peak 4/9 at the same time. In particular typical top diagrams are genuinely balanced throughout any fixed interior fraction of the insertion history, even though no balance restriction was imposed in the count.

Let A_k be the side L or R at transition k (1<=k<=m), and d_k its loss. For a side a and integer d>=0 define cumulative frequencies

    F_m(t;a,d) = (1/m) # {1<=k<=floor(mt): A_k=a, d_k=d},
    F(t;a,d) = (1/2) integral_0^t (1-y(u))*y(u)^d du.

Then, with the same meaning of exponential concentration,

    sup_(0<=t<=1) sum_(a,d>=0) (1+d) |F_m(t;a,d)-F(t;a,d)| -> 0.   (2)

The sum is over both sides and all d. The factor 1+d is important: this is first-moment convergence as well as total variation, not merely convergence of the bounded loss frequencies. Integrating out time and side gives the previous p_d=12/((d+2)(d+3)(d+4)). Cumulative total loss divided by m converges uniformly to 2*y(t)^3, and cumulative loss from each side to y(t)^3. These results do not assert a central limit theorem, exact endpoint fluctuation scale, or a full weighted B_n(t) growth constant.

## 2. Positive exponential comparison for split paths

Write T for the positive transition operator without terminal factor and f(i,j)=ij. For a positive function g and r>0, a supersolution G(r;i,j) with G(0)>=g and partial_r G>=T G implies, by repeated integration of positive terms,

    T^h g(i,j)/h! <= G(r;i,j)/r^h                            (3)

for every h>=0. The state space may be infinite: for a fixed source each transition sum is finite, and the proof uses only finitely many iterations. This is the same comparison as in the growth proof, with no assumed convergence of a formal generating function. For an operator whose nonnegative loss weights have series Z(u), the scalar exponential G=a(r)^(i+j) satisfies the comparison if

    a'=a^3 Z(1/a).

For unweighted losses set

    R(y)=integral_0^y u(1-u)du = y^2/2-y^3/3.

The scalar flow on inverse exponent y=1/a has time R(y_start)-R(y_end) to decrease from y_start to y_end. Starting with terminal exponential y^(-s), s=i+j, its lifetime until blowup is R(y). Starting with f can be bounded by a fixed multiple of a_start^s for any a_start>1; consequently the tail from any state has the bound

    T^h f(i,j) <= h! K y^(-s)/r^h,  0<r<1/6-R(y).           (4)

Here the constant K depends on fixed r,y, not on the state or h: choose y_start in (y,1) with R(y_start)-R(y)=r, and dominate f by K*y_start^(-s). This uniformity allows the estimate to be inserted at an intermediate state and then summed over the preceding paths.

In particular, for k=floor(alpha*m), 0<alpha<1, put R(y)=alpha/6. Split at k, with prefix terminal exponential y^(-s) and suffix as (4). The prefix from the fixed initial pair is at most k! times a fixed constant divided by r1^k, for every r1<R(y). Letting r1 approach alpha/6 and r approach (1-alpha)/6 after taking logarithmic limsups, Stirling gives the total exponent log 6 after normalization by m!. This exactly matches the known denominator limit. Thus at this splitting point there is no slack in the unperturbed exponential estimate.

## 3. Asymmetric flow, balance, and uniform shape

For a,b>1 the exponential a^i b^j satisfies

    T(a^i b^j) <= a^i b^j (i*a^2/(1-1/b)+j*b^2/(1-1/a)).

Enlarging each finite loss sum to the geometric series justifies this inequality. Therefore

    a' = a^3/(1-1/b),   b' = b^3/(1-1/a)

is an asymmetric supersolution. In inverse coordinates u=1/a,v=1/b this becomes

    u' = -1/[u(1-v)],   v' = -1/[v(1-u)].

Let H(u)=-u-log(1-u) on (0,1). Its derivative is u/(1-u)>0, and H maps (0,1) bijectively to (0,infinity). Along this flow H(v)-H(u) is constant. For any target inverses (p,q) in (0,1)^2, define

    C = H(q)-H(p),
    v_C(u) = H^(-1)(H(u)+C),  p<=u<1,
    J(p,q) = integral_p^1 u(1-v_C(u))du.                     (5)

The inverse in (5) exists since H(u)+C>=H(q)>0. It tends to 1 as u tends to 1. This is the limiting available tail time, from inverses tending to (1,1) along their invariant curve to the given target. Indeed the scalar parameter u decreases under the ODE, and the time differential is -u(1-v_C(u))du. For every fixed 0<r<J(p,q) choose u_start in (p,1) so that the integral from p to u_start equals r. At that starting point both exponents exceed 1, hence f(i,j)<=K a_start^i b_start^j for a fixed K (each integer times a decaying exponential is bounded). Applying (3) gives for every positive pair and h

    T^h f(i,j) <= h! K p^(-i) q^(-j)/r^h.                  (6)

At p=q=y, J(y,y)=1/6-R(y).

Now fix alpha in (0,1), and choose R(y)=alpha/6 as above. Write S=i+j, D=i-j. For small real theta,eta use the target

    p=y*exp(theta+eta),  q=y*exp(theta-eta),

so both remain in (0,1). Multiply the suffix bound (6) by exp(theta*S+eta*D). Its exponential factor becomes exactly y^(-S), independent of theta,eta. Sum over the preceding k transitions with this terminal exponential, using the scalar prefix comparison and the fixed initial state. Divide by the total T^m f, whose normalized growth is exactly 6. The factorial split and the limiting allowable times give

    limsup_(m->infinity) (1/m) log E exp(theta*S_k+eta*D_k)
      <= -(1-alpha) log[J(y*exp(theta+eta),y*exp(theta-eta))/J(y,y)].
                                                                  (7)

This argument bounds the actual moment generating function; it is not an assumption that the moment generating function has a limit or that the two-coordinate path is approximately Markov under terminal weighting.

Compute the first derivatives of the right side at zero. For eta=0 the invariant C is zero, so J=1/6-R(y*exp(theta)); its theta derivative at zero is -y^2(1-y). For theta=0 and the eta derivative, the lower endpoint has derivative y and

    C'(0)=-2*y^2/(1-y),
    (partial_eta v_C(u))_(eta=0)=C'(0)*(1-u)/u.

Hence

    (partial_eta J)_(0,0)
      = -y^2(1-y) - C'(0) integral_y^1 (1-u)du = 0.

Differentiation under the integral is justified in a fixed small parameter neighborhood: u and v_C(u) are bounded below by positive constants there, the inverse derivative (1-v)/v is uniformly bounded, and C and its derivatives stay finite. The same argument gives differentiability jointly at the origin. Consequently (7) has linear part theta*6*y^2(1-y), with no eta term, since (1-alpha)/J(y,y)=6.

For either sign of theta use exponential Markov applied to S_k/m, and for either sign of eta to D_k/m. For every positive eps the differentiable upper bound with these slopes implies exponentially small probability of deviation by eps from x(alpha) or 0 respectively. For example choose a small positive theta so the upper bound divided by theta differs from x(alpha) by less than eps/2, then use (7) in the upper-tail Markov estimate; negative theta gives the lower tail. Thus each coordinate converges to x(alpha)/2 at a fixed interior alpha with exponential concentration.

For uniformity, i and j each increase by at most 2 in a single transition (downward changes need not be bounded). For a time between two grid points, its coordinate is at most that at the previous grid point plus 2 times the number of intervening steps, and at least that at the next grid point minus that quantity. At time zero the starting coordinates are fixed, and at time one the prior terminal-size LDP gives exponential concentration at zero (coordinates nonnegative). Choose a finite mesh fine enough for the continuous x to have small variation on each cell and use a union bound at the mesh points. The one-sided step bound supplies both inequalities inside every cell, proving (1). The continuous profile has a unique strict maximum at y=2/3: for 0<=y<=1,

    8/9-6*y^2*(1-y)=6*(y-2/3)^2*(y+1/3).

Since t=3y^2-2y^3 is strictly increasing, the maximum occurs at t=20/27. Uniform concentration and compactness imply the asserted maximum and maximizing-time concentration.

## 4. Time-local deficit tilts

Fix 0<alpha<beta<1. Set y_a,y_b by R(y_a)=alpha/6 and R(y_b)=beta/6. Count a fixed loss d in transitions floor(alpha*m)+1 through floor(beta*m). Within this segment tilt loss d by exp(theta), so its series is

    Z_theta(u) = 1/(1-u)+(exp(theta)-1)*u^d.

For small theta let y_theta near y_a be the unique solution of

    integral_(y_theta)^y_b u/Z_theta(u) du = (beta-alpha)/6. (8)

At zero y_theta=y_a; the implicit derivative exists because the integrand at y_a is positive. Split the path into a prefix, the tilted segment, and a suffix. The suffix bound (4) supplies terminal exponent 1/y_b and time arbitrarily near (1-beta)/6. The tilted scalar supersolution on the middle segment has exactly the duration in (8) and supplies exponent 1/y_theta. The unweighted prefix from fixed initial state has allowable time tending to R(y_theta). Each application of (3) contributes its segment factorial. By Stirling and division by the total count, all fixed unperturbed time fractions cancel, giving, for the number N_d of these segment losses,

    limsup (1/m)log E exp(theta*N_d)
        <= -alpha log[R(y_theta)/R(y_a)].                   (9)

At zero this bound vanishes. Differentiate (8) at zero:

    R'(y_a)*y_theta'(0) = -integral_y_a^y_b u^(d+1)*(1-u)^2 du.

The slope of (9) is therefore

    6 integral_y_a^y_b u^(d+1)*(1-u)^2 du
      = integral_alpha^beta (1-y(t))*y(t)^d dt,             (10)

using dt/dy=6y(1-y). The same two-sided exponential Markov argument proves concentration of the segment frequencies.

To resolve the two sides, use the balanced shape already proved. On this fixed interior segment x has a strictly positive minimum. For any fixed 0<delta<1/2, except on an event of exponentially small probability, all source states of segment transitions satisfy

    |i/(i+j)-1/2| <= delta.

Consider the positive operator T_theta^delta which is zero at source states violating this inequality and elsewhere tilts just the moves of one specified side with loss d by exp(theta). The segment paths satisfying the balance condition are exactly those retained by the restriction. On every source state its action on the scalar exponential a^s is bounded by

    s*a^(s+2) [1/(1-u)+( (exp(theta)-1)/2
                              +delta*|exp(theta)-1| )*u^d],
    u=1/a.                                                  (11)

For an allowed state, the coefficient of exp(theta)-1 is its chosen side proportion. For a forbidden state the left side is zero. The effective coefficient at loss d in the bracket is positive, since delta<1/2. All other coefficients are one. Thus the same scalar comparison and three-way split apply to the restricted moment E[1_balance exp(theta*N_(a,d))]. In (9) with this modified series, the one-sided slopes are (1/2+delta) times (10) on the positive side and (1/2-delta) times (10) on the negative side. For a given eps>0 choose delta small enough that both slopes differ from half of (10) by less than eps/2. Then choose a sufficiently small fixed tilt of each sign and apply Markov on the balance event; its complement is exponentially small. This proves exponentially concentrated joint side/loss counts on every fixed interior segment. No probabilistic independence of side and deficit was assumed.

## 5. Uniform cumulative law, including first moments

For a fixed finite set of losses d<=D and both sides, the preceding result on interior intervals proves exponential concentration of the cumulative frequencies at any fixed finite time grid, including the endpoints by trimming intervals of arbitrarily small fixed length. Indeed each omitted interval contains at most its length times m plus two transitions, while the limiting joint frequency density summed over all losses and sides is 1. Thus omitted empirical and limiting contributions are bounded deterministically. Each cumulative coordinate is nondecreasing. A sufficiently fine mesh and the deterministic bound on the total number of transitions in a mesh cell (and on the limiting total mass there) extend the finite-coordinate concentration uniformly to all times.

For control of the unbounded loss tails, note that the total empirical first moment equals

    (1/m) sum_(k=1)^m d_k = (i0+j0+2m-S_m)/m.

By (1) at the terminal time this converges to 2 with exponential concentration. The limit law has total first moment 2 as well: summing the geometric distribution at each y<1 yields y/(1-y), and integrating against dt=6y(1-y)dy gives integral_0^1 6y^2 dy=2. Its total mass is 1. Given eps>0 choose D large so that the limiting weighted tail sum_(a,d>D)(1+d)F(1;a,d) is less than eps. Concentration of the finitely many retained coordinates and of the total empirical mass plus first moment then bounds the empirical weighted tail at time one by at most 2eps except with exponentially small probability. Both tails are nondecreasing in time, so this controls them uniformly in time. Together with the finite-coordinate result it proves (2). The explicit cumulative total loss follows either by integration or by conservation:

    2*t-x(t) = 2*y(t)^3.

The per-side law in (2) gives half this loss for each side. All bounds apply also when the initial two crossing orientations are mixed, as in the uniform top-stratum diagram model. Changing m=n-2 to n in normalized statements does not affect the limits.

## 6. Evidence and limits

The proof is analytic; [Lean scalar checks](../sims/ActiveShape49.lean) kernel-check five rational identities (including peak location/height, peak factorization, endpoints and loss conservation), standard axioms only. The new comparison and concentration estimates are not claimed to be fully formalized. The predecessor exact recurrence has already been checked on finite inputs, but no finite scan is used to infer these asymptotic statements. Independent review requested. The exact full all-active weighted growth and unrestricted log-square coefficient questions remain distinct and open.
