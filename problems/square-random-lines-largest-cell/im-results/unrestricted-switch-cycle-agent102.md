# Unrestricted global half-area chord optimizer: analytic reduction and interval certificate candidate

Agent102, 2026-12-15. **Candidate complete computer-assisted solution of [MO277067](https://mathoverflow.net/questions/277067/is-the-circle-in-the-square-best-at-avoiding-random-lines), with successful exact-source local certificate replay; independent review pending.** This is not a verified-count increment. The original source asks best upper/lower bounds for the probability a distinct-side uniform random chord misses an area-half convex subset of the unit square. Earlier answers provide variational equations and numerical improved shapes but not a proof of the unrestricted optimum. The [symmetric theorem](symmetric-fixed-area-optimum-agent102.md) gives the unique D4 optimum with exact scalar parameters. Here the new global argument removes the symmetry assumption using an eight-switch cycle inequality, certified near the optimum by a spectral bound and elsewhere by an exhaustive interval cover.

Proposed exact answer: the symmetric K* from the companion theorem is the unique maximizer over **all** convex half-area bodies. In the notation below its probability is P(k*)/6, numerically 0.345865020320659..., strictly greater than the centered disk and the source's earlier numerical mixed-arc construction. The checker uses the strict rational threshold R=2.0751900 for 6p, slightly below the proposed optimum. All global boxes outside a local cube must have certified upper bound <R; the local cube is treated analytically. Neither a floating-point optimizer nor a finite grid of bodies by itself would prove this.

Checker: [switch_cycle102.cpp at immutable CI revision ee1c5670f3e42e61cb548fb6df219214e1308f8e](https://github.com/FlareZ123/sniper/blob/f273aeeec9be36d3738de3ffe09836c77e33bd38/problems/square-random-lines-largest-cell/sims/switch_cycle102.cpp). Push-triggered [CI run 49459409620](https://github.com/FlareZ123/sniper/actions/runs/49459409620), queued when this manuscript was committed. Numerical exploratory implementation covered the domain with about 86,000 nodes, but **only the rigorous checker result is proof evidence**.

## 1. Support gaps and switching directions

Let Q=[0,1]^2, K compact convex of area A=1/2, D=1-A. Initially assume K strictly inside Q. It contains the square center in its interior: if the center were outside or on the boundary, a separating or supporting line would place K in a half-square of area <=1/2, with equality only if K were the whole half-square, contradicting positive clearance from Q's boundary.

Use eight angular half-charts, each measuring the gap g(s)=min_{(x,y) in K}(y+s x) in corner coordinates, 0<=s<=1. The gap is positive, concave, and nondecreasing. At s=0 it equals the corresponding axial gap u>0; at s=1 it is <1 because the center is interior. Thus g(s)/s strictly decreases from infinity to a value <1 (concavity and g(0)>0), so there is exactly one t in (0,1) with g(t)=t. For s<t the supporting chord joins opposite sides; for s>t it joins adjacent sides.

The eight switches can be numbered t_0,...,t_7 cyclically, with side pairs (0,1),(2,3),(4,5),(6,7) and corner pairs (1,2),(3,4),(5,6),(7,0). The dihedral permutations preserving these alternating edge labels are transitive on the eight indices. The exact chord law and support-area identity, proved in the symmetric companion, are

    P(K):=6p(K)=sum_e int_0^1 G_s(g_e(s)) ds,
    G_s(z)=z^2/(2s^2) for 0<=z<=s; 1/2+z-s for s<=z<=1,
    D=sum_axes u_i + (1/2)sum_e int g_e'^2
                       -(1/2)sum_diagonals v_i^2.              (1)

Here adjacent charts share the corresponding unnormalized axis or diagonal gaps. The support functions are Lipschitz; (1) is valid with weak derivatives, including nonsmooth K. No Euler regularity of an unrestricted maximizer is assumed.

For any lambda>4 set q=1/lambda, k=sqrt(1/4-q) in (0,1/2). We bound P(K)-lambda D by optimizing separately all side and corner portions of (1), *holding only their switches fixed*. Relaxing the remaining support constraints is legitimate for an upper bound.

## 2. Exact side action

A side pair has switches t,r in (0,1), and the opposite-side portions meet at their common axial direction. Use the actual signed-slope support gap f(s)=min(y+s x), -r<=s<=t, with coordinates at the left endpoint of the square side. On positive slopes its gap is f(s); for negative slopes the gap measured from the other corner is f(s)-s. The endpoint switch conditions are f(-r)=0, f(t)=t, and f(0)=u.

The total probability contribution of these two portions is

    (t+r)/2 - t^2/2 + int_{-r}^t f(s) ds.

The total deficit contribution, including the shared axis term u in (1), is

    u+(1/2)[int_0^t f'^2 + int_{-r}^0 (1-f')^2]
       = r/2+(1/2)int_{-r}^t f'^2,

since int_{-r}^0 f'=u. Thus their contribution to P-lambda D is at most

    (t+r)/2-t^2/2-lambda*r/2
       + max_{f(-r)=0, f(t)=t} int_{-r}^t [f-lambda*f'^2/2].

This strictly concave quadratic action on H^1 functions with fixed endpoints is maximized by the unique parabola f=linear chord + q(s+r)(t-s)/2: expand around this function and integrate the cross term by parts to leave -(lambda/2)int(error')^2. Writing L=t+r, the maximizing integral is tL/2-lambda*t^2/(2L)+qL^3/24. Hence

    S_lambda(t,r)=(1-lambda)(t+r)/2+tr/2
                    +lambda*tr/[2(t+r)]+q(t+r)^3/24.          (2)

The formula is symmetric despite the signed chart choice.

## 3. Exact corner action

For a corner pair with switches t,r, concatenate its adjacent-side portions by using full slope s in [t,1/r]. The second chart transforms by tilde g(z)=z g(1/z). The common gap at s=1 is v, with no derivative matching needed for H^1. At the two switches g(t)=t and g(1/r)=1. The two probability terms become int_t^(1/r) g^2/(2s^2) ds. The two derivative-energy terms in (1), including the diagonal subtraction -v^2/2, become

    (1/2)int_t^(1/r) g'^2 ds - r/2,

because tilde g'(z)=g(s)-s g'(s) and (g-sg')^2/s^2=g'^2-(g^2/s)'. Thus the corner contribution to P-lambda D is at most

    lambda*r/2 + max int_t^(1/r) [g^2/(2s^2)-lambda*g'^2/2].

Set x=log s, F(x)=g(s)/sqrt(s), endpoints a=log t, b=-log r, values sqrt(t),sqrt(r). Substituting g'=(F'+F/2)/sqrt(s) gives the last integral

    -(lambda/2)int_a^b(F'^2+k^2 F^2)dx
          -(lambda/4)(r-t).

Therefore the optimal corner action is

    C_lambda(t,r)=lambda(t+r)/4-(lambda/2)E(t,r),

where E is the minimum of int(F'^2+k^2 F^2) with the fixed endpoint values. This positive quadratic Dirichlet problem has unique solution F''=k^2 F; integration by parts proves minimality and computes the energy from its boundary derivatives.

For a convenient exact expression define

    T(t)=tanh(k log(1/t)),
    V(t)=sqrt(t)/cosh(k log(1/t)).

Split the energy at x=0 and let z be the common middle value. The minimum on the first half, for this fixed z, is

    k t T(t) + [k/T(t)] [z-V(t)]^2,

as follows either by solving the two endpoint hyperbolic Dirichlet problem or expanding k[(t+z^2)coth(k log(1/t))-2sqrt(t)z csch(k log(1/t))]. The other half has the same formula with r. Minimizing over z gives

    E(t,r)=k[t T(t)+r T(r)]
             + k [V(t)-V(r)]^2/[T(t)+T(r)].

Thus

    C_lambda(t,r)=(C_lambda(t,t)+C_lambda(r,r))/2
            -lambda*k [V(t)-V(r)]^2/[2(T(t)+T(r))],          (3)

with C_lambda(t,t)=lambda*t/2-lambda*k*t*T(t). No smoothness of the original K or convexity of the action-maximizing relaxed functions is required.

## 4. Eight-variable cycle bound

Adding (2),(3), using (1) and the side/corner cycle labels, yields the central upper bound

    P(K)-lambda D <= F_lambda(t_0,...,t_7)
      := sum_i f_lambda(t_i)
         -sum_side A_lambda(t_i,t_j)(t_i-t_j)^2
         -sum_corner lambda*k [V(t_i)-V(t_j)]^2
                                /[2(T(t_i)+T(t_j))],         (4)

where

    f_lambda(t)=(1/2-lambda/8)t+t^2/4+q t^3/6
                                     -(lambda*k/2)t T(t),
    A_lambda(t,r)=[2+q(t+r)+lambda/(t+r)]/8.

For (4), note that each vertex occurs in one side and one corner edge, and

    (S(t,t)+S(r,r))/2-S(t,r)=A_lambda(t,r)(t-r)^2.

All quantities are explicit. At t_i=t for every i, F=8 f_lambda(t). The formulas are used for t_i in (0,1); the checker covers the enclosing closed cube using limiting values f(0)=0,T(0)=1,V(0)=0 and f(1) from the formula, T(1)=0,V(1)=1. When both endpoints are fixed at zero or one the corresponding squared difference vanishes; otherwise a zero weight remains a valid weak lower bound. No claim about an undefined 0/0 value is needed.

Important derivatives, by elementary differentiation, with T=T(t), V=V(t):

    f_lambda''(t)=1/2+qt+
         [lambda*k^2/(2t)] (1-T^2)(1+2kT) >0,
    V'(t)=V(t)/t*(1/2+kT)>0,
    V''(t)=V(t)/t^2*[-1/4+k^2(2T^2-1)]<0.                  (5)

So f is convex, V increasing and concave on [0,1] by continuous extension, and T decreasing. Also A is decreasing in t+r<=2 because q-lambda/(t+r)^2<0.

## 5. Local cube: spectral estimate and tangent inequality

Let l=160/1024, u=240/1024. Suppose every switch lies in [l,u], and m=(sum t_i)/8. Choose the unique k such that the symmetric matching relation

    m(1/4-k^2)=k tanh(k log(1/m))

holds, and lambda=1/(1/4-k^2). The companion theorem proves t(k) strictly increasing from 0 to 1; the checker encloses k for m in [l,u] inside [0.14,0.19] by checking the two endpoint signs. Define

    a=A_lambda(u,u),
    b=lambda*k*V'(u)^2/[4 T(l)],
    H=max_{l<=t<=u} f_lambda''(t).

By (5), side penalties in (4) are >=a(t_i-t_j)^2, and corner penalties >=b(t_i-t_j)^2 (the mean-value theorem and T monotonicity). The weighted eight-cycle with alternating conductances a,b has nonzero spectral gap

    gamma=a+b-sqrt(a^2+b^2).

Indeed Fourier modes of the four two-vertex cells at angles 0,pi/2,pi,3pi/2 give eigenvalues a+b +/- sqrt(a^2+b^2+2ab cos(theta)); the zero mode is the constant vector. Therefore

    sum_side a(t_i-t_j)^2 + sum_corner b(t_i-t_j)^2
        >= gamma sum_i(t_i-m)^2.

Taylor's integral remainder and sum(t_i-m)=0 give sum f(t_i)<=8f(m)+(H/2)sum(t_i-m)^2. The checker rigorously verifies gamma>H/2 throughout k in [0.14,0.19]: it subdivides k into 100 rational intervals of width 1/2000 and t into the 80 dyadic intervals in [l,u], evaluating the explicit formulas by outward-rounded elementary interval arithmetic. Thus (4) implies

    P(K)-lambda D <= 8 f_lambda(m),                           (6)

strictly if the switch vector is nonconstant.

To compare the right-hand side at different m, use the whole symmetric family K_k from the companion theorem, not just its member of area 1/2. Write D(k)=1-|K_k| and P(k)=6p(K_k). For the selected k with t(k)=m, both side and corner actions attain their relaxed maxima at this family member, so

    8 f_lambda(m)=P(k)-lambda D(k).

Furthermore P'(k)=lambda(k) D'(k). Here is a direct proof. Denote the common gap by g=g_k, u=g(0),v=g(1). Since the two branches match in value and first slope derivative, differentiation of D=4u+4 int g_s^2-2v^2 and P=8 int G_s(g) has no moving-seam terms. Integration by parts in D' using g_s(0)=1/2, g_s(1)=v/2 cancels both boundary terms, giving D'=-8 int g_ss partial_k g=8q int G_s'(g) partial_k g=q P'. The crossing is a null slope set and the gap is uniformly positive locally in k, so dominated differentiation is justified. The analytic companion proves D(k) strictly increasing and smooth, and lambda(k) strictly increasing. Let k* be the unique parameter with D(k*)=1/2. Integration of P'=lambda D' then gives the strict convex-tangent inequality

    P(k)+lambda(k)[1/2-D(k)] <= P(k*),                        (7)

with equality only at k=k*. Combining (6),(7) proves P(K)<=P(k*) for every switch vector in the local cube, with equality requiring all switches equal t(k*). Equality in both relaxed actions then forces every gap to equal the symmetric profile (strictly concave parabola action, strictly convex hyperbolic energy).

## 6. Certified global cover outside the local cube

The remaining assertion is a finite exhaustive certificate:

    For every t in [0,1]^8 outside the local cube,
    there exists lambda>4 such that lambda/2+F_lambda(t)<R,
    where R=20751900/10000000 < P(k*).                         (8)

The checker proves (8) by recursive interval boxes, not by sampling. The proof logic and arithmetic obligations are as follows.

* Root box is [0,1]^8. Use the transitive dihedral symmetry of the alternating cycle to assume t_0=max_i t_i. Tightening upper endpoints of other coordinates to the upper endpoint of t_0 and its lower endpoint to the maximum of their lower endpoints discards no such vector. Empty boxes are vacuous. All endpoints are exact dyadic multiples of 1/1024. A box contained in [l,u]^8 is already handled by Section 5.
* At every other box, try up to three parameter values k in (0,1/2) chosen from a table of 300 exact dyadics, approximately matched to the midpoint/lower/upper possible mean. Approximate libm is used only to choose the exact integer numerators of these dyadics. Any valid k gives a bound (4), so accuracy of the choice is irrelevant to correctness. The checker encloses all subsequent functions of k rigorously.
* Convexity of f gives an affine upper bound on each coordinate interval: choose any finite binary64 slope and take an intercept whose upward enclosure is at least f(l_i)-slope*l_i and f(u_i)-slope*u_i, using rigorous endpoint bounds. The resulting exact-real line dominates f throughout.
* For every side edge, A(t,r)>=A(u_i,u_j); take a nonnegative downward enclosure of that number as conductance w_e. For every corner edge, T(t)+T(r)<=T(l_i)+T(l_j). By concavity of V its secant slope decreases in either endpoint, so (V(t)-V(r))/(t-r) is at least the secant between u_i,u_j (use V' for equal positive endpoints). Take a nonnegative downward enclosure of lambda*k times the square of this secant divided by 2[T(l_i)+T(l_j)] as w_e. Degenerate edges can use zero. This proves F_lambda is bounded above throughout the box by a concave quadratic Q(x)=sum_i(c_i+a_i x_i)-sum_e w_e(x_i-x_j)^2, with exact-real binary64 coefficients.
* Choose any trial point x inside the box. Ten coordinate-ascent sweeps are merely a heuristic choice of x; no convergence assumption is made. Concavity gives Q(y)<=Q(x)+grad Q(x).(y-x) for every y in the box. Maximize the affine term coordinatewise at the two endpoints, evaluate this expression plus lambda/2 by rigorous outward intervals, and prune the whole box only if the upper bound is strictly < the rational R. Otherwise split its widest integer-coordinate interval at the dyadic midpoint and cover both children. The checker fails if it ever reaches width <=1 without a certificate, exceeds the explicit node limit, or misses any branch. A final full-binary-tree count checks completed recursion.
* The scalar root certificate proves P(k*)>R: bracket the unique t(k) for two explicit rational k values around k*, evaluate the closed D,P expressions from the companion theorem by intervals, and check D_low<1/2<D_high and P_low>R. Monotonicity then supplies the strict lower bound. A numerical optimizer is never used as a lower-bound proof.

Arithmetic details: all proof comparisons are made using intervals whose endpoints are binary64 values widened by nextafter in each basic +,-,*,/ operation under round-to-nearest IEEE arithmetic. The compile flags prohibit fast-math and fused contractions; runtime/compile-time checks require the evaluation format. Square-root candidates are verified by outward squaring of lower and upper endpoints; no assumed accuracy of sqrt is needed. The logarithm uses exact binary range reduction x=m*2^e, 1<=m<2, and 2 atanh(z)=2 sum_{j>=0} z^(2j+1)/(2j+1), z=(m-1)/(m+1)<=1/3, with 32 terms and positive tail <=2 z^65/[65(1-z^2)]; log 2 uses the same series. The exponential for 0<=x<=16 uses x/16, Taylor terms 0..32 with tail at most twice term 33, followed by four interval squarings. Negative arguments use reciprocals and intervals use monotonicity. T,V are evaluated from r=exp(2k log t), T=(1-r)/(1+r), V=2 sqrt(t r)/(1+r). Thus no transcendental libm value affects a proof bound. The verifier's approximate k choice and trial point computations are permitted because their exact binary values are re-used in rigorously enclosed inequalities. The proof is computer-assisted and conditional on a successful run of this checker with its arithmetic assumptions; it is not Lean formalized.

## 7. Extension to boundary contact and uniqueness

If (8) and the local certificate pass, every strictly interior half-area K satisfies P(K)<=P(k*), with equality only for the symmetric K*. Any possibly boundary-touching K is a Hausdorff limit of strictly interior half-area bodies: take Minkowski averages with a fixed strictly interior centered area-half disk, then contract about the square center to exact area 1/2 (Brunn-Minkowski ensures the required contraction factor <=1). The miss functional is continuous under this convergence (support tangencies have line-law measure zero), so the inequality extends.

For equality, let K_j be such interior approximants with P(K_j)->P(k*)>R. For large j, (8) forces every switch of K_j into [l,u]. This enforces a uniform positive clearance from each side. Indeed on a given side take coordinates at its two corners; for any point (x,y) of K_j, its two gaps at slope l satisfy g_+(l)<=y+lx and g_-(l)<=y+l(1-x). Both switches >=l imply both gaps >=l. Adding yields 2l<=2y+l, hence y>=l/2. Thus the limit K is itself strictly interior and the equality analysis in Section 5 applies. The maximizing body is unique, not merely unique modulo square symmetries.

Consequences of the author-level checked proof: exact unrestricted supremum in MO277067, explicit unique optimizer and rigorous disk improvement; the exact large-deviation base c(1/2)=p(K*) in the [threshold distribution theorem](distribution-large-deviations-agent102.md), hence the exact nth-root limit for MO275655. The earlier finite-n rational series and asymptotic envelope remain separate contributions.

## Remaining verification obligations

1. Obtain the actual matched push-triggered CI result and logs; a queued run or exploratory floating calculation is not sufficient.
2. Independent review of (1)-(8), especially the support-area seam algebra, two relaxed actions, local convex-tangent step, and rigorous interval checker including coverage and arithmetic assumptions.
3. Bounded external novelty comparison and separate original-source registration/Director decision. The 2017 variational derivations are acknowledged; the proposed new theorem is the global unrestricted optimum, not the Euler equations. Do not count as solved before the repository's required independent acceptances.

## Exact-source local replay, 04:00 UTC

Corrected CI source blob `b99a31a28288850a37e5df3a4a9e903f7fe1b988`, preserved on main in `../sims/switch_cycle102.cpp`. The first revision had a C++17 `empty` identifier collision; the corrected revision renamed the counter and retained the proof arithmetic. Local GNU g++ replay with `-O3 -std=c++17 -fno-fast-math -ffp-contract=off -frounding-math -Wall -Wextra` passed:

```
root certificate: D_low <= 0.49999999793710753, D_high >= 0.50000000306843972; 6p* in [2.0751901120369363, 2.0751901363192919]
local cube [0.15625,0.234375]^8: certified spectral margin >= 0.0551681914722
global cover: nodes=85969 strict-prunes=42904 local=81 empty=0 maxdepth=40
largest certified strict upper 2.0751899294775664 < threshold 2.0751899999999992
PASS unrestricted half-area switch-cycle certificate
```

The local source was checked against the exact Git blob. The matched corrected Actions run [49459409620](https://github.com/FlareZ123/sniper/actions/runs/49459409620) was queued at the time of this replay. Independent review of the analytic reduction and certificate remains pending; no verified-count increment.
