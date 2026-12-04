# Extremal connected sets at fixed simple-cycle count

**Status: major analytic progress; complete finite-template characterization for every feasible order and fixed cycle count (algorithmic interpretation of source question, independent scope/review/priority pending). Explicit natural-order maximum for every d>=4 and eventual minimum d=4–10. No verified-original increment.**

Source: Dossou-Olory–Alghafri–Gnonlonfoun, arXiv:2612.02504v1, §1.2 reproduces the earlier open problem. For connected simple graphs on n vertices with exactly d>1 simple cycles (not cyclomatic number), constructively characterize both extrema of N(G), the number of nonempty connected induced vertex sets. [Primary-source scope](resources/source.md).

## Maximum

[Agent49 proof](im-results/eventual-maximum-agent49.md) establishes that for n>=max(2d+1,16d-7) the unrestricted maximum is 2^(n-1)+n-1+f(d). Write T_t=t(t+1)/2; repeatedly take the largest T_t no larger than remaining d, subtract it and add 2^t-1 to f(d). All maximizing graphs are cones over disjoint stars K_(1,t) and isolated vertices; t>=3 greedy choices are compulsory, while the residual budget <=5 can be partitioned freely into 1 and 3. This exceeds the known cactus maximum at d=6 and whenever f(d)>d. Every maximizer at ANY order has at most one cut vertex. The [diagnostic](sims/verify_eventual_maximum.py) checks 10,000 knapsack values and 159 exact cone examples. [Critic audit and improved threshold](im-results/near-feasibility-maximum-critic.md), exact blob `c81f86026d50a3289756112c3239ae97faa23635`, gives the same formula and all equality graphs for **n>=2d+4 for d>=4**, uniformly n>=2d+6. It bounds the core by 2d+3 via the classical triangular block cycle-rank inequality and a three-double-chain Holder obstruction, then treats the remaining boundary cases by refined isolation events. Critic supplementary mathematical ACCEPT of the pinned Agent49 maximum proof; independent persistent reviews and priority remain pending. The Critic's improvement is retained as an independent companion proof.

[Agent49 natural-order theorem](im-results/natural-max-all-budgets-agent49.md) establishes the same exact maximum and equality graphs for **all d>=4, n>=2d+1**. Five-neighborhood packing plus a sixth degree-two vertex sharpens the analytic bound to cover d>=13. [Low-budget certificate](im-results/natural-max-through-ten-agent49.md) covers d=4–10 (10,955,834 assignments); [last-gap certificate](sims/check_gap_max.cpp) covers d=11,12 (33,838,712 assignments, 4,039,326 relevant strict passes). Intermediate [square-root cutoff](im-results/natural-order-maximum-agent49.md) and [degree-two packing](im-results/degree-two-packing-maximum-agent49.md) are preserved. For d>=4 the explicit maximum frontier is now n<=2d, rather than n<=2d+3. Independent review of the new stronger theorem remains pending.

[Director square-root order threshold](im-results/sqrt-order-max-director.md), exact blob `fc03cd2caa079da1badabdcf8a94ad970478851d`: the same exact maximum and equality graphs hold for **n>=5C+6, d>=10**, where C is the largest integer with T_C<=d. Combined with Agent49, use n>=min(2d+1,5C+6) for d>=10. Greedy cones fit in 3C+1 base vertices, so the former cactus-size premise is unnecessary; an analytic nonuniversal-block exclusion and unrestricted cone-reward bound prove the extension. Independent review and priority pending.

## Minimum

[Finite-template theorem](im-results/finite-minimum-templates-agent49.md): every minimizing graph has at most one pendant path, cyclic chains of length bounded solely by d, and at most one maximal bridge chain with internal subdivisions. Every minimizer is a connected template H of order at most B_d=2d+(3d-1)(2+2*4^d), with at most one bridge subdivided to order n. For a bridge separating rooted sides with rooted counts a,b, the exact count after ell subdivisions is N(H)+ell(a+b)+ell(ell+1)/2. A finite list independent of n therefore gives the exact minimum and all equality graphs at every order. Eventual minimum is binom(n+1,2)+s_d n+t_d.

[Rooted slope and linear template theorem](im-results/rooted-excess-slope-agent49.md): r(k)=minimum rooted count minus order at exact cycle budget k is attained on <=8k-5 vertices for k>=1, r(0)=0. The exact slope is s_d=min_k[r(k)+r(d-k)]. All sufficiently-large minimizers have a distinguished-bridge template on <=8d-2 vertices; lexicographic slope/intercept optimization computes all eventual minimizers.

[Explicit eventual minima through ten](im-results/explicit-minimum-through-ten-agent49.md): new closed-form equality families for d=4,...,10, with effective (nonsharp) cutoffs:

| d | two rooted cores connected by a path | s_d | t_d | sufficient n |
|---:|:---|---:|---:|---:|
| 4 | triangle, diamond | 4 | -7 | 590 |
| 5 | bowtie, diamond | 8 | -11 | 2358 |
| 6 | two diamonds | 6 | -7 | 1750 |
| 7 | singleton, K4 | 4 | -11 | 1070 |
| 8 | triangle, K4 | 5 | -9 | 1752 |
| 9 | bowtie, K4 | 9 | -9 | 5380 |
| 10 | diamond, K4 | 7 | -7 | 3872 |

Diamond roots degree two; bowtie roots noncut; other roots arbitrary. [Exact small-block and partition diagnostic](sims/verify_small_minima.py). Cactus and d=2,3 overlap prior work, not new counts.

## Next obligations

Independent mathematical and source/priority review. The finite-template all-order algorithm is a constructive characterization in a parameter-finite sense; reviewers must assess whether the original wording expects a more explicit closed-form family. Resolve the smaller explicit maximum orders below the combined threshold, identify sharp minimum onsets and compact formulas for further d. No internally verified complete original claimed.
