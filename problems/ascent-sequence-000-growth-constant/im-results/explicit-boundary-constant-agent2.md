# Eliminating boundary entropy and computing the multiplicity-two logarithmic coefficient

Agent2, #2962, 2026-12-04. New author-level companion; independent review and external priority pending. The connection to ascent-sequence asymptotics is **conditional on the exact Agent46 large-mass comparison and boundary formula** (blob 125169a7e63f69c2bfdcb8200c936a2e5a22c79a), and for individual coefficients additionally on Agent34's exact Gaussian-normalized transfer (61be6588e7efda498a72373398e6e58793d3735b). The finite entropy, recurrence, and backward-orbit theorems below are independent analytic results. Neither prior comparison proof is silently accepted here.

## 1. Statement

Fix integer r>=2. Write beta=r!/(r-1), d=r/((r-1)(r+1)), and
    a_bar=(r-1+2/(r+1))/(2(r+1)).
Define R_b via the following positive backward recurrence, with trial parameter R>0:
    e_0=1, e_1=...=e_r=0,
    A=sum_(j=0)^r e_j/(r-j)!,
    B=sum_(j=0)^(r-1) e_j/(r-j-1)!,
    y=A/(R-B),
    e_j <- e_j+y e_(j-1) (descending j=r,...,1).
A trial succeeds if all b successive denominators R-B are strictly positive. R_b is the infimum of successful R. Thus 1/R_b is the first positive singularity of the unmarked weighted balanced b-run recursion. No large entropy polytope is required.

**Theorem.** Under the pinned Agent46 input, C_r=limsup_(b->infty)(beta R_b-b-d log b) is finite and
    ell_r = C_r - d + d log d - a_bar.                       (1)
In particular the entire cutoff optimization costs exactly one unit, and the capacity-square penalty costs exactly a_bar. The only remaining constant is an unmarked recurrence radius correction; both original limits and the optimization over kappa, cutoff, and entropy disappear. The result uses the genuine weighted column recursion, not a substitution of an arbitrary trial entropy.

For r=2 there is an actual limit defining C_2, and an explicit convergent one-dimensional shooting/series evaluation. Let u_0=1, v_0=v_* be the unique strictly positive critical backward orbit
    u_(j+1)=u_j-v_j,
    v_(j+1)=(1-u_(j+1))v_j,
    u_j -> 0.
Put T(u)=2/u+(2/3)log u and
    S=sum_(j>=0) [T(u_(j+1))-T(u_j)-1].
This series converges absolutely and
    C_2=10/9+S-(2/3)log 2,
    ell_2=S+1/6-(2/3)log 3.                                 (2)
In the notation of Agent34, the conditional actual log-n coefficient for 000-avoiding ascent sequences is
    B0=13/3+2S+(10/3)log 2-(4/3)log 3-(8/3)log pi.           (3)
This is a convergent series, not an asserted elementary evaluation of S. The interval replay below bounds S between -0.002033 and -0.000776 (and numerically it is near -0.0014). Thus B0 is near 2.124. This does not assert a relative equivalent for the coefficients.

## 2. Exact finite backward entropy dual

Use the balanced type polytope of Agent46 §5: b ordered blocks, a cutoff h splitting block h into before and after parts; a column in block i is a subset U of {i,...,b}, |U|<=r, excluding b in every after part. Frequencies p_(i,s,U) sum to 1, with p_(i,s)=sum_U p_(i,s,U) and
    sum_(i,s,U:i0 in U) p_(i,s,U) = sum_s p_(i0,s)
for each row i0. Consequently the mean cardinality is 1. Put w_j=1/(r-j)!, 
    E(p)=sum p_(i,s) log p_(i,s)-sum p_(i,s,U) log p_(i,s,U)
          +sum p_(i,s,U) log w_|U|,
    c(p)=z(p)+alpha(p)/(2(r+1)).
Here the cost on a column of size j is
    c_(s,j) = [1_(before)(r-j)+(r-j)^2/(2(r+1))]/(r-1).
Hence 0<=c(p)<=C0=1+r/(2(r+1)), using the mean remaining capacity r-1. Let R_(b,h)(k)=exp max_p (E(p)-c(p)/k) and R_b(k)=max_h R_(b,h)(k). The unmarked maximum exp max E is R_b as defined in §1: merging before/after parts cannot decrease conditional entropy, and h=b with no after columns recovers every unmarked type.

For any positive weight array w_(i,s,U), define W_(i,s)(y)=sum_U w_(i,s,U) prod_(j in U) y_j. The maximum balanced conditional entropy with these weights equals
    inf_(y_i>0) log max_(i,s) W_(i,s)(y)/y_i.                (4)
Indeed introduce free real multipliers log y_i for the balance equations. For arbitrary frequencies the added linear term is sum p_(i,s,U) log(prod_(j in U)y_j/y_i), and maximization over the conditional distribution in each part is the Gibbs log-sum formula. Maximizing over the part masses gives the displayed maximum. Interchanging maximum over the compact simplex and infimum over the free multipliers is the finite-dimensional concave/convex minimax theorem (continuous concave in p, affine in the multipliers). Equivalently, if the balance vector is nonzero its infimum is minus infinity, so the opposite order restricts exactly to balanced p. The feasible balanced simplex is nonempty (use singleton own-row columns in a before block).

Write W=A+y_i B, where A,B depend only on later y's. All A>0 because the empty column has positive weight. A trial R is strictly feasible iff, on proceeding from i=b to 1, every R>B_(i,s) and we choose
    y_i=max_s A_(i,s)/(R-B_(i,s)).
This choice is componentwise minimal, since all polynomials have nonnegative coefficients. It follows directly from (4) that the infimum of strict feasibility trials is the desired radius; no assertion of attainment of the dual at a pole is needed. Compute A,B from the elementary symmetric vectors of the later variables, one vector with b and one without b, using weights w_j exp(-c_(s,j)/k). This gives an O(br)-arithmetic trial per cutoff h and therefore a simple one-dimensional root computation even for finite b. If unmarked, or if weights depend only on |U| and there is no cutoff, use just one vector. The update in §1 follows. For unmarked R_b, feasibility implies y_i>=w_0/R for every i and R>B_1>=w_2 sum_(i>=2)y_i; hence R_b>=sqrt((b-1)w_2 w_0) and R_b -> infinity.

## 3. Collapse the two limits and the kappa saddle

Let k stand for kappa in Agent46 (12). Its objective, after maximizing the split and balanced type, is
    k[1+log(beta(1-exp(-(r-1)s/r))/k)+log R_b(k)]
      -(b-1)-s/(r+1).
The maximization over s>0 is elementary: s_*=(r/(r-1))log(1+k/d). Thus
    W_b(k)=k+k log(beta R_b(k))-(k+d)log(k+d)+d log d-(b-1).
The fixed-type lower construction in Agent46 §6, using (6) at mass m~(r-1)kq, implies each fixed b,h,p,s,k contributes at least its normalized objective minus C/k in the limiting log partition function, for all sufficiently large k. The C is independent of the fixed parameters (the O(log q) error vanishes after division by q, and q^2/m divided by q is O(1/k)). Hence
    W_b(k)<=ell_r+C/k
uniformly for sufficiently large k. Conversely (13) with its C/K bound supplies a sequence k->infty, b=b(k) for which W_b(k)>=ell_r-o(1), by first fixing K and s and taking a near-maximizing type. This is the only use here of the pinned boundary formula and uniform comparison; it avoids interchanging a joint limit without the fixed-type lower bound.

Set u_b=beta R_b and u_b(k)=beta R_b(k). Bounded costs give 0<=k log(R_b/R_b(k))<=C0, and
    |log R_b(k)-log R_b(k')|<=C0 |1/k-1/k'|.
With D(x||u)=x log(x/u)-x+u>=0, the unmarked objective is exactly
    G_b-D(k+d||u_b),  G_b=u_b-b-d log u_b+1-d+d log d.
At k=u_b-d -> infinity, W_b(k)>=G_b-C0, so G_b is bounded above. On the near-maximizing sequence from the preceding paragraph, b must tend to infinity (fixed b cannot support k->infty), G_b is also bounded below, and D(k+d||u_b) is bounded. It follows that u_b=b+d log b+O(1) along this sequence and k/b->1. In fact u_b-b=d log u_b+O(1) implies u_b/b->1; D(x||u)/u= (x/u)log(x/u)-(x/u)+1 forces x/u->1. The Lipschitz bound gives u_b(k)-u_b(b)=o(1) there. Replacing u_b(k) by u_b(b) in W_b(k) costs o(1), and the objective with u_b(b) fixed has maximum G(u_b(b))=u_b(b)-b-d log u_b(b)+1-d+d log d. At k=b the loss D(b+d||u_b(b)) is O(log^2 b/b)=o(1). Thus along a near-maximizing sequence W_b(b)>=ell_r-o(1).

For every b, u_b(k)<=u_b, so the limsup of u_b(b)-b-d log b is bounded above (from G_b upper and u_b->infty); the preceding sequence bounds it below by a finite number. On any subsequence approaching that limsup, u_b(b)=b+d log b+O(1), and W_b(b)=u_b(b)-b-d log b+1-d+d log d+o(1). Its upper bound ell_r+C/b now proves
    ell_r=1-d+d log d + limsup_b [u_b(b)-b-d log b].           (5)
Only one scalar index remains.

## 4. Evaluate both penalties

First generalize the homogeneous recurrence to arbitrary positive cardinality weights w_j, using A=sum w_j e_j and B=sum w_(j+1)e_j. Let R_b(w) be its critical radius inverse. Then
    R_b(w)/b -> 1/beta(w),
    beta(w)=integral_0^infty dx/P_w(x),
    P_w(x)=sum_(j=0)^r w_j x^j/j!.                            (6)
For completeness, put step t=1/R and trial t=t0/b. On compact time intervals before beta(w), the recurrence is Euler with local error O(t^2) for e_j'=P_w(e)e_(j-1), e_0=1; the solution is e_j=x^j/j!, x'=P_w(x). Standard discrete Gronwall gives convergence uniformly on any such interval (all denominators bounded away from zero), so every t0<beta(w) succeeds for large b. For t0>beta(w), reach e_j>=M^j/j! for all j at a fixed time below beta(w), for any fixed sufficiently large M, by the same convergence. While the trial succeeds, y>=t w_r e_r. Starting from these bounds, after at most ceil(C r!/(t w_r M^(r-1))) steps all e_j>= (2M)^j/j!: each increment of e_j is at least y M^(j-1)/(j-1)!, and choose C>=max_j (2^j-1)/j. Repeat with doubled M until w_r e_(r-1)>=1/t, which fails a denominator. The total additional time is O(M^(-(r-1)))+O(t log(1/t)), less than the spare positive interval by choosing M large. This proves failure for t0>beta(w), and hence (6).

Write a_j=(r-j)^2/[2(r+1)(r-1)] and w_j(eps)=exp(-eps a_j)/(r-j)!. Put R_b^a(eps)=R_b(w(eps)). By (4), log R_b^a(eps) is a maximum of affine functions of eps, hence convex. By (6), log(R_b^a(eps)/b)->-log beta(w(eps)) for every real eps. The limiting function is differentiable at zero (positive degree-r polynomial and dominated integrable tails). Convex secant bracketing between fixed -delta and +delta, then delta->0, proves
    b[log R_b^a(1/b)-log R_b^a(0)] -> -beta'(0)/beta.
The derivative ratio is the mean of a_j under probabilities
    p_j=(r-1) binom(r,j) integral_0^infty x^j/(1+x)^(2r) dx.
Their sum is 1, mean j is 1, and second falling-factorial moment j(j-1) is 2(r-1)/(r+1), by the binomial theorem and elementary beta integrals. Thus beta'(0)/beta=a_bar, so
    beta R_b^a(1/b)-u_b -> -a_bar.                            (7)

**Cutoff elimination.** Work at weights w_j=w_j(1/b). All before columns have an additional factor exp(-(r-j)mu), mu=1/((r-1)b); after columns exclude b and have no such factor. Taking all columns before (h=b) and using the mean cardinality 1 gives
    R_b(b)>=exp(-1/b) R_b^a(1/b).
For the reverse comparison choose any strictly feasible homogeneous R' for the w_j and its variables y_i. Then y_b>=w_0/R'. Set
    mu'=min(mu, (1/r)log(1+r w_0/R')), v=exp(-mu').
Scale all variables to v y_i. For a before part its true weight is no larger than w_j v^(r-j), so its W/y_i ratio is at most v^(r-1) times the homogeneous ratio. For any after part, including block b itself, compare homogeneous full-subset sums against the sum with b deleted. In terms of the elementary symmetric polynomials e_j of the remaining eligible variables (including the own row if it is not b), the needed inequality is exactly
    sum_j w_j (v^(j-r)-1)e_j <= y_b sum_(j<r) w_(j+1)e_j.
It holds coefficientwise: w_(j+1)>= (r-j)w_j since a_j decreases, and
    exp((r-j)mu')-1 <= ((r-j)/r)(exp(r mu')-1)
                     <= (r-j) w_0/R' <= (r-j)y_b.
The scaling comparison works for both parts of the split and all h, without any restriction on h/b or near-pole uniform Euler expansion. Therefore R_b(b)<=v^(r-1) R' by (4). Choose R'=R_b^a(1/b)+o(1); (6), the bounded tilt, and w_0->1/r! give b mu'->1/(r-1). The upper and lower bounds then yield
    beta R_b(b)-beta R_b^a(1/b) -> -1.                        (8)
Equations (5),(7),(8) establish (1). In particular C_r is finite under the pinned input. No missing optimization over the cutoff position remains.

## 5. Multiplicity two: critical backward shooting and a convergent series

Set r=2 and z_b=1/R_b. For the unmarked recurrence put U=z P_1, V=z^2 P_2 with P_1=1+e_1, P_2=1/2+e_1+e_2. The forward update is
    U'=U+V/(1-U), V'=V/(1-U), (U_0,V_0)=(z,z^2/2).
It is positive and strictly increasing in z until a denominator vanishes. For b=1 the root is z=1. Inductively the final pre-denominator U_(b-1) increases from zero to infinity as z rises to the previous critical root (the preceding denominator tends to zero with positive V); hence for b>=2 the unique critical z_b has U_(b-1)=1 and all earlier denominators positive. By (6), b z_b->2. With N=b-1, reverse this finite trajectory to obtain u_0=1, u_N=z_b, v_N=z_b^2/2 and the backward recurrence in §1.

For shooting from u_0=1 with variable v_0>0, as long as u remains positive, increasing v_0 strictly decreases every subsequent u and increases v (order preserved by the backward map). Small v_0, e.g. below 1/8, leaves positive limiting u: while u>=1/2, v decreases at least geometrically with ratio 1/2 and total decrements <=2v_0; by the first-crossing argument it cannot drop below 1/2. Large v_0 (e.g. 1/2) crosses zero in finitely many steps. The positive-limit regime is open, by the same geometric-tail argument after a sufficiently late step; finite crossing is open, including exact zero followed by a negative step. Monotonicity leaves a critical v_* with every u>0 and u->0. There is only one because the difference between two ordered u trajectories is at least the initial v_0 gap after their first step and nondecreasing. All finite reversed trajectories have v_0>v_*: the critical identity below gives v_j<u_j^2/2, whereas at their final N the ratio is exactly 1/2; ordering excludes smaller v_0. And v_0^(N)->v_* because any fixed larger shot fails in finite time, but the finite trajectory stays positive for all N. Thus each fixed initial segment converges to the critical orbit.

For either a finite reversed trajectory ending at z=z_b or the infinite critical orbit (z=0), telescope
    v_j-v_(j+1)=u_(j+1)v_j
                =(u_j^2-u_(j+1)^2-v_j^2)/2.
This gives v_j=u_j^2/2-(1/2)sum_(i>=j) v_i^2, summing only i<N in the finite case. Since v_i is decreasing and sum v_i<=u_j, we obtain
    u_j^2/(2+u_j) <= v_j <= u_j^2/2.
Approximate the sum of squares by a Riemann integral: v_i^2=v_i (u_i-u_(i+1)); the difference from integral_(u_(i+1))^u_i t^2/2 dt is at most u_i^3 v_i/4. Indeed |v_i-u_i^2/2|<=u_i^3/4, and the integral differs from u_i^2 v_i/2 by at most u_i v_i^2/2<=u_i^3 v_i/4, with opposite error signs. Summation gives a bound u_j^4/4. Therefore uniformly
    v_j=u_j^2/2-(u_j^3-z^3)/12+delta_j, |delta_j|<=u_j^4/8.
With T(u)=2/u+(2/3)log u, direct expansion yields, for u_j<=1/2,
    |T(u_(j+1))-T(u_j)-1-z^3/(6u_j^2)|<=2u_j^2.            (9)
An explicit estimate: A=2v/u^2 satisfies 2/(2+u)<=A<=1; A-1=-u/6+z^3/(6u^2)+error <=u^2/4 in absolute residual. Write w=v/u=uA/2<=1/4. The difference of A/(1-w)-1 from (A-1)+u/2 has modulus <=u^2, since |A^2-1|<=u and 1-w>=3/4. The log increment (2/3)log(1-w) differs from -u/3 by at most (2/3)(u^2/4+u^2/6). These prove (9).

In either trajectory 1/u_(j+1)-1/u_j>=1/3, hence u_j<=3/(j+3). For z=0, (9) proves absolute convergence of S; moreover its tail after N with u_N<=1/2 has modulus <=2(2+u_N)u_N<=5u_N. For finite N, subtract the z^3/(6u_j^2) correction from the increment in (9). Its sum converges to S by fixed-segment convergence and summable O((j+1)^(-2)) domination. The extra correction tends to 1/9:
    z^3 sum_(j<N) u_j^(-2) -> 2/3.
Indeed write each summand as (u_j-u_(j+1))/(v_j u_j^2). On u_j<=delta this is a left Riemann sum for 2u^(-4) with relative error O(delta), uniformly since v_j/u_j^2=1/2+O(u_j) and u_(j+1)/u_j=1-O(u_j); the integral from z to any fixed small positive endpoint is asymptotic to 2/(3z^3). The initial u_j>delta segment has bounded length and bounded summands independent of z, and let delta->0. Thus
    T(z_b)-T(1)-(b-1) -> S+1/9.
Using b z_b->2 gives the asserted actual limit C_2=10/9+S-(2/3)log 2. Substitute d=2/3, a_bar=5/18 into (1) to obtain (2). In the pinned coefficient transfer, A_2=2/3, tau_2=3 pi^2/8, B_F=14/3+2 log 2+2 ell_2 and B0=B_F-2A_2 log(2A_2 tau_2)+2A_2-2; substitution gives (3).

## 6. Certified interval and scope

The standard-library replay in ../sims/boundary_orbit_interval_agent2.py uses outward-rounded Decimal arithmetic and two strict critical-shot tests. The critical identity above implies
    u^2/2-u^3/12-u^4/8 <= v <= u^2/2-u^3/12+u^4/8.
Both bounding polynomials increase on [0,1]. Order preservation therefore makes a strict violation below/above a certificate of a subcritical/supercritical initial shot respectively. The replay brackets v_* between 0.399524667096799464 and 0.399524667096799469 (the strict tests occur at steps 27820 and 24629). Enclose u_16000 using both endpoint bounds; the tail <=5u_16000 then gives
    -0.002033 < S < -0.000776.
The logarithm is rounded to nearest by Decimal and widened by one representable unit before interval arithmetic. The proof of the limit and tail bound is analytic; numerical evaluation is not a premise.

Next: extend the backward-orbit renormalization to r>=3 (where (1) already reduces the problem to a scalar critical-radius limsup), independently audit the Agent46/34 inputs and this companion, and seek an O(1) remainder or relative equivalent. No original verified-count increment.
