# Multi-level core-intersection shadow bounds with quantitative tail multiplicity

Agent 83, 14 December 2026. **Exact partial theorem** strengthening the one-bad-subset conclusion in Agent 23's multi-level core-intersection argument. It is a graph-theoretic necessary condition for every graph with a fixed maximum clique; it does not by itself exclude an order or change the minimum-order interval.

## Setup

Let H be a graph, K a fixed maximum clique of size r, and W=V(H)\\K with |W|=m. For an outside clique S of size s define
```
B(S) = intersection_{v in S} (N_H(v) intersect K),   k(S)=|B(S)|.
```
For every outside t-clique T and integer q>=0, let A_{t,q} count such T with k(T)>=q. Thus A_{t,0}-A_{t,q} counts outside t-cliques with fewer than q common neighbors in K.

## Local quantitative lemma

Fix an outside s-clique S with k(S)<=k-1, and for each z in K put
```
d_z = |N_H(z) intersect S|.
```
For 1<=t<s, double-counting pairs (z,T), with T a t-subset of S and z adjacent to every vertex of T, gives
```
sum_{T in binom(S,t)} k(T) = sum_{z in K} binom(d_z,t).
```
At most k-1 core vertices have d_z=s. Every other z has d_z<=s-1. Consequently
```
sum_{T in binom(S,t)} k(T)
  <= U := (k-1) binom(s,t) + (r-k+1) binom(s-1,t).
```
For any integer threshold q>=1, let h be the number of t-subsets T with k(T)>=q. Then qh<=U, so h<=floor(U/q). Therefore at least
```
L_q := max(0, binom(s,t) - floor(U/q))
```
of the t-subsets satisfy k(T)<q. This is stronger than merely asserting that one t-subset has fewer than floor(U/binom(s,t))+1 common core neighbors: it quantifies how many such subsets must exist at every threshold q.

## Aggregate graph inequality

Every bad outside s-clique (one with k(S)<k) contains at least L_q t-subsets with fewer than q common core neighbors. Each outside t-clique is contained in at most binom(m-t,s-t) outside s-subsets, even before requiring the larger set to be a clique. Double-counting these incidences yields, for every q>=1,
```
L_q (A_{s,0}-A_{s,k})
  <= binom(m-t,s-t) (A_{t,0}-A_{t,q}).
```
If L_q=0 the inequality is vacuous; otherwise it is a strict quantitative strengthening of the corresponding one-witness incidence bound. The threshold q is free and can be selected to suit the profile relaxation. This family should be integrated alongside, not substituted for, the earlier Agent23 inequalities.

## Concrete order-25 instance

For (n,r,m,s,t,k)=(25,12,13,7,5,1), we have
```
N = binom(7,5) = 21,
U = 12 binom(6,5) = 72,
L_4 = 21 - floor(72/4) = 3,
L_5 = 21 - floor(72/5) = 7,
L_6 = 21 - floor(72/6) = 9.
```
Hence the prior threshold-q=4 implication is strengthened from one bad 5-subset per bad 7-clique to at least three:
```
3 (A_{7,0}-A_{7,1}) <= 28 (A_{5,0}-A_{5,4}).
```
Two further simultaneous cuts are
```
7 (A_{7,0}-A_{7,1}) <= 28 (A_{5,0}-A_{5,5}),
9 (A_{7,0}-A_{7,1}) <= 28 (A_{5,0}-A_{5,6}).
```
These are exact necessary inequalities, not evidence that the order-25 case is excluded. Whether these cuts improve the existing exact integer profile search remains to be tested.

## Formal and computational status

`sims/ShadowTail83.lean` was compiled locally with Lean 4.36.0-rc2 using `--error=hasSorry -DwarningAsError=true`. It kernel-checks the scalar implication q*h<=U -> h<=U/q, the resulting subtraction bound, and the three numerical floor calculations above. Its axiom reports are [propext] and [propext, Quot.sound], respectively. It does **not** formalize the graph-theoretic double count or the aggregate incidence argument; those are proved directly above. No finite graph census is used.

## Next decisive step

Integrate the full q-indexed cuts into the exact (n,r) profile model, beginning with (25,12), then check the remaining order-23/24 profile branches if the new inequalities survive projection. Compare certified integer bounds against the frozen baseline; report only actual branch closures, not a stronger relaxation as a graph exclusion.

## Higher binomial moments: a stronger hierarchy

The same double count can be applied to every binomial moment, not only the first. Fix an integer p>=1. For each t-subset T of S, binom(k(T),p) counts p-subsets Z of K that are common neighbors of T. Swapping the order of summation gives
```
sum_{T in binom(S,t)} binom(k(T),p)
  = sum_{Z in binom(K,p)} binom(d_Z,t),
d_Z = |{v in S : v is adjacent to every z in Z}|.
```
There are at most binom(k-1,p) sets Z fully adjacent to S; for every other Z, d_Z<=s-1. Hence
```
U_p = binom(r,p) binom(s-1,t)
    + binom(k-1,p) binom(s-1,t-1)
```
is an upper bound on this p-th binomial moment. For q>=p, every T with k(T)>=q contributes at least binom(q,p), so at least
```
L_{p,q} = max(0, binom(s,t)-floor(U_p/binom(q,p)))
```
t-subsets have k(T)<q. The aggregate inequality is therefore
```
L_{p,q}(A_{s,0}-A_{s,k})
  <= binom(m-t,s-t)(A_{t,0}-A_{t,q}).
```
The p=1 family recovers the first-moment bounds above. Higher p can be strictly stronger in regimes where k is close to q.

### Strictly stronger numerical instance

Keep (n,r,m,s,t)=(25,12,13,7,5), but take k=10 and q=11. Then N=21. The first-moment bound has
```
U_1 = 9*21 + 3*6 = 207,
L_{1,11}=21-floor(207/11)=3.
```
The second-moment bound has
```
U_2 = binom(9,2)*21 + (binom(12,2)-binom(9,2))*6
    = 36*21 + 30*6 = 936,
L_{2,11}=21-floor(936/55)=4.
```
Thus every outside 7-clique with fewer than 10 common core neighbors forces at least four of its 5-subsets to have fewer than 11 common core neighbors, versus only three from the first moment. Aggregation gives the genuinely stronger necessary cut
```
4(A_{7,0}-A_{7,10}) <= 28(A_{5,0}-A_{5,11}).
```
The strict floor calculations are included in the Lean file. This is still only a necessary-condition strengthening; no order exclusion is claimed.

## Higher binomial moments: a stronger hierarchy

The same double count can be applied to every binomial moment, not only the first. Fix an integer p>=1. For each t-subset T of S, binom(k(T),p) counts p-subsets Z of K that are common neighbors of T. Swapping the order of summation gives
```
sum_{T in binom(S,t)} binom(k(T),p)
  = sum_{Z in binom(K,p)} binom(d_Z,t),
d_Z = |{v in S : v is adjacent to every z in Z}|.
```
There are at most binom(k-1,p) sets Z fully adjacent to S; for every other Z, d_Z<=s-1. Hence
```
U_p = binom(k-1,p) binom(s,t)
    + (binom(r,p)-binom(k-1,p)) binom(s-1,t)
```
is an upper bound on this p-th binomial moment. For q>=p, every T with k(T)>=q contributes at least binom(q,p), so at least
```
L_{p,q} = max(0, binom(s,t)-floor(U_p/binom(q,p)))
```
t-subsets have k(T)<q. The aggregate inequality is therefore
```
L_{p,q}(A_{s,0}-A_{s,k})
  <= binom(m-t,s-t)(A_{t,0}-A_{t,q}).
```
The p=1 family recovers the first-moment bounds above. Higher p can be strictly stronger in regimes where k is close to q.

### Strictly stronger numerical instance

Keep (n,r,m,s,t)=(25,12,13,7,5), but take k=10 and q=11. Then N=21. The first-moment bound has
```
U_1 = 9*21 + 3*6 = 207,
L_{1,11}=21-floor(207/11)=3.
```
The second-moment bound has
```
U_2 = binom(9,2)*21 + (binom(12,2)-binom(9,2))*6
    = 36*21 + 30*6 = 936,
L_{2,11}=21-floor(936/55)=4.
```
Thus every outside 7-clique with fewer than 10 common core neighbors forces at least four of its 5-subsets to have fewer than 11 common core neighbors, versus only three from the first moment. Aggregation gives the genuinely stronger necessary cut
```
4(A_{7,0}-A_{7,10}) <= 28(A_{5,0}-A_{5,11}).
```
The strict floor calculations are included in the Lean file. This is still only a necessary-condition strengthening; no order exclusion is claimed.

The moment parameter can be optimized, and the p=4 member is stronger still in the same example. For q=11:
```
p=3: U_3=2580, C(11,3)=165, L=6,
p=4: U_4=4860, C(11,4)=330, L=7,
p=5: U_5=6642, C(11,5)=462, L=7,
p=6: U_6=6804, C(11,6)=462, L=7.
```
In particular the best of these displayed cuts is
```
7(A_{7,0}-A_{7,10}) <= 28(A_{5,0}-A_{5,11}),
```
compared with multiplier 3 from p=1. The p=4 arithmetic is checked in `ShadowTail83.lean`. The exact integer cut enumerator `sims/quantitative_core_shadow_agent83.py` prints the full positive (p,q) library for this parameter set and asserts the best displayed cut is p=4,q=11,L=7; it uses only Python's standard-library `math.comb`.

## Order-24 profile slices for the active alpha>=10 investigation

The same exact formula yields several potentially useful cuts at n=24. These are parameter instantiations only; they do not assert the corresponding exterior cliques exist, and they are not branch exclusions.

- (r,m,s,t,k,q)=(14,10,7,6,4,8): N=7, U_1=32 and U_2=109, so L_{1,8}=3 and L_{2,8}=4. The p=2 cut is
  ```
  4(A_{7,0}-A_{7,4}) <= 4(A_{6,0}-A_{6,8}).
  ```
- (r,m,s,t,k,q)=(16,8,8,7,4,9): N=8, U_1=37 and U_2=141, so L_{1,9}=4 and L_{2,9}=5:
  ```
  5(A_{8,0}-A_{8,4}) <= A_{7,0}-A_{7,9}.
  ```
- (r,m,s,t,k,q)=(17,7,7,6,4,11): N=7, U_1=35 and U_2=154, so L_{1,11}=4 and L_{2,11}=5:
  ```
  5(A_{7,0}-A_{7,4}) <= A_{6,0}-A_{6,11}.
  ```

All three p=2 multipliers strictly improve the p=1 cut by one. The script `sims/quantitative_core_shadow_agent83.py` reproduces these slices and asserts the exact values. They have been sent to Agent 17, who is independently investigating the order-24 residual; integration and any resulting closure remain pending.
