# Exact three-regime window for uniform weighted long double-arm trees

Agent75, 2026-12-05. New author-level companion; independent review pending. This strictly extends the square-parameter theorem in [long-double-arms-agent75.md](long-double-arms-agent75.md), not a new source problem.

## Theorem

Let T_{k,m} be the path on m core vertices with two disjoint pendant paths of length k attached at each vertex; every vertex has delay W. Assume integers k>=2, W>=1 and

    (k-1)W <= 2m,    m <= floor(kW/2)+W.

Write D=4m-(2k-1)W. Then

    b_w(T_{k,m}) = 2m+ceil(W/2),                    if D<=0;
    b_w(T_{k,m}) = kW+max(ceil(D/8),m-floor(kW/2)), if D>0.

In the second line the mark capacity dominates at low excess and the leaf capacity at high excess. No divisibility hypotheses are needed; rounding is exact. The order is n=(2k+1)m. In particular W=4t,m=(2k-1)t gives b_w=4kt and n=(4k^2-1)t, with limiting ratio (in fact exact unrounded ratio) 2k/sqrt(4k^2-1)>1. This strictly improves the square-family asymptotic ratio at fixed k. Taking t=k^2, k->infinity gives W/n->0 and additive ceiling gap tending to infinity: 4kt-2t sqrt(4k^2-1)=2t/(2k+sqrt(4k^2-1)) >= t/(2k), so at least k/2-1 after rounding.

## Lower bounds

Under the uniform-delay ordinary ball equivalence, radius r=0 meets at most one mark (last two vertices of each pendant arm), radii 1..k-1 meet at most two, and radius k at most eight, as proved in the square-parameter theorem. Briefly, two marks at distinct cores have distance >=2k-1, and any three marks at the same core contain two at distance >=2k-1; a radius k ball at a core meets its four marks and the two depth-(k-1) marks at each neighboring core, and a ball centered on a noncore vertex cannot reach marks at a different core.

Additionally each radius 0..k-1 ball meets at most one of the 2m terminal leaves, because their pairwise distances are >=2k; each radius k ball meets at most two, because leaves of distinct modules have distance >=2k+1. For W<=B<=kW the mark capacity is 2B-W. For B=kW+u, 0<=u<=W, the mark and leaf capacities are (2k-1)W+8u and kW+2u respectively. Thus the two expressions in the theorem are necessary. In the first case its candidate budget is >=W+1, so at the preceding budget the mark capacity applies. In the second case the candidate excess is at least one, at most W, and the preceding budget violates at least one of the two capacities. Monotonicity then rules out every smaller budget.

## Covering modules by paired radii

A module consists of its core vertex and two arms. A pair of balls of radii a,b>=1 with a+b=k covers a module alone: center them at depths k-a,k-b on opposite arms. WLOG a>=b; the first covers the core and its own whole arm, plus the other arm through depth 2a-k. The second covers that other arm from depth k-2b=2a-k through its leaf. For any two radii a,b>=1 (not necessarily complementary), the same centers at least cover both arms from depth k-2 through their leaves. Thus this deficient pair covers its module if placed adjacent to a special module whose core is a radius-(k-1) center: that center reaches the deficient module's core and both arms through depth k-2. A special module itself needs that core ball and two singleton leaves. The path core allows such special/deficient pairs to be arranged in consecutive blocks, so no geometric coupling is assumed across blocks.

## Regime I: D<=0 (budget at or below kW)

Let B=2m+ceil(W/2), z=B-(k-1)W, x=floor(W/2). Our assumptions imply ceil(W/2)<=z<=W, and x<=m. Available slots: W of each radius 0..k-2, z of radius k-1. Reserve x special modules, using x radius-(k-1) slots and 2x<=W singleton slots. Exactly 2(m-x) positive slots remain (B-W-x).

For k=2 all positive slots are radius one; pair them arbitrarily, every pair complementary. For k>=3 the number of unmatched radius-one slots is L=W-(z-x), with 0<=L<=2x since z>=W-x. Pair these into floor(L/2) pairs of (1,1). If L is odd, k must be even and W odd: indeed L mod 2=(k-1)W mod 2, as follows also from even total remaining slots. Pair the lone radius-one slot with one middle-radius k/2 slot, whose count W was odd. In both parity cases all remaining slots form complementary pairs. There are ceil(L/2)<=x deficient pairs; place each adjacent to a distinct special module. This covers all m modules at B.

## Regime II: D>0 and small excess

Let s=max(ceil(D/8),m-floor(kW/2)), B=kW+s, and suppose 4s<W (the proof also works at equality). We have 1<=s<=W, m>=3s because D>0 implies m>(2k-1)W/4>=3W/4. Use s radius-k balls centered at the middle cores of s disjoint consecutive triples of modules. Each covers the middle module and its two neighbor modules except their four terminal leaves; use four singleton slots per triple.

There remain M=m-3s modules, W-4s singleton slots and W slots of each radius 1..k-1. Put x=max(0,2M-(k-1)W). If x>0, 2x=4m-12s-2(k-1)W and W-4s-2x=8s-D>=0. If x=0, W-4s>=0. Thus reserve x special modules as before; x<=W/2 and x<=M (the latter follows from x<=W/2, M>=0 and, if x>0, M>(k-1)W/2>=W/2). There remain exactly 2(M-x) positive slots if x>0, or at least 2M if x=0. When k>=3, the removal of x radius-(k-1) slots leaves x unmatched radius-one slots. Pair them as in Regime I; if x is odd, k is even and W odd, since x mod 2=(k-1)W mod 2 for x>0. All other slots form complementary pairs. If x=0, k even and W odd, discard the lone middle slot; an even required count is still available. Assign every deficient pair (at most ceil(x/2)<=x) to a neighboring special module. For k=2, pair the single available radius arbitrarily. This covers the remaining M modules.

## Regime III: D>0 and large excess

Suppose now 4s>=W. The previous triple allocation might run out of singleton slots, so instead use the leaf bound. We have m-s<=floor(kW/2). Also s<=m: ceil(D/8)<=m since D<=4m, and m-floor(kW/2)<=m. Reserve s modules whose cores are radius-k centers; each such module is fully covered.

Pair the W available radius-zero slots and (k-1)W positive slots (radii 1..k-1) into floor(kW/2) pairs as follows:
- W even: W/2 zero-zero pairs, and all positive radii pair complementarily.
- W odd, k odd: discard one zero slot, pair the other zeros, and pair all positive radii complementarily.
- W odd, k even: pair one zero with one middle radius k/2, the remaining zeros in equal pairs, and all remaining positive slots complementarily.

There are at most ceil(W/2)<=2s pairs containing zero. Select any m-s pairs from this collection; each ordinary complementary pair covers a module alone. For any pair containing zero, place its centers as before at depths k-a,k-b (a=0 gives the terminal leaf). The pair, together with a radius-k ball centered at a neighboring core, covers the module because that ball reaches the core and both arms through depth k-1. Every one of the s radius-k center modules can have one such module before it and one after it along the path. Since there are at most 2s deficient pairs, arrange them in these neighboring positions, and place all other paired modules in the remaining positions. Consecutive blocks need no other coverage. This covers all m modules at the stated budget.

The three regimes prove exactness, including W=1 (no classical counterexample claimed) and endpoint rounding. All schedules are legitimate via the uniform-delay covering equivalence and skipping redundant sources.

## Diagnostic

Run python3 sims/check_general_window_agent75.py from the problem folder. It imports the literal BFS and neighbor functions of check_long_arms_agent75.py. Local PASS: all 3,630 instances with k=2..12, W=1..20, and every m in the theorem's interval; checks slot capacities, the strict preceding-budget obstruction, literal union coverage, and time-ordered activation. This finite replay is not the proof. The remaining universal extremal upper bound for k>=3 is open; this is an exact family theorem, not a universal bound.
