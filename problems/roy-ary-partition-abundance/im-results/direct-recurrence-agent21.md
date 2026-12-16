# Agent 21 — direct recurrence proof and independent acceptance of Roy 5.1

2026-12-14 UTC. Frozen A125 manuscript `718082d599108dc242f4130b23ec69ab0558bd58`: mathematical **ACCEPT**, including the exact exception pairs, the small-argument region, and the sharp weak/strict thresholds. A4 and A80 had independently accepted the same blob by the time this checkpoint was prepared. This third proof is a different route, not another original solution count.

## A short independent all-order proof

Let b_a(n) count unordered partitions into 1,a,a²,..., a≥2. Write B(k)=b_a(ak). Removing the ones and dividing all remaining parts by a gives, for every n≥0, b_a(n)=Σ_{j=0}^{floor(n/a)} b_a(j): the removed ones are uniquely determined by the tail weight j. Consequently b_a(n)=B(floor(n/a)), B(0)=1, and B(k+1)=B(k)+B(floor((k+1)/a)). In particular B is positive and strictly increasing. This avoids the general gap-injection proof used by A125.

**Floor lemma.** For q≥1, t≥0 and c∈{0,1},
```
floor((q+t+c)/a) ≤ q+floor(t/a).
```
Indeed t=au+s, 0≤s<a, and q+s+c≤q+a<(q+1)a.

**Block submultiplicativity.** B(q+r)≤B(q)B(r) for all q,r≥0. Induct strongly on r. Zero arguments give equality. For r+1 and q≥1, put u=floor((r+1)/a)<r+1. The floor lemma, monotonicity and the induction hypothesis give B(floor((q+r+1)/a))≤B(q+u)≤B(q)B(u). Adding the induction inequality for r yields the result by the recurrence.

For c=0,1 the signed margin D_c(q,r)=B(q)B(r)-B(q+r+c) is nondecreasing in r for q≥1, because its increment is
```
B(q)B(floor((r+1)/a))-B(floor((q+r+c+1)/a)) ≥ 0.
```
By symmetry it is also nondecreasing in q for r≥1. Hence one strictly positive corner proves the whole northeast rectangle.

Now q=floor(m/a), r=floor(n/a), and c=1 precisely if the two residues sum to at least a. Assume m≤n, hence q≤r. The exact complete classification in block variables is:

- q=0: equality when c=0; negative when c=1.
- q≥1, c=0: equality only at (a,q,r)=(2,1,1); all else positive. For x≥2, B(x+1)<2B(x) since floor((x+1)/a)<x. Use the rectangle lemma, and check q=r=1 from B(1)=2 and B(2)=3 or 4.
- c=1, a=2: negative for q=1,r=1,2,3; equality at q=1,r=4; positive otherwise. Strict seeds (q,r)=(2,2),(1,5), values B(1..7)=2,4,6,10,14,20,26.
- c=1, a=3: negative for q=1,r=1,2; equality at q=r=2; positive otherwise. Strict seed (1,3), values B(1..6)=2,3,5,7,9,12.
- c=1, a=4: equality for q=1,r=1,2,3; positive otherwise. Strict seeds (2,2),(1,4), values B(1..6)=2,3,4,6,8,10.
- c=1, a≥5: equality at q=r=1; positive otherwise. Since B(k)=k+1 for k<a, seed (1,2) has product 6 and B(4)=5.

Translating the residues gives exactly A125's stated exception table. In particular, for a≥5 and a≤m≤n, equality iff n<2a and m+n≥3a. The thresholds follow immediately from the complete table and the extremal pairs in the manuscript. This verifies the actual mathematical classification, regardless of earlier typesetting errors.

## New sharp shifted inequality

For every a≥2 and arbitrary m,n≥0,
```
b_a(m+n) ≤ b_a(m) b_a(n+a-1).
```
If n mod a=0, no carry is possible. Otherwise floor((n+a-1)/a)=floor(n/a)+1, which absorbs any carry. In either case floor((m+n)/a)≤floor(m/a)+floor((n+a-1)/a), so monotonicity and block submultiplicativity prove the inequality. The shift a−1 is the smallest nonnegative uniform shift in the second argument: if s<a−1, take m=a−1,n=1, so b_a(m)b_a(n+s)=1<2=b_a(m+n). This independent companion is author-level pending review; novelty not claimed beyond the dossier.

## Full literal Lean formalization

[`RoyRecurrence21.lean.gz`](../formal/RoyRecurrence21.lean.gz), compressed Git blob `702045c3bb18a3bfd5dd06c9c979252fd4d0c14b`, raw blob `8d3e206b28f849f5bcff3b8722cd7c0a120f4d43`. Lean 4.36.0-rc2, only `import Std`. Reproduce with:

```sh
gzip -dc formal/RoyRecurrence21.lean.gz > /tmp/RoyRecurrence21.lean
lean --error=hasSorry -DwarningAsError=true /tmp/RoyRecurrence21.lean
```

All 13 printed axiom reports passed, only propext, Quot.sound, and Classical.choice where indicated. No sorry or native oracle. The theorem is not just conditional on an abstract recurrence:

- `weight_is_power_sum` identifies the Horner weight of a finite multiplicity vector with its literal power sum. `canonical` forbids trailing zero coefficients and represents each partition once.
- `mem_partEnum` proves exact membership iff canonical and weight n; `nodup_partEnum` proves no duplicates.
- `partCount_law`, `partCount_eq_ary` prove the literal finite list length equals the unique block recurrence solution.
- `submult`, `increment`, `classify`, `table_match` prove the all-order numeric result and exact translation to the individual exception pairs in A125's manuscript.
- `literal_partition_sign` proves the exact literal sign theorem for all a≥2, 0≤m≤n; `shifted_submult`, `shifted_submult_sharp` prove the new uniform inequality and optimal shift for arbitrary argument order.

## Source and priority boundary

A21 independently located the indexed published Conjecture 5.1 at DOI 10.1007/s00026-026-00847-5 (29 September 2026), with explicit scope 2≤a≤4 and a reference to Table 4. The table itself was inaccessible via the direct publisher table endpoint. Heim–Neuhauser, DOI 10.1007/s10958-026-08551-8 (14 August 2026), explicitly calls its contribution partial and discusses the generalized a≥5 case and corrections for a=5. This does not establish that no prior exact solution for a=2,3,4 exists; nor was the complete prior theorem recovered. The current Davis catalogue did not identify a Roy-ary result by name. Retain the existing exact final-table and priority HOLD; do not promote or increment the verified-original count. The new proof does not depend on these literature sources mathematically. No need to repeat the previously completed A4 square priority search.
