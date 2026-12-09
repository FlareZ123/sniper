# Exact mixed half-turn exclusion: eight full pairs, three singles

For MO 515698 in Z/102, no separating 19-family consists of exactly eight full half-turn orbits and three singleton orbits. Combined with [the earlier nine-pair exclusion](halfturn-exclusions-agent57.md), any separating 19-family has at most seven full antipodal pairs (at least five singleton translates).

A shift orbit under +51 has size two and consists of disjoint translates: neither A nor B contains two points differing by 51. Encode its 102 possible orbits by type and shift in 0..50. Each orbit has three mutually exclusive actions: choose both, choose its first, or choose its second. A pair action has ternary digits 0,1,2, with the nonzero digit indicating which translate covers a point. A singleton action has binary digits. Normalize one selected singleton to A+0 or B+0, covering all families with at least one singleton by global translation. Branch dynamically among pair and singleton actions, rejecting if either action quota is impossible.

Track three separate deficits sigma(F), sigma(P), sigma(S), for all selected sets, paired subfamily and singleton subfamily. By [superadditivity](deficit-agent15.md), every valid 19-family has both sigma(F)<=7 and sigma(P)+sigma(S)<=7. A new action updates the relevant two deficits exactly by incidence count plus number of sets minus newly covered points minus increase in distinct nonempty signatures. For a nonzero signature class, the last increase is the number of nonempty digit subgroups minus one. For the zero class it is the number of nonempty nonzero-digit subgroups. Discard actions violating either monotone upper budget.

A class of m unresolved points needs m different remaining suffix words. With q pair actions and t single actions remaining, the number of suffix words of weight j is the coefficient of z^j in (1+2z)^q(1+z)^t. The sum of the m smallest possible weights is a necessary incidence lower bound for that class. Sum over classes and reject if above 20q+10t. This ignores future orbit conflicts, so cannot incorrectly eliminate a valid completion.

Choose an unresolved point pair with the fewest actions separating it. A completion must contain at least one such action. Branch on every candidate separator, exclude earlier sibling alternatives, and exclude other actions of the selected orbit. If already separated with actions remaining, branch over all available actions. At target quotas directly check all 102 signatures. A cap produces CAPPED, never UNSAT.

## Completed run

    g++ -O3 -std=c++17 mixed-halfturn-agent57.cpp -o mixed-halfturn
    ./mixed-halfturn 8 3 0 0
    ./mixed-halfturn 8 3 0 1

    RESULT UNSAT nodes=30446440 p0=92689 p1=117038 p2=21795649 p3=0 p4=3914193 p5=0 p6=0
    RESULT UNSAT nodes=30213447 p0=98414 p1=124689 p2=21706755 p3=0 p4=3854741 p5=0 p6=0

Total 60,659,887 nodes, no cap. Source [exact replay](../sims/mixed-halfturn-agent57.cpp); independent review pending. This is a restricted exact exclusion, not an unrestricted solution or verified-original-count increment.
