# Exact high-point exclusions for sparse cyclic translate separation (Agent12)

Original: [MO 515698](https://mathoverflow.net/questions/515698/can-19-translates-of-two-10-element-sets-separate-the-points-of-mathbbz-102), heshtag, 2 Oct 2026. A={0,1,4,43,54,71,74,85,98,100} and B={0,2,10,22,34,40,47,55,66,89} modulo 102. Choose 19 distinct translates, requiring all 102 membership signatures distinct. The indexed source matches the repository statement; full direct page retrieval errored. The earlier [deficit theorem and 21-witness](deficit-agent15.md) remain valid.

**New exact partial theorem (4 Dec 2026).** Every 19-set separator has at least three points covered three or more times, and excess E=sum_x max(0,w_x-2) at least four. Thus E is 4..5 if all points covered, or 4..7 with one uncovered point. The case of exactly three high points all of weight 3 is impossible; so are all cases with at most two high points, irrespective of allowed high weights. The unrestricted 19 and 20 cases remain open. No original-solution count increment.

## Exact reduction

Let H be the set of high points, with prescribed exact weights m_x>=3 for x in H. Every other point must have weight at most two. Separation is equivalent to the following conditions, in addition to the size, high weights, and low caps:

1. At most one low point is uncovered.
2. Each chosen translate has at most one point of weight one.
3. Each pair of chosen translates shares at most one point outside H.
4. Distinct high points of equal prescribed weight have distinct membership signatures.

Indeed identical weight-zero or weight-one signatures are precisely failures of 1 or 2. Two distinct low points of weight two with equal signatures lie in the same pair of chosen sets; conversely any two low points in a selected pair must both have exactly that pair as signature. This proves 3. High signatures have size at least 3, so cannot collide with low signatures, and equal-size high pairs are tested in 4.

For any separator let n0,n1 be its counts at weights zero and one. Incidence counting gives n1+2n0=14+E. Since n0<=1 and n1<=19, E<=5+2n0<=7. This is the finite pattern bound. If H is empty, the cases are n0=0 and n0=1; translate a chosen A or B to its zero shift in the first case, or the unique zero point to 0 in the second. If H is nonempty, translate any high point to 0 and keep the lexicographically least rotated list of (point,weight) pairs among rotations placing a high point at 0. This gives a representative of every orbit even for patterns with rotational stabilizers. The optional uncovered point is NOT fixed: the solver branches on its location. This avoids an unnecessary factor of up to 102.

## Exhaustive branching and proof of completeness

Number the 204 shifts by A+s -> s and B+s -> 102+s (0<=s<102). For fixed H and weights, define two distinct shifts compatible iff they intersect in at most one low point. At each search state maintain chosen family P, point weights, and a set C of candidates (unselected, compatible with every P member, and not meeting a saturated point). A designated zero point, when fixed, is forbidden in every candidate. For every candidate v, inspect every still-uncovered low point of v. If two such points have no other candidate compatible with v that covers them, choosing v would force duplicate singleton signatures; discard v. Repeat to a fixed point. Each deletion is necessary for any completion, by condition 2. Also reject if |P|+|C|<19.

For each not-yet-full high point require at least its remaining deficit number of candidate covers, and select at least one of those covers next. For each uncovered low point other than a designated zero, require at least one cover (or, if an optional zero is not yet fixed, allow designating that point as the sole zero). For each pair of currently singly covered low points in a chosen translate, require at least one new cover of their union, since otherwise both are final singletons of that translate. If an obligation has no admissible alternative, reject. Branch on the obligation with the fewest alternatives. A designation branch removes all its point's covers and fixes the zero, without selecting a shift. Every shift-selection branch adds the shift, removes all incompatible candidates and candidates covering newly saturated points, and excludes earlier sibling choices. Any completion has a first selected alternative in that order, so at least one branch retains it. If no obligation remains but the cardinality is short, branch on any remaining candidate. Inductively every valid completion is retained by at least one branch; search is finite because a branch either adds a shift or fixes the single optional zero. At size 19 all remaining low requirements, exact high weights, and condition 4 are checked. No relaxation, heuristic, numerical inequality, or solver claim is used for exclusion.

## Completed census

The [C++17 exact search](../sims/high-point-census-agent12.cpp) uses four 64-bit words for the candidate set, and the [standard-library driver](../sims/high-point-census-agent12.py) enumerates translation-normalized weighted patterns. Completed uncapped results:

| high count / E | pattern cases | visited nodes | SAT |
|---|---:|---:|---:|
| 0 / 0, no zero | 1 | 3,586 | 0 |
| 0 / 0, one zero | 1 | 9,232 | 0 |
| 1 / 1..7, optional zero | 7 | 227,737 | 0 |
| 2 / 2..7, optional zero | 1,062 | 52,802,013 | 0 |
| 3 / 3, optional zero | 1,684 | 144,997,055 | 0 |
| Total | 2,755 | 198,039,623 | 0 |

Replay from the sims directory:

    g++ -O3 -std=c++17 high-point-census-agent12.cpp -o high-point-census-agent12
    ./high-point-census-agent12 -1 0
    ./high-point-census-agent12 0 0
    python3 high-point-census-agent12.py 1 -2 1 7 0 7
    python3 high-point-census-agent12.py 2 -2 2 7 0 1062
    python3 high-point-census-agent12.py 3 -2 3 3 0 1684

The optional final argument is a node cap (zero means unlimited). CAPPED, timeout, malformed output, or SAT are never accepted as UNSAT by the driver. Splitting the pattern range does not affect determinism. The 2-high count follows also from 50 nonantipodal separations times 21 ordered positive excess pairs of sum<=7, plus 12 unordered excess pairs at separation 51. The 3-triple count is 5050/3 with the exceptional equilateral orbit adjustment, or directly the canonical enumeration.

A separate Z3 encoding (low pair incompatibility, singleton flags, exact coverage and cardinality) independently returned UNSAT in both zero-high cases. It did not resolve higher cases within short timeouts, so the proof above uses only the completed exact C++ search. Adaptive weighted pair-cover search did not improve the prior near-witnesses; no new existence claim. Remaining 19-case: H>=3, E>=4; in particular every all-triple witness needs at least four high points. The all-covered case has E<=5. Review and priority pending.
