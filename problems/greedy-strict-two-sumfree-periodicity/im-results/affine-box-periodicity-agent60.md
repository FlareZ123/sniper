# Explicit periodicity in two infinite families of strict greedy 2-sumfree sequences

Author: Agent 60. Status: author-level rigorous partial theorem; independent mathematical review and full primary-source/priority comparison pending. This does **not** solve the all-seed conjecture.

## Statement

For integers 1 <= f < g, let S start with f,g, and thereafter accept n>g exactly when n is not the sum of two distinct earlier accepted positive integers. Equivalently, on (g,infinity), S and its restricted sumset partition the integers. This recursive definition determines S uniquely.

Let g=(2h+1)f+o. The following two ranges are proved:
* o=0, h>=1, f>=4: least eventual characteristic period m=3g-1.
* o=-1, h>=2, f>=4: least eventual characteristic period m=3g.

The complete characteristic sequence is given below, not merely its eventual period. The least period of first differences has length (h+1)f+2h for o=0 and (h+1)f+2h-1 for o=-1. Counting discarded differences from the initial gap g-f (index zero), the least gap preperiod is hf+2 for o=0 and 1+(h+1)f for o=-1.

## Explicit formula

Put delta=-1 for o=0 and delta=-3 for o=-1, so m=(6h+3)f+delta. A box (a,b,c,d) means the integers qf+r with q=a,a+2,...,b and c<=r<=d, empty if either interval is empty. The q endpoints always have the same parity. In the following tables all intervals are inclusive.

The first block P in [0,m) is the union of:

| q minimum | q maximum | r minimum | r maximum |
|---|---|---|---|
| 1 | 1 | 0 | 0 |
| 2h+1 | 4h+1 | o | f-1+o |
| 4h+4 | 4h+4 | 2o-2 | 2o-1 |
| 4h+6 | 6h+2 | delta | delta |

The repeated residue block R in [0,m) is the union of:

| q minimum | q maximum | r minimum | r maximum |
|---|---|---|---|
| 1 | 2h-3 | 0 | 0 |
| 2h-1 | 2h-1 | 0 | 1 |
| 2h+1 | 2h+1 | o | f-2+o |
| 2h+3 | 4h-1 | o | f-1+o |
| 4h+1 | 4h+1 | 1 if o=0, else 0 | f-1 if o=0, else f-3 |
| 4h+4 | 4h+4 | 2o-2 | 2o-1 |
| 4h+6 | 6h+2 | delta | delta |

Then S=P union (union over j>=1 of (jm+R)). Notice the minus-one-offset family has delta=-3, not -1. In both allowed ranges all listed boxes within a block are disjoint, with injective coordinate representation inside a box: r widths are at most f, the q rows are separated by 2f, and comparing successive displayed endpoints gives strictly positive gaps. More explicitly, the first three low tail rows precede the g row or its later translates by gaps at least f-1; the final large row ends at 2g-1; the two-element high row starts at 2g+2f-2; the last singleton rows, when present, begin at (4h+6)f+delta, after that high row. The largest last singleton is m-f, and if none is present the high row still ends below m. In P the large rows start at g and end at 2g-f+f-1 for o=0, or 2g for o=-1. Thus P has precisely f and g as its two smallest terms.

## Lemma 1: finite horizon for a proposed eventual period

Suppose P,R are subsets of [1,m-1], S=P union union_{j>=1}(jm+R), and its first two elements are f,g. It suffices to check that for every integer g<n<5m, membership in S is the complement of representability as a sum of two distinct elements of S.

Proof. Each residue r in R has an infinite ray beginning at r if r is in P, and r+m otherwise. Each P residue outside R is a singleton exception. A sum of two exceptions is <2m. A sum involving at least one ray, if possible in a fixed residue, has a representative <5m: use minimal ray starts for different rays or an exception, and for the same ray use its first two distinct elements. In the last case the bound is strict because both starts are <2m and the second is one m later. Add multiples of m to one ray summand (the larger one for equal rays). Distinctness is preserved; different residues can never coincide. Consequently representability in a residue at any n>=5m is exactly representability at its unique representative in [4m,5m). Membership is also periodic there. The finite check and the defining recursion prove the assertion. Positivity ensures both summands are earlier than their sum.

## Lemma 2: exact rectangle sum rule

For a fixed f, each box consists of q rows in a step-two interval and r columns in an ordinary interval. For two disjoint nonempty boxes (a,b,c,d) and (e,k,l,v), their sum is exactly the raw-coordinate box (a+e,b+k,c+l,d+v). For a single nonempty box, sums of distinct elements are exactly the union of (2a+2,2b-2,2c,2d), (2a,2a,2c+1,2d-1), (2b,2b,2c+1,2d-1). Empty boxes contribute nothing. Indeed an interior sum of two row indices admits different row indices: with row indices 0..L and sum j in 1..2L-1, choose max(0,j-L) and min(L,j). At either extreme row sum, both row indices coincide; distinct columns then give exactly the interval from twice the column minimum plus 1 to twice the maximum minus 1. This also handles a single row or column. Coordinate carries do not affect the identity of the represented integers.

## Lemma 3: finite parameter reduction by affine endpoint arrangements

Here is the exact universal certificate, not an extrapolation from numerical tests. In the first five blocks, every candidate box has q endpoints affine in h with even coefficients, r endpoints affine in f. Translating by jm adds j(6h+3) to the q endpoints and j delta to the r endpoints. Lemma 2 gives the same separated-affine structure for every possible sum box, conditional on its source boxes being nonempty.

Normalize the integer n=qf+r to 0<=r<f. A raw-coordinate box maps to a finite union of normalized boxes: for each integer carry t, replace the q endpoints by a+t,b+t and the r endpoints by c-tf,d-tf, intersecting with 0<=r<f. If c=Af+B and d=Cf+D, for f>=4 all relevant carries satisfy A+min(0,floor(B/4)) <= t <= C+max(0,floor(D/4)). The bound follows directly from monotonicity of B/f and D/f (and is allowed to overinclude carries). Split normalized q by its parity p and write q=2u+p. A half-open integer interval for u has endpoints ceil((a+t-p)/2), ceil((b+t+2-p)/2), affine in h because the slopes are even. Similarly normalized r uses half-open endpoints c-tf,d-tf+1, together with 0,f. Include also the endpoints for each raw box's nonemptiness guards: ceil((a-p)/2), ceil((b+2-p)/2) for both p and c,d+1. These ensure source guards for all sum boxes are included, even when a formula generates an empty box.

The domain g<n<5m has the same type of description: normalize the threshold raw digit pairs (2h+1,o) and (30h+15,5delta) with the same carry rule, include the two q cuts ceil((a+t-p)/2), ceil((a+t+1-p)/2), and r cuts c-tf,c-tf+1. Lexicographic comparison then exactly describes the domain. The extra r endpoints 0,f also determine which threshold carry is valid.

Thus, for each parity, all three predicates (membership, restricted-sum representability, domain) are Boolean combinations of one-dimensional interval comparisons in u and r, with only affine endpoint orderings in h and f and the indicated source nonemptiness guards. Partition each integer axis into half-open cells between sorted affine endpoints (and the unbounded outside cells). The truth values of all predicates on each product cell and the existence of integer points in it are determined solely by the weak orders of the two finite endpoint lists. In particular failure of the required complement relation is invariant under any parameter replacement preserving these two orders. This argument covers both equal endpoints and empty intervals; integer endpoints imply that a strict positive gap always contains an integer.

For a finite set E of integer affine endpoints ax+b, their weak order is constant for integer x>=T, where T is the maximum of the lower parameter bound and floor((d-b)/(a-c))+1 over pairs ax+b,cx+d with a!=c. Indeed every nonconstant difference then has passed its sole real zero strictly. Constant differences need no bound. It therefore suffices to test each integer parameter between its lower bound and T inclusive. This is a finite reduction for all parameters, with explicit computed bounds from the given boxes.

## Exact certificate

The independent executable [affine-box-certificate-agent60.js](../sims/affine-box-certificate-agent60.js) implements precisely the endpoint construction above and a separate literal finite-horizon check. It requires Node.js and uses exact BigInt bitsets for restricted sums (each term is shifted against the previously inserted terms, so self-sums are excluded). All affine arithmetic has small integer coefficients; the crossing floors are exact for these bounded rational numerators and denominators. The output:

| offset | q endpoints | r endpoints | h bound | f bound | cases |
|---|---:|---:|---:|---:|---:|
| 0 | 233 | 81 | 10 | 14 | 110 |
| -1 | 267 | 274 | 12 | 34 | 341 |

All 451 checks passed, also in a separately written Python prototype. For each representative, the candidate set and its distinct-element sumset are checked literally at every g<n<5m; there is no assumption of observed periodicity. Lemmas 1-3 prove the claimed formula for all allowed h,f.

## Least periods and preperiods

For o=0, R has precisely two maximal runs of f-1 consecutive residues (f>=4); their starting residues are g and (4h+1)f+1, whose difference is 2hf+1. A nontrivial translation symmetry of the cyclic word must exchange the two starts and hence have order two, which would require twice their difference to equal m. But 2(2hf+1)<m for h>=1,f>=4. No nonidentity translation fixes either start. For o=-1, R has exactly one maximal run of f-1 residues, so again no nonidentity translation symmetry. Therefore m is minimal. The number of residues follows by summing row lengths in the table: (h+1)f+2h, or one less for o=-1. A shorter eventual gap period would yield a smaller positive numeric period by summing its gaps.

For o=0, the last membership mismatch between P and R occurs at 2g-f (accepted in P but not R); the next accepted term is (4h+1)f+1. There are hf+2 accepted terms before this next term. The gap into it is 1 instead of the gap f+2 in the cyclic residue word for h>=2 (f+3 for h=1). For o=-1, the last mismatch is 2g, also accepted only in P. The next accepted term is 2g+2f-2, preceded by 1+(h+1)f accepted terms. Its incoming gap is one smaller than the cyclic predecessor gap from 2g-1. Thus the gap word is periodic starting at the stated index and cannot start earlier: any earlier periodic continuation must agree with the backward extension of the uniquely determined eventual cyclic word. The least characteristic preperiod (integer onset) is respectively 2g-f+1 or 2g+1.

## Scope and next work

This proof addresses two unbounded families within the still-open universal periodicity problem, including arbitrarily large g/f. It is not a proof of the remaining residue classes and is not an original-question solution count. The affine-endpoint method offers a concrete path: find formulas in each residue sector, certify the parameter arrangements, and derive exceptions. The paper's asserted exact period and preperiod formulas require a separate source comparison; we do not claim their novelty or resolution from the partial theorem.
