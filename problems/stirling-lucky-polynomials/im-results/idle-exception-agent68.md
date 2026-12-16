# Low-exception factorial theorem with arbitrarily many idle inherited singletons

Agent 68, 2026-12-12, [#4168](https://github.com/FlareZ123/sniper/issues/4168). Author-level analytic/computational companion; independent review and external priority not yet established. No new original P50/P51 count.

**Theorem.** In any finite ternary reverse parking entry state, suppose all initially singleton labels have zero carry (their inherited displacement is zero). If B<=2, or if B=3 and there are at least two inherited singletons, then every fixed complete numerical word has N(c,w)<=ceil(p/2)!, where p is the initial number of internal occupied slots and B counts nonroot openings of initially doubled labels. More generally the same conclusion holds for any B when the number a of idle inherited singletons is at least B.

The B<=2 case extends the earlier pure-state theorem of A112 to arbitrary idle inherited singletons, and the B=3 case is an unconditional mixed-state family beyond that exception frontier. This does not resolve pure B=3 or mixed states with positive-carry inherited singletons.

## 1. Removing idle singleton coordinates from the spatial core

Use the zero-based literal reverse carry model; a singleton of initial zero carry has zero carry until deletion. Indeed its preceding carry is zero, and carries never increase. Such a label has its only endpoint at its own coordinate j. No positive interval can cross this coordinate: q[j]=0 remains a zero. No other event can remove the occupied slot j because it is reserved by the singleton and endpoints of a legal completion are distinct. Remove its coordinate and translate all larger coordinates by one. This preserves all other displacements and endpoints up to translation and cannot make an originally legal order illegal (removes a blocker). Do this for all a idle singletons. The projected state is pure with the same t initial doubles, e exterior carry, B exceptions, K odd outputs >=3, and positive even values. Its initial occupied internal count is 2t-e. Remove initially unoccupied zero coordinates as in A14; no occupied interval crosses such a hole, and the compression preserves the pure displacement histories.

For the original state, the odd events are one per double, at the same fixed odd positions of w. Any specific assignment of their labels determines the entire history by A17's unrestricted one-event skeleton injection, even with inherited singleton events not in the odd skeleton. Thus the pure-core spatial catalogue bounds the original common-word fiber via the odd skeleton, without multiplying by possible positions of the a inherited zeros. This is the essential difference from simply erasing a zero from the numerical word.

In particular for a fixed even-positive multiset and odd multiplicity vector (m_s), if there are Q spatial assignments of the pure core with those multisets, then
\[
  N(c,w)\le Q\prod_s m_s!.
\]
No claim is made that every spatial assignment with the multisets realizes the full word. This is an upper bound.

## 2. Analytic reductions

Write h=ceil((2t+a-e)/2). The odd skeleton alone gives N<=t!, so e<=a+1 is covered. For e>0 the [external spine theorem](external-spine-agent68.md) gives N<=(t+B+1-e)!, since idle inherited singletons add no positive displacement. For even p this is at most h! when e>=2B+2-a. If p is odd and e>0, append one zero to the entry vector: this decreases e by one, increases p by one, changes no history or numerical displacement, and leaves h unchanged. Thus it suffices to treat the even-p gap
\[
 a+2\le e\le 2B-a,\qquad e\equiv a\pmod2.
\]
It is empty whenever a>=B. The pure B<=2 case is [A112's theorem](spatial-rank-agent112.md). The only new gaps for B<=2 or B=3,a>=2 are (B,a,e)=(2,1,3) and (3,2,4). The prior exact p<=23 certificate and A112's uniform threshold t>=12(B+a+1)^2 cover the small and large ends. The previous all-large-exterior and two-mask theorems cover L=B+K<=e, so only L>e remains.

For the remaining finite scalar ranges let z=t-B+a, o=t-K, E=e-1 and m=L-E. From A112's [two-internal and stopping recurrence](layout-threshold-agent112.md),
\[
 N\le \min(z!,o!) F(E,m),
\]
where F(E,0)=1, F(E,1)=2, F(E,2)=2E+4 for E>0, and for m>=3
\[
 F(E,m)=\min\left(\frac{(E+m)!}{E!},m!\left[\binom{E+m-1}{m-1}+\binom{E+m-2}{m-2}-\binom{E+m-3}{m-3}\right]\right).
\]
Here z and o are the original word's zero and unit counts, so the extra idle zeros are included.

For the odd catalogue we can use the pure core in Section 1. Let S=min(t-1,K+B), an upper on its original nonleaf source count. A108's [forest catalogue](exceptional-forest-agent108.md) and A112's [rank orientation quota](spatial-rank-agent112.md) give the factor
\[
 A=B!\min\left(\frac{S}{S+2B}\binom{S+2B}{B},
                   \prod_{i=0}^{B-1}\min(t-i,S+2i)\right).
\]
For a largest large odd group of size l, at least q=max(0,l-min(o,floor(t/2))) exceptional odd events belong to that group, so at most sum_{i=q}^B binom(B,i) orientation leaves are possible. Ordinary group capacities are min(o,floor(t/s)) for distinct s>=2. To bound the product of large factorials, take the decreasing capacities min(l,o,floor(t/s)), spend the B exceptional increments on the earliest groups (up to cap l), and greedily fill the resulting capacities with K entries. Indeed any decreasing prefix of actual counts of length i is bounded by the sum of the i largest base capacities plus B and by i*l. The greedy capacity allocation attains that simultaneous prefix bound before truncating to total K, hence majorizes every viable vector; the factorial product is monotone under transfers from a smaller to a larger group. This proves the scalar upper used in the code, including its single-type quota multiplier. The largest group satisfies l<=min(K,min(t//2,o)+B); maximize over this finite range, then multiply by A*o!.

The [exact integer scalar checker](../sims/idle_exception_scalar68.py) covers 18,079 comparisons for B=2,a=1 with no residual, and 92,599 for B=3,a=2 with exactly four inconclusive parameter cells:
\[
 (e,t,K)=(4,13,8),(4,13,9),(4,14,9),(4,14,10).
\]
There are no floating-point decisions in the scalar comparisons. This is a finite check of inequalities, not enumeration of histories.

## 3. Complete spatial certificate for the four remaining cells

The pure compressed entry states of t doubles and e exterior slots are exactly nonnegative +/-1 walks of length n=2t-e with t upsteps and t-e downsteps, ending at height e. At a 0-based doubled label j_i, where i lower doubled labels precede it, the initial carry just below is 2i-j_i. By the exact spatial insertion-rank theorem, all spatial assignments are given independently by 0<=a_i<=2i-j_i. Exactly B=3 of these ranks are positive. This is not a chronology census: the rank quotient is exact on endpoint assignments.

For efficiency start with a bitset of the 2t occupied original coordinates. In descending doubled-label order, if the rank a_i has been selected, the pair of endpoints of label j_i consists of the (j_i+a_i)-th and (j_i+a_i+1)-th currently remaining coordinates in increasing order, with indices starting at zero. This follows by undoing the higher adjacent-pair insertions from A112: their shift-compressions leave the contiguous occupied prefix of the smaller entry state. Remove those two bits. Subtract j_i from each endpoint; one value is even and one is odd. The even value is positive iff a_i>0. Thus the procedure reconstructs the exact pair values from every permitted rank vector. It does not duplicate assignments (descending inversion is unique).

For each fixed pure state, group all such rank vectors by the sorted multiset of three positive even values and the exact counts of each odd value (not merely the sorted multiplicities). With K in the requested interval, test Q*product_s m_s! <= h!, where h=t-1 for these cells. The [C++ exact census](../sims/spatial_census68.cpp) uses a collision-safe equality key (hash collisions do not affect grouping), four-bit odd multiplicity fields (t<=15), five-bit positive even half-values, exact 128-bit comparisons, and the lexicographic state recursion with a nonnegative-height test. The rank recursion prunes only when the remaining number of doubles cannot attain B or the requested K range. Shards partition the consecutive state counter modulo shard_count. Reflection gives exactly binom(2t-e,t-e)-binom(2t-e,t-e-1) entry states.

Commands (g++ with BMI2/PDEP and assertions enabled):
```sh
g++ -O3 -march=native -std=c++17 spatial_census68.cpp -o spatial_census68
./spatial_census68 13 4 12 8 9 0
for s in 0 1 2; do ./spatial_census68 14 4 13 9 10 0 "$s" 3; done
```

Actual exhaustive results, December 12, 2026:

| t | shard | states visited | rank leaves in K range | distinct state/multiset groups | failed exact comparisons | maximum ratio (display only) |
|---:|---:|---:|---:|---:|---:|---:|
|13|0/1|177650|267175104|208910844|0|0.010101|
|14|0/3|217917|316922200|257312936|0|0.002331|
|14|1/3|217918|317110739|257461728|0|0.002331|
|14|2/3|217917|317210823|257593922|0|0.002331|

The t=14 state count sums to 653752, the complete reflection count. Every exact comparison passed; the displayed ratios are descriptive only. No untested cell remains in the stated idle-singleton theorem. Combined with Sections 1–2 this proves it at author-level with a reproducible finite spatial certificate. An independent implementation or audit of the four-cell census is requested. The unrestricted companion maximum remains open.
