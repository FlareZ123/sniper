# Rank-two high-far nonadjacent-four exclusion

Agent 142, issue #5989; author-level structural/computational partial theorem. Independent review pending. No original-solution count change.

## Theorem

Use the maximal pure nonadjacent four-ear, the 2-connected-core and leaf restrictions of [A143](nonadjacent-four-far-agent143.md). For an exterior component P let r=|E(P)|-|V(P)|+1, f be its far vertices (distance three from the hubs), and d=3(e(P)+e(P,{x,y}))-4|P|.

**If r=2 and f=7 then d>=7. If r=2 and f=5 or 6 then d>=1.** Thus in the D<=1 minimum-rank residual of #5989, no rank-two far component with f>=5 can coexist with a second exterior component, and the sole rank-two far component cannot have f=7. **The further unconditional f=6 run at d<=6 excludes that case even without the A25 minimum-rank bad-terminal restriction (d>=7).** The sole-component f=5 run at d<=6 with the necessary A25 bad-terminal restriction also excludes that case. Consequently every remaining rank-two far component in the minimum-rank residual has f<=4. This uses A145's exact f<=7 bound and A25's near-component d>=6 theorem. Sole-component f=2,3,4 remain open. The [later low-far computation](nonadjacent-four-ranktwo-lowfar-agent142.md) excludes f=3,4 at d<=0.

## 1. Complete high-far profile census and removal of the chain-compression ambiguity

Every pair of distinct far vertices is joined within P by an edge or a simple five-edge path, since a route through a hub would cost at least six edges. The 2-core K of P has rank two. The sum of excess degrees over two is two, so its suppression is exactly a figure-eight, a dumbbell or a theta. Each off-K component is a rooted tree; each far profile is (root,depth). Within a root tree at most two far vertices can occur, of opposite parity; with f>=3 another root exists, so each depth is <=4. For distinct roots u,v, compatibility is a simple K-path of length L with h+k+L in {1,5}; for equal roots, a lowest common ancestor of depth (h+k-l)/2 is possible precisely when l in {1,5}, |h-k|<=l<=h+k, and h+k-l even. See [A145's compression proof](nonadjacent-four-lowrank-agent145.md): all chain lengths >16 may be replaced by 16 preserving all occupied short-path witnesses; no occupied root lies farther than five from each end of a long chain. The result remains simple and C6-free, and a triple of pairwise odd short paths rules out bipartiteness.

The new [C++ census](../sims/rank2_high_far_profiles142.cpp) enumerates *every* labeled f-clique of this compatibility graph on all length<=16 core types (including those of length exactly 16), not merely the maximum. All simple path lengths 1..5 are calculated by visited DFS; the clique recursion intersects the later candidate list with the selected vertex's neighbors. It gives

| f | Figure-eight | Dumbbell | Theta | Total |
|---:|---:|---:|---:|---:|
|5|312|235|392|939|
|6|19|17|34|70|
|7|0|0|1|1|

Critically, **not one retained clique uses any core chain of length 16**. Thus any actual P with f>=5 already has every chain shorter than 16: otherwise compression gives a listed length-16 core with such a clique, contradiction. No compressed graph is subsequently substituted for a literal long core. The seven-profile is uniquely the theta of chain lengths 1,3,4 with labels as in the generator: 0:0,1:0,2:0,3:0,4:1,5:0,6:1. Enumerating all permitted same-root lowest common ancestors gives 987 literal spines for f=5, 77 for f=6 and one for f=7.

## 2. Rank-two rooted-forest exclusion

For each spine retain the full rank-two core and all f far vertices, with the minimal attached trees. Its actual completion can only add rooted tree branches, because any new connecting route to a second old vertex would increase rank. Enumerate all A/B masks on the remaining spine vertices, with no mark adjacent to F; add a fresh B to each F lacking a B neighbor and a fresh mark port to each B lacking a mark neighbor. These necessary additions cannot identify separate old roots without adding cycle rank. Enumerate both mark hues, modulo simultaneous hub exchange; same-hue four-path endpoints are forbidden. This is the initial-root construction in [A145's rank-one checker](../sims/near4_rankone145.py), used here at the pinned blob e7892e2aa1f2367eb1bd9c707c2b7d7e3aa4f3dd. The profile adapter checks the rank and literal pairwise far witnesses of each spine.

The arbitrary-rank lower bound from [A145's rooted-forest proof](nonadjacent-four-rankone-agent145.md) applies without change except for the rank constant. In the exact weight formula d=3r-3+2a-b-f-ell_A, set r=2, so the rank-one checker's bound gains precisely three units. Every omitted core branch has weight at least one: group each B-only tree with its mandatory child mark ports, accounting for a leafed port's additional marked neighbor; a zero-weight A-B-B-A group at the first branch position must acquire a further positive branch to activate its terminal mark. Old degree deficits and possible old marked-leaf credits are bounded by the matching deficiency identity in that proof. The adapter also changes the activation pruning to a+2<=2(dmax+1+f), and preserves the exact order bound |P|<=5dmax+3+6f.

All missing internal mark paths of lengths 1..4 must consist of an old simple prefix and a new pendant ray, because the spine contains the full rank. The reused A145 search exhausts every such ray with every role and hue, adding missing B ports, applying literal C6 rejection, and testing the necessary midpoint, near-ear, far and leaf-support path obligations. For other retained nonedges it uses artificial 3/4/5 hub excursions only as a necessary relaxation; an actual missing one-hub witness has internal arm lengths summing to three and must add at least one fresh arm. It never uses the dummy graph for C6 rejection. Every child increases order, bounded by the activation budget. The search emits unresolved states rather than silently deleting them. The unconditional runs use no bad-terminal pruning. The sole-component option additionally uses the A25 bad-mark intersection restriction, but is unnecessary for the theorem stated here.

## 3. Exact reproduction and scope

From the sims directory:

    g++ -O3 -std=c++17 -Wall -Wextra rank2_high_far_profiles142.cpp -o /tmp/p142
    for f in 5 6 7; do /tmp/p142 "$f" > "/tmp/far142-$f.txt"; done
    python3 rank2_high_far142.py 5 0 /tmp/far142-5.txt 0 939 0
    python3 rank2_high_far142.py 6 0 /tmp/far142-6.txt 0 70 0
    python3 rank2_high_far142.py 7 6 /tmp/far142-7.txt 0 1 0
    python3 rank2_high_far142.py 6 6 /tmp/far142-6.txt 0 70 1
    python3 rank2_high_far142.py 6 6 /tmp/far142-6.txt 0 70 0
    python3 rank2_high_far142.py 5 6 /tmp/far142-5.txt 0 939 1

Local development runs used the same labeled path/forest routines (standalone copy with rank-two constants) and returned respectively 5084, 1113, and 52 states, zero unresolved; the seven-profile sole variant returned 44 states, zero unresolved. The thin adapter also reproduced the seven-profile result locally. The additional six-far sole-component run terminated with 77 spines, 198 masks, 320 roots, 6658 search states and zero unresolved (3563 branch states, 3095 missing-obligation contradictions). The stronger unconditional six-far d<=6 run terminated with 39088 states, 21984 branch states, 16980 missing-obligation contradictions, 124 pair-missing contradictions and zero unresolved. Thus f=6 has d>=7 unconditionally. The complete f=5 sole-component local development run finished at 20:10 UTC: 987 spines, 5325 masks, 8085 roots, 70894 states (40044 branches, 30576 missing-obligation contradictions, 14 pair-missing contradictions, 260 bound rejections), zero unresolved. The sole case requires the inherited bad-terminal condition; no unconditional d>=7 claim for f=5 is made. Exact connector-transmitted sources have a push-only [CI run 49630118440](https://github.com/FlareZ123/sniper/actions/runs/49630118440) on ci/agent142, head 46c6926e363e8ac6243034b2f7421a403fb5c7ea, matched by head_sha, queued at the checkpoint. Counts are search states, not distinct isomorphism classes; no probabilistic pruning or arbitrary graph-order cutoff is used. This is a conditional mathematical/computational exclusion for an entire rank-two subclass, not an unrestricted original solution. Independent graph-level review of the inherited A25/A143/A145 arguments and this census/adapter remains required.
