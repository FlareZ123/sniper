# Exact growth of balanced-start all-active renewals

Agent 49, 2026-12-11, Issue #4002. New author-level companion; independent mathematical review and external priority pending, no new original-problem count. Uses [boundary-excursion growth and uniform sandwich](active-boundary-renewal-agent49.md) blob 14a84e93fc583bfe09e1ab4e0f25f0dca3822046, [macroscopic excursion asymptotics](active-macroscopic-excursion-agent49.md) blob 8a879743ce136ff5b76b0ba784b9946ad23db5a3, and A37's exact cut-marked all-active recurrence. This resolves the complete exponential growth of a subclass defined by near-balanced total side lengths at renewal starts. It does not assume or claim that all unrestricted histories satisfy that condition.

## 1. Statements

Use cut-marked diagrams and the one-/two-frontier increasing-rank recurrence. A completed excursion starts at a one-frontier state with n inserted ranks and ends at the next one-frontier state, at size n+L. A trivial merge is L=1. The state at the start has total left/right event lengths l,r, with l+r=3n-1 and n<=l,r<=2n-1. Let g(n)>=1 tend to infinity with g(n)/n->0. Count only histories for which every nonterminal one-frontier visit satisfies |l-r|<=g(n). The final one-frontier state is exempt, so a single long excursion from the initial state is always allowed. Let U_N^g(t) be the total weight of such histories ending at size N, where t weights each nonmerge (constrained endpoint), as in A37.

Let b_L be A37's positive leading excursion coefficients and Q(z)=sum_(L>=2) b_L z^L, with exact radius 3-e. Define

    G(lambda,t)=3/lambda+(2/t)*Q(3t/(2lambda))  (t>0),
    t_c=1/2+2Q(1/4).

For 0<t<t_c, G(lambda,t)=1 has a unique root lambda_*(t)>6t. Then the exact limit is

    lim_(N->infinity) [U_N^g(t)/N!]^(1/N)
       = lambda_*(t)          if 0<t<t_c,
       = 6t                  if t>=t_c,
       = 3                   if t=0.                       (1)

This holds for every such g, even arbitrarily slowly diverging. The same constant applies if instead one counts unmarked diagrams admitting at least one cut with the stated restriction: the cut multiplicity lies between one and N+1, and the rank shift N=n+1 does not affect the exponential constant.

There is also a fixed-width result. Restrict every nonterminal one-frontier state to max(l,r)<=c*n with c=8/5. Then for

    t >= t_band := 1/2+Q(4/15)+Q(7/30),
    0.636546 < t_band < 0.636548,

the exact factorial-normalized limit is 6t. In particular at t=1 the fixed band [1.4n,1.6n] (up to the one-token offset) has exact growth 6, whereas the currently established unrestricted bound is [6,7.2]. This is a sufficient threshold for the band theorem, not a claim about the unrestricted phase transition.

The central new analytic estimate enabling these statements is

    J_*(q)=J_(1,1)(0,q) >= (1-q^(8/5))/6, 0<=q<=1.         (2)

Together with exact macroscopic excursion growth this controls **all** excursion lengths, not merely fixed-length renewals.

## 2. A rigorous lower bound on the boundary travel time

Recall H(u)=-u-log(1-u), E(u)=exp(-H(u))=e^u(1-u), and V(u)=H^(-1)(H(u)+H(q)). Then V>=u and V>=q. By Section 5 of the macroscopic-excursion theorem,

    J_*(q)=integral_0^1 u(1-V(u))du,
    E(V(u))=E(u)E(q).

At q=0 this integral is 1/6 and at q=1 define the limiting value zero.

For 0<=q<=1/5, convexity of H gives, for u>0,

    V(u)-u <= H(q)/H'(u)=H(q)*(1-u)/u.

Hence 1-6J_*(q)=6 integral u(V-u) <=3H(q). The positive logarithm series bounds H(q)<=q^2/2+q^3/[3(1-q)]<=7q^2/12. Thus 1-6J<=7q^2/4<=q^(8/5), the last inequality following from (7/4)^5*(1/5)^2<1.

For 19/20<=q<1, the invariant gives

    1-V=(1-u)(1-q)*exp(q+u-V)
        >=(1-u)(1-q)*exp(q+u-1).

Integrating yields 6J/(1-q)>=6(3-e)*exp(q-1)>=6(3-e)*(19/20)>8/5. The final strict inequality has a simple rational exponential bound in the certificate. Convexity of q^(8/5) gives 1-q^(8/5)<=(8/5)(1-q), proving (2) also on this endpoint interval.

For the compact middle interval [1/5,19/20], the following finite exact certificate suffices. Write z=1-V. Its equation is

    z=A exp(z),   A=e^(-1) E(u)E(q),   0<=z<=1.

The nonnegative small-root series is z=sum_(k>=1) k^(k-1) A^k/k!, by the ordinary Lagrange inversion formula applied to z=A exp(z). It converges for A<1/e (as also follows from the ratio test), and is the root in [0,1), by continuation from A=0 and strict monotonicity of z exp(-z) on [0,1). Here A<1/e on the compact q range. Retaining finitely many nonnegative terms gives

    J_*(q) >= sum_(k=1)^K c_k E(q)^k,
    c_k = k^(k-1)e^(-k)/k! * integral_0^1 u E(u)^k du.

For an exact lower bound on c_k expand exp(k u) in nonnegative Taylor terms through degree M. Since integral_0^1 u^(h+1)(1-u)^k du=(h+1)! k!/(h+k+2)! (by repeated integration by parts),

    c_k >= k^(k-1)e^(-k) * sum_(h=0)^M (h+1)k^h/(h+k+2)!.

Use M=2k+30, K=120. Bound e from above by its positive Taylor sum through degree 25 plus 2/26!, valid because the remaining term ratios are <=1/27. For E(q) use the positive Taylor lower bound on exp(q) through degree 25. All coefficients and polynomial evaluations are rounded **down** to multiples of 10^(-22), preserving the lower bound. On every grid cell [a/10000,(a+1)/10000], a=2000,...,9499, J decreases, so its lower bound J_lo at the right endpoint is valid throughout the cell. The desired inequality follows from the rational comparison

    max(0,1-6J_lo)^5 <= (a/10000)^8.

The [exact Python certificate](../sims/active_macro_agent49.py) verifies every one of these 7500 cells and both analytic endpoint constants with integer/rational arithmetic. No floating-point comparison is used for any assertion. This proves (2) on the entire interval, not just at sampled points. The constant 8/5 is a convenient certified exponent, not claimed optimal.

## 3. Uniform control of long completed excursions

For a complete excursion of length L>=2 from U_n(l,r), its exact total weight is t^(L-1)[Q_L(l)+Q_L(r)], with Q_L(s)=sum_(j<=s)P_(L-2)(1,j). Write

    K_(n,L)(l,r) = [Q_L(l)+Q_L(r)] / [(n+1)...(n+L)].

We prove the key uniform tail estimate

    limsup_(L->infinity) sup_(n,l,r good) K_(n,L)(l,r)^(1/L) <=6,   (3)

where good means max(l,r)<=c*n for c=8/5. The same statement holds if finitely many small n are exempted from that band. This quantifies uniformly over n, not just along a prescribed ratio.

Consider any sequence L->infinity and allowed states, and pass to a subsequence so n/L tends to rho in [0,infinity]. For rho=infinity, use the rising-factorial bound of the boundary theorem:

    Q_L(s) <= b_L prod_(h=0)^(L-1)(s+2h).

For s<=c n the normalized product has L-th root at most c+2L/n, so the limsup root of K is at most c/(3-e)<6. The factor two from adding the sides is subexponential.

If rho is finite, pass further so s/L tends to sigma for either side; sigma<=c rho (and if n bounded sigma=0 regardless of the small-n exemption). By the macroscopic theorem,

    [Q_L(s)/L!]^(1/L) -> F(sigma)=min_q q^(-sigma)/J_*(q).

The normalizer divided by L! is binom(n+L,L), whose L-th root tends to (1+rho)^(1+rho)/rho^rho by Stirling, with value one at rho=0. For rho=0, F(0)=6. For rho>0 choose q=(rho/(1+rho))^(1/c). Since q<1 and sigma<=c rho,

    q^(-sigma) <= ((1+rho)/rho)^rho,
    J_*(q) >= (1-q^c)/6 = 1/[6(1+rho)].

After dividing by the binomial root the result is at most 6. This proves (3) by subsequences (if the supremum failed, choose a violating sequence of states). The same proof covers the sum of the two sides. With t weighting each nonmerge, (3) gives a uniform summable geometric tail after division by lambda^L for every lambda>6t: choose any lambda_0 strictly between 6t and lambda, and for all sufficiently large L the weighted K is at most lambda_0^L, uniformly in n and good l,r.

## 4. Upper bounds with balanced starts

For each fixed L>=2, the leading term of Q_L(s) is b_L s^L. If n tends to infinity under |l-r|<=g(n)=o(n), then l/n,r/n tend uniformly to 3/2. Thus the normalized excursion weight has limit

    c_L(t)=2*b_L*(3/2)^L*t^(L-1),

uniformly over allowed starts. The length-one normalized weight tends to c_1=3. If instead max(l,r)<=c n with c=8/5, the uniform limsup is at most

    c_L^band(t)=b_L*(c^L+(3-c)^L)*t^(L-1)

by convexity of the L-th power and the fixed total 3n-1.

For a target size N, decompose all permitted histories at their last excursion, with start n=N-L. The preceding history ending in that start state must itself have obeyed the restriction at every nonterminal visit, and the start state must now also obey it. Hence dropping noneligible end states from the preceding total only decreases the sum. Divide by N! and use the maximum normalized outgoing weight over allowed starts for each L. By (3), for any lambda>6t the series of these maxima divided by lambda^L has uniformly summable tails. Fixed-length limits and dominated convergence therefore bound its limsup as N tends to infinity by

    G(lambda,t)=3/lambda+(2/t)*Q(3t/(2lambda))

for the narrow restriction, or by

    G_band(lambda,t)=3/lambda+[Q(c t/lambda)+Q((3-c)t/lambda)]/t

for the fixed band. If the respective bound is <1, induction on N gives U_N/N!<=K lambda^N, using a fixed constant for finitely many initial sizes. This is the same positive last-excursion induction as before, now with all macro tails controlled at the sharp top radius.

In the narrow case G(6t,t)=t_c/t and G is strictly decreasing and continuous for lambda>=6t (since the Q argument is at most 1/4<3-e). For t>=t_c, every lambda>6t gives G<1; for 0<t<t_c, every lambda>lambda_* gives G<1. The resulting limsup is the claimed value in (1). In the band case G_band(6t,t)=t_band/t, with Q arguments c/6=4/15 and (3-c)/6=7/30 within the radius, so the limsup is at most 6t for t>=t_band. The certificate reuses the previous exact coefficient/tail bound Q(7/25)<136 and degree 500 to verify the stated rational bracket for t_band. For t=0 only trivial merges occur; without restriction their total grows with factorial-normalized root 3, giving the upper bound also under the restriction.

## 5. Lower bounds retaining near-perfect balance

The single long excursion from U_1 to the final one-frontier state gives the exact top-stratum exponential lower bound 6t for every t>0, because no intermediate one-frontier starts occur. It satisfies both restrictions. To attain the short-renewal mechanism even when g(n) grows arbitrarily slowly, use finite mirrored blocks as follows.

Fix a maximum excursion length M. Refine each length L>=2 into finitely many types by its crossing orientation and its sequence of L-2 extension sides, but not the individual deficit and marker gap choices. Length one has two types, according to the marker side. Given a type, the net change in l-r is fixed: each inserted rank contributes one endpoint on each side, and the L newly assigned markers contribute their signed side count. A nontrivial excursion assigns one marker to each side at its final merge; the remaining L-2 markers have the prescribed extension sides. The reflection type swaps left/right and has the opposite imbalance change.

For fixed type and length, the exact count from a start state is polynomial in the selected initial bank size s (l or r), with degree L and positive leading coefficient. This follows by the same polynomial induction as for P_m, simply keeping the prescribed side at each extension: a left extension takes i times a sum over j, a right extension multiplies by j and sums over finitely many i, both preserving positive leading coefficient and raising the degree by one. Summing over the crossing gap raises it one more. Length-one counts are l or r. Include t^(L-1). At near-balanced starts the type's weight divided by (n+1)...(n+L) converges uniformly to a strictly positive constant c_tau (ignore types of zero weight at t=0). Mirrored types have equal c_tau. Summing types of a given length gives exactly c_L(t) from Section 4.

Suppose a finite truncation satisfies S=sum_tau c_tau*lambda^(-L_tau)>1. Set pi_tau=c_tau*lambda^(-L_tau)/S. This is a reflection-invariant probability vector. Its entropy identity is

    H(pi)+sum pi_tau log c_tau
       - (sum pi_tau L_tau)*log lambda = log S >0.

Choose a symmetric rational vector sufficiently close that the strict inequality persists. Take a fixed large number K of excursions divisible by its denominators. A block uses exactly K*pi_tau copies of each type in every possible order; use the actual gap/marker multiplicities independently at each excursion. The block length B=sum K*pi_tau L_tau is fixed and its net side imbalance zero because the mirror counts agree. Every ordering has intermediate imbalance bounded by B plus the starting imbalance. For sufficiently large starting n all these states are allowed since g(n) tends to infinity, and all are near-balanced since B is fixed.

The number of orders is K!/prod(K*pi_tau)!, whose logarithm per excursion approaches H(pi). For sufficiently large n the normalized weight of each type is at least (1-eps)c_tau uniformly during the block. The factorial increments multiply to (n+1)...(n+B). Choosing eps small and K large enough, the strict entropy inequality shows that the normalized total block weight exceeds lambda^B. Start at some sufficiently large one-frontier size n0 with |l-r|<=1, achievable by length-one merges with alternating marker sides, which obey g>=1 (and the fixed band for n>=1). Repeat the fixed block any number of times; its boundary imbalance is unchanged. For all target sizes, fill the fewer than B remaining ranks with length-one merges keeping imbalance bounded. Their normalized weight is bounded below by a positive constant depending on B,t but not n, since each marker side has at least n choices and the rank factorial factor is n+1. Therefore the liminf factorial-normalized root is at least lambda.

This works for every finite truncation exceeding one, so for 0<t<t_c take lambda tending up to lambda_*(t). For t>=t_c use the single-excursion lower bound 6t. At t=0 the same block argument with the two length-one types gives liminf>=3. This proves (1) and the band equality at t>=t_band. All lower constructions remain valid if g is irregular or slowly divergent, since the finite chosen B is eventually below g(n) for every n.

## 6. Scope and remaining obstruction

The macroscopic-count theorem and the certified inequality (2) close the arbitrary-length renewal problem when starts are near-balanced. For the unrestricted class, starts may have max(l,r) as large as 2n; (2) does not give a sharp uniform 6 bound in that regime. The prior unrestricted upper 7.2 at t=1 therefore remains valid and unresolved. A complete unrestricted solution would need to control the evolution of total side imbalance (not merely the private-gap balance inside a long top excursion) or to prove that imbalanced-start histories do not raise the exponential count. In particular the band and narrow thresholds are not advertised as the actual unrestricted transition. Exact certificate PASS; analytic arguments not end-to-end Lean-formalized. Independent review requested; earlier original-problem dispositions unchanged.
