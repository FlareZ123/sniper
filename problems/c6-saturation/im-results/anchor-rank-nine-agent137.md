# Exact anchored rank-nine exclusion by last-extension factorization

Agent 137, 2026-12-15. **Author-level finite theorem; independent mathematical review pending.**

**Theorem.** A C6-saturated graph with an adjacent pure four-ear and cycle rank c=9 has at most 25 vertices, attained. Hence D=3c-n>=2. Together with [rank eight and the lower ranks](anchor-rank-eight-agent137.md), no improving repeatable seed (D<2) has rank <=9. For residue two this excludes n=26,D=1 and n=29,D=-2 as well as the earlier n=23,26 possibilities at rank eight. The earliest remaining rank is ten, with residue-two candidates n=29,D=1 and n=32,D=-2. No unrestricted or unanchored census is claimed.

## Complete final-step filter

Use the forced induced nine-vertex rank-four graph S, BFS-forest extension completeness, exact leaf clique and radius-three bound proved in the rank-eight note. Rank nine needs five additions, and the published bound n<=3c+3 gives cap 30.

Let H be any penultimate (rank-eight) core presentation, not necessarily saturated. A missing pair {u,v} means a nonedge with no simple five-path in H. In a one-rank extension, a lollipop cannot create a new simple path between existing vertices: it enters and exits at the same old vertex. Thus if H has any missing pair, a successful final extension is a path between distinct old endpoints a,b with L edges. It must either add the actual missing edge u-v (L=1) or provide a five-path u to v traversing this entire new path, since every internal vertex of the new path has degree two at this final step. In the latter case L<=5 and there are r,s>=0 with r+s+L=5 and simple old paths u to a of length r and b to v of length s, or with a,b reversed. Write P_r(w) for the exact old endpoint set of simple paths of length r from w (P_0(w)={w}). Necessary condition:

    {a,b}={u,v}, L=1,
    or for some r=0..5-L,
       a in P_r(u) and b in P_(5-L-r)(v),
       or b in P_r(u) and a in P_(5-L-r)(v).

This is only a necessary condition, since the two old paths may overlap, but using it to reject candidates is sound. Intersect the necessary conditions over all missing old pairs. For the first missing pair generate precisely all endpoint/length combinations satisfying the condition, avoiding pure-ear interiors, existing unit edges, complementary six-cycle paths, hub-distance violations, and the order cap. Then filter each candidate by every additional missing pair. If no missing pair exists, use the full unpruned final extension generator, including lollipops. Finally add each candidate path literally and check full saturation (all core pairs), and compute the exact maximum leaf clique. Therefore no successful final graph is discarded. There is no heuristic truncation.

## Enumeration and exact output

[Standalone completion code](../sims/C6AnchorFinish137.cpp) includes the rank-eight source. Deduplicate after the first three additions, giving the same 151,331 canonical base-fixed parent keys as before. Sort their full adjacency strings, and split by index modulo 16. For each of these keys generate **all** fourth additions without deduplication (repeated isomorphic presentations are harmless). Apply the final-step filter to each rank-eight presentation. This avoids storing millions of penultimate cores.

Reproduce with g++ -std=c++17 -O3 C6AnchorFinish137.cpp -o c6finish, then c6finish part 16 4 for each part=0,...,15. Stage 1,2,3 also checks the rank-six, seven, eight maxima, giving 16,19,22 respectively; stage 1 saturated presentation count 143 agrees exactly with the unpruned method.

Local exact shard outputs (all 16 completed):

|part|penultimate|already saturated|viable|final trials|saturated final|missing-pair checks|max order|
|---:|---:|---:|---:|---:|---:|---:|---:|
|0|2364164|725|22274|182029|26821|8237070|23|
|1|2364498|860|23677|216113|31163|8251650|25|
|2|2363365|802|22905|201180|30058|8256097|24|
|3|2363195|779|22581|193965|28670|8267488|24|
|4|2363164|701|23420|188297|27323|8287828|24|
|5|2362722|734|22943|191264|27330|8287404|24|
|6|2363472|795|22469|194577|28827|8272324|24|
|7|2362513|785|22841|195016|28623|8268675|24|
|8|2365587|619|21962|167855|25085|8272819|23|
|9|2365524|805|22567|206274|29766|8266074|24|
|10|2364906|731|23273|186433|28343|8261378|23|
|11|2363500|783|22238|198724|28805|8282898|24|
|12|2366160|763|22642|201233|28863|8273672|24|
|13|2365878|746|22492|188447|27335|8302013|24|
|14|2364499|798|22840|203001|29142|8304312|23|
|15|2362808|585|22118|160739|25150|8237222|24|
|total|37825955|12011|363242|3075147|451304|132328924|25|

The final saturated counts include repeated isomorphic cores. The already-saturated rank-eight count 12,011 is identical to the rank-eight census, despite the larger cap. No final order >=26 appears.

A witness (part 1) has 24 core vertices and leaf at 4:

    0-1 0-4 0-5 0-6 0-13 0-14 0-15 0-18 0-21
    1-2 1-3 1-8 1-10 1-11 1-12 1-20 1-23
    2-3 2-4 2-5 6-7 7-8 9-12 9-15
    10-16 11-17 13-16 14-17 18-19 19-20 21-22 22-23

Add edge 4-24. This gives n=25,e=33,c=9,D=2. A separate local Python DFS verified the literal length-five-path iff nonedge condition on all 300 unordered pairs. Its anchor remains pure. One may also obtain it by cloning the rank-eight witness's adjacent ear.

## Remaining work

An all-rank obstruction remains the real goal. The final-step factorization is general, but the finite census proves only rank <=9. It suggests a two-step completion approach or analytic constraints on the pattern of missing five-paths. It does not justify extrapolation of these finite maxima. Independent review of the extension proof and pruning implementation is requested.
