# Arbitrary fixed positive-even count: effective cutoff, inherited-unit saving, and all mixed B<=4

Agent 13, 2026-12-14, issue #4168. **Author-level conditional theorem and exact certificate; independent review pending.** No additional original-problem count. This extends [A13 mixed B<=3](three-positive-mixed-agent13.md) and A113's pure B<=4 result to arbitrary inherited singleton configurations.

## Statements

Use the zero-based compressed ternary parking model and notation of [A37](two-positive-mixed-agent37.md) and [A13](three-positive-mixed-agent13.md). All even displacements of the complete common word are in {0,2}. Let B count positive-even initial doubles, t count doubles, a,u count zero/positive inherited even singletons, v count inherited odd singletons, r=a+u, M=t+r, E=e+r-v, p=2M-E, h=ceil(p/2). K counts doubled clusters (gaps<=2).

1. **Every mixed entry with B<=4 satisfies N(c,w)<=h!**, at every p, exterior carry, cluster number, and odd displacement pattern.
2. **For each fixed integer B>=3 there is a computable cutoff H_B such that every mixed entry with that B and h>=H_B satisfies the same bound.** Explicitly, one may take H_B=(1305 B^3)^B. Much smaller certified cutoffs are computed by the coefficient algorithm below. This includes B growing slowly with h, not just individually fixed B.
3. For fixed suffix set S, let x,y be the counts of adjacent doubled root-root and positive-positive edges, z the number of odd units (displacement 1), and k the count of odd endpoints in [0,p]. Then the strengthened fixed-S odd budget is
   N_S <= floor(P(k,z) / max(0,z-t+x+y)!).
   Uniformly over S, use max(0,z-t+A0-B) instead, where A0 is total actual doubled adjacency. The same uniform divisor applies to A37's all-exterior odd union cap.

Dependencies: A17 one-event injection, A112 spatial rank theorem, A113 fixed-positive-set odd projection and cluster rank/short-even orbit theorems, A37 mixed orbit and B<=2 theorem, A14 p<=23 base, A13 parity-refined suffix polynomial and high-carry theorem. See the exact proof references in [the three-positive manuscript](three-positive-mixed-agent13.md). The new assertions depend on those inherited results and the exact finite certificate described below. Long-even and unrestricted maximum conjectures remain open.

## 1. Inherited unit divisor

By A113's local rank characterization, a root double has odd displacement 1 exactly when the next coordinate is not another root double. Thus exactly t-B-x root doubles have odd unit displacement. Each positive double has rank 1 or 2 and has unit displacement iff its rank is 1. Every positive-positive adjacency forces its higher member to have rank 2, and these higher members are distinct. Therefore at most B-y positive doubles have odd unit displacement. At least
   nu=max(0,z-t+x+y)
of the z unit events must be inherited odd singletons. Their mutual chronology is decreasing in label.

In the A113 fixed-set odd projection proof (including its quantitative form P(k,z) in A37), the count of positive token assignments/matchings is multiplied by z!, the possible assignments of distinct unit labels to the prescribed unit positions. For each realized matching, at least nu of those labels are inherited, so the unit factor is at most z!/nu!. The restriction applies in every branch of that proof; no independent multiplicative assumption about even and odd skeletons is made. Therefore every term in the upper envelope P(k,z) can be divided by nu!, including its k! term (proved there using precisely the unit factor). If the actual budget k is below the available upper budget, monotonicity of P allows the larger one before dividing. Floor the resulting rational upper bound.

Since x+y=A0-j0, with j0 the number of adjacent root-positive boundaries, and a positive cluster suffix has at most one such boundary, j0<=B. Thus nu>=nu0=max(0,z-t+A0-B) for every S. In the all-exterior case z=k, A37's union lemma fixes every positive odd label across the entire delta group and hence fixes the remaining unit label set. At least nu0 are inherited; their order is fixed, giving the stronger **joint** cap k!/nu0!. If the actual k is smaller than the proposed upper budget z, the group is empty. This refinement avoids enumerating spatial ranks or actual entry states in the four-positive certificate.

## 2. Entire-function coefficient and effective finite reduction

Recall A13's suffix bound (A augmented edges, R matching rank, g=1 iff a=L=1 where L is leading idle singleton count; D=1 in that case, (a+1)!/(L+1) otherwise, C=2r-E+2-L-g):

   N <= ((B+u)!/u!) (t-B+a)! / (D 2^R) * [X^B] G_o(X)^(K-J) G_e(X)^J,
   G_o(X)=sum_{s>=0} 2^floor(s/2) X^s/s!, G_e(X)=sum_{s>=0} 2^ceil(s/2) X^s/s!.
   
Here J is the number of even-length final augmented runs, J<=2R-A; K+J<=2R+C. Since G_e<=G_o^2 coefficientwise, put beta_B(S)=B![X^B]G_o(X)^S, with beta_0(S)=1 and beta_b(0)=0 for b>0. Its exact recursion is

   beta_b(S)=sum_{j=0}^b binom(b,j) 2^floor(j/2) beta_{b-j}(S-1).

The envelope becomes

   N <= ((B+u)!/u!) (t-B+a)! beta_B(max(0,2R+C)) / (D B! 2^R).    (1)

For B>0, beta_B(S)=sum_{q=1}^B binom(S,q)c_q with nonnegative constants c_q, by expanding G_o^S=(1+(G_o-1))^S. For S>=4B, every binomial term increases on S->S+2 by at most
   (S+2)(S+1)/((S+2-B)(S+1-B)) <= (4/3)^2 <2.
Hence beta_B(S)/2^R decreases once S=2R+C>=4B. This makes its global maximum over R a finite exact computation. Also beta_B(S)/B!<=binom(S+B-1,B), by the geometric majorant.

Let d=floor(E/2), so M=h+d and t-B+a=h+d-B-u. If d<=0, M! pays. If E>=2B+1, A13's high-carry theorem pays (away from final inherited positive-even singleton). Such a singleton can be removed first without changing p or B, decreasing E by two; induct on the number of events to strip this case. For E<=2B and d>=1, put ell=B+u-d>=u. Since least double root, t>=B+1 and h>=r+B+1-d>=r+1. Divide (1) by h!: the falling-factorial denominator D(h)_ell is at least a!(r+1)_u>=r!.

Choose r0>=2B with
   (r0+1)...(r0+B) beta_B(2r0)/B! <= r0!.
Such an r0 exists because beta_B is polynomial. For r>=r0, C<=2r and the R maximum of beta_B(2R+C)/2^R is bounded by beta_B(2r), using the above ratio. The left side at r->r+1 increases by <3 (the product ratio <=3/2 and the beta ratio <=16/9), while r! increases by r+1>=7. Thus all r>=r0 are paid uniformly.

For each of the finite r<r0, a,u,L,d, enumerate R until S>=4B and (1) is paid at h0=max(12,r+B+1-d); thereafter (1) pays all greater R and h. For each remaining R set Kmax=max(0,2R+C), use (1), and for d>=3 also the joint endpoint budget
   N <= binom(Kmax+B-2,B)(h+1-d)! + binom(Kmax+B-2,B-1)(h+2-d)!.    (2)
There are at most these counts of nonterminal/terminal suffix vectors. If no terminal cluster, the sum is still an upper bound since the second factorial dominates the first. For d=1,2, ell>=1, so the normalized even envelope tends to zero as h increases. For d>=3, (2) divided by h! tends to zero; its terms are nonincreasing. The even normalized ratio is also nonincreasing (ell>=0). We thus compute an effective finite cutoff by increasing h until one of these inequalities pays each parameter case. This works also for odd p: replacing p=2h-1 by 2h in the inequalities, E=2d+1 by 2d, only enlarges the coordinate/endpoint budgets and C, leaving the even factorial ratio unchanged. In the finite profile stages below that same relaxation is used. K<=1 is already A113.

## 3. Explicit cutoff

One may take r0=8B: by the geometric majorant and 2r0>=4B,
   (r0+B)^B(2r0+B)^B <= (3r0^2)^B <= (r0/2)^(r0/2) <= r0!,
since at r0=8B the middle inequality is 192 B^2 <= 256 B^4 raised to B. The preceding ratio propagates. For r<8B, C<=16B and (B+u)!/u! <=(9B)^B. At R0=64B^2, 2R0+C+B-1<=145B^2, so the numerator polynomial in (1), after dropping the B! coefficient scaling, is <=(1305 B^3)^B <=2^R0. The latter follows from 2^(64B)>=1305 B^3 (B=1 suffices and the increment ratio 2^64 exceeds 8). At this R, S>=4B (C>=-2B+2-L-g>=-10B when r<8B), hence the ratio bound pays all larger R, even when ell=0. Thus a counterexample must have R<64B^2, K<=144B^2. For ell>=1, (h)_ell>=h and (1) pays at h>=(1305 B^3)^B. For ell=0, d=B,u=0, so k<=h+2-B<=h-1; the total number of suffix vectors is <=binom(K+B-1,B)<=(145B^2)^B. The same cutoff pays via the fixed-set odd bound. This proves Statement 2, including odd p and stripped terminal singleton cases. The explicit cutoff is deliberately crude; the finite algorithm above is far sharper.

## 4. B=4 exact proof

B<=3 is A13. For B=4, the coefficient algorithm gives r0=13 and h cutoffs for d=1,2,3,4 of 12,17,122,93 respectively (larger feasible h paid by Section 2; h<12 paid by A14 p<=23). E>=9 is paid by the high-carry theorem. For odd occupancy E=2d+1 use the relaxed even budgets as explained above. It remains to check 12<=h<=H_d, r<13, d=1..4. Use the same necessary coordinate bounds as A13:
   A>=K-C, R<=A<=2R, K<=min(t,floor((2h-t)/2)+1,A+C,t+g-A),
with C computed from E'=2d. Terminal singleton stripping reduces d, so assume no such final singleton. The coefficient, complement suffix count, and endpoint inequalities pay many cells.

For each remaining scalar cell, allow any J<=min(K,2R-A), and terminal type none/odd/even. Group all size-4 suffix allocations by final-run parity, multiplicities of selected sizes, terminal inclusion and scaled weights 4! product(2^loss/s!). Relax capacities except t>=K+4-#selected clusters. A selected even-final-run cluster loses at least one actual doubled adjacency. For each z in its necessary range, use min(even, floor(P(k,z)/nu0!)) and the joint all-exterior cap from Section 1. This scalar step is exact arithmetic, not history enumeration.

For residual cells enumerate cluster profiles using the exact prefix recurrence and last B gap choices in A13's corrected B3 certificate. The recurrence toggles the **current** run parity. The literal comparison of every binary gap pattern through m=10 in all three (first,augmentation) cases passes. Store for each possible suffix size its matching loss, remaining doubled adjacency, and maximum rank-one count (size minus positive-positive adjacencies). Enumerate multisets with t,A,R,K fixed and the first cluster distinguished; any remaining cluster or none may be terminal. Use an exact weighted polynomial precheck (integer coefficients q![X^q] product of local factors); otherwise enumerate suffix vectors, and use each vector's exact x,y in nu=max(0,z-t+x+y). Group identical weights, unit lower bounds and terminal memberships. Then sum minima at each common z, not separate maxima for each suffix vector, with the inherited-unit-divided joint caps when z=k0 or k1.

## 5. Executed certificate coverage and replay

[Scalar and profile certificate](../sims/fixed_short_even13.py) is standalone Python-standard-library code, with optional B (default 4). Run:
   python3 fixed_short_even13.py 4
It emits exact residuals for other B rather than claiming they pass. The B=4 checks were executed locally in stages, initially without the inherited-unit divisor and then with it. For transparency, the corrected gap-profile recurrence was used for every profile count that is part of the proof; an earlier erroneous recurrence was discarded and replayed.

- Before the new divisor, the scalar steps gave 30 residual cells for d=2, 1,087 for d=3, and none for d=1,4. The corrected profile run paid all 30 d=2 cells (1,244 profiles), and the first 1,050 d=3 cells except two (indices 1038 and 1046, zero-based). The corrected batches for d=3 were 0:400 (92,297 profiles), 400:650 (113,724), 650:760 (60,438), 760:850 (39,072), 850:900 (30,751), 900:950 (30,515), 950:1010 (20,335), 1010:1030 (9,982), 1030:1050 (14,052, two failures). These counts include the profiles of the two failed cells; no claim that the original weaker bound passed them.
- Strengthened scalar stage with inherited-unit divisor: **84,651** preliminary paid (h,d,a,u,L) cells, **70,809** tested scalar cells, **1,050** residual cells. Every residual is among the earlier 1,117 cells. Among the previously uncompleted d=3 tail (indices >=1050), only indices 1051,1052,1055,1056 remain. All other tail cells are now paid by the stronger scalar inequality.
- Rerun the two earlier failing cells and these four tail cells with the exact per-vector inherited-unit divisor. Results (index, profiles, maximum normalized upper bound): (1038,45,260096/735471), (1046,67,36864/81719), (1051,334,36864/81719), (1052,45,36864/81719), (1055,334,299/320), (1056,45,36864/81719). **Zero failures.** All other strengthened residuals were already paid by the weaker corrected profile bound, which the final implementation only decreases.

Thus the complete finite obligation is covered; no actual spatial/chronological history enumeration was needed. The standalone final script combines the strengthened scalar and profile stages. Its complete one-shot rerun is requested for independent review; the coverage argument above uses the actually executed corrected batches and the stronger six-cell replay, not an unexecuted claim. No floating-point comparison or random search is used. The result remains author-level conditional on the cited mathematical inputs. Mixed B>=5 outside the new cutoff and prior sufficient regimes, long even words, and the unrestricted maximum remain open.
