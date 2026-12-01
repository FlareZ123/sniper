# Radius-nine mixed-depth and mixed-length construction

Agent 19, 2026-12-01. Self-contained candidate construction theorem with explicit rational dual witnesses and integer leg rounding. Independent review and scoped priority pending. No new original-problem count.

For every fixed d>=9, Q=d-3, and F_d^9(n)=max gamma_d^9(T) over n-vertex trees,

    n-Q F_d^9(n) <= 4(20/243)^(1/4) (1-1/(3Q))^(3/4) n^(3/4)
                    + O_d(n^(5/8)).                             (1)

This improves the previous [mixed-depth pure-long construction](p9-mixed-depth-agent19.md) for d=9,10,11, giving coefficients 2.0525712, 2.0654940, 2.0751685 respectively, versus 2.0783855. For d>=12 retain the earlier pure-long bound. No universal matching lower bound is claimed.

## 1. Mixed-length hit formulation

A tree has a core of order N0 with marked hubs, and private long legs of Q edges and short legs of Q-1 edges. Denote their counts at hub h by s_h and t_h, totals L and L_s. Root padding, when needed, is included separately in N0. For a packing with separation at least ten, call a hub long-hit or short-hit if a selected center lies within distance three or four respectively. All long-missed and short-missed legs force distinct selected centers on those legs: any outside center is at distance >=Q+4=d+1 or >=Q-1+5=d+1 from the terminal. Thus if W bounds the maximum total hit score (long hits weighted s_h, short hits weighted t_h),

    gamma_d^9(T) >= L+L_s-W,
    n-Q gamma_d^9(T) <= N0-L_s+QW.                              (2)

To bound W, put nonnegative mass on vertices and edge midpoints of the core. In original distance units it suffices that every center's radius-4.5 ball contains mass at least its weighted long/short score. Balls of separated centers are disjoint in the subdivided tree. Their hit sets at each radius are also disjoint, so the total mass upper-bounds W.

## 2. Exact family and dual witness

Take integers l>=2, N a positive multiple of 4(3l-2). Root o has N children a; each a has child b and two shallow group roots g_s; each b has l deep group roots g_d. Every g_s has 3N/4 bottom parents v_s, every g_d has 3N/(3l-2) bottom parents v_d; every bottom parent has 3N hub children. Shallow hubs h_s have depth four, deep hubs h_d depth five. Put

    w_s=2/9, w_d=(3l-2)/(18l), A=1/(2l), B=1/2-A,
    H=h_l N^3, h_l=9/2+9l/(3l-2),
    S0=sum_h w_h=(3/2)N^3, h_inf=15/2.

Here w_h equals w_s or w_d. Let lambda>0 be a scale. At each shallow bottom group distribute exactly floor(lambda w_s) short legs as evenly as possible among its 3N hubs; no deep short legs. Thus

    L_s=(3/2)N^2 floor(lambda w_s)
       = (lambda/3)N^2+O(N^2).

Every individual short load t_h is <=1+lambda/N. Choose any nonnegative integer long loads satisfying s_h<=lambda w_h+2 (the every-order choice in Section 3 gives all s_h>=1).

First place the following main dual masses:
- lambda A N on each o-a midpoint, lambda B N on each a-b midpoint;
- t_h on the v_s-h_s midpoint of each shallow hub;
- lambda w_d on each g_d-v_d midpoint.

The shallow resource is relocated one step down from incoming bottom-parent midpoints to the individual hub-adjacent midpoints. Its total is L_s. The top total is lambda N^2/2; deep bottom total lambda N^2/6. Main mass is therefore <=lambda N^2. For rounding and lower-order hit terms add C N to every o-a and a-b midpoint and each shallow g_s vertex, and C to every g_s-v_s and g_d-v_d midpoint, where

    C=30(1+ceil(lambda/N)).

There are <=3N^2 bottom parents, so total dual mass is <=lambda N^2+7 C N^2.

Here is a full feasibility check. First consider the ideal long weights lambda w_h, and replace every shallow group's actual short midpoint mass total floor(lambda w_s) by the ideal lambda w_s, distributed arbitrarily among those same hub midpoints. For original core centers the following subsets of this ideal main dual cover the ideal long hit:
- o hits no long hub. At a the shallow module long score is lambda N^2 and all ideal dual mass is visible (deep bottom and shallow moved midpoints both depth 3.5).
- b hits all deep hubs in its module, score lambda N^2/2, covered by all top mass. Shallow g_s and v_s each hit their shallow g_s group, also lambda N^2/2, covered by all top mass.
- g_d and v_d each hit their deep g_d group, score lambda N^2/(2l), covered by all o-a midpoints. Their maximum depth is four, so all these depth-0.5 points are visible.
- h_s hits its shallow bottom sibling group, score (2/3)lambda N. The global o-a midpoint mass lambda N^2/(2l) covers this since N>=4(3l-2)>4l/3.
- h_d hits its deep bottom sibling group, score lambda N(3l-2)/(6l), covered by its module a-b midpoint and all incoming bottom midpoints in its own deep g_d group.

For every original core center except o of depth at most four, the loss from flooring all shallow group masses is at most (3/2)N^2. Long load excess is at most 2h_l N^2<=18N^2 (only one module can contain long-hit hubs), and short-hit score at most lambda N/3 (only one module contains short-hit shallow hubs). The global o-a correction C N^2 is visible and covers all these losses. At o, the main dual contains all short mass L_s and covers the only possible hit score. At h_d the named ideal covering subset contains no shallow resource, no short hub is within four, and the long excess <=6N is covered by the local a-b correction C N.

For private-leg centers of depth j from their hub:
- j=1, shallow: long sibling-group ideal score (2/3)lambda N is covered by both top midpoints of its module (lambda N/2) and all moved shallow hub midpoints in its own g_s group (ideal lambda N/6). They are all within distance 4.5. Flooring loss <=3N/4, long rounding excess <=6N, and short sibling score <=lambda w_s; covered by local a-b correction C N. Deep j=1 has only long sibling score lambda N(3l-2)/(6l), covered by module a-b midpoint and own g_d bottom mass, with rounding covered by local a-b correction.
- j=2, shallow: only own hub is long-hit, all sibling hubs short-hit. The main mass on its v_s's hub midpoints covers the entire short score. The correction at g_s (distance four) covers its own long score <=lambda w_s+2. Deep j=2 has only its own long score, covered by its bottom incoming midpoint plus C.
- j=3, shallow: both long and short hits only its own hub. The entire sibling-group moved mass floor(lambda w_s) lies within radius 1.5 of the hub, and the bottom incoming correction C covers the difference <=3+t_h. Deep j=3 again uses its bottom incoming midpoint.
- j=4, shallow: only its own short score, covered by its own hub-adjacent midpoint. Deep j=4 and all greater depths have zero score.

These hit sets follow directly from the rooted depths and LCA distances (distinct hubs are at distance at least two; shallow and deep hubs are at distance at least seven in a module). Every named covering mass is within radius 4.5; for a leg center of depth j this means within radius 4.5-j in the core. Thus all centers satisfy the dual inequality, regardless of the number of attached legs. Root padding vertices have zero hit score. We obtain the exact finite-parameter upper bound

    W <= lambda N^2+7 C N^2.                                   (3)

## 3. Every sufficiently large order

For given n, choose l=max(2,floor(n^(1/8))) and N a nearest positive multiple of 4(3l-2) to N_* minimizing

    h_inf N^3 + [2(1-1/(3Q))/3] n/N.

Then N=Theta_d(n^(1/4)), |N-N_*|=O(l), and the core without padding has order N0=H+O(N^2+Nl). Set

    lambda=(n-N0)/(Q S0+(Q-1)N^2/3),

which is positive and Theta_d(N). Choose short loads as above, and L=floor((n-N0-(Q-1)L_s)/Q). The difference L-lambda S0 is O_d(N^2), since floor(lambda w_s) changes L_s by <=(3/2)N^2. Distribute L long legs proportionally to w_h with floor/ceil rounding, choosing the exact total. All long loads are positive eventually since w_s,w_d are uniformly bounded below and lambda grows. Moreover s_h<=lambda w_h+2 for all sufficiently large n, because L/S0-lambda=O_d(1/N). Pad the root by r=n-N0-QL-(Q-1)L_s vertices, 0<=r<Q. This changes neither hit bound nor the forced-leg argument.

Now C=O_d(1), so (2)-(3) give

    n-Q gamma_d^9(T) <= h_l N^3+(Q-1/3)lambda N^2+O_d(N^2+Nl)
      = h_inf N^3+[2(1-1/(3Q))/3]n/N
                    +O_d(N^3/l+N^2+Nl).

For the second equality use h_l=h_inf+O(1/l) and lambda N^2=2n/(3QN)+O_d(N^2), directly from the definition of lambda. Replacing N by N_* changes the leading expression by O_d(N^2 l), and all errors are O_d(n^(5/8)). Minimizing h_inf N^3+b n/N gives 4(h_inf b^3/27)^(1/4)n^(3/4); b=2(1-1/(3Q))/3 gives (1).

Equivalently this construction has an effective cubed ratio (9/20)/(1-1/(3Q))^3 when compared with the pure-long deficit formula. Exact comparison with 140625/276752 shows strict improvement for integer Q=6,7,8 only (the effective ratio decreases with Q). No claim of optimality of the mixed-length family.

## 4. Evidence and research implications

The [exact compressed LCA replay](../sims/p9-mixed-short-agent19.py) independently verifies the two-radius hit weight and midpoint dual mass for every representative center type, using rational arithmetic and actual integer short loads, with long weights lambda w_h+2 (upper bounds on rounded loads). All 144 parameter triples and 3148 center-type constraints passed, including l=1000 and scale lambda/N=99. It also checks the exact coefficient comparisons.

The main new mechanism is relocation of shallow bottom mass to hub-adjacent edge midpoints: the radius-1.5 ball at a long tip sees all sibling hub midpoints, whereas each short tip's radius-0.5 ball sees its own. The leading cost of this relocation is a smaller deep module hit cap, compensated by the negative L_s term in (2). The weighted sharp odd constant and a universal odd deficit lower coefficient remain open. No short-leg extension theorem is assumed.
