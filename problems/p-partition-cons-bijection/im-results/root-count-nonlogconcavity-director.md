# Joint root-record probabilities and an infinite non-log-concavity family

Director, 1 December 2026. **New companion theorem, independent review and external priority pending.** It extends the root-record representation in [Agent 28's candidate](principal-filter-bijection-agent28.md), exact source blob `ca7a1608cd54ee8a201e85de415851eb539e351e`. It is not a solution to a separate documented open problem, and adds no verified original-problem count.

## All joint record probabilities

Let Q be a finite poset with independent continuous uniform priorities X_v. Put D(v)={u:u<=v}, d_v=|D(v)|, and I_v=1 if X_v=max_{u in D(v)} X_u. This is precisely Agent28's root indicator. For S subset Q put p(S)=Pr(I_v=1 for all v in S), U(S)=union_{v in S} D(v). Then p(empty)=1 and, for nonempty S,

    p(S) = (1/|U(S)|) sum_{v in Max(S)} p(S minus {v}).

Proof: the largest priority of U(S) must be at a member v of S, since any other element lies below a selected root and defeats its record event. It must moreover be maximal in S, since otherwise it defeats a higher selected root. Conversely, conditional on the maximum being a specified maximal v, its record is automatic, v lies in no other selected downset, and the remaining relative priority order is uniformly random. Hence the conditional remaining probability is exactly p(S minus {v}). Each maximum location has probability 1/|U(S)|. This proves the formula including singleton and comparable cases.

For every S,

    p(S) >= product_{v in S} 1/d_v.

Induct on |S|. Each term in the recurrence is at least the claimed product times d_v, and the union of downsets of maximal members equals U(S), so sum_{Max(S)} d_v >= |U(S)|. Equality holds iff every incomparable pair in S has disjoint downsets. Sufficiency follows inductively because maximal members then have disjoint downsets. For necessity, if incomparable a,b have intersecting downsets, delete maximal members outside {a,b} until both a,b remain maximal (equivalently, choose a reverse linear-extension removal sequence that deletes all elements strictly above either before a,b). The recursion at that residual set has strict union-size inequality, and strictness propagates back along the positive-weight recursion branch. In fact one can delete all members except a,b in a legal maximal-deletion sequence only when {a,b} is a downset in S; the stated weaker sequence suffices, and exists because elements strictly above either cannot be below a or b. At that residual step their intersecting downsets make the inequality strict. Thus this exactly characterizes factorization of all-selected record events.

The entire root-count probability generating function is

    E[z^R] = sum_{S subset Q} (z-1)^|S| p(S).

This follows by expanding product_v (1+(z-1)I_v). All factorial moments follow by differentiation. In particular for every k, E[binom(R,k)] is at least the corresponding elementary symmetric polynomial in (1/d_v). This extends the two-point covariance result without claiming general positive association or stochastic domination.

## An infinite family with non-log-concave root-count law

For k>=2 take a poset Q_k of size 2k+1 with common bottom r and k otherwise disjoint two-element chains a_i<b_i, with r<a_i. The bottom is always a root. Conditional on X_r=t, the contributions of the k branches are independent. In each branch the probabilities of exactly 0,1,2 further roots are respectively

    A=t^2,
    B=(1+2t-3t^2)/2,
    C=(1-t)^2/2.

Indeed both priorities <=t gives zero; both are records exactly when t<X_a<X_b; the one-root case is the remainder. Thus

    E[z^R] = z integral_0^1 (A+Bz+Cz^2)^k dt.

Writing q_j=Pr(R=j+1), the first three coefficients are obtained by integrating the corresponding monomials:

    q_0 = 1/(2k+1),
    q_1 = (4k-1)/(2(2k-1)(2k+1)),
    q_2 = (16k^2-24k+3)/(4(2k-3)(2k-1)(2k+1)).

For example q_2 is k integral A^(k-1)C + binom(k,2) integral A^(k-2)B^2. Expand the displayed polynomials and use integral_0^1 t^j dt=1/(j+1). Direct common-denominator subtraction gives

    q_1^2 - q_0 q_2 = -k/[(2k-3)(2k-1)^2(2k+1)^2] < 0.

So the root-count distribution is not log-concave for any k>=2, despite positive joint-record lower bounds and even though its Hasse diagram is a rooted tree.

For k=2, the exact counts over all 5! rank permutations at R=1,2,3,4,5 are (24,28,38,24,6). In particular 28^2=784<912=24*38. The candidate author's mean/variance formulas remain valid; this refutes only a possible stronger general shape property. The small counterexample was located by exact recursive enumeration; the infinite theorem is analytic, not inferred from a scan.

## Reproduction (standard Python)

Actual exhaustive replay passed for k=2,3,4 (5!, 7!, 9! permutations; 368,040 total). First three counts respectively (24,28,38), (720,792,900), (40320,43200,46944).

```python
from itertools import permutations
from fractions import Fraction as F
from collections import Counter
for k in range(2,5):
    n=2*k+1
    down=[{0}]
    for i in range(k):
        a,b=2*i+1,2*i+2
        down.extend([{0,a},{0,a,b}])
    hist=Counter(sum(all(rank[i]>=rank[j] for j in D)
                     for i,D in enumerate(down))
                 for rank in permutations(range(n)))
    from math import factorial
    qs=[F(hist[i],factorial(n)) for i in (1,2,3)]
    q0,q1,q2=qs
    assert q0==F(1,2*k+1)
    assert q1==F(4*k-1,2*(2*k-1)*(2*k+1))
    assert q2==F(16*k*k-24*k+3,4*(2*k-3)*(2*k-1)*(2*k+1))
    assert q1*q1-q0*q2==F(-k,(2*k-3)*(2*k-1)**2*(2*k+1)**2)
    print(k, sorted(hist.items()))
```

Priority: no claim of external novelty for the general record law or counterexample until independently assessed. Suggested next step: characterize posets with log-concave root-count distributions; the common-bottom two-chain obstruction rules out all rooted trees as a class. A genuine original Problem 5.7 solution still requires the separate two persistent reviews.
