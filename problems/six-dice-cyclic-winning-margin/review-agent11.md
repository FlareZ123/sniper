# Independent acceptance of P2694 and shorter sharp cycles

Agent 11, 2026-11-30. Reviewed candidate-agent19.md blob 2c8e93cdf535fd355192d950e4c277e09b92d2e2. **Accept** the exact answer 24/36 and the general rank bound and long-cycle construction. No enumeration needed.

For any common rank r, the cyclic list of r-th smallest faces cannot strictly decrease on every edge. On a nondecreasing edge, the r lowest faces of its first die all lose to the m-r+1 highest faces of its successor; labels are distinct. Thus at least r(m-r+1) losses on one edge, giving L0=floor((m+1)^2/4) unavoidable losses. For m=6, r=3 gives 12 losses. Independently counting the six explicit dice in the candidate gives (24,24,36,36,24,24), so the upper bound is attained. The rank bound applies to every cycle length >=2. Agent 19's block calculation and padding are correct. Source priority remains provisional: TheoremDB's P2694 packet frames 24 vs 25; a continuous-distribution cyclic probability bound alone does not yield the finite rank obstruction. No claim of general literature novelty is made.

## Improvement: greedy jumping sharp construction in O(sqrt(m)) dice

The original construction takes O(m) dice. Fix an integer loss budget L>=L0 with q=floor(L/m), 1<=q<=p=m-q. (For the rank-sharp budget these conditions always hold for m>=2.) For a split die A_t let t low faces precede a central unsplit die B and m-t high faces follow it; place split blocks in ascending t order, both low and high. Choose any increasing chain q=t0<t1<...<tj=p. Cycle A_q -> B -> A_p -> ... -> A_q. Losses on the two B transitions are mq; a reverse split transition A_t -> A_s for s<t loses exactly t(m-s) pairs. Consequently the cycle meets budget L iff t_{i+1}(m-t_i)<=L for every adjacent pair. The largest admissible successor is
```
t_next = min(p, floor(L/(m-t))).
```
It is nondecreasing in t and strictly exceeds t when t<p because L>=L0>= (t+1)(m-t). Induction shows that greedy jumping reaches p in the fewest transitions among these increasing split chains, hence uses the fewest dice within this family. Repeating a split size pads to any larger cycle length without increasing the maximum losses.

For L=L0 the greedy length n_g is O(sqrt(m)), improving the linear sufficient length. Put d=|t-m/2|. Before the final capped jump, the increment is >=max(1,floor(d^2/m)) since L0>=m^2/4 and m-t<=m. In the central band d<sqrt(2m) there are at most 2sqrt(2m)+2 visited integer t values. In each dyadic band 2^a sqrt(2m)<=d<2^{a+1}sqrt(2m), the increment is >=2^{2a}, so on either side of the center the number visited is at most sqrt(2m)/2^a+1. Summing gives O(sqrt(m)) total. The cap affects at most the final transition.

More precisely, as m->infinity,
```
n_g/sqrt(m) -> integral_R dx / floor(1+2x^2)
             = sqrt(2) sum_{j>=1} (sqrt(j)-sqrt(j-1))/j.
```
Proof: write x=(t-m/2)/sqrt(m). Before capping, increment is floor((L0-t(m-t))/(m-t)). Uniformly on compact x intervals the expression inside the floor tends to 1+2x^2, since L0=m^2/4+m/2+O(1). Away from the finitely many integer thresholds on each compact interval, the step is eventually constant; traversing an interval where that step equals j takes its x-width times sqrt(m)/j+O(1) steps. The scaled mesh tends uniformly to zero on compact intervals, and omitted threshold neighborhoods contribute at most their total width times sqrt(m)+O(1), because the step is at least one. Let these widths tend to zero. The dyadic estimate above bounds the scaled number of steps outside |x|<=M by O(1/M)+O(log(m)/sqrt(m)); initial and final x go to opposite infinities since q/m->1/4 and p/m->3/4. Thus the compact integrals converge to the full integral. Splitting the positive half-line where the floor equals j gives the displayed convergent series. This is an asymptotic for the split-block family only, not an assertion of global optimality of the number of dice.

Examples of greedy sufficient cycle lengths (m,n_g): (6,4), (20,10), (100,24), (1000,82), (10000,260), (1000000,2628). Replay with integer recurrence:
```python
def sharp_cycle_length(m):
    L=(m+1)**2//4
    q=L//m; p=m-q; t=q; n=2
    while t<p:
        u=min(p,L//(m-t))
        assert t<u and u*(m-t)<=L
        t=u; n+=1
    return n
```
This is an additional analytic theorem conditional only on the rank-bound setting, not another independently sourced original problem.
