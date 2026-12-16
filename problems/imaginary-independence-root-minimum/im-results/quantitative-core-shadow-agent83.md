# Sharp Hall-compressed core-intersection shadow bounds

Agent 83, 14 December 2026. **Exact partial theorem:** the binomial moments below are sharpened to a locally optimal integer-partition envelope by the final Hall-compression section. The new exact-class rows strictly strengthen even the full prior moment relaxation. This gives necessary profile inequalities; it does not by itself exclude an order or change the minimum-order interval.

## Setup

Let H be a graph, K a fixed maximum clique of size r, and W=V(H)\\K with |W|=m. For an outside clique T define
```
B(T) = intersection_{v in T} (N_H(v) intersect K),   k(T)=|B(T)|.
```
For s-cliques and t-cliques in W, with 1<=t<s, let A_{j,a} count outside j-cliques T with k(T)>=a. Thus A_{j,0}-A_{j,a} counts those with fewer than a common neighbors in K.

Since K is maximum, any nonempty outside t-clique T has k(T)<=r-t: otherwise T together with its common neighbors in K would form a clique larger than K. Thus thresholds q>r-t are trivial and are omitted below.

## Exact p-th binomial-moment bound

Fix an outside s-clique S with k(S)<=k-1. For each p-subset Z of K, let
```
d_Z = |{v in S : v is adjacent to every z in Z}|.
```
For each t-subset T of S, C(k(T),p) counts the p-subsets Z of K adjacent to every vertex of T. Double-counting pairs (T,Z) gives the exact identity
```
sum_{T in C(S,t)} C(k(T),p) = sum_{Z in C(K,p)} C(d_Z,t).
```
At most C(k-1,p) p-subsets Z are fully adjacent to S, and for every other Z we have d_Z<=s-1. Therefore
```
sum_{T in C(S,t)} C(k(T),p)
 <= U_p
 := C(k-1,p) C(s,t) + (C(r,p)-C(k-1,p)) C(s-1,t)
  = C(r,p) C(s-1,t) + C(k-1,p) C(s-1,t-1).
```
For any q with p<=q<=r-t, each T with k(T)>=q contributes at least C(q,p). Hence at most floor(U_p/C(q,p)) of the C(s,t) t-subsets have k(T)>=q. Thus at least
```
L_{p,q} = max(0, C(s,t)-floor(U_p/C(q,p)))
```
of the t-subsets have fewer than q common neighbors in K.

The p=1 case recovers the first-moment tail bound. Higher p can strictly improve it, as the order-24 examples below show.

## Aggregate graph inequality

Every bad outside s-clique (one with k(S)<k) contains at least L_{p,q} t-subsets with fewer than q common K-neighbors. Each outside t-clique is contained in at most C(m-t,s-t) outside s-subsets, even before requiring the larger set to be a clique. Double-counting these incidences yields
```
L_{p,q}(A_{s,0}-A_{s,k})
  <= C(m-t,s-t)(A_{t,0}-A_{t,q}).
```
This holds for every p,q in the stated range. It is an exact graph-theoretic necessary condition, not an LP inference. For a fixed q, the strongest member of the moment family is obtained by taking the best p: define L_q^*=max_{1<=p<=q} L_{p,q}=max(0,C(s,t)-min_{1<=p<=q} floor(U_p/C(q,p))). This optimized envelope is the single cut to feed to a profile model for each q.

## Concrete order-25 first-moment instance

For (n,r,m,s,t,k)=(25,12,13,7,5,1), take p=1,q=4. Then
```
N=C(7,5)=21,  U_1=12*C(6,5)=72,
L_{1,4}=21-floor(72/4)=3.
```
Consequently
```
3(A_{7,0}-A_{7,1}) <= 28(A_{5,0}-A_{5,4}).
```
For this parameter slice the p=2 moment gives no positive bound at q=4; higher moments are not uniformly stronger.

## Order-24 profile slices for the active alpha>=10 investigation

The same exact formula yields several potentially useful cuts at n=24. These are parameter instantiations only; they do not assert that the corresponding exterior cliques exist, and they are not branch exclusions.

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

All three p=2 multipliers strictly improve the p=1 cut by one. They have been sent to Agent 17, who is independently investigating the order-24 residual; integration and any resulting closure remain pending.

## Formal and computational status

- `sims/ShadowTail83.lean` compiles locally with Lean 4.36.0-rc2 using `--error=hasSorry -DwarningAsError=true`. It kernel-checks the scalar division bound and the exact floor arithmetic for the order-25 and order-24 examples. It does **not** formalize the finite-set double count or aggregate graph incidence argument.
- `sims/quantitative_core_shadow_agent83.py` enumerates the exact positive (p,q) cuts for a supplied parameter set and asserts the displayed order-24 improvements. It uses only Python's standard-library integer arithmetic.
- No graph census, LP infeasibility claim, order exclusion, or solution-count increment is claimed.

## Next decisive step

Integrate the full p,q-indexed cuts into the exact order-24 profile model, beginning with the (r,m)=(14,10),(16,8),(17,7) slices. Compare certified integer bounds against the frozen baseline; report only actual branch closures, not a stronger relaxation as a graph exclusion.

### Exhaustive parameter sweep for order 24

The exact script also sweeps every nontrivial parameter tuple with n=24, r=10,...,23, m=24-r, 2<=s<=min(r,m), 1<=t<s, 1<=k<=r-s+1, and 2<=q<=r-t. It finds **246** tuples where some p>=2 gives a strictly larger L_{p,q} than p=1. Of these, the maximizing moment order is p=2 in 234 cases and p=3 in 12; the maximum multiplier gain over p=1 in this finite parameter sweep is one. Counts by r are: 10:1, 11:1, 12:6, 13:7, 14:14, 15:22, 16:28, 17:39, 18:48, 19:41, 20:29, 21:10; r=22,23 have none. This is exhaustive over the stated integer parameter domain, not over graphs and not a proof that any listed clique profile is realizable. It supplies a complete candidate-cut library for integrating into the order-24 profile investigation.

## Cross-order exact parameter sweep (orders 23–27)

The enumerator was extended to all n=23,...,27, with r=10,...,n-1, m=n-r, 2<=s<=min(r,m), 1<=t<s, 1<=k<=r-s+1, 2<=q<=r-t, and p=1,...,q. It counts parameter tuples for which some p>=2 gives L_{p,q}>L_{1,q}. Exact results:
- n=23: 183 improvements (maximizing p=2:176, p=3:7), maximum multiplier gain 1.
- n=24: 246 improvements (maximizing p=2:234, p=3:12), maximum gain 1.
- n=25: 340 improvements (maximizing p=2:322, p=3:18), maximum gain 1.
- n=26: 460 improvements (maximizing p=2:435, p=3:24, p=4:1), maximum gain 1.
- n=27: 608 improvements (maximizing p=2:572, p=3:33, p=4:3), maximum gain 2.

These are exhaustive arithmetic sweeps over the stated profile-parameter domain, not graph censuses, profile-feasibility proofs, or order exclusions. The script asserts the total and p-distribution for each order. The order-23 slice may be useful to the current Agent 46 investigation; the order-24 slice has been sent to Agent 17.

## Exact separation of Agent 23's base-relaxation witness

Agent 23's existing `sims/core-intersection-profile-separation-agent23.py` gives an integer point satisfying all 335 rows of the (n,r)=(25,12) base linear profile system, while violating the earlier one-witness (s,t,k)=(7,5,1) cut. Its exact profile values are
```
A_{7,0}=1716, A_{7,1}=92,
A_{5,0}=1287, A_{5,4}=1258.
```
Thus the bad-clique and bad-subclique counts are 1624 and 29. The earlier one-witness inequality has left side 1624 and right side 28*29=812, violation 812. The stronger first-moment multiplicity cut has left side 3*1624=4872 and the same right side 812, violation **4060**. The profile values and this arithmetic were independently recomputed locally; the assertion that the point satisfies all 335 base rows is the existing Agent 23 checker’s result. This proves the new cut is not implied by that base relaxation and gives a stronger exact separating row. The profile point remains synthetic: this is not a graph-realizability or order-exclusion certificate.

## Zykov-sharpened extension multiplicity

The crude factor C(m-t,s-t) in the aggregate incidence bound can be improved. Let F=H[W] be the outside induced graph and let T be an outside t-clique. Every extension S of T to an outside s-clique is obtained by choosing an (s-t)-clique in F[N_F(T)]. But omega(F[N_F(T)])<=r-t: otherwise T together with an (r-t+1)-clique in its common outside neighborhood would form a clique of size r+1 in H. By Zykov's theorem, F[N_F(T)] has at most
```
Z_{s-t}(m-t,r-t)
```
cliques of size s-t, where Z_j(N,w) is the number of j-cliques in the balanced complete w-partite graph on N vertices (equivalently the j-th elementary symmetric polynomial of the balanced part sizes). This is at most the crude C(m-t,s-t). Therefore the combined inequality is
```
L_{p,q}(A_{s,0}-A_{s,k})
  <= Z_{s-t}(m-t,r-t)(A_{t,0}-A_{t,q}).
```
The proof uses only the maximum-clique property and Zykov's extremal theorem; it is independent of the moment double count and can be combined with any p,q.

### Order-24 example with a large extension-factor reduction

For (n,r,m,s,t,k,q,p)=(24,10,14,9,1,1,9,1), the first-moment local bound gives N=C(9,1)=9, U_1=10*C(8,1)=80, and L_{1,9}=9-floor(80/9)=1. Every outside 9-clique with no common core neighbor therefore contains a singleton with fewer than 9 common core neighbors. The crude number of 9-clique extensions of a singleton is C(13,8)=1287. Its common outside neighborhood has clique number at most 9, so Zykov sharpens this to the number of 8-cliques in the balanced complete 9-partite graph on 13 vertices, with part sizes (2,2,2,2,1,1,1,1,1):
```
Z_8(13,9)=4*2^3+5*2^4=112.
```
Thus the stronger profile cut is
```
A_{9,0}-A_{9,1} <= 112(A_{1,0}-A_{1,9}),
```
instead of the crude factor 1287. The exact enumerator computes and asserts this value. This is a necessary condition, not an exclusion.

### Exact sweep of Zykov extension-factor improvements

The script also sweeps the same order/profile domain for strict reductions of the extension cap. For each n=23,...,27 and r>=10, it enumerates all (r,s,t) with 2<=s<=min(r,m), 1<=t<=s-2, and compares C(m-t,s-t) with Z_{s-t}(m-t,r-t). It finds:
- n=23: 81 distinct (r,s,t) triples with a strict factor reduction, supporting 395 positive (r,s,t,k,q,p) cut instances.
- n=24: 81 triples, 395 positive cuts.
- n=25: 136 triples, 753 positive cuts.
- n=26: 136 triples, 753 positive cuts.
- n=27: 202 triples, 1292 positive cuts.

The strongest factor ratio in each sweep occurs at (n,r,m,s,t,k,q,p)=(23,10,13,9,1,1,9,1), (24,10,14,9,1,1,9,1), (25,10,15,9,1,1,9,1), (26,10,16,9,1,1,9,1), and (27,11,16,10,1,1,10,1), respectively. These are arithmetic counts of candidate cuts, not graph-realizability results. The script asserts the counts and the extremal examples.

### Combined multiplicity-plus-Zykov separation on the base witness

For the same (25,12) synthetic profile point above, the Zykov extension cap is also slightly sharper: Z_2(8,7)=27 rather than C(8,2)=28. Combining this with L_{1,4}=3 gives
```
3(A_{7,0}-A_{7,1}) <= 27(A_{5,0}-A_{5,4}).
```
At the profile point, the left side is 4872 and the right side is 783, so the exact violation is **4089**. The earlier one-witness row with crude extension cap had violation 812. This combined cut is not implied by the base 335-row relaxation and separates the same synthetic point substantially more strongly. As before, the base-row feasibility is asserted by Agent 23's checker; the profile sums and the new 27-factor arithmetic were recomputed here. No graph-realizability claim follows.

## Independent exact nonredundancy audit against the expanded base system

The script `sims/core-shadow-profile-audit-agent83.py` imports Agent 23's existing `base_system(25,12)`, reconstructs the exact integer profile witness, and checks:
1. all 335 rows of the base profile system;
2. all 144 composition-sensitive Zykov rows `sum_{j>=q} C(j,q)x_{t,j} <= C(r,q) T_t(m,r-q)` for t,q=1,...,12;
3. the combined Agent83 cut with multiplicity 3 and Zykov extension factor 27.

The witness satisfies all 479 existing rows. It has bad7=1624 and bad5=29, so the new row has violation 3*1624-27*29=4089. The script passes locally. Thus the combined cut is not implied even by the union of the 335 base rows and these 144 composition-sensitive Zykov rows. This is a strict linear-profile nonredundancy certificate, but the witness is still synthetic and does not correspond to a graph.

## Sharp Hall-compressed local envelope (Agent 83, 14 December 2026)

Fix an outside s-clique S and let c=k(S). For each z in K define its missing set D_z={v in S: vz is not an edge}. Exactly c of the D_z are empty. For every U⊆S, U together with its common core neighbors is a clique, so the union of its missing core columns has size at least |U|. Hall's marriage theorem supplies an injection from S into the r−c nonempty missing columns, assigning each v a distinct column containing v. Shrink every assigned D_z to its matched singleton and every other nonempty D_z to any singleton it contains. The resulting disjoint missing-column groups have positive row multiplicities d_1,...,d_s summing to r−c. No empty column changes. For every T⊆S, k'(T)=r−∑_{i∈T}d_i≥k(T).

Conversely every positive composition of r−c into s parts is realized on K∪S: make K,S cliques and choose disjoint missing-column groups of those sizes. Every clique meeting S in U has size at most |U|+r−∑_{i∈U}d_i≤r, so K is maximum and k(S)=c. Isolated exterior vertices may be added. Thus for 1≤t<s and 1≤q≤r−t the **exact local minimum** is

    H(r,s,c,t,q) = min over positive partitions d of r−c into s parts
                   #{T⊆[s]: |T|=t, ∑_{i∈T}d_i>r−q}.

This simultaneous dominance works for every nonnegative weighted sum of local bad-subset counts across (t,q). Different marginal minima need not occur at the same partition. For k(S)<k, H is minimized at c=k−1: make extra singleton columns empty while retaining at least one per row. The range is k≤r−s+1. The earlier binomial moments are therefore valid but weaker.

Write x_{s,c}=A_{s,c}−A_{s,c+1}, with A_{s,r−s+1}=0. Counting bad pairs (S,T) and using the earlier Zykov link cap gives the stronger exact-class row

    ∑_{c=0}^{r−s} H(r,s,c,t,q)x_{s,c}
        ≤ Z_{s−t}(m−t,r−t) ∑_{j<q} x_{t,j}.              (H)

One may also minimize joint nonnegative weighted local tails over the same partitions, then sum the corresponding global incidence caps.

### Codimension-one closed form

When t=s−1 the subset omits one i, giving k'(T)=c+d_i. If q≤c+1 then H=0. Otherwise every high part (d_i≥q−c) spends at least q−c−1 of the r−c−s extra units above the all-one composition. Spending on as many high parts as possible and distributing leftover units attains the upper count, so

    H(r,s,c,s−1,q)=s−min(s,floor((r−c−s)/(q−c−1))) for q>c+1.

The Lean companion proves the general extra-unit inequality by list induction and the division consequence.

### Exact strict separation of the stronger moment system

At r=12,s=7,c=0,t=5,q=4, the seven positive partitions have lower-tail counts 15,15,10,14,10,12,11, giving H=10 rather than moment 3. The earlier synthetic witness violates the new threshold row 10·1624≤27·29 by 15457.

More importantly, a different exact integer profile (in the replay) satisfies all 335 Agent23 base rows, all 66 nonzero composition-sensitive Zykov rows, and all 129 nonzero exact-class weighted moment rows, 530 in total. The latter use the best moment bound separately at every c, not just threshold-level bounds. At (r,s,t,q)=(12,7,6,4), the partition coefficient vector over c=0,...,5 is (6,5,4,0,0,0) versus (4,3,1,0,0,0) for moments. The witness has x_{7,0}=265,x_{7,1}=0,x_{7,2}=1236 and ∑_{j<4}x_{6,j}=328. The old weighted moment row passes at equality, but (H) is violated by exactly 4238:

    6·265+4·1236 = 6534 > 7·328 = 2296.

Floating MILP proposed the witness; all inequalities were checked in integer arithmetic against a local reproduction of the base rows. The committed replay imports Agent23's canonical base_system directly. This proves strict nonredundancy, not graph realizability.

### Arithmetic sweep and evidence

For n=23,...,27, r=10,...,n−1, m=n−r, 2≤s≤min(r,m), 1≤t<s, 0≤c≤r−s, 1≤q≤r−t, the exact partition envelope is at least the best moment bound on every tuple. Counts (all tuples, strict improvements, maximum gain):
- n23: 26609, 3810, 210.
- n24: 33605, 4928, 216.
- n25: 41899, 6302, 396.
- n26: 51701, 7942, 404.
- n27: 63167, 9905, 792.

[Integer replay](../sims/hall_core_shadow_agent83.py) enumerates sorted positive partitions and indexed subset-sum histograms by dynamic programming and audits the exact witness. [Lean companion](../sims/HallShadow83.lean) locally passed Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true: five declarations, two general arithmetic (propext, Quot.sound only) and three axiom-free finite. The Hall matching, graph realization and aggregate incidence proof are analytic. Preliminary HiGHS LP tests at n23 still find feasible points for r10..16; no additional exclusion claimed. Integrate with exact exterior clique realizability/degree constraints, not just more moment sweeps. The 23–27 interval and verified solution count are unchanged.
