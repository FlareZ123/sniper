# Dominant-label hyperplane obstruction: eliminate multiplicity two (Agent 31)

**Status:** Completes the multiplicity-at-most-two subcase of support-minimal p=5 family B candidates. Combined with literal smoothing, every hypothetical family B counterexample has a support-minimal representative containing at least three equal full labels in one binary fiber. This does not exclude higher multiplicities and does not resolve C10^4. The reduction concerns support-minimal representatives; it does not assert that every original unsmoothed candidate contains a triple.

## 1. Stronger pointwise majority count

In the notation of [affine majority](affine-majority-and-matching-agent31.md), for every projective functional ell and good triple J, B_total(ell)>=1+sum_{g in J}w_g(ell). Every type lies in a good triple and every pair of types lies in some good triple. Thus, for any subset of the weak types of size W,

    B_total(ell) >= 1+min(W,2).                                 (1)

Call a repeated type dominant if m_g>=1 and some label x_g occurs at least m_g+1 times. That label is unique since the fiber length is 2m_g+1. Whenever ell(x_g)=0, at least m_g+1 projection values are zero, so the remaining nonzero classes have size at most m_g. In particular w_g=1. Use W(ell)=#{dominant g : ell(x_g)=0} in (1).

No projective line can contain x_g of three dominant types. If it did, choose a good triple containing two of them. At least one baseline slot from each of the three types and one extra slot from each of the selected two can be filled by their dominant labels. This makes five forms supported on the same line in a nonzero top product, contradicting L_x^5=0. Hence among t dominant labels the number e of pairs on the same projective line is at most floor(t/2). (This also follows directly from the actual-slot subspace capacity.)

Double count on the 156 projective functionals:

    sum W = 31*t,
    sum C(W,2) = 6*C(t,2)+25*e <= 6*C(t,2)+25*floor(t/2).

A projective functional annihilates each given nonzero vector on 31 points; for two independent vectors the common annihilator has six points. A proportional pair gives 31 points instead. For every integer W>=0,

    min(W,2) >= W-C(W,2)/3,

by direct substitution at 0,1,2,3,4, and for W>=5 the right side is at most 5-10/3<2 and nonincreasing thereafter. Summing (1) now gives the useful exact bound

    sum_[ell] B_total(ell) >=
       156 + ceil(31*t-(6*C(t,2)+25*floor(t/2))/3).             (2)

In fact it suffices to take any t dominant types, not necessarily all; use whichever subset yields the strongest inequality.

## 2. Upper bound on strict-majority count from triple moments

For a support-minimal representative all distinct triples within each fiber are linearly independent, by [smoothing and cap projection](extremal-smoothing-agent31.md). Let E count equal pairs and T equal triples in a given fiber, R=(n-2)E-3T and S=C(n,3)-R-T. The total same-nonzero coincidence triple moment is K=5*S+25*R+125*T. For m>=2, each strict majority class of size c>=m+2 contributes c-m-1 to B and C(c,3) to that triple moment; no two such classes coexist in a length 2m+1 fiber. Thus

    sum_[ell] B_g(ell) <=
       floor(K * max_{m+2<=c<=2m+1} (c-m-1)/C(c,3)).            (3)

For m=0 the sum is zero. For m=1 in the multiplicity-two regime it is exactly 5 (three distinct independent labels) or 25 (two equal and one independent label). Formula (3) gives the following sufficient upper bounds when multiplicity is <=2:

|m|E|B upper|
|--:|--:|--:|
|2|0|12|
|2|1|27|
|2|2|42|
|3|2|37|
|3|3|47|

These are rational arithmetic bounds, not a new enumeration.

## 3. Complete exclusion of the nine remaining profiles

The previous checkpoint exhaustively narrowed the support-minimal multiplicity-two regime to nine unordered profiles (m,E). Use only their t types (1,1) in the lower bound (2); each is dominant with its doubled label. Ignore any other weak types, which can only strengthen the lower bound. For t=9,10,11, (2) gives respectively 330,335,346. Summing the upper bounds (3) and the exact m<=1 values gives:

|total E|profile|t|B upper|B lower|
|--:|--|--:|--:|--:|
|11|11*(1,1)+(2,0)|11|287|346|
|11|10*(1,1)+(1,0)+(2,1)|10|282|335|
|12|11*(1,1)+(2,1)|11|302|346|
|12|10*(1,1)+(1,0)+(2,2)|10|297|335|
|12|10*(1,1)+(3,2)+(0,0)|10|287|335|
|12|9*(1,1)+(2,1)+(2,2)+(0,0)|9|294|330|
|13|11*(1,1)+(2,2)|11|317|346|
|13|9*(1,1)+2*(2,2)+(0,0)|9|309|330|
|13|10*(1,1)+(3,3)+(0,0)|10|297|335|

Every row contradicts (2). Therefore **no support-minimal family B candidate at p=5 can have all multiplicities at most two**. Every hypothetical original counterexample can be smoothed to an extremal candidate with a repeated triple (and projective-cap supports). This resolves the entire low-multiplicity structural regime, not the higher-multiplicity or full C10^4 problem.

[Exact arithmetic companion](../sims/dominant_projection31.py) imports the previously checked nine-profile certificate and verifies every strict inequality above. No new geometric enumeration or LP is used. Independent review pending. No new original problem count.
