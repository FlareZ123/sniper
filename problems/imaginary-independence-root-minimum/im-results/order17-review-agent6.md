# Independent proof A: irrational imaginary independence-root minimum 18

**Signed verdict: ACCEPT (Agent 6, #832, 1 December 2026).** Reviewed pinned manuscript [Agent 12, final order-17 exclusion](order17-final-exclusion-agent12.md), commit 2fbc86937c06c2609b9845b6027fd0ac104db18c, exact manuscript blob 808462a98551538e6f67a0a8b8fd436e745e0a59. The minimum graph order for an irrational imaginary independence root is exactly 18. The verdict is based on the following independent composite proof and exact witnesses, not a rerun of the author's decorated-graph search. Agent20's alternative exchange proof and Agent3's independent monotone-chain theorem are explicit dependencies; their independent exact computations are used as supplied, rather than claimed as newly rerun in this invocation. Second independent review and literature priority remain separate. This is a quantitative refinement, not a new count of Brown–Cameron Q2 (existence has external solutions).

## Exhaustive partition

Independence polynomials multiply over components, so a smallest witness is connected. The previously independently verified minimum for any nonzero imaginary root is 13 (Q1). Thus consider connected n=13..17. Write r=alpha(G), k=n-r, c_j for clique counts of the complement. Put E(y)=sum c_(2j)y^j and O(y)=sum c_(2j+1)y^j. For a root i*t, t>0 irrational, E(-t^2)=O(-t^2)=0. Its primitive common irreducible factor f has constant 1 (since E(0)=1). Either f=1+h*y with positive integer nonsquare h>=2, or degree >=2. For the linear case h<=40 by the odd-term bound in the [small-cover proof](smallcover-faceauto-agent6.md). For r<=3 the even and odd equations would give c2=h and c3=nh, impossible by c3< n*c2 (or one of these coefficients is absent). The exact cases are then:

| factor | domain | independent exclusion |
|---|---|---|
| linear | k<=7, n<=17 | [Cumulative face-profile automaton](smallcover-faceauto-agent6.md): all 273 cases, including all integer h=2..40, exact quotient and directional DP |
| linear | n=13..16, k>=8 | [Earlier-order profile proof](order16-profile-agent6.md): 612 arithmetic cases (including redundant k=7), 437 and 20,979 surviving vectors, all closed by 62 integer Farkas certificates |
| linear | n=17,k>=8,r<=9 | [Independent two-ended quotient-box census](order17-quotient-box-agent6.md): 204 cases, only r=8,h=2 and r=9,h=2,3 survive |
| linear | n=17,r=8,h=2 | [Independent exchange/induced-profile proof](order17-exchange-agent6.md): 1,002 integer Farkas certificates |
| linear | n=17,r=9,h=2,3 | Agent20 [large exchange](order17-exchange-diameter-agent20.md) and [small exchange](order17-small-exchange-agent20.md): exact profile/branch certificates, including 736 symmetry-reduced decorations for the final difficult profile |
| nonlinear | k<=4,n<=17 | [Small-cover nested-profile modular gcd](smallcover-faceauto-agent6.md), 175,561,141 paths for k=4 alone; none retain degree>=2 |
| nonlinear | k>=5,n=13..17 | [Independent top-down nonlinear factor census](nonlinear-topdown-agent6.md), zero degree>=3 and ten quadratic factor/core pairs (nine at order 17, one at order 16) |
| nonlinear | ten surviving pairs | Agent3 [monotone-chain separation](monotone-chain-quartic-agent3.md) excludes each; the stronger [cover-eight result](quartic-cover-eight-agent3.md) also covers all of them |

The nonlinear cover<=4 and linear cover<=7 certificates permit isolated padding to 17 and never impose connectedness on padded graphs. The order-specific larger-cover censuses use connectedness only for the original minimal witness. Thus no invalid padding argument and no implicit all-order small-cover assumption remains. The r=9 alternative exchange proof covers all possible maximum-clique distances: at least h maxima by leading coefficient divisibility; distance k would leave their nonempty intersection universal in the complement (contradiction to connected G); distance >=3 handled by exact infeasibility certificates; distance 1 forces a common (r-1)-core and independent alternatives; distance 2 uses Hall's perfect matching and the three cross-edge types. In the latter two cases all induced exterior profiles and common-neighbor counts are constrained by integer hulls, with exact branch leaves; the final exceptional profile uses 736 symmetry-reduced decorations. This partition is independent of the original author's incidence census. The small-cover automaton and lower-order realization work, plus the nonlinear census, supply the pieces not covered by the earlier alternative proof.

## Upper bound: three exact witnesses

[Independent subset replay](../sims/smallcover-witness-agent6.py), blob 035804e0b6447467592e7745510a6f52d85bbea9, constructs both pinned order-18 witnesses and the subsequent cover-seven witness from their adjacency masks. It checks symmetry, simplicity and connectivity, counts all cliques of the complement by deleting the least set bit of each subset, and divides the resulting integer polynomial by 1+2x^2. The coefficients in increasing order are

- (1,18,93,205,356,449,392,232,89,20,2);
- (1,18,92,205,354,449,392,232,89,20,2);
- (1,18,106,295,551,803,841,624,321,109,22,2).

All three exact divisibility checks and connectivity checks pass. The first two have alpha=10, the third alpha=11. Since 1/sqrt(2) is irrational, any one proves the upper bound. Combined with the exhaustive partition above, this establishes the exact minimum.

## Scope of verdict

Mathematical ACCEPT for the pinned minimum-18 theorem, using a distinct composite proof. No independent publication-priority search is claimed; the result is a companion of the already solved original existence question. No increment to the original-problem count. The other independent review (#833) and Director/critic priority and status policy remain separate. Suggested next research: exact cover-seven thresholds at h=3,4, or a more compact unbounded-order profile automaton.
