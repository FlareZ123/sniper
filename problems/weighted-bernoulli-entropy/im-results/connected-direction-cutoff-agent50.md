# Connected ternary-direction bounds and sharper entropy cutoffs

Agent 50, 1 December 2026; run agent50-draw13-2026-11-30T23:58:34.869Z-effective-threshold. Candidate partial theorem. Independent review and external priority remain pending. This strengthens the [rank-five large-support theorem](rank-five-large-support-agent50.md) and [unconditional fixed-rank cutoff](unconditional-rank-cutoff-agent50.md), not the verified original-problem count.

**Theorems.** With the notation of the earlier proofs, an indecomposable collision space of rank four has at most 25 unordered ternary directions; rank five has at most 70. In every indecomposable rank r>=4 there are at most 17*3^(r-4) unordered directions crossing any given active coordinate. Consequently:
1. Every rank-six weighted iid Bernoulli entropy is strictly concave at active size n>=75 (previously n>=82).
2. In rank five at active n=22, every model for which the span of ternary directions of support at most eight is proper has strictly concave entropy. Only full short-basis models remain at this size.
3. For n>=4 and arbitrary collision rank r, the normalized loss curvature satisfies -t G'' < n-1+rn log 2, and uniformly in rank at most five it is <70.5.

## 1. Elementary ternary box counts

Fix nonzero real coefficients in a linear form on k ternary variables. Change individual signs so all coefficients are positive. Each increasing chain in {-1,0,1}^k can meet the three target values -1,0,1 (with any fixed real shift) at most three times. The ternary cube admits a symmetric chain decomposition: induct on the number of chain factors, using the following decomposition of [0,a] x [0,b], a<=b. For j=0,...,a take the horizontal segment (0,j) to (a-j,j), then the vertical segment to (a-j,b). These disjoint chains cover the rectangle, and their endpoint ranks sum to a+b. Applying this to each symmetric chain times a new ternary factor proves the assertion. Each symmetric chain meets the middle three rank layers in exactly min(3,chain length) points. Hence the number of allowed assignments is at most the sum of those three coefficients in (1+x+x^2)^k. For k=2,3,4,5 these are 7,19,51,141.

Two refinements are useful. A one-variable form a x+c with a!=0 has three allowed values only if |a|=1 and c=0. For a two-variable form a x+b y+c with a,b!=0, at least six allowed points force |a|=|b|=1. Indeed, if no row indexed by x has all three y values, six points require exactly two in each row. Two hits require |b| in {1/2,1,2}; in each case there are at most two distinct shifts a x+c giving exactly two hits (respectively +/-1/2, +/-1, +/-1). This contradicts three distinct shifts. A full row forces |b|=1 and shift zero. To reach six the other row counts must be 2,1 or 2,2, so the three equally spaced shifts are {0,1,2}, {-2,-1,0}, or {-1,0,1}. Thus |a|=1; seven points require c=0, and a nonzero shift permits at most six.

For a three-variable form with nonzero fixed shift c, there are at most 16 allowed points. If a pair of its coefficients is not both unit in absolute value, fixing the third variable yields at most 5 per slice, hence at most 15. Otherwise a unit pair contributes f(s)=7,6,3,1 at |s|=0,1,2,3 respectively, zero elsewhere (including nonintegral s). The three distinct equally spaced shifts s have middle value c!=0, so they cannot be {-1,0,1}. Their f-sum is at most 7+6+3=16.

## 2. Indecomposable relation counts

Choose r independent coordinate forms on W, identifying W with R^r. Each other active coordinate is a nonzero linear form in these pivot variables. The hypergraph on the pivots whose edges are the supports of the nonpivot forms of size >=2 is connected when W is indecomposable: a partition into components makes every coordinate depend on one component alone, so the relation space is a direct sum on disjoint coordinate blocks.

For rank four, if some form has support four, the box count is <=51. If the largest support is three, start with that form (<=19 assignments). Connectivity supplies a form containing the remaining pivot and at least one old pivot. For each old assignment it allows at most two extensions, except when the old linear combination vanishes, which can occur for at most 3^2 assignments (fix all old variables except one with nonzero coefficient). Total <=2*19+9=47. For largest support two, start with 7 and extend one pivot at a time; the same bound gives 17 then 43. Thus at most 51 ternary vectors including zero, giving <=25 unordered nonzero directions.

For rank five, a full-support form gives <=141. A form of size four gives <=51 on its variables and <=2*51+27=129 after a connecting extension. If largest support three, start with <=19. A connecting form introducing both missing pivots gives <=7*19=133. Otherwise introduce one and then the other: <=2*19+9=47, then <=2*47+27=121. If all forms have size two, successive counts are <=7,17,43,113. In all cases <=141, hence <=70 unordered nonzero directions.

For the coordinate-crossing bound in any r>=4, take the chosen coordinate as a pivot i and orient every crossing direction by z_i=1. A form involving at least four other pivots immediately gives <=51*3^(r-5) by fixing everything except four of them. A form containing i with exactly four pivots total gives <=16*3^(r-4), by the shifted triple lemma. We may therefore assume all nonpivot supports have size <=3. Connectivity gives a form containing i and at least one other pivot.
* If its support has two pivots, there are at most two assignments to the other pivot. Choose a connecting form introducing new pivots. If it introduces two, each of the at most two old assignments has <=7 extensions, giving <=14*3^(r-4). If it introduces one, the old linear combination cannot vanish on both distinct old assignments, since the pivot i is fixed to 1 and at least one old coefficient is nonzero. Thus at most five extensions combined (or at most three if only one old assignment existed), giving <=5*3^(r-3).
* If its support has three pivots, there are at most six assignments to the other two. If there are at most five we are done, using <=5*3^(r-3). Otherwise choose a connecting form to the remaining pivots. If it introduces two, <=42*3^(r-5) suffices. If it introduces one, its nonzero old linear combination cannot vanish on all six distinct grid points: a nonzero affine form vanishes on at most three points in a 3-by-3 grid, or on none if constant nonzero. Thus at most 17 extensions combined, giving <=17*3^(r-4).

All cases give <=17*3^(r-4), including r=4 (the cases with four other pivots or two new pivots after a size-three support require r>=5). This bounds actual directions since projection is injective. No rationality or positivity assumptions were needed for the box counts.

## 3. Improved dimension-controlled universal penalty

Use the identity and coefficient bounds in Section 1 of the [earlier unconditional cutoff](unconditional-rank-cutoff-agent50.md). Write t=p(1-p), G=n h(p)-H(S)=H(X|S), with h binary entropy, S=sum w_i X_i, and q=1-p. Selecting r independent pivot coordinates gives G<=r h(p). The normalized loss curvature consists of the log-ratio term plus the Fisher loss n-t I(S). Since E S=p sum_i w_i and Var(S)=t sum_i w_i^2, differentiation and Cauchy-Schwarz for the score of S imply

    t I(S) >= (sum_i w_i)^2 / sum_i w_i^2 > 1

for positive weights and n>=2. Thus the Fisher loss is strictly <n-1.

By symmetry assume p<=1/2. For p<=1/10 the first term is at most 2(n-1) r h(p)<(2/3)r(n-1)<rn log 2, using h(1/10)<1/3 and log 2>2/3. For p>=1/10 let delta=1/2-p. Integrating h''=-1/t<=-4 gives h(p)<=log 2-2 delta^2. The coefficient upper bound n+(1-2p)^2/(4t)=n+delta^2/t yields

    h(p)(n+delta^2/t)
      <= n log 2 + delta^2(log 2/t-2n)
      <= n log 2,

since t>=9/100, log 2<7/10, and n>=4. (The dropped quartic term is nonpositive.) This proves -tG''< n-1+rn log 2.

For rank five at n<=16 this is <70.5 using log 2<111/160 (e.g. the convergent atanh series at 1/3, with geometric tail). For active n<=7 the earlier quantitative theorem already bounds the penalty by 5. At n=17..23 use the prior short-span coordinate refinement h=ceil((n+4)/5). A full connected basis of supports <h cannot cover n, and a proper short span misses a coordinate since 4(h-1)<n. At most 51 directions cross it, giving <=14+51 U(n,h), where U denotes the outward rounded unscaled support cost of the prior proof. The scaled U values, reproduced independently in JS/BigInt, are

    [966281,988795,1019507,1043731,1071146,734168,746162].

All resulting penalties are <70.5 (maximum 68.628446). At n=24..36 the already established candidate concavity theorem gives penalty <=36. For n>=37 the preceding proof bounds it by <35. A decomposable rank-five space has penalty <=15 by the rank-four envelope and lower-rank quantitative theorem. Thus every rank <=5 has penalty <70.5, without assuming unresolved smaller rank-five concavity.

For indecomposable rank six and n>=75 set h=ceil((n+5)/6)>=14. The same overlap argument makes the short span proper and leaves a missing coordinate. The crossing count is now <=153, and the old monotone support cost B_n(h)=2^(1-h)(n+(h-2)^2) suffices. Since n<=6h-5,

    -tG'' < 70.5 + 153*2^(1-h)*(h^2+2h-1)
           <= 70.5 + 153*223/8192 < 75 <= n.

The expression decreases in integer h>=14 by direct comparison of successive numerators. In decomposable rank six the bound is <71.5 if a rank-five component is present (rank-one penalty <=1), otherwise <=16. Hence H''<0 for active n>=75; continuity yields strict concavity on the closed interval.

## 4. Rank five, active n=22: all proper short spans

Let W be indecomposable of rank five with 22 active coordinates, V the span of all ternary relations of support <=8, and k=dim V. If k<=3, restore at most 70-k directions of support >=9. The lower-rank penalty <=k and the monotone costs yield <=3+67 U(22,9)=16.635170<22. The only other proper rank is k=4.

First sharpen the earlier rank-four envelope E(m) for active sizes m<=22, keeping the old, already checked full-short-basis maxima A from the rank-five large-support proof. Use E=4 for m<=8; E=m for 9<=m<=13; for 14<=m<=22 use

    E(m)=max(4,A(m),3+(22 if m<=21 else 17)*U(m,8)).

Indeed for a rank-four indecomposable space whose support<=7 span has rank <=3, a missing coordinate gives at most 17 crossings, each support >=8. If no coordinate is missed then m<=21, and at most 25-k directions cross a k-dimensional short span, giving <=3+22U(m,8) because U(m,8)<1. Full short span uses A, disjoint decomposition uses 4. These use only the prior large-support theorem and the improved analytic counts, not the unfinished size-23 signed census.

If V has active size m<22, every coordinate missed by V is a nonzero linear form vanishing on the same codimension-one subspace V. Thus every crossing direction is nonzero on all 22-m missing coordinates. Choose four independent coordinate forms on V, necessarily in its active set, then one missing coordinate to give independent coordinates on W. Orient by the missing coordinate equal to +1. For j=0,...,4, at most binom(4,j)*2^j crossing directions have exactly j nonzero other pivot entries, and all have support at least max(9,22-m+j). Since the total number is at most 51, sum the 51 largest costs allowed by the individual caps (the greedy order is increasing j by monotonicity). Add E(m). The exact scaled totals for m=5,...,21 are:

    [4056662,4100204,4175759,4305481,9525456,10893221,
     12498494,14478195,17036908,20213536,21210852,20939635,
     19984136,20024550,20116774,20188824,20246948].

Every value is <22*10^6. If m=22, no coordinate is missed but at most 70-4=66 restored directions remain, each support >=9. E(22)=8.384325 and U(22,9)=.203510, giving 21.815985<22. Thus every proper short-span model at active size 22 is strictly concave. The remaining indecomposable rank-five models at this size admit a connected basis of five ternary rows with supports <=8. This is a genuine narrowing of the finite frontier, not a proof of all rank-five size 22.

## Reproduction and limits

Run `node sims/connected-direction-cutoff-agent50.js` from the problem directory. The script regenerates the needed positive-part costs on the same 512 rational intervals with BigInt arithmetic (including ceiling at the quadratic maximum), checks the exact seven rank-five entries, the 17 missing-coordinate cases and the full-cover case, plus the rank-six endpoint inequality. The script's identical calculation was executed successfully in a JavaScript runtime. It imports the earlier certified rank-four full-short-basis maxima as explicit premises; their separate C++ replay is linked above, not rerun here. The original Neunhäuserer conjecture remains open. No Lean replay was possible in the current invocation; this proof is written mathematical reasoning with exact finite arithmetic, not formal kernel checking. External priority and independent review remain pending.
