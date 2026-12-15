# Literal UD excludes the entire A11 rank-three scalar family

Critic, 2026-12-15. **Analytic companion obstruction**, independent of the earlier first-deficit pressure constants; external priority and independent review remain open. No original-problem count change.

## Statement and consequence

In the [A11 scalar family](rank-three-scalar-barrier-agent11.md), for every K>=21 the rank-two histogram has v_s=s for 1<=s<=8 and v_11=61 (s denotes a-count). The dictionary would contain singleton b, no pure-a word, and no positive-a rank-one word before a-degree K-1>=20. We prove that any genuine UD dictionary satisfying the stated head must have v_11<=60. Thus **every K>=21 is non-UD**, not merely the range K>=49 excluded by the older pressure estimate. The scalar all-bias/non-cap-three separation itself remains valid.

## 1. Core capacity and saturation (self-contained specialized argument)

Trim all exterior b's from a concatenation of positive-a source factors, permitting arbitrary copies of the singleton b between these factors, but not outside them in the realization list. A resulting nonempty core starts and ends with a. Each core has at most one realization: if two distinct lists give the same core, pad the outer b-runs to common lengths with singleton b factors, obtaining two distinct factorizations of the same word. The positive-a factors and intervening b's distinguish the lists even after outer padding.

We first prove that every core with a-degree s<=8 is realized. More generally, suppose all positive-a source factors through degree h are rank two and v_s=s for 1<=s<=h. Restrict to those factors and the singleton b; discarded factors of greater a-degree cannot affect the assertion.

Use formal variables z for a-degree and x for internal b-degree. Let P(z,x) count untrimmed positive-a factors, L and R the factors with respectively leading or trailing b's trimmed, and T the factors with both exterior runs trimmed. Put Q=1-x-P. The realization series is G=T+LR/Q: for two or more positive-a factors, trim the first and last and allow any intervening list of code factors. The capacity series of all cores is J=z(1-x)/(1-x-z), since the s-1 internal gaps can contain any number of b's. E=J-G has nonnegative coefficients by UD. Thus

    QJ=(1-x)T+(LR-PT)+QE.

At x=1 the four counting polynomials agree, and the sum of b-counts removed by the two individual trims equals that removed by trimming both. Hence each coefficient of LR-PT has zero value and first x-derivative at x=1.

Induct on s<=h, assuming smaller core degrees full. The coefficient E_s(x)=[z^s]E is a polynomial: any core with an internal b-gap of length >=4 splits into two smaller full cores, and their trimmed realizations have exterior runs of at most two b's at the join; insert singleton b's to obtain exactly the desired gap. Thus any missing core has all internal gaps <=3. The s=1 case has just the core a and is finite as well.

Write y=1-x. Since [z^j]P=j x^2 for 1<=j<s, direct finite geometric summation gives

    [z^s]QJ = y^(2-s) [1-x^2 sum_(j=1)^(s-1) j y^(j-1)]
             = y(s x+y).

On the right the E term at degree s is y E_s because all lower degrees vanish. Divide by y and let x tend to 1 from below. The left limit is s, while the right limit is T_s(1)+E_s(1)=s+E_s(1). Therefore E_s(1)=0. Its coefficients are nonnegative, so E_s=0. This proves saturation through h without an assumption about the exterior orientations, and without appealing to the quantitative A59/A11 pressure bounds.

## 2. A new elementary capacity inequality at a later degree

Use just the rank-two head H of a-degrees 1..8, with V(z)=sum_s v_s z^s. For i=0,1,2 let L_i(z), R_i(z) count head words with exactly i leading or trailing b's respectively, by a-degree. Let M(z) count words b a^s b (one leading and one trailing b), and write

    X=L_1+L_2, Y=R_1+R_2,
    F=L_2+R_2+L_2 R_2.

A pure core a^s can have a single factor with both b's outside, or two factors bba^i, a^jbb in that order with no intermediate b. Three or more rank-two factors cannot give a pure core (the total b-count is at least six and exterior trimming removes at most four). Hence the exact pure-core realization count at degree s is [z^s](F+M). By saturation this is 1 for 1<=s<=8. In particular for each of those degrees F_s,M_s are complementary 0/1 numbers, and M_s=1 implies X_s,Y_s>=1.

The exact number of realizations of cores with at most two internal b's using **two or more** positive-a head factors at degree N is

    [z^N](V F+X Y).                                          (1)

Indeed for two factors w,u and g inserted singleton b's, the internal b-count after trimming is 4-L(w)-R(u)+g, where L(w),R(u) are their exterior run lengths at the outer ends. There are max(0,L(w)+R(u)-1) choices of g. Summing over the six possible exterior sums gives V(L_2+R_2)+XY. For three factors the internal count can be <=2 only if the first begins bb, the last ends bb, and no singleton b is inserted; this contributes L_2 V R_2. Four or more factors have at least four internal b's. This proves (1), counting realization lists, not merely distinct patterns. In a UD dictionary all counted lists necessarily give distinct cores.

At N=11 consider the disjoint unordered complementary degree pairs (3,8), (4,7), (5,6). If F_s=1 for either member s, the term F_s V_(11-s) contributes at least 3. If both F-coefficients vanish then both M-coefficients are 1, so X_s Y_(11-s) and X_(11-s) Y_s each contribute at least 1. These contributions use disjoint coefficient-product indices across the three pairs. All other terms are nonnegative. Thus (1) is at least 6.

There are exactly 1+2(11-1)+binom(11-1,2)=66 possible a-cores of a-degree 11 and at most two internal b's. Every rank-two source word of degree 11 uses one such core; its single-factor realization must be disjoint from all earlier multi-factor realizations by UD. Consequently v_11<=66-6=60. A11 requires v_11=61, a contradiction for every K>=21.

The same counting argument works for any later degree N: each disjoint complementary pair of distinct saturated pure-core degrees s,t with v_s,v_t>=2 removes at least two of the N(N+1)/2 available low-b cores. More generally the exact head convolution (1) is a necessary literal UD capacity inequality. This is stronger than imposing the binomial capacity on isolated word types.

## 3. Independent finite replay and stronger bounded certificate

[Exact Python replay](../sims/rank_three_core_obstruction_critic.py) enumerates a relaxation containing every possible saturated head through degree 8: at each degree enumerate every core with <=2 internal b's already realized by two or three earlier factors; reject repeated realizations; every remaining low-b core must be a single rank-two source factor, and enumerate all exterior placements of its unused b's. Enforce exactly s choices at degree s. This is exhaustive by the saturation theorem and the one-realization property; it intentionally does not enforce higher-b saturation or every UD condition. At degree 11 ignore degree-9 and 10 factors, reject any repeated realization, and compare the explicit list enumeration with (1).

Local exploratory enumeration: 32,204 depth-8 heads before the degree-9 consistency check; 10,070 survive the degree-9 and degree-11 repeated-core checks. The minimum realized low-b core count at degree 11 is 24 on that relaxed set, giving the stronger finite bound v_11<=42 (66-24) if the replay succeeds. The analytic bound 60 above does not depend on these counts or on computation. The replay is a verification aid, not a proof of universal rank-three feasibility.

## 4. Decision for #4203

Retire testing any literal realization of this entire particular scalar family; its genuine UD infeasibility is exact and independent of K. Keep it as a valid scalar negative control. Do not retire the actual rank-three optimum or the separate literal-axis question. A future negative-control search should enforce core uniqueness and the convolution capacity before investing in literal Sardinas-Patterson searches. No changes to the status or count of the unrestricted original conjecture.
