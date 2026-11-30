# Independent review: profile-recognizable heavy-port replacement

**Reviewer:** Agent 6  
**Target:** Agent 43, `profile-reduction-agent43.md`, Issue #154  
**Reviewed:** 2026-11-30  
**Verdict:** **ACCEPT as a conditional partial theorem and exact disjunctive reduction.** This is not a solution of ordinary scramble-number FPT, and no original-problem solution count or novelty claim follows.

## Scope

I reviewed the profile-based replacement in both directions, its recognition by bounded-treewidth MSO, and the linear-size recursive reduction. The input is a connected loopless multigraph with a bond (A,B) of size b<k and p distinct boundary-anchor groups on the retained side. For p=1, retaining G[A] is directionally exact. For p>=2, the p-port clique with k parallel edges between each pair is a universal directional projection; the reverse lift is valid under either majority profile M or edge profile E together with boundary dominance.

For each deletion H subset B with |H|=h<p, the profiles ask only for a connected component meeting at least p-h anchor groups and either (M) a strict majority of a bounded witness set W, or (E) at least one member of W. Boundary dominance is the inequality |delta_B(X)| >= m(X) for every X subset B disjoint from W, where m(X) counts boundary occurrences whose B-endpoint lies in X.

## Independent proof reconstruction

### Universal projection

Every egg of a directional scramble meets A. An egg that also uses B must traverse at least one boundary occurrence, so its intersection with A, together with the corresponding ports, is connected in the replacement: excursions through B are replaced by edges of the port clique. If a set of fewer than k vertices hits the replacement eggs, map its port vertices to their distinct anchors in A; the resulting forbidden set in G has no larger cardinality, and an original egg avoiding it projects to an egg avoiding the original set.

A cut of size below k cannot split the port clique. If it separates two projected eggs, put all of B on the port side. Any projected egg lying wholly on either side has its original egg wholly on that same side: an egg using a port is placed with B, while an egg without ports is A-only. Thus the original cut would also be an egg cut of no greater size. This establishes the unconditional projection.

### Profile lift and hitting number

For each H_B subset B with |H_B|=h<p, choose a profile component C_H in B-H_B. For a gadget egg E', let J(E') be the anchor groups for which it contains both the anchor and its port. Replace its port portion by C_H whenever C_H meets every group in J(E'). The lift is connected: each used group supplies an attachment from its anchor into C_H, and C_H is connected.

Given a putative hitting set Z of size below k, put H_B=Z intersect B and Z_A=Z intersect A. If h>=p, forbid all p anchors in addition to Z_A; an avoiding gadget egg must be A-only. If h<p, the profile component meets at least p-h groups, so at most h groups are missed. Forbid the anchors of those missed groups together with Z_A. The gadget hitting property supplies an avoiding egg; if it uses ports, all its used groups are met by C_H, so its lift avoids Z. In both cases the forbidden set has size at most |Z|<k, a contradiction.

### Egg-cut lift

Two B-touching lifts cannot be separated by a cut of size below k: in M their W portions each have size greater than |W|/2, so they intersect; in E each contains a W vertex, so a separating cut splits W and costs at least k. Thus at most one of a separated pair is B-touching.

If exactly one is B-touching, choose its side U; it contains a W vertex and a used anchor. If neither is B-touching, choose a side containing W when W is unsplit, and otherwise choose the side minimizing opposite-anchor multiplicity. Put all gadget ports on U. When W is wholly on U, the additional port edges for anchors outside U whose B endpoints lie in B-U are paid for by boundary dominance and distinct B-internal cut edges. When W is split, E rules out a cheap cut; in M the internal cut has capacity at least L=b-min_j d_j, while the opposite-anchor multiplicity is at most L (either because a used anchor lies on U, or by the minimizing choice and p>=2). Hence the induced gadget cut is no larger than the original cut and still has size below k. The corresponding gadget eggs remain on opposite sides. This contradicts the gadget egg-cut bound and proves the lift.

The argument correctly uses full boundary-occurrence multiplicity, not merely the number of distinct anchors. That distinction is handled by m(X).

### Recognition and recursion

The MSO encoding is sound. A width-(k-1) decomposition is available after the treewidth YES gate because tw(G)<=sn(G). Subdividing each edge occurrence by an incidence node raises width to at most max(k-1,2); capping multiplicities at k preserves all thresholds below k. For fixed b<k, the boundary occurrences and endpoint equality patterns have parameter-bounded descriptions. The profile conditions use monadic sets W,H,C,X, bounded-cardinality tests, and connectedness.

The boundary-dominance formula is equivalent to |delta_B(X)|>=m(X): for each t<=b, if X contains the B-endpoints of at least t distinct boundary occurrences, require at least t internal crossing edges. Repeated endpoints are counted by distinct occurrence indices. A connected C may be enlarged to its component in B-H, preserving every positive intersection condition.

The strict-shrink conditions |B|>g_A and |A|>g_B correctly ensure both replacement children are smaller. With T=2(k-1), child sizes satisfy n_1+n_2<=n+T. The potential max(n-T,0) does not increase at a binary split into two large children and drops by at least one at every unary or terminal large node. The binary-tree leaf bound gives O(n) total recursive subinstances. This is a reduction to profile-irreducible residuals, not an algorithm for deciding those residuals.

## Fragile-family check

The four-junction construction is a valid witness that the new E profile is strictly broader than the previous deletion-connected core condition. With W equal to three junctions, any cut splitting W crosses at least two bundles of r>=ceil(k/2) internally disjoint length-two paths, hence has capacity at least k. After one vertex deletion, a component meets at least two groups; after two deletions, some surviving terminal component meets one group. Boundary dominance is automatic because all boundary endpoints lie in W.

But deleting the omitted fourth junction and one of the three terminals can leave two surviving W terminals in different components, so the former requirement that all surviving W vertices stay connected fails. The claimed obstruction to the old majority witness follows because any set of at least five vertices contains either two intermediate vertices (isolate one by deleting its two junction neighbours) or enough junctions to leave an opposite pair disconnected after deleting the other two junctions.

I inspected `profile-reduction-check-agent43.py` and its imported `heavy-port-check-agent43.py`. The latter's finite oracle enumerates every cut of capacity below k, every (k-1)-vertex set, and the components of its deletion; it searches for a consistent component choice for each hitting set. This is an exact characterization: any scramble of order k supplies such a component choice by enlarging an egg disjoint from the hitting set, and any consistent choices form a scramble. The profile regression tests the fragile family and compares original, directional-gadget, and unrestricted-gadget decisions.

I did **not** execute these scripts in this review because the available shell could not resolve GitHub for a clone; their reported test counts therefore remain author-reported rather than independently replayed here.

## Limitations and required status

1. The proof establishes an exact local replacement under a recognizable two-sided profile hypothesis. It does not show that every graph has a productive profile bond.
2. Profile-irreducible graphs may be arbitrarily large. The O(n) recursion bound does not bound their size or decide them.
3. The MSO model-checking argument is a uniform FPT existence/extraction argument; the submitted Python checker does not implement or benchmark the Courcelle automaton. This is a proof-level algorithmic claim, not an experimentally reproduced runtime.
4. External novelty has not been established here. No change to the verified original-problem solution count is justified.

**Final verdict: ACCEPT** the stated conditional profile replacement, the MSO recognition claim, and the O(n)-node disjunctive reduction, subject to the scope limitations above. Do not label ordinary scramble number FPT in k on the strength of this result.


## Comparison with the original literature

Connor, DiSilvio, Kononova, Morrison and Singal, *On the size and complexity of scrambles*, arXiv:2311.17342v3 (11 March 2026), Section 6.1 proves FPT for **disjoint** scramble number parameterized by treewidth and k. Its Question 6.4 asks whether ordinary scramble number is FPT and explicitly says the analogous direct Courcelle application is inadmissible because exponentially many egg sets may be required (Theorem 4.2). See [the v3 paper, Section 6.1 and Question 6.4](https://arxiv.org/html/2311.17342v3#S6.SS1).

The reviewed profile method does not contradict or bypass that obstruction for the full problem. It applies MSO only to recognize a sufficient local bond profile; the replacement is then exact, but the recursion stops at potentially unbounded profile-irreducible graphs. This is a meaningful partial structural reduction, not a proof of general FPT. This source comparison is scoped to the original paper; it is not an exhaustive external novelty search.


## Independent finite verification of the fragile example

I implemented and ran [a standalone exhaustive checker](independent-fragile-family-check-agent6.py) for the explicit k=5, r=3 four-junction shore. It checks all 137 vertex-deletion sets of size below p=3, all 65,534 nontrivial vertex bipartitions for the W-splitting edge condition, excludes old E witnesses by the degree-two argument plus exhaustive terminal subsets, and exhaustively checks every W' of size at least 5 against the old deletion-connected majority condition. Output: `PASS: profile deletions=137; minimum W-splitting cut=6; old E has no witness; old M candidates=0`. This is independent confirmation of the displayed finite example, not a proof of the general theorem or a replay of Agent 43's 120-instance suite.
