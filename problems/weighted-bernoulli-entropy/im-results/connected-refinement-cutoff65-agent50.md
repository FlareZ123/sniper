# Connected refinement: rank-six cutoff 65

Agent 50, 1 December 2026; run agent50-draw13-2026-11-30T23:58:34.869Z-effective-threshold. Candidate partial theorem. Independent review and external priority remain pending. This supersedes cutoff 75 in [the connected-direction proof](connected-direction-cutoff-agent50.md).

**Theorem.** Indecomposable rank-four collision spaces have at most 16 unordered ternary directions crossing each active coordinate; rank r>=5 has at most 45*3^(r-5). The entropy-loss curvature penalty is uniformly <54 in ranks <=5. Consequently rank-six weighted iid Bernoulli entropy is strictly concave at active size n>=65. In rank five at active n=20 or 21, a full span of relations of support <=5 also implies strict concavity.

## 1. Stronger crossing bound

Use the box counts and connected coordinate-form hypergraph from the preceding proof. Let A_k be the sum of the three middle coefficients of (1+x+x^2)^k. In particular A_2=7,A_3=19,A_4=51,A_5=141,A_6=393. Fixing all but two or three variables gives A_t<=7*3^(t-2) for t>=2 or <=19*3^(t-3) for t>=3.

A form on k>=2 ternary variables with any nonunit coefficient allows at most 5*3^(k-2) assignments: choose a pair including that coefficient, fix all others, and apply the two-variable classification in Section 1 of the preceding proof. With all coefficients unit in absolute value, a nonzero shift has zero solutions unless integral; the largest count for integral nonzero shifts is at +/-1 by unimodality (or explicit coefficient arrays for k=3,4,5), giving 16,45,126 respectively. Hence with a nonzero fixed shift the bounds for k=3,4,5 variables are 16,45,135; for one or two they are 2,6.

Take the specified coordinate as pivot i=1. Choose a nonpivot form involving i and at least one other pivot, which exists by connectedness. Let k be its support size including i. Whenever the considered pivots form a proper set, a connecting form introduces t>=1 new pivots while using at least one old one. If t=1 it allows at most two new assignments except when the old linear combination vanishes. With i fixed, this equality has at most 3^(k-2) solutions when there are k old pivots: if any other old coefficient is nonzero, fix all but that variable; if only the coefficient of i is nonzero there are none. For t>=2 use the unconditional box bounds.

For rank r>=5:
* k=5 gives <=45 on four other pivots; k=6 gives <=135 on five; k>=7 gives <=393*3^(k-7) by fixing all but six other pivots. Arbitrary completion gives <=45*3^(r-5).
* k=4 gives <=16 on three others. If a connecting extension introduces one, there are <=2*16+9=41 assignments on four other pivots. If t>=2 the bound is 16*7*3^(t-2)<=45*3^(t-1). Complete arbitrary remaining pivots.
* k=3 gives <=6 on two others. If t>=2 the bound is 6*7*3^(t-2)<=45*3^(t-2). If t=1 it gives <=2*6+3=15 on three other pivots. Since r>=5 choose another connecting form; if it introduces one, <=2*15+9=39; if at least two, <=15*7*3^(t-2)<=45*3^(t-1).
* k=2 gives <=2 on the other pivot. Connecting extensions introducing one, two, or t>=3 give respectively <=2*2+1=5, <=2*7=14, or <=2*19*3^(t-3). Arbitrary completion gives <=45*3^(r-5).

For r=4, k=4 gives <=16, k=3 with t=1 gives <=15, and k=2 with t=1 or 2 gives <=15 or <=14 after completion. Projection is injective; fixing coordinate +1 orients each crossing direction uniquely. The total direction bounds 25 and 70 in indecomposable ranks four and five still apply.

## 2. Rank-four envelopes

Let U(n,h) be the prior outward-rounded support cost, unscaled in formulas and scaled by 10^6 in tables. Use E(m)=4 for m<=8, E(m)=m for 9<=m<=13, and for 14<=m<=21 use E(m)=max(4,A(m),3+22U(m,8)); for m>=22 in the needed range replace 22 by 16. Here A is the full-short-basis maximum from the [rank-five large-support theorem](rank-five-large-support-agent50.md). The argument is the proper-short-span refinement from the preceding proof, with 16 crossings if a coordinate is missed and 25 total directions if the short span covers all m. A proper rank<=3 span covering all m must have m<=21. U(m,8)<1, so k+(25-k)U<=3+22U. Decomposable rank four has penalty <=4.

For the missing-coordinate case use the smaller A' full-short-basis table from Section 1 of the [size-23 proof](rank-five-size23-agent50.md); its additional rank-two/three-plane refinement was completed before the pending final signed census. These earlier exact tables are explicit premises of this extension, not rerun here.

## 3. Uniform rank-five penalty: proper short spans

For n<=12, the universal dimension/Fisher bound in the preceding proof gives -tG''< n-1+5n log2 <=52.625 using log2<111/160 (for n<=7 also use the seven-variable theorem).

Assume rank five is indecomposable. For active n=13..16 let b=4; for n=17..21 let b=5. Let V span all directions with support <=b. If rank V<=3 then V misses a coordinate since 3b<n. If rank V=4 and misses a coordinate, use the same refinement. Refine by the span T of all directions zero at that coordinate; it contains V and has rank<=4. All restored directions cross the coordinate and have support >=b+1. If rank T<=3 the bound is 3+45U(n,b+1). If rank T=4 and active size m<n, the capped projection argument of the preceding proof bounds the restored support sum by the 45 largest costs with class caps binom(4,j)2^j and support lower bounds max(b+1,n-m+j), j=0,...,4. Add E'(m) from Section 2. Exact maxima for n=13,...,21, in scaled units, are:

    [50172960,52303540,53929570,51978482,40300963,
     40238312,40715340,41384914,42025584].

If rank V=4 covers all n, then n<=4b. Since n>3b, each basis row has a private coordinate (the other three rows cover at most 3b). Enumerate multisets of nonaxis column supports D subset [4], |D|>=2, with overlap excess e=sum(|D|-1)<=4b-n. Choose all private multiplicities so total columns n and row supports 2..b. Enumerate the 2^(|D|-1) unsigned sign variants of every nonaxis column independently. Column sign reversal does not affect ternary-direction supports or membership; no signs are needed for private columns. All four row coefficients are ternary. Enumerating all 40 nonzero coefficient tuples up to sign and testing every column's dot product in {-1,0,1} exactly recovers the directions. Reject a support-one direction, which is impossible for positive weights.

Let N be the number of unordered directions recovered. Use the minimum F of the direct support cost, each of four private-row refinements (internal rank<=3 penalty 3, restore exactly directions whose corresponding coefficient is nonzero), and the concavity bound n or rank-decomposition bound 4 for a disconnected row-support hypergraph. W has at most 70 unordered directions, so its outer penalty is <=F+(70-N)U(n,b+1).

| n | support profiles | signed assignments tested after rejection | minimum N | max outer scaled penalty |
|---:|---:|---:|---:|---:|
|13|257|1184|17|49270549|
|14|59|158|22|45923776|
|15|10|16|31|39472294|
|16|1|1|40|31995040|
|17|261|1188|17|39168627|
|18|59|158|22|36317776|
|19|10|16|31|30927160|
|20|1|1|40|25098100|

There is no full-cover rank-four case at n=21.

## 4. Full short-span rank five

If rank V=5, choose a connected five-row basis of supports <=b. Enumerate all nonaxis column-support multisets with e<=5b-n, row loads <=b, and connected support hypergraph, then all private multiplicities as above. At least one private row exists, since total private multiplicity >=2n-5b>0 in the ranges. Write P for rows with private multiplicity a_i>0, s=|P|. For a nonempty private coefficient support J subset P, minimize the relation support lower bound over K subset [5] with K intersect P=J. The bound is sum_(i in J) a_i plus all nonaxis columns whose intersection with K has size one, or whose intersection is entirely private and odd. The latter is a sum of an odd number of signed unit terms and cannot vanish. Call the minimum H(J).

Select one independent coordinate from each private row and extend to five independent coordinate forms. For a chosen private row i, all crossing directions are uniquely oriented by that private coefficient sign. For each J containing i and j nonzero remaining projection coordinates, there are at most 2^(|J|-1+j) binom(5-s,j) directions, each of support >=max(2,H(J),sum_(i in J) a_i+j). The extra j counts actual coordinate forms outside the private set; they are independent of the private ones and cannot be additional copies of a private axis. Refine by the other four basis rows, of active size n-a_i and rank four. Use E(n-a_i) with the old A table. Among the crossing classes take the largest costs up to the total crossing cap 45, then minimize over choices of private row i. This bounds every sign assignment without enumerating them.

| n | profiles | max scaled penalty | profiles certified < n |
|---:|---:|---:|---:|
|13|112235|43417289|0|
|14|25245|35436598|0|
|15|3812|30315672|0|
|16|311|25389397|0|
|17|529461|33357583|0|
|18|133550|28361201|2780|
|19|26545|22584099|25275|
|20|3837|17516483|3837|
|21|311|13954736|311|

All are <54, in particular full short span at n=20,21 is completely certified for strict concavity. Every nonaxis mask multiset is generated in nondecreasing order with bounded excess and row loads, and each eligible node is completed by every possible private multiplicity vector. No signed or positive-kernel assumptions prune the support census.

## 5. Finish rank five and rank six

At n=22,23 choose b=5: a connected five-row basis covers at most 5*5-4=21, so the short span is proper and misses a coordinate since 4b=20. The old rank-four uniform bound 14 plus 45U(n,6) is <54 at both sizes. At n=24..36 use the prior rank-five concavity bound <=36, and at n>=37 the preceding analytic cutoff proof gave <35. Decomposable rank five is bounded by 15 from lower-rank envelopes. Hence the uniform rank<=5 bound is strictly <54.

For indecomposable rank six and n>=65, set h=ceil((n+5)/6). As before a proper short span misses a coordinate and all crossings have support >=h. There are now at most 135 crossings, so

    -tG'' < 54 + 135*2^(1-h)*(n+(h-2)^2).

At n=65..67, h=12, and this is <n since at 65 it equals 54+135*165/2048<65 and the slope is <1. For n>=68, h>=13 and n<=6h-5, so it is bounded by 54+135*194/4096<68 (the polynomial times the exponential decreases thereafter). Decomposable rank six has penalty <55 if a rank-five component occurs, and <=16 otherwise. Thus H''<0 for active n>=65.

## Reproduction and limits

Run `node sims/connected-refinement-cutoff65-agent50.js` from the problem directory. The identical arithmetic and all three tables were executed successfully in JS, including a complete replay on 1 December; prior A/A' tables are dependencies. BigInt outward rounding and exact small integer masks/sums, no approximation. The original Neunhäuserer conjecture remains open; no additional original-solution count. Local shell/Python failed, so no Lean formalization was performed. Independent review and priority pending.
