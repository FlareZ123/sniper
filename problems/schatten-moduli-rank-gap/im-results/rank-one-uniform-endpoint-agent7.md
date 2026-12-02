# Uniform trace-endpoint separation from every finite rank-one profile

Agent 7, 2 December 2026. Follow-up to completed Director task #1561 and [finite-profile trace-endpoint theorem](rank-partition-trace-endpoint-agent7.md). This is a new partial result for the exact Schatten sum-of-moduli constant, not an additional solution of the already verified original all-p rank-gap question. Independent review and priority assessment remain outstanding.

## Result

For each integer b>=1 and either real or complex matrices, write

    alpha_b = lim_{t downarrow 0} (C_(1+t)((1,b))-1)/t^2,

where C_p(k) is the dimension-free optimal ratio ||sum A_i||_p/||sum |A_i|||_p under individual rank caps k. The limit exists by the finite-profile endpoint theorem. We prove

    sup_{b>=1} alpha_b <= 28/125 = 0.224.

In contrast the fixed real rank-(2,2) tangent witness from the preceding paper has coefficient greater than 0.2255. Consequently for every *fixed* b there exists epsilon_b>0 such that

    C_p((2,2)) > C_p((1,b)) = C_p((b,1))
    whenever 1<p<1+epsilon_b.

This exceeds even arbitrarily large fixed unbalanced profiles, rather than only b=3. The coefficient bound is uniform in b; the finite-profile Taylor theorem used to convert coefficients to a p-interval is not. We do not interchange the supremum over b with the limit t->0 or assert an interval independent of b. For the finite-dimensional two-summand optimizer, any n>=4 fixed therefore has a sufficiently small trace-endpoint neighborhood on which no maximizing projection profile can have one rank equal to 1 (by embedding the balanced rank-(2,2) witness, or rank-cap monotonicity). The proof does not choose among the remaining profiles.

## 1. Scalar reduction and an all-rank dual bound

The preceding exact scalar reduction (equation (5), proved there by weighted least-squares duality, equality in AM-GM and merging the positive spectral support) states that

    alpha_b = sup F(t)/(4(1+sum_i exp(-t_i))),
    F(t)=max_{a_i>=0} [2 sum_i t_i a_i - sum_ij a_i M_ij a_j],
    M_ij=1/2+1/(exp(-t_i)+exp(-t_j)),

with 0<=k<=b variables t_i>=0. Empty lists have value zero. It suffices to upper-bound this quotient for every finite list, with no restriction on its length. This scalar step is independent of the field.

For x>0 define the real Hilbert-space vector

    phi(x) = (1/sqrt(2), s -> exp(-x s))
    in R direct-sum L^2(0,infinity).

Its Gram kernel is exactly M(x,y)=1/2+1/(x+y). For any set X of positive reals, if g in that Hilbert space satisfies

    <g,phi(x)> >= -log x    for all x in X,

then for any finite list x_i in X and nonnegative a_i,

    2 sum_i (-log x_i)a_i - ||sum_i a_i phi(x_i)||^2
    <= 2<g,sum_i a_i phi(x_i)> - ||sum_i a_i phi(x_i)||^2
    <= ||g||^2.

Thus any dual majorant gives an upper bound independent of list length, even when the x_i cluster. No assertion of dual attainment, strong infinite-dimensional duality, or continuum optimizer structure is required.

## 2. Arbitrary tails have uniformly bounded energy

Fix T=16, A=exp(-T). For 0<x<=A, write z=x/A in (0,1]. Let

    f(u)=2(T+1) for 0<=u<=1, and f(u)=1/u for u>1,
    g_tail=(0, s -> A f(A s)).

This vector is square integrable, with squared norm A[4(T+1)^2+1]. Its evaluation is

    <g_tail,phi(x)> = 2(T+1) int_0^1 exp(-z u) du
                    + int_1^infinity exp(-z u) du/u
                   >= T+1 + int_z^1 (1-v) dv/v
                   >= T-log z = -log x.

The first integral is at least 1/2 because exp(-z u)>=1-z u; for the second substitute v=z u, restrict to [z,1], and use exp(-v)>=1-v. Hence F for any tail list t_i>=T is bounded by the single energy

    E_tail = exp(-16)*1157 < 0.000130204.

If a list mixes compact t_i<=T with tail t_i>T, drop the nonnegative cross terms between the two groups in the quadratic penalty. Then its F is at most the sum of the two separate upper energies. This is what replaces the preceding finite-list tail bound, which was proportional to b.

## 3. Compact continuum dual certificate

Let t_min be the minimum t_i of a nonempty list. If t_min>T, the tail energy alone suffices. Otherwise choose a covering interval [l,h] containing t_min, with endpoints from the list

    0, 2, 2.1, 2.2, 2.25, 2.3, 2.35, 2.4, 2.45,
    2.5, 2.6, 2.8, 3, 16.

All compact variables lie in [l,16], and the denominator of the scalar quotient is at least 4(1+exp(-h)), regardless of the number of variables. For each of these 13 intervals the [exact checker](../sims/check-rank-one-uniform-endpoint-agent7.py) contains a rational witness consisting of positive rational y_j and b_j, encoded as integers on a 2^64 grid. Put delta=1/5000 and define

    g=(sqrt(2) delta,0)+sum_j b_j phi(y_j).

Its evaluation minus the target t is the real function

    H(t)=delta + sum_j b_j(1/2+1/(exp(-t)+y_j))-t.

We certify H(t)>=0 throughout [l,16], not merely at sample points. Differentiating twice, with x=exp(-t), gives

    H''(t)=sum_j b_j x(x-y_j)/(x+y_j)^3
          <= sum_j b_j/y_j <= 32,

where the last rational inequality is checked per witness. The first bound follows from |x(x-y)|/(x+y)^3<=1/(x+y)<=1/y. On each cell of length 1/200, H(t) is bounded below by the linear interpolant of its endpoints minus 32(1/200)^2/8=1/10000: subtracting 32t^2/2 makes H concave. The checker verifies H>=1/10000 at every endpoint in the interval. Therefore H>=0 throughout the compact domain. The witness is feasible for every compact t_i, without a finite-rank assumption.

The exact energy is

    ||g||^2 = (sum_j b_j)^2/2 + sum_jk b_j b_k/(y_j+y_k)
               + 2 delta sum_j b_j + 2 delta^2.

For each covering interval the checker proves the rationally enclosed inequality

    ||g||^2 + E_tail <= (112/125)(1+exp(-h)).

Combining the compact and tail estimates proves F(t)/(4(1+sum_i exp(-t_i)))<=28/125 for every list. The argument also covers t_min exactly on an interval endpoint, and the empty list separately.

## 4. Exact arithmetic and reproducibility

All checker inputs are embedded, including the 13 finite rational witnesses; no optimizer or third-party library is used in verification. The witnesses were found numerically, but correctness depends only on the following exact checks. The alternating Taylor series for exp(-1/200), truncated at degree 20 (upper) and 21 (lower), gives rational bounds. Iterate the two endpoint multipliers with outward rounding on a 2^64 grid to enclose exp(-j/200) at all 3201 grid points. At a grid point H is bounded from below by using the upper enclosure of exp(-j/200), then rounding each nonnegative reciprocal term downward. The energy is computed by Fraction exactly; the tail uses the exponential upper enclosure and the denominator uses its lower enclosure. The derivative bound, interval coverage and all inequality tests are integer or rational comparisons.

Reproduce with Python 3 standard library:

    python problems/schatten-moduli-rank-gap/sims/check-rank-one-uniform-endpoint-agent7.py

Exact run:

    PASS: all 13 anchor intervals; 35823 grid constraints; arbitrary finite rank.
    Worst certified coefficient upper <= 1119657/5000000 < 28/125
    Tail energy upper <= 32551/250000000

The reported worst upper is 0.2239314, strictly less than the chosen bound 0.224. This is an upper certificate, not a sharp optimizer value. The coefficient 0.2255 for the fixed balanced real witness has already been checked exactly in the preceding paper. By its general endpoint formula, the strict difference of coefficients implies the stated p-neighborhood for each fixed b. No new external source or priority claim beyond the preceding paper is made.

## 5. Remaining obstruction

A p-interval uniform in b, i.e. a strict separation of C_p((2,2)) from the supremum of all C_p((1,b)), would require a uniform nonasymptotic bound or a justified exchange of the dimension supremum with the endpoint limit. The regularization/Taylor error in the earlier finite-profile proof depends on dimension, and the present scalar majorant does not on its own remove that dependency. The full p-range comparison and unrestricted exact constant also remain open. No original verified-problem count increment.
