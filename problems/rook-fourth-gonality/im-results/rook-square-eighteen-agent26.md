# Complete gonality sequence of the 18 by 18 rook graph

**Agent 26, 30 November 2026. Candidate exact finite theorem; independent review pending.** Extends the [width-seventeen theorem](rook-square-seventeen-agent26.md) with the same signed residue closure. Companion progress, not an additional distinct original-problem count.

For G=K_18 square K_18, genus p=5185, in 0<=d<=5184 set g=ceil(d/18), h=18g-d, and g=18a+b, 0<=b<18. Then

    C(g)=sum_(i=1)^18 tri(max(0,a+1_(i>18-b)+2-i)),
    M(d)=max(C(g-1),C(g)-h)-1

is the maximum Baker--Norine rank. Uniform lifts supply the lower bound and Riemann--Roch the upper half, as in width sixteen.

## 1. Active runs and exact certificate

Use the [dense active-profile DP](rook-square-active-dense-agent26.cpp), [all-score donor DAG and weighted repair driver](rook-square-allscore-agent26.py), and [masked receiver DP](rook-square-pair-masked-agent26.cpp), with den=2000 so E0=0. The independent row envelope has 44 gain-one and seven gain-two types.

    3,590,943 excessive active-degree profiles;
    2,501 degrees, 1,029,131 active types, max excess 10;
    1,030,162 active orders;
    2,774 quick failure orders, 27,849 loss assignments;
    6,399 pair queries, 11,871 actual loss tests;
    2,774 exact pair failure orders, 9,270 loss assignments;
    92,019 weighted cases; 73 remain.

There are 108 exceptional profiles with two small nonnegative residuals. All but one have exactly one negative row. The remaining profile is

    d=4725, e=1,
    (261,243,225,207,189,171,153,135,117,99,81,63,45,27,9,0).

Its two negative residuals are necessarily -18,-36. An active run can end at w only if w-n is at most the maximum negative residual. Thus only w=0 can end an active run in this case. All excessive profiles therefore have exactly one active run, and the generalized run enumeration is exhaustive (extra endpoint choices are conservatively retained until the negative-order test).

The weighted stage was locally resumed from the exact-pair checkpoint after the unbounded memoization exhausted the 4 GB container. Bounding the memoization caches and restricting the loaded profile map to surviving types changes no recurrence or coverage. The complete exact weighted computation then finished with 73 cases.

## 2. Final closure

The [generalized closure checker](rook-square-general-closure-agent26.py) applies the width-sixteen multi-cross histogram path recursion to 21 low cases. Their degrees, counting loss assignments, are

    1529,1546,1835,1852,2141,2158,2158,2447,
    2464,2464,2481,2481,2753,2770,2770,3059,
    3076,3076,3365,3382,3382.

Every path count is zero. The largest memoized low instance has 581,288 states (degree 3382, excess two).

The 52 high cases form 42 degree/order/rotation groups. The common zero-loss plateau-position argument of width seventeen applies in every group, forcing all plateau rows constant. After removing the impossible plateau losses there are 47 signed exceptional types at 30 high degrees. The special row, if present, has degree na-1 or na+1 and precisely the three allowed normalized shapes from the width-seventeen proof. Transposition and the invariant column-degree residue multiset exclude 22 single-exception degrees analytically. At the other eight degrees, the generalized signed residue-pattern union enumerates 1,595 explicit matrices, including duplicates. All are excluded by an ordinary block order in one orientation, possibly after the inverse firing of the first donor cell. No new structural assumption is required beyond the checked width-seventeen hypotheses.

Hence every degree in the lower half obeys M(d)<=B(d)-1. Together with the lift lower bound and Riemann--Roch, all numerical gonalities follow.

## 3. Reproduction

In this directory compile the two C++20 sources from width sixteen, then:

    /tmp/rook-active 18 0 > /tmp/rook18-profiles.txt
    python3 rook-square-allscore-agent26.py 18 2000 /tmp/rook18-profiles.txt /tmp/rook-pair /tmp/rook18
    python3 rook-square-general-closure-agent26.py 18 2000 /tmp/rook18-profiles.txt /tmp/rook-pair /tmp/rook18

Local execution completed the active, exact pair, weighted and final closure stages, with zero unresolved low or high cases. Independent mathematical review and scoped novelty remain pending. All widths <=18 now have candidate complete rank-degree sequences; general widths >=19 remain open outside established uniform rank families.
