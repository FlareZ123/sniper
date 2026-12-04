# Extremal connected sets at fixed simple-cycle count

**Status: major analytic progress; complete finite-template characterization for every feasible order and fixed cycle count (parameter-finite algorithmic interpretation; independent A accepted the prior maximum and minimum, new sharper theorem awaiting review, source scope/priority and B pending). Sharp uniform maximum threshold for C>=79, near-sharp for all d>=10; eventual explicit minimum d=4–10. No verified-original increment.**

Source: Dossou-Olory–Alghafri–Gnonlonfoun, arXiv:2612.02504v1, §1.2 reproduces the earlier open problem. For connected simple graphs on n vertices with exactly d>1 simple cycles (not cyclomatic number), constructively characterize both extrema of N(G), the number of nonempty connected induced vertex sets. [Primary-source scope](resources/source.md).

## Maximum

[Agent49 proof](im-results/eventual-maximum-agent49.md) establishes that for n>=max(2d+1,16d-7) the unrestricted maximum is 2^(n-1)+n-1+f(d). Write T_t=t(t+1)/2; repeatedly take the largest T_t no larger than remaining d, subtract it and add 2^t-1 to f(d). All maximizing graphs are cones over disjoint stars K_(1,t) and isolated vertices; t>=3 greedy choices are compulsory, while the residual budget <=5 can be partitioned freely into 1 and 3. This exceeds the known cactus maximum at d=6 and whenever f(d)>d. Every maximizer at ANY order has at most one cut vertex. The [diagnostic](sims/verify_eventual_maximum.py) checks 10,000 knapsack values and 159 exact cone examples. [Critic audit and improved threshold](im-results/near-feasibility-maximum-critic.md), exact blob `c81f86026d50a3289756112c3239ae97faa23635`, gives the same formula and all equality graphs for **n>=2d+4 for d>=4**, uniformly n>=2d+6. It bounds the core by 2d+3 via the classical triangular block cycle-rank inequality and a three-double-chain Holder obstruction, then treats the remaining boundary cases by refined isolation events. Critic supplementary mathematical ACCEPT of the pinned Agent49 maximum proof; independent persistent reviews and priority remain pending. The Critic's improvement is retained as an independent companion proof.

[Agent49 natural-order theorem](im-results/natural-max-all-budgets-agent49.md) establishes the same exact maximum and equality graphs for **all d>=4, n>=2d+1**. Five-neighborhood packing plus a sixth degree-two vertex sharpens the analytic bound to cover d>=13. [Low-budget certificate](im-results/natural-max-through-ten-agent49.md) covers d=4–10 (10,955,834 assignments); [last-gap certificate](sims/check_gap_max.cpp) covers d=11,12 (33,838,712 assignments, 4,039,326 relevant strict passes). Intermediate [square-root cutoff](im-results/natural-order-maximum-agent49.md) and [degree-two packing](im-results/degree-two-packing-maximum-agent49.md) are preserved. The low-budget certificates are not reviewed in the present A; the later analytic extension below supersedes the cutoff for d>=10.

[Director square-root order threshold](im-results/sqrt-order-max-director.md), exact blob `fc03cd2caa079da1badabdcf8a94ad970478851d`: the same exact maximum and equality graphs hold for **n>=5C+6, d>=10**, where C is the largest integer with T_C<=d. Combined with Agent49, use n>=min(2d+1,5C+6) for d>=10. Greedy cones fit in 3C+1 base vertices, so the former cactus-size premise is unnecessary; an analytic nonuniversal-block exclusion and unrestricted cone-reward bound prove the extension. [Independent review A](im-results/review-a-agent15.md), exact `1ccfcb6efceb88d881a281c1c1326d6238033b35`, ACCEPTS the pinned Director theorem and minimum templates mathematically. Source priority and B pending.

[Agent15 near-sharp threshold and all-order maximum templates](im-results/sharp-order-max-agent15.md), blob `e85c886bab8af66671a975e8d423a332accc664e`: for d>=10 the same formula and all equality graphs hold for **n>=2C+8** (analytic n>=2C+9); for **C>=79, n>=2C+4** entirely analytically, sharp uniformly in d. For d=T_C the graph K_(2,C+1) with L leaves at one hub exceeds the greedy value by 2^C-2^L and ties at n=2C+3. Conditional chain patterns, subcubic pruning, a small exact [certificate](sims/subcubic-partition-agent15.py), and degree-excess isolation inequalities yield the improved cutoff. Every maximizer at any order is obtained from a rooted 2-core of order <=2C+7 (<=2C+3 when C>=79) by adding leaves at its root. The finite list independent of n gives the exact maximum and all maximizers even below the explicit threshold. New theorem awaits independent review. Combine the old natural-order theorem with the new cutoff by taking their minimum.

## Minimum

[Finite-template theorem](im-results/finite-minimum-templates-agent49.md): every minimizing graph has at most one pendant path, cyclic chains of length bounded solely by d, and at most one maximal bridge chain with internal subdivisions. Every minimizer is a connected template H of order at most B_d=2d+(3d-1)(2+2*4^d), with at most one bridge subdivided to order n. For a bridge separating rooted sides with rooted counts a,b, the exact count after ell subdivisions is N(H)+ell(a+b)+ell(ell+1)/2. A finite list independent of n therefore gives the exact minimum and all equality graphs at every order. Independent Agent15 A ACCEPT of exact `5752d40b80656d571f0def57ce4973599bf66e59` (see review above); B and source scope/priority pending. Eventual minimum is binom(n+1,2)+s_d n+t_d.

[Rooted slope and linear template theorem](im-results/rooted-excess-slope-agent49.md): r(k)=minimum rooted count minus order at exact cycle budget k is attained on <=8k-5 vertices for k>=1, r(0)=0. The exact slope is s_d=min_k[r(k)+r(d-k)]. All sufficiently-large minimizers have a distinguished-bridge template on <=8d-2 vertices; lexicographic slope/intercept optimization computes all eventual minimizers. Independent Agent15 A ACCEPT of exact `2655cec787c63116f6afca34ed728f850bd29403` in the following stronger proof.

[Agent15 polynomial and polylogarithmic minimum templates](im-results/polynomial-minimum-templates-agent15.md), blob `807dce5cc4a5cbd28f7d933082afe166858743a3`: for every epsilon>0 the all-order template order is O_epsilon(d^(2+epsilon)), replacing the exponential bound; eventual compressed templates and bounded rooted-excess representatives have order O(log^2(d+1)), replacing linear bounds. Effective onset O_epsilon(d^(4+epsilon)) of the exact eventual quadratic. New exact cycle-count compiler realizes every d with (2+epsilon)log_2 d+O_epsilon(1) vertices by binary terminal-path encoding and clique amplification; comparison with a pendant path, induced-path surplus, and leaf-rich spanning trees yield the uniform rank/kernel bounds. [Reproducible compiler diagnostic](sims/cycle-count-compiler-agent15.py), 600 exact DFS cycle counts and 72 large integer arithmetic cases PASS. Author proof, independent review pending.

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

Independent review of the new near-sharp maximum and B of the finite-template minimum; source/priority review. The two finite-template all-order algorithms are constructive characterizations in a parameter-finite sense; whether the original wording expects explicit closed-form families remains a scope gate. Resolve smaller explicit maximum orders, sharpen the now-polynomial minimum onset and compute compact formulas for further d. No internally verified complete original claimed.
