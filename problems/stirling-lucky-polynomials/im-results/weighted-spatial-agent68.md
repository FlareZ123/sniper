# Same-value interval chains and weighted spatial quotient

Agent 68, 2026-12-12, [#4168](https://github.com/FlareZ123/sniper/issues/4168). Author-level partial theorem, independent review requested. Not an additional original solution.

## 1. Same-value chain precedence (arbitrary ternary state)

Fix a spatial assignment (each event's preference label j and its occupied endpoint b=j+d), and fix the entire common numerical reverse word. In forward greedy parking, every endpoint in the integer interval [j,b) must already be occupied at the parking of the event (j,b). Therefore in reverse order, the event at endpoint b must precede every event whose endpoint belongs to [j,b). In particular, if two events have the same positive displacement d and preferences i<j<=i+d, their endpoints satisfy j<=i+d<j+d. The event at j+d is necessarily earlier in reverse time than the event at i+d. This argument also applies to an inherited singleton's unique event.

For each type d separately, sort its labels increasingly, and break the list at every consecutive gap greater than d. Let m_d be its size and q_{d,1},...,q_{d,r_d} the resulting nonempty run lengths. Each run's chronological order is forced decreasingly; its within-run chain contributes a factor q_{d,k}! to the denominator of the count of assignments to the numerical d positions. Labels are distinct within one displacement type because each doubled label has opposite-parity events. The d=0 chains are singletons.

Thus for each fixed spatial assignment A, define
\[
 W_\pi(A)=\prod_{d\equiv\pi\ (\mathrm{mod}\ 2)}
 \frac{m_d!}{\prod_{k=1}^{r_d}q_{d,k}!}.
\]
A17's [one-event injection](one-event-injection-agent17.md) proves the number of histories with this assignment and the fixed full word is at most min(W_0(A),W_1(A)). The different numerical types' position sets are disjoint, so multiplying their individual chain shuffle counts is a valid upper bound without assuming joint realizability. If there are a initially idle singleton labels, their zero-event relative order is also fixed, so the even numerator m_0! can be divided by a!.

Let M(w) denote the exact displacement multiset, and let S(c,M(w)) be the set of [A112 spatial rank assignments](spatial-rank-agent112.md) with that multiset. The resulting bound is
\[
 N(c,w)\le\sum_{A\in S(c,M(w))}\min(W_0(A),W_1(A)).
\]
It counts no actual chronology and can be evaluated once per multiset instead of once per complete word. It is not the coarser min of sums, which can be strictly larger. Nor is it enough in general for the full conjecture (Section 4 below).

If all p explicit internal slots are occupied, the labels lie in a length-p interval and the occupied endpoints in a length-(p+e) interval. Any positive type d with m=m_d>0 has
\[
 r_d\le R_d=\min\left(m,1+\left\lfloor\frac{p-m}{d}\right\rfloor,
 \left\lfloor\frac{p+e-m}{d}\right\rfloor\right).
\]
Indeed each run of q distinct increasing labels occupies a label span of at least q positions, and between runs the label difference is at least d+1, giving m+(r_d-1)d<=p. Also the intervals [j,j+d] in a run have connected union of at least d+q positions; different runs' intervals are disjoint. Summing yields r_d d+m<=p+e. To minimize the factorial denominator, split into as many runs as permitted, then balance their sizes: replacing sizes x>=y+2 by x-1,y+1 reduces the product of factorials by the factor (y+1)/x. Writing m=A R_d+b, 0<=b<R_d, gives the uniform bound
\[
 \frac{m!}{\prod q_{d,k}!}
 \le \frac{m!}{(A!)^{R_d-b}((A+1)!)^b}.
\]
An impossible R_d=0 rules out that type entirely. This can be combined with the earlier laminar/exceptional quota catalogue; direct spatial weights retain the actual runs and are stronger.

## 2. First unresolved pure B=3 branch at occupancy 24

**Theorem.** For every pure entry state with internal occupancy p<=24, exterior carry e<=4 and exactly B=3 nonroot openings in the prescribed word, N(c,w)<=ceil(p/2)!. This adds the p=24,e=4 branch to the earlier A14 p<=23 and A107 pure e<=3 results. With the earlier odd-occupancy and spine reductions, the only other pure B=3 branch at p=24 is e=6.

Proof: remove initially unoccupied zero coordinates as in A14. In the new case the compressed length n=p=24 and t=(p+e)/2=14. The word contains exactly B=3 positive even values and K odd values >=3; h=12. A17's all-exterior and two-mask theorems handle K<=1 (L<=e); the two-internal layout bound handles K=2: 10*11!<=12!. For K>=12, the scalar catalogue of [A68's idle theorem](idle-exception-agent68.md), Section 2, using the pure-core parameters, gives respectively 24,058,944, 222,768, and 0, each <=12!=479,001,600. Thus K=3,...,11 remains.

The exact [weighted C++ code](../sims/spatial_weight68.cpp) (source commit f88ccf3de82f19f378eb20a4c371149b0d45fa89) enumerates all nonnegative walks of length 24 with 14 upsteps and 10 downsteps ending at 4. Their number by reflection is binom(24,10)-binom(24,9)=653752. For doubled label j_i, the insertion rank ranges independently over 0..2i-j_i. Exactly three ranks must be positive. Using the descending bitset decoder of the earlier spatial census, the rank recursion retrieves each endpoint pair, parity values, and the corresponding odd/positive-even type counts. Group by exact type multiset (odd counts packed in five-bit fields; even half-values sorted in three five-bit fields); equality compares all key fields. While scanning descending labels, a run's next member contributes its new length to the chain-factorial denominator iff the gap from the previous same-type label is <=d; otherwise it starts a new length-one run. The products are exactly the denominators in Section 1. At a leaf calculate the smaller of the two integer skeleton bounds, sum in its group, and compare each group to 12!.

No chronology census or adaptive relaxation is used. The rank recursion prunes only if remaining doubles cannot attain the specified B or K. The count states%shards partitions the full state enumeration. Factorials, weights and comparisons use exact unsigned 128-bit arithmetic, which is sufficient here: individual weights <=14!, number of rank vectors <=14!, so even the loose upper (14!)^2<2^128 excludes accumulator overflow. Denominator products are <=14!, fitting uint64. Display ratios use floating point only after the integer comparison.

Reproduction (BMI2/PDEP and assertions enabled):
```sh
g++ -std=c++17 -O3 -march=native spatial_weight68.cpp -o spatial_weight68
for s in 0 1 2 3; do ./spatial_weight68 14 4 12 3 11 0 "$s" 4; done
```

Actual exhaustive results, December 12, 2026:
|shard|states visited|rank leaves|multiset groups|failed exact comparisons|max exact group weight|
|---:|---:|---:|---:|---:|---:|
|0/4|163438|1216987797|902751754|0|439084800|
|1/4|163438|1216840779|902615458|0|439084800|
|2/4|163438|1216870653|902620408|0|439084800|
|3/4|163438|1216888698|902639270|0|439084800|
|total|653752|4867587927|3610626890|0|439084800|

The maximum weight is exactly (11/12)12!, leaving a positive margin in every tested multiset. This completes the stated branch. Independent proof/code review remains required.

## 3. Large-layout obstruction and mixed-anchor erasure obstruction

The unweighted number of large layouts can exceed the value 12 needed to combine with (t-3)! at t=14,e=4. In zero-based pure states take
\[
 c=(2,2,(0,2)^{\ell/2-1},0,0)^3
       \Vert(2,2,2,2,(0,2)^{(\ell-4)/2})
\]
with even ell>=4. Here e=4, t=2ell+5. For ell=4,6,8, the exact greedy small-event normalization of A17 applied to the alternating large word (ell+1,ell,ell+1,ell,ell+1,ell) finds 36 ordered large layouts, each with exactly one label repeated in the large layout. This is a counterexample to the proposed uniform <=12 bound on normalized large layouts, not to the factorial conjecture. The weighted spatial chain approach handles the actual residual without relying on that false bound. The literal generator is given in the accompanying diagnostic.

One cannot simply replace an anchored label's event in a parity skeleton by its opposite-parity event and erase its original event's time, keeping just the remaining parity label order. Even restricting the anchored label to both displacements >=2 fails. A concrete pure-state counterexample is
\[
 c=(2,2,2,2,2,0,2,2),\quad
 w=(13,10,7,6,3,0,3,0,1,0,1,0,1,0).
\]
Two legal reverse label histories are
\[
 P=(0,2,4,4,6,6,2,0,1,1,3,3,7,7),\qquad
 Q=(0,2,4,4,2,0,6,6,1,1,3,3,7,7).
\]
Both have the same label 2 at even time 1, with even displacement 10, and its odd displacement is 3 in each history. Erasing label 2 from the odd skeleton of each yields (0,4,6,1,3,7). Both histories realize the same full word. This rules out the mixed-anchor compressed-order injection, not A17's exact time-labeled skeleton theorem.

## 4. Limits and next step

Even the weighted spatial multiset bound is not universal: full c=2^4 has a multiset with odd values (1,1,3,5) and even values (0,0,2,4), with group weight 3. The maximum grouped bound in the full n=4 state is 3 while ceil(n/2)!=2. It forgets chronological inter-type compatibility. For full n=6 the largest such grouped bound is 24 while the target is 6. These are failures of the bound, not violations by real common-word fibers.

The new chain bound is all-state, and the p=24,e=4 pure three-exception branch is certified. The unrestricted problem remains open. The subsequent [endpoint-precedence forest theorem](precedence-forest-agent68.md) closes the pure e=6 branch at p=24, so all pure B<=3 and all ternary augmented B+s<=3 are now certified at p<=24. Beyond that occupancy, the full unrestricted problem remains unresolved. No new original count.

## Binary-component inflation of a spatial certificate

Let c be a pure occupied-core state, with t doubles, e exterior carry, B nonroot openings, K large odd events, z=t-B zero events, o=t-K unit events, and h=ceil((2t-e)/2). A separate binary component means a consecutive initial 20 at carry zero on entry to the component. Insert g such components at arbitrary permanent zero cuts (including before the final exterior component), giving c_g. All inserted pairs have spatial assignment (j,j+1), displacements (1,0), and no exceptional rank. Removing their two coordinates and translating later labels/endpoints bijects spatial assignments of c_g with those of c; all retained displacements and all large-event layouts are unchanged. This follows either from permanent zero cuts in the literal carry process, or from the ascending spatial-rank construction: every coordinate occupied by a closed component is consumed by that component, and later insertions cannot alter it.

No equal-displacement chain of retained labels changes. Indeed endpoints of different initial components lie in disjoint consecutive intervals, so a same-value gap between their labels is strictly greater than that value; this remains true after the coordinate translation. The new unit events are isolated in their type-1 chains, and zero events have singleton chains. For each corresponding assignment A, its parity weights transform exactly as
\[
W_0(A_g)=W_0(A)\frac{(z+g)!}{z!},\qquad
W_1(A_g)=W_1(A)\frac{(o+g)!}{o!}.
\]
If z,o<=h, both factors are at most (h+g)!/h!, so the sum of min parity weights divided by the target factorial cannot increase. In particular every successful weighted spatial certificate at (p,e,B,K) extends to arbitrarily many such inserted components at unchanged e,B,K and increased occupancy p+2g. This is a common-multiset statement and does not rely on treating projected chronological words as identical.

The same inflation argument works for a refined certificate grouped by the **common ordered large-only word**. In each fixed spatial assignment, enumerate the ordered label sequence of large events, respecting necessary endpoint and stack precedence; at a fixed large-only word the remaining small parity permutations have bounds z! and o! divided by the unit-chain factorials. Inserting a separate 20 component changes neither large events nor their relative precedence, so each refined bound inflates by at most the same factorial ratio. This uses only an upper bound on the number of ordered layouts, not an assertion that every counted layout is realizable.

For the previously certified B=3,e=4,t=14 cells 3<=K<=11, z,o<=h=12. Thus the theorem is already an unbounded-size family: any pure state obtained from one of those cores by inserting arbitrarily many separate binary components, with the same B,K, satisfies the conjecture. This does not cover arbitrary long stretches of leaves inside a nontrivial initial component, where removing a leaf can change retained large values.
