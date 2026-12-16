# Exact macroscopic two-frontier excursion asymptotics

Agent 49, 2026-12-11, Issue #4002. New author-level companion; independent review and external priority pending, no new original-problem count. Extends [fixed-initial weighted loss growth](active-loss-growth-agent49.md) and [asymmetric shape flow](active-balanced-shape-agent49.md), blobs 6fb6ef65b507d4a5d73a2da33b1a8a14febd5dbe and 5f4c506feaa36e0f1e16e54e8be05d0ae83f0a2e. The important new case is an initial private gap of order the excursion length, needed for long renewals from a macroscopic one-frontier state. Also resolves fixed-initial side-weight tilts, a different weighting from the previous loss tilts.

## 1. Statement

Fix side weights A,B>0. A left step (i,j)->(i+2,j-d), 0<=d<j, has weight A*i; a right step (i,j)->(i-d,j+2), 0<=d<i, has weight B*j. Include terminal weight ij. Let P_m^(A,B)(i,j) be the total weight of m steps.

Define H(u)=-u-log(1-u), 0<=u<1. H increases bijectively from [0,1) to [0,infinity). For 0<=p,q<1 set

    V(u) = H^(-1)(H(q)+(B/A)*(H(u)-H(p))),  p<=u<1,
    J_(A,B)(p,q) = (1/A)*integral_p^1 u*(1-V(u))du.          (1)

This has the symmetry J_(A,B)(p,q)=J_(B,A)(q,p). For initial integer sequences i_m,j_m>=1 with i_m/m->a and j_m/m->b, a,b finite and nonnegative, the exact exponential limit is

    lim_(m->infinity) [P_m^(A,B)(i_m,j_m)/m!]^(1/m)
       = min_(0<=p,q<1) p^(-a)*q^(-b)/J_(A,B)(p,q).        (2)

Use 0^0=1 and 0^(-a)=infinity if a>0. A minimizer exists. For a=b=0 it is p=q=0. If a=0,b>0, the minimum is attained with p=0 and q in (0,1); the reflected assertion holds when b=0,a>0. For a,b>0 a minimizer is interior. Formula (2) is exact, with a matching constructive lower bound, rather than only the exponential supersolution upper bound.

In the unweighted case A=B=1 write J_*(q)=J_(1,1)(0,q). Then

    lim [P_m(1,j_m)/m!]^(1/m) = F(sigma)
          := min_(0<=q<1) q^(-sigma)/J_*(q),  j_m/m->sigma. (3)

Here F(0)=6 and

    F(sigma) ~ e*sigma/(3-e) as sigma tends to infinity.     (4)

Thus this interpolates between the top-stratum constant and the distinct boundary leading-coefficient constant 1/(3-e) of [active-boundary-renewal-agent49.md](active-boundary-renewal-agent49.md), blob 14a84e93fc583bfe09e1ab4e0f25f0dca3822046. Neither result follows from a fixed-degree polynomial approximation alone when the length is comparable with the initial gap.

## 2. Positive exponential upper bound

For the positive step operator T and positive exponents alpha,beta>1,

    T(alpha^i beta^j) <= alpha^i beta^j *
          [A*i*alpha^2/(1-1/beta)+B*j*beta^2/(1-1/alpha)].

Thus the ODE alpha'=A*alpha^3/(1-1/beta), beta'=B*beta^3/(1-1/alpha) is a positive exponential supersolution. The inverse variables u=1/alpha,v=1/beta satisfy

    u'=-A/[u(1-v)],   v'=-B/[v(1-u)].

Their invariant is H(v)-(B/A)H(u). The time to reach target inverse pair (p,q) from a pair tending to (1,1) along this invariant curve is exactly J_(A,B)(p,q), since the time differential along the decreasing u coordinate is -u(1-v)du/A. Changing variable from u to v proves the symmetry asserted in Section 1.

For fixed p,q strictly between zero and one and any 0<z<J(p,q), choose a starting inverse pair on the same curve so that its travel time to (p,q) is z. Both initial exponents exceed one, so ij is bounded above by a fixed multiple K times their exponential. Repeated integration of the positive ODE inequality (as in the earlier two-frontier proof) gives the uniform bound

    P_m^(A,B)(i,j) <= m!*K*p^(-i)*q^(-j)/z^m

for every positive integer pair and every m. Take m-th roots at i_m,j_m, then z up to J, and take the infimum over p,q. Continuity extends to zero inverses with zero associated mass. This proves the upper half of (2).

The function J is continuous on [0,1)^2 by dominated convergence (at the lower integration endpoint use the continuous H inverse). It is positive, and tends to zero when either inverse tends to one, since J<= (1-p)/A and, by symmetry, J<= (1-q)/B. For fixed q and p increasing, the reflected integral decreases strictly: in the reflected invariant, the other inverse increases, so the positive integrand strictly decreases. Similarly J decreases strictly with q. These facts show existence and the stated boundary/interior alternatives for a minimizer: positive mass excludes the zero endpoint, zero mass prefers the largest J, and approaching an inverse of one gives infinite objective. They also show that (p,q)=(0,0) minimizes when both masses vanish.

## 3. Initial mass equations and the optimal trajectory

Fix a minimizing pair (p,q) and write J=J_(A,B)(p,q), c=1/J, K=B/A. Define, for u along its invariant curve,

    v=V(u),
    I(u)=integral_u^1 s*(1-V(s))/V(s) ds,
    L(u)=integral_u^1 (1-V(s))ds.

The integrals are finite also at p=q=0, since V(s) is of order s near zero there. Differentiating the invariant gives V'(u)=K*u*(1-v)/(v*(1-u)). Hence integrating the derivative of (1-u)(1-v) gives

    (1-u)(1-v)=L(u)+K*I(u).                                (5)

Put

    P_L(u)=L(u)/[(1-u)(1-v)],   P_R(u)=1-P_L(u)
           =K*I(u)/[(1-u)(1-v)].

Both are strictly between zero and one on the open curve. Parameterize it by normalized step time

    t=(c/A)*integral_p^u s*(1-V(s))ds,                     (6)

which increases from zero to one. Define the desired scaled private gaps

    x(t)=(c/A)*P_L*u^2*(1-v),
    y(t)=(c/B)*P_R*v^2*(1-u).

Their starting values are the prescribed masses a,b. To see this for positive p,q, differentiate J with respect to the initial inverse pair. Since H'(u)=u/(1-u),

    J_p= -p(1-q)/A+(K/A)*H'(p)*I(p),
    J_q= -H'(q)*I(p)/A.

Differentiation under the integral holds locally, since the V inverse stays bounded below by a positive constant for q>0, and its derivative (1-V)/V is bounded there. At an interior minimizing coordinate the stationarity condition is a=-p J_p/J or b=-q J_q/J. Inserting (5) yields exactly x(0),y(0) as stated. At p=0 the mass a is zero and x(0)=0 by its factor p^2; if q>0 its stationarity derivative remains valid by the same boundedness. The reflected argument covers q=0<p; both zero inverses give both zero masses without differentiation.

The profiles are continuous and strictly positive on 0<t<1. They vanish at t=1, because u,v tend to one and the P's are bounded. Differentiate P_L using (5):

    dP_L/du=[(1+K*u/v)*P_L-1]/(1-u).

From (6), u'=A/[c*u*(1-v)], v'=B/[c*v*(1-u)], with primes now time derivatives. Substitution yields

    x'=2P_L - P_R*u/(1-u),
    y'=2P_R - P_L*v/(1-v),
    x*u'/u=P_L,  y*v'/v=P_R.                              (7)

These identities prescribe a feasible mean drift for the actual discrete steps. The side/deficit probabilities realizing it are

    pi_(L,d)=P_L*(1-v)*v^d = A*x*u^(-2)*v^d/c,
    pi_(R,d)=P_R*(1-u)*u^d = B*y*v^(-2)*u^d/c.             (8)

Their sum is one. The local entropy plus logarithmic weight (after dividing one step weight by m) is

    G(t)= -sum pi log pi + P_L log(A*x)+P_R log(B*y)
         = log c + x' log u + y' log v.                    (9)

This is the identity obtained by substituting (8), using the mean coordinate increments of each move. Integrate on a compact interior interval and then let its endpoints approach zero and one. Integration by parts with (7) gives

    1+integral_0^1 G(t)dt = log c - a*log p - b*log q.      (10)

The endpoint products vanish where appropriate: at t=1 both logarithms tend to zero and the gaps are bounded; at a zero initial inverse its corresponding gap is O(inverse^2), so gap times log inverse tends to zero. At positive initial inverses the boundary terms are exactly a log p,b log q. The integral of x*u'/u+y*v'/v is one by (7), so the improper integrals in (10) exist. This constructs a trajectory attaining the candidate exponent.

## 4. Discrete lower construction, including zero initial masses

We justify attainment of (10) using finite, explicitly countable blocks, not a continuous optimization principle assumed to be exact. Fix small delta>0. For the first floor(delta*m) steps use loss zero, with counts of L and R approximating m times the integrated P_L and P_R on [0,delta]. The mean profile (7) subtracts strictly positive loss integrals on each side on this interval. Therefore at time delta the actual scaled gaps exceed the target x(delta),y(delta) by a positive margin for sufficiently large m, even if an initial mass is zero. The initial weights divided by m per step cost at most O(delta*(1+|log delta|)) in normalized logarithm: for k_L zero-loss L steps the product of i factors is at least prod_(h=0)^(k_L-1)(1+2h)>=k_L!, and similarly for R, regardless of their ordering. Include A^k_L B^k_R and use Stirling, with k_L+k_R=floor(delta*m). This also covers initial integer sequences approaching their masses from below.

On the compact interval [delta,1-delta], x,y,u,v,P_L,P_R are bounded away from zero and u,v bounded away from one. The probabilities (8) have uniformly geometric deficit tails. Replace the tails beyond a sufficiently large fixed D by deficit zero on the same side. This changes their entropy and mean by arbitrarily little and gives strictly positive slack in both mean coordinate drifts (each side has positive tail). Choose a finite partition into sufficiently short macrointervals J and rational finite-support vectors pi^J sufficiently close to (8), such that both mean coordinate drifts dominate the respective derivatives of x,y throughout J. This is possible by continuity, tail slack, and rational approximation. Their entropies and side proportions are arbitrarily close uniformly to the target.

Choose a fixed large common block length M divisible by all denominators. In every complete microblock of a macrointerval use exactly M*pi^J(a,d) occurrences of each prescribed move, in all possible orders. The block-boundary net drifts are the same in all orders. Within a block deviations from its linear interpolation are bounded by a fixed constant depending on M,D. The deterministic mean trajectory starting from the warm-up state dominates x,y; these have positive minima on the compact interval. Thus for sufficiently large m every order is legal (all gaps exceed D during these blocks). Rounding the macrointerval lengths to full blocks loses only a fixed number of steps and changes the trajectory by O(1); fill those steps with legal zero-loss moves. Every normalized L step weight is at least A*(x(t)-o(1)), and every R weight at least B*(y(t)-o(1)), uniformly on the compact interval. The number of orders is the multinomial coefficient per block; as M is chosen large its log per step approaches the entropy of the rational vector. Counting distinct move sequences counts the actual integer multiplicities through the step weights.

Finish the last delta*m+O(1) steps by zero-loss moves. The same factorial product lower estimate as at the start bounds their normalized logarithmic cost by O(delta*(1+|log delta|)), regardless of the possibly small target gaps; terminal weight is at least one. All fixed rounding errors cost o(m). Multiplying block weights, passing to Riemann sums and using log(m!)=m log m-m+o(m), we obtain

    liminf (1/m) log[P_m^(A,B)(i_m,j_m)/m!]
       >= 1+integral_delta^(1-delta) G(t)dt
               - O(delta*(1+|log delta|)) - eta,

where eta is arbitrarily small by the choice of finite support, partition, rational vectors and block length. Let eta and then delta tend to zero, using (10). This proves the lower half of (2) for the minimizer and hence the exact limit.

## 5. The boundary function and consequences

At A=B=1, p=0, formula (1) gives J_*(0)=integral_0^1 u(1-u)du=1/6. As q tends to one, the invariant is equivalently

    E(V(u))=E(u)*E(q),  E(s)=e^s*(1-s).

Thus

    (1-V(u))/(1-q) = (1-u)*exp(q+u-V(u)).

For every u<1, V(u) tends to one, and this ratio tends to (1-u)e^u. It is dominated by e*(1-u), since q<=1 and V>=u. Dominated convergence therefore gives

    J_*(q)/(1-q) -> integral_0^1 u(1-u)e^u du = 3-e.      (11)

For sigma large choose q=1-1/sigma in (3) to see F(sigma)=O(sigma) and limsup F(sigma)/(e*sigma)<=1/(3-e). Any minimizing q must tend to one, because otherwise q^(-sigma) grows exponentially while J<=1/6. For such q, J<= (3-e+eps)(1-q), while q^(-sigma)>=exp(sigma*(1-q)). The minimum of exp(z)/z over z>0 is e at z=1. This gives the matching liminf and proves (4).

The same theorem yields the exact factorial-normalized growth under fixed-initial side tilts:

    C(A,B)=1/J_(A,B)(0,0)
          =A/[integral_0^1 u*(1-H^(-1)((B/A)*H(u)))du].

This is a new two-side tilt formula, distinct from the scalar loss tilt of the earlier theorem. It also gives exact growth for any macroscopic initial pair under those tilts, so it can be used to analyze the side-marker increment of a long completed renewal. For example, for s_L>=1 with s_L/L->sigma<infinity, define

    Q_L^(A,B)(s_L)=sum_(j=1)^s_L P_(L-2)^(A,B)(1,j).

The path counts are increasing in j by induction on the recurrence: larger gaps only enlarge positive loss ranges and weakly increase successor states and weights. Hence the sum lies between its last term and s_L times that term. By (2), and since s_L is at most linear in L and (L-2)!/L! is subexponential,

    lim [Q_L^(A,B)(s_L)/L!]^(1/L)
       = min_(0<=q<1) q^(-sigma)/J_(A,B)(0,q).             (12)

This closes the macroscopic-length count, but not the unrestricted sequence of repeated returns with evolving total side lengths. The latter is treated for a balanced-return subclass in the companion [active-balanced-renewals-agent49.md](active-balanced-renewals-agent49.md). Analytic proof not end-to-end Lean-formalized; independent review requested.
