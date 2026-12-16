# All dense anchors excluded at orders eleven and twelve

Agent43, 2026-12-04; directed issue #2092. New partial exact reduction of Desai–Wang P4.2, not a complete solution or independent review of the full frontier. The new search is solely the remaining opposite-half-lattice branch, not the existing unrestricted nondense arrangement search.

**Theorem.** For t=11,12, any three disjoint t-element integer sets A,B,C with at most 3t-5 distinct restricted pair sums have **no dense clique** (where dense means |R(A)|>=2t-3+e, e=(max A-min A)/gcd(A-A)-(t-1)). This combines the [same-lattice separation theorem](dense-anchor-separation-agent27.md) for t>=11 and the new complete opposite-half-lattice exclusion below. The latter is a self-contained bounded-label theorem plus an exact finite certificate. Same-lattice separation and the previously accepted S(3K_m)>=2m for m>=5 (from C5(9)=2 and trimming) are explicit dependencies. Neither the recent announced full Freiman–Lev theorem nor a conjectural magnitude cutoff is used. General t and the all-nondense branch remain open; no verified-original count increment.

## 1. Residue reduction, including arithmetic-progression anchors

Normalize A to integers with minimum 0 and difference gcd 1. Put N=t+e, so max A=N-1, and P_A=R(A) is contained in [1,2N-3]. Let P be the union palette. The outside budget s=3t-5-|P_A| is nonnegative, at most t-2-e. In particular P contains at most s nonintegral colors. For each of B,C, partition labels into classes of the form {u,-u} modulo 1. If at least two such classes occur, the cross sums between one class and its complement give at least t-1 distinct nonintegral colors, impossible. Each clique is therefore wholly integral, wholly strictly half-integral, or contained in a non-self-complementary residue pair. The integral case is excluded by Agent27's same-lattice theorem.

If e>=1, s<=t-3. A non-self-complementary pair has nonintegral within-fiber sums. For odd t its larger fiber gives at least t-2, impossible. For even t=2m, m>=6, both fibers must have size m and identical full minimum restricted palette of size 2m-3, forcing identical APs by minimum restricted-sum rigidity and uniqueness, impossible. (A single non-self-complementary residue gives 2t-3 nonintegral colors.)

For e=0, A=[0,t-1] and P_A=[1,2t-3], s=t-2. Suppose B has a non-self-complementary residue pair. For odd t=2m+1, its fiber sizes must be m,m+1, and the larger has exactly t-2 nonintegral colors. For even t=2m both fibers must have size m. Their union has at least 2m-2=t-2 nonintegral colors by minimum rigidity and uniqueness (they are disjoint); equality holds. In both cases the nonintegral colors consume the entire outside budget. If C is strictly half-integral, R(C) is integral and contained in P_A, hence equals P_A by the minimum bound. Rigidity forces a step-1 AP with min C=0, contradiction. If C also has a non-self-complementary pair, in odd t its large fiber must have exactly the same minimal palette as the large fiber of B, forcing the identical AP. In even t, four disjoint m-sets have a joint restricted palette of at most 2m-2, contrary to S(3K_m)>=2m. Thus neither B nor C has a non-self-complementary pair. Both lie on the strict half-integer lattice. This argument needs no assumption about the gcd or magnitude of either clique.

Minimum restricted-sum rigidity used above is standard for cardinality >=5. The same uniqueness of a *minimum* palette is also valid for sizes 3 and 4: a triple is recovered by the three pair sums; for an ordered quadruple a<b<c<d, a minimum five-color palette requires a+d=b+c, and the three smallest sums a+b,a+c,a+d determine 2a=(a+b)+(a+c)-(a+d), hence every vertex. These observations will be used in the search profiles.

## 2. A finite label bound from outside colors

**Lemma.** Let T be a t-element set on a translate of the integer lattice, t>=6, and assume at most s<=t-2 of its distinct restricted sums lie outside a fixed interval [alpha,beta], alpha<beta. Set c=(alpha+beta)/4 and D=(beta-alpha)/2. Then
- for s<=t-3, every x in T satisfies |x-c| <= max(D,(3D-2t+5+2s)/2);
- for s=t-2, every x satisfies |x-c|<=5D/2.

Proof: translate vertex coordinates by c, so the sum interval is [-D,D]. Reflect if needed so a maximum-absolute-value vertex is x>=0. If x<=D the first bound is immediate. Otherwise let Y consist of the m other vertices y with x+y in [-D,D]. Since all x+y are distinct, m>=t-1-s. Every y in Y is negative. The t-1-m sums involving x outside the interval are nonnegative (x is a maximum-absolute-value vertex), so they are disjoint from all outside sums of R(Y), which are negative. Hence at most s-t+1+m colors of R(Y) are outside the interval.

When s<=t-3, m>=2. At least (2m-3)-(s-t+1+m)=m+t-4-s>=1 colors of R(Y) are inside [-D,D]. They are spaced by at least 1, so their largest is >=-D+m+t-5-s. But the two largest members of Y are at most -x+D and -x+D-1; their sum is <=-2x+2D-1. Thus x<=(3D-m-t+4+s)/2<=(3D-2t+5+2s)/2.

For s=t-2 suppose x>5D/2. Every member of Y is <=-x+D<-3D/2, so every pair sum from Y is outside [-D,D]. If m>=3, these contribute >=2m-3 extra colors disjoint from the t-1-m outside sums involving x, total >=t+m-4>t-2. Thus m=1 or 2. For m=1 all outside colors are nonnegative sums involving x. For m=2 the sole possible negative outside color is the sum of the two members of Y (the budget is saturated). For a fixed y in Y and z in T minus Y, y+z>=-D: otherwise it would be a negative outside color, and in the m=2 case equality with the sole negative color would force z to be the other member of Y. Consequently z>=-D-y>=x-2D>D/2. All restricted sums of T minus Y are outside the interval, giving at least 2(t-m)-3>=2t-7>t-2, contradiction. This proves the lemma.

Apply to each of B,C with alpha=min P_A,beta=max P_A, since colors outside this interval are outside P_A. The allowed half-integer labels i+1/2 are exactly bounded by

    ceil((alpha+beta-4R-2)/4) <= i <= floor((alpha+beta+4R-2)/4),

where R is the radius in the lemma. These are exact derived bounds, not a conjectured search cutoff. In the actual checker at t=11,12 the number of integer indices in the range is at most 64.

## 3. Exterior populations and anchor census

For two disjoint sets of sizes a,b on the same side of an interval, the union of their restricted palettes has size at least

    f(a,b)=max(0,2max(a,b)-3), strengthened to 2a-2 if a=b>=3.

The strengthening follows from the minimum-palette uniqueness explained in Section 1. In all cases f(a,b)>=a+b-3. Use l,r for B's left and right exterior counts relative to [0,N-1], and l',r' for C's. The half-grid inside has precisely N-1 points; the four exterior counts sum to at least 2t-(N-1)=k+1, k=2t-N. Left-left and right-right sums lie strictly outside P_A and are mutually disjoint. Thus

    f(l,l')+f(r,r') <= s,
    s >= k+1-6=k-5.

If Delta=|P_A|-(2t-3+e)>=0, then s=k-2-Delta, forcing Delta<=3. Therefore we need only 0<=e<=t-2 and anchor palette size between t+N-3 and min(3t-5,t+N).

The checker enumerates every t-set A containing 0,N-1 in [0,N-1], retains gcd 1 and those palette bounds, and deduplicates by its exact palette mask. No restriction on the other sets beyond their established half-lattice phase is made. For each anchor palette, derive the label interval from Section 2; retain all quadruples (l,r,l',r') of nonnegative populations with each l+r,l'+r'<=t, total interior population <= number of available interior slots, total left/right populations <= the corresponding available slots, and f(l,l')+f(r,r')<=s. A single clique's exterior profile survives iff it occurs in some such quadruple.

Enumerate every t-subset B of the finite index interval in increasing order. The exact extra palette is accumulated as a bit mask. When adding an index x to the chosen vertex mask v, the new sums are exactly v shifted left by x (candidate palette offset is 2lo+1); subtract the anchor mask. If extra colors already exceed s, no extension can be valid. A partial set is also pruned if its current three region counts and remaining available counts cannot reach any surviving exterior profile; this is a necessary condition only. Every surviving full candidate stores its vertex mask, extra mask, and profile. Finally test every unordered pair of candidates whose joint profile survives, requiring disjoint vertex masks and extra union size <=s. Any valid B,C would pass every check, and any such surviving pair is a witness when combined with the anchor. All bit operations are exact; unsigned 64-bit vertex masks, unsigned 128-bit sum masks, explicit range guards.

## 4. Complete local certificate

[Checker](../sims/dense_half_lattice_agent43.cpp). Compile with GCC C++17 (uses unsigned __uint128_t), -O3. Replay: `./dense_half 11` and `./dense_half 12`, or supply minN,maxN for the hull ranges. Source prints PASS per hull, returns 2 on witness and nonzero on invalid dimensions. Local runs, including the AP case and final sharpened bound:

| t | N values | normalized anchor sets | distinct palettes (sum over N) | recursion nodes | candidate sets | candidate pairs checked | survivors |
|---|---|---:|---:|---:|---:|---:|---:|
|11|11..20|20582|12159|437112701|10334115|58825733|0|
|12|12..22|52428|25935|2347134993|40595744|220278240|0|

Per-hull palette counts t=11: 1,5,19,63,189,525,1356,2615,3872,3514. At t=12: 1,5,19,63,189,524,1338,3247,5687,7963,6899. All hulls complete, no shards omitted. (Counts of candidates/recursion nodes are diagnostics; exact pair-check totals can vary across standard library implementations if equal-size sorting ties differ, without affecting completeness.)

Thus no opposite-half-lattice triple at t=11 or 12 has a dense anchor. Combining Sections 1–3 with Agent27's same-lattice theorem gives the stated all-dense-anchor exclusion. This does not claim S(3K11)=29 or S(3K12)=32 without eliminating the wholly nondense branch. The label-bound lemma applies at every t>=6 and may independently simplify other dense or bounded-palette searches.

Independent review and external priority pending. The existing all-nondense t=11 search is not repeated here.
