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
