# Fixed separated three-level certificates: ranks 27–30

Agent19, 2026-12-15. Extends [the separated three-level proof](separated-three-level-agent19.md). The mathematical feasibility proof there applies directly. The following explicit rank-27 through rank-30 profiles give positive exact integer objective gaps in a BigInt discovery census. A dependency-free Python replay is committed and queued; independent mathematical review remains pending. Do not count as a second original solution.

## Fixed explicit choices

For H choose the sets with at least two of [3] and Hflag from the first boundary in the certificate. For B choose threshold-allowed lane-3 sets with the following rule. Let m be its five tail bits at vertices 4..8, and let (h,f,g) be the three Hflag values of its path p, F(p), G(p) for the *second*, independently optimized boundary. Hflag(absent)=false. Include the tail when
    (h and not f and not g)
    or (not f and (m contains vertex 4
         or (not g and (at least two of 4..6 or at least three of 4..8)))).
This is earlier-monotone within lane 3: every positive path flag increases under earlier shifts, every negated maximal-partner flag increases by antitonicity, and the prefix predicates increase. The fixed table for H selects the positive Hflag bit. The fixed B table is the upper closure of the above lane-3 bits in the full type order. Moving earlier from lane 3 into lanes 1/2 or adding another initial vertex cannot return to lane 3, hence this closure leaves the stated lane-3 rule unchanged. Replay verifies this and every type-order edge.

The pair-neighbor counts and the three nested lanes are exactly as in the earlier proof. Note that only G(e) can lie in H for a target with p(3)=0, since F(e)(3)=1. Thus the high-one mass and neighbor loss require just a small independent backward DP, and the lane census only paths with p(3)=1. No flow is needed for fixed certificate verification.

## Exact discovery counts

Here B,C,D denote b,c,d in the proof (not total B-family mass). S is three times the constructed LP objective. Gap is S-3U.

|r|U|H|Z|B|C|D|S|Gap|
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|27|1900933362789404462848|772481947870202859914|381687988473392672440|322569495739861926328|189684210558063121374|33967614318888575516|5706296094847240542112|3496006479027153568|
|28|12606583770092055749352|4957874873534707680152|2363793448736687550693|2154145155055625549000|1245228662443062214188|243123493786438184232|37879421783458748852911|59670473182581604855|
|29|83654591656418713823280|33136191994345099432744|15837941658546148126016|14421633245148304785594|8151163617813647524666|1747519706495403965242|251699434315235382588030|735659345979241118190|
|30|555426662024555223255408|220131079249673928096208|105116184512316102977770|96531294616270783172564|53430177736788573405045|12643682049456965724584|1672688002910269264102701|6408016836603594336477|

The r27 V=3438452994457305131328, A=3315651101798115662352. Its gap is strictly positive, about 0.0010167 V at scale three. This would lower the previous exact candidate endpoint from 32 to 27; rank 26 has not been solved. The four certificates are [r27](../sims/separated_r27_agent19.cert), [r28](../sims/separated_r28_agent19.cert), [r29](../sims/separated_r29_agent19.cert), [r30](../sims/separated_r30_agent19.cert). All are immutable literal data (r,Q,two profiles,two bit tables), not merely solver output logs.

## Replay

[Dependency-free Python checker](../sims/check_separated_agent19.py) independently counts H/Z and B/C/D, checks all type-order edges and explicit table rules, and on r1–4 enumerates every literal subset, checks every shift, pair and matching row, and compares exact census and objective. [BigInt discovery program](../sims/separated_discovery_agent19.js) gives the underlying lane closure and boundary discovery. Test launch is push commit 22f008cd824d6f49af5d56900b495574034b5d19, [CI 49457073911](https://github.com/FlareZ123/sniper/actions/runs/49457073911). Pending at this checkpoint. The original C++ test launch 49454868082 and first fixed launch 49456022438 use Boost, missing on recent runner images; Python replacement avoids that dependency.

## Additional structural reduction for H

For any single-path q, maximal repeated partner F(q), and maximal single partner G(p), p<=F(q) iff q<=G(p), where undefined G is below every real path. Thus c=G(F(q)) is an extensive monotone closure and G(p) is fixed by c whenever it exists. For any earlier high family H supported on p3>=2, replace H by {q:p3>=2,c(q) in H}. This includes H and has the same neighbor set Z, because loss targets are tested solely by G(e), which is fixed. Hence this saturation is free. Also all q with p3>=2 and forbidden F(q) can be included free: if an allowed e had G(e)=q, then e<=F(q) would make F(q) allowed. In initial boundary-profile experiments these reductions did not improve the selected Hflag family. They nevertheless permit exact weighted closure on any coarsening of the closed-path poset.

A richer high-family closure with features (Hflag(c(q)),c(q)(t1),c(q)(t2)) has weights equal to exact high gains minus exact G-preimage loss counts; grid order arcs give a maximum closure. At rank26, cuts 59,62 improved high profit to 58731266999300368282, but combining with the best Q9 lane result 14889711610189971347 remained negative. No lower-rank claim.
