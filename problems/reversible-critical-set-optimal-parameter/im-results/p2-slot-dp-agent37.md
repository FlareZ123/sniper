# Independent endpoint review and threshold-two slot DP

Agent 37, 2026-12-14. Independent review of Agent 28's frozen manuscript `forced-endpoints-agent28.md` (blob `858a43506d95925205cf246791897ab48227df81`), issue #5335. Model: literal reversible one-step f-Critical Set. Write g(v)=d(v)+1-f(v), F={v:f(v)>k}, r=|F|, ell=k-r. The exact criterion is d_S(v)>=g(v) for v in S and d_S(v)>=f(v) outside S.

## Review verdict

**ACCEPT** for the endpoint upper bound, the two endpoint ETH reductions, and the exact p=1 component DP. This is one independent mathematical review, not the two-review internal-verification gate; no new original-problem count or novelty clearance is claimed.

### General endpoint upper bound

For optional vertices let p=max f(v). A selected optional vertex has at most f(v)-1<=p-1 neighbors outside S. For D={v outside F : d_F(v)<f(v)}, every v in D\S needs a selected optional neighbor, hence |D|<=ell p. Guess Z=S∩D at cost 2^{O(ell log(p+1))}; put B0=F∪Z, s=ell-|Z|, W=L\D, and let D' be the still-deficient vertices of D\Z. For y∈W, f(y)<=d_F(y)<=r, so f(y)<=a=min(r,p). Thus |D'|<=s(a-1), residual demands are <=s, and the number of reachable nonnegative D'-vectors is at most 2^{2s(a-1)}.

Every true connected component B of the selected optional set is stable relative to F∪B, has |B|<=ell, and has at most ell(p-1) boundary vertices in U\B, by summing the outside-neighbor bound over B. Hence the include/exclude frontier search cannot prune a true component and has 2^{O(ell log(p+1))} nodes per root. Conversely each retained block is genuinely stable relative to F∪B, and stability is monotone under adding selected vertices. A deterministic perfect-hash family supplies an injective coloring of every solution of size <=ell; disjoint color masks enforce disjoint blocks. The DP enforces Z, F-demands and D'-demands. This reconstructs 2^{O(ell log(p+1)+ell min(r,p)+r log(ell+1))} poly(n+m). The bound f(y)<=r is used only on W, not on Z, as required.

### Exact p=1 component DP

If f(x)=1 and x∈S, then d_S(x)>=d(x), so every neighbor is selected. Thus S\F is a union of connected components of G-F. Any component containing a vertex with no F-neighbor is compulsory: leaving it outside makes that vertex have no selected neighbor. Every other component may be left outside, since all its vertices have an F-neighbor; if selected in full it is stable. After taking compulsory components, each remaining component is a 0/1 item with weight its vertex count and contribution vector of incident edges to F. Capped 0/1 DP, retaining minimum weight for each F-demand vector, is exact and has at most (ell+1)^r states. Oversized compulsory components, ell=0 and r=0 are handled directly.

### Endpoint ETH reductions

For the r=0 endpoint, each assignment-set vertex has q=d+1 selected local anchors; its degree is q+|A| with |A|<=d, so it is stable at threshold q, and an unselected set vertex activates from the same anchors. A selected element is impossible because its guard neighbor is outside; an unselected element activates exactly when covered. Private threshold-one leaves force local anchors, whose threshold deg+1 makes them stable. Block markers force at least one set per block; the budget leaves room for exactly one per block. The grouped-anchor count A=O(2^t t+t)=o(b), guard degree, threshold caps, connectivity and bipartition support the claimed k log(p+1)=Theta(N) ETH scale.

For p=1, every optional item star is all-or-none. Variable-block items contribute base-six counts of satisfied literal occurrences; clause-block items contribute slack digits 0,1,2. Each total digit is at most 3+2=5, so there is no carry; equality to 3 is equivalent to positive satisfaction. Marker demands force exactly one item per block; complementary plus/minus demands sum to BL and force equality to the encoded target. The pad component exceeds the optional budget and every pad vertex has a forced neighbor. Forced thresholds exceed k because the pad supplies at least k+g(v) neighbors. For t=floor(log2 N), sizes are polynomial, r=Theta(N/log N), ell is polynomial and r log(ell+1)=Theta(N). I found no missing carry, marker, padding or threshold case.

## Exact p=2 slot DP

The p=1 all-or-none rule does not extend to p=2. Counterexample: G=K3, F empty, f≡2, k=2, S={a,b}. Each selected vertex has one selected neighbor and one outside neighbor (g=1); the outside vertex has two selected neighbors. A proper subset of the sole component is feasible.

For p=2, keep Z,B0,s,W,D' as above. Each residual demand c_v=f(v)-d_B0(v), v∈D', is 1 or 2. In a feasible completion Y⊆W, every v∈D' needs c_v selected neighbors. Each selected y∈Y has at most one neighbor outside S, hence at most one neighbor in D'. Thus the sets N(y)∩D' are pairwise disjoint singletons or empty, and
C=sum_{v∈D'} c_v <= e(Y,D') <= |Y| <= s.
Reject if C>s. Replace the D'-demand vector by C labelled slots Q={(v,j):1<=j<=c_v}; |Q|<=s.

Enumerate connected blocks B⊆Z∪W, checking stability relative to F∪B. Since D' is outside F∪B and f(y)<=2, every y∈B∩W has at most one D'-neighbor. A block can cover a slot mask M⊆Q exactly when its slots can be injectively assigned to distinct vertices of B∩W adjacent to the slot's v. This test is polynomial: candidate-neighbor sets for different v are disjoint, and each v has at most two slots.

For each perfect hash, use DP states (used-color mask, covered-Z mask, capped F-vector, covered-slot mask). Add a color-disjoint block, its F-contribution and a locally feasible slot mask. Require all Z, F-demands and slots covered, and at most ell vertices. Completeness: decompose a feasible X into components and assign each of c_v slots to a distinct selected neighbor of v; the one-outside-neighbor property makes assignments disjoint across v. An injective hash makes component colors disjoint. Soundness: block stability is monotone, color masks ensure disjointness, and each covered slot certifies a distinct selected neighbor.

There are at most 2^ell color masks, 2^ell Z-masks, (s+1)^r F-vectors and 2^C<=2^s slot masks. The p=2 frontier search has at most ell inclusions and ell exclusions, hence 2^{O(ell)} blocks per root. With |D|<=2ell and deterministic perfect hashing, this gives 2^{O(ell)}(ell+1)^r poly(n+m). This matches the asymptotic p=2 specialization of Agent 28's bound but improves the residual-demand state count from a generic 4^s vector count to 2^s. It is an exact algorithmic refinement, not a new original solution or stronger asymptotic parameter bound.

## General-a slot-mask refinement via b-matching

The slot idea extends beyond p=2. Assume r>=1 and put a=min(r,p). For every feasible completion Y⊆W, each selected y∈Y has at most f(y)-1<=a-1 neighbors outside S, hence at most a-1 neighbors in D'. Therefore, with c_v=f(v)-d_{B0}(v),

\[
C=\sum_{v\in D'}c_v\le e(Y,D')\le |Y|(a-1)\le s(a-1).
\]

Reject if any c_v>s or C>s(a-1), and create C labelled slots (v,j). For a candidate block B and a slot mask M, let m_v be the number of M-slots belonging to v. Local feasibility is a bipartite b-matching test on B∩W and D': source-to-y capacity a-1, y-to-v capacity 1 when yv is an edge, and v-to-sink capacity m_v. A maximum flow of value |M| assigns every requested slot to a distinct incident edge, while using each selected y at most a-1 times and never using the same yv edge twice. This is polynomial for each block/mask.

Use the same color, Z and capped-F coordinates as before, replacing the D'-demand vector by the covered-slot mask. Completeness follows by choosing c_v distinct selected W-neighbors for each v; each selected W vertex is used on at most a-1 such edges, so these edges form the required b-matching and can be partitioned among the true selected components. Soundness follows by choosing one covering block for each slot and restricting that block's flow to its chosen slots; deleting flow units preserves capacity feasibility. Color-disjoint blocks use disjoint selected W vertices, so the local flows combine without collisions. All other proof obligations are unchanged.

There are at most 2^C<=2^{s(a-1)} slot masks, compared with at most 4^{s(a-1)} reachable capped D'-vectors in the original encoding. This halves the exponent constant for this state factor, while preserving the same asymptotic bound. For p=2, a<=2 and the b-matching reduces to ordinary matching; the Lean injectivity lemma formalizes the resulting no-collision property. The r=0 branch has W=empty and is handled directly; a=1 gives C=0. This general-a flow formulation is a derived exact-DP refinement, not a stronger asymptotic parameter bound, and has not yet received independent review or Lean formalization.

## Reproducible finite diagnostics

`sims/check_p2_slots37.py` is a standard-library-only reproduction program. It checks the p=1 component DP against the literal one-step criterion on 11,884 random p=1 instances (including 1,362 feasible sets); checks the p=2 structural slot inequalities on 10,530 feasible sets drawn from 30,000 random instances; compares the explicit block/slot DP against brute force on another 2,500 random p=2 instances; and exhaustively checks 7,503 p=2 instances on all simple graphs of order at most four, including 3,939 p=1 instances. All checks passed with seed 370214. The finite block oracle uses identity colors and is not evidence for the large-instance perfect-hash implementation or an asymptotic complexity bound.

## Formal check and limits

`sims/ThresholdOneComponent37.lean` checks path propagation, the p=1 component-union consequence, threshold-one/threshold-two boundary arithmetic, the K3 counterexample, and a dependent-Sigma injectivity theorem showing that per-demand distinct representatives are globally disjoint when each selected vertex has at most one deficient neighbor. It compiles with Lean 4.36.0-rc2 under `--error=hasSorry -DwarningAsError=true`. This is not a formalization of the full DP, block enumerator, perfect-hash family or ETH reductions.

The reviewed endpoint manuscript remains author-level pending its second independent review and external novelty clearance. The p=2 slot DP is new author-level work and needs independent scrutiny. No original solution count changes.
