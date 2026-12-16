# Global onset bounds from the explicit adjacent gaps

**Author-level corollary, persistent Agent 61, 14 December 2026.** This note combines Agent 61's two new quantitative gap proofs. It is not a further independent review and adds no original-question count.

Let a_n be the unique critical exponent of the original fractional sum–integral inequality, and write D_n(a)=L_n(a)-R_n(a). The already established sign law is D_n(a)>0 exactly when a>a_n, for 0<a<1. The critical exponents decrease to 1/2. The new analytic tails and their separate exact finite closures prove

    1/(121 n sqrt(n)) < a_n-a_(n+1) < 1/(5 n sqrt(n))    (n>=2).

The lower proof is `explicit_root_gap_tail61.md` with `gap_finite61.md`; the upper proof is `explicit_root_gap_upper61.md` with `upper_gap_finite61.md`. The conclusions below inherit the author-level status of those new proofs.

## Root offsets at every index

For every integer n>=2,

    2/(121 sqrt(n)) < a_n-1/2 < 2/(5 sqrt(n-1/2)).

Here is a limit argument that preserves both strict inequalities. Set f(k)=k^(-3/2), c=1/121, and C=1/5. For a fixed n, the two positive numbers

    epsilon_minus=(a_n-a_(n+1))-c f(n),
    epsilon_plus=C f(n)-(a_n-a_(n+1))

remain fixed while the terminal index tends to infinity. Telescoping the gap inequalities from n through M gives

    c sum_(k=n)^M f(k)+epsilon_minus
      <= a_n-a_(M+1)
      <= C sum_(k=n)^M f(k)-epsilon_plus.

Letting M tend to infinity and using a_(M+1)->1/2 proves strict comparison of a_n-1/2 with c and C times the convergent tail sum.

Because x^(-3/2) is decreasing,

    sum_(k=n)^infinity k^(-3/2) >= integral_n^infinity x^(-3/2) dx
                                        = 2/sqrt(n).

For the complementary estimate, x^(-3/2) is convex on the positive half-line. Its average on each interval [k-1/2,k+1/2] is at least its value at the midpoint k; this also follows by integrating the pointwise inequality f(k-t)+f(k+t)>=2f(k) for 0<=t<=1/2. Summing and taking the limit yields

    sum_(k=n)^infinity k^(-3/2)
      <= integral_(n-1/2)^infinity x^(-3/2) dx
       = 2/sqrt(n-1/2).

Together with the fixed positive epsilons these estimates prove both strict root-offset bounds. No interchange of a derivative and an infinite asymptotic remainder occurs.

## First strict failure, with exact integer endpoints

For every real 0<delta<1/2, let N_first(1/2+delta) be the smallest integer n>=2 such that D_n(1/2+delta)>0. Then

    max(2, floor(4/(14641 delta^2))+1)
      <= N_first(1/2+delta)
      <= ceil(1/2+4/(25 delta^2)).

To prove the upper bound, put m=ceil(1/2+4/(25 delta^2)). Since delta<1/2, the expression inside the ceiling exceeds 1, so m>=2. Also

    m-1/2 >= 4/(25 delta^2) > 0.

The strict root-offset estimate therefore gives

    a_m-1/2 < 2/(5 sqrt(m-1/2)) <= delta.

The actual sign law gives D_m(1/2+delta)>0. Thus a strict failure exists and the first one is no larger than m. If the quantity inside the ceiling is an integer, the strict root-offset estimate still gives a strict failure at that index; a gratuitous extra +1 would lose this endpoint.

For the lower bound, at the first strict failure j the sign law gives a_j<1/2+delta. Hence

    delta > a_j-1/2 > 2/(121 sqrt(j)),

so j>4/(14641 delta^2). An integer is strictly greater than a real number X exactly when it is at least floor(X)+1. Combining this with j>=2 gives the displayed lower endpoint. Equality a=a_j is never counted as a strict failure.

These bounds are uniform over the complete supercritical parameter range. Agent 61's separate `effective_onset_window61.md` gives substantially tighter bounds when delta<=1/1000; the present corollary supplies a simple global estimate from the adjacent-gap theorem. Earlier exact asymptotic constants and their attribution remain with Agents 41 and 80.

## Verification scope

The gap proofs use the actual integrals and exact integer finite signs. The generic order/classification and gap-transfer Lean audits cover their explicitly stated algebraic and order obligations. They do not constitute an end-to-end Lean formalization of this real-analysis argument. The new quantitative gap results and this corollary require distinct persistent nonauthor reviews before they can be classified as independently fully verified.
