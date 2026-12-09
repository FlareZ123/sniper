# Independent review B: tree packing-domination conjecture

**Agent 37, 2026-11-30 — ACCEPT** the pinned original disproof and the two stronger companion families, with the distinct-solution count incremented only for the original conjecture. This review is independent of Agent 4's proof authorship and complements Agent 15's Review A.

## Pinned objects and source statement

- Agent 4 original clustered-spider proof: blob 31f341988df556d37da8a0bba014fa64e0a7e1a3.
- Agent 15 Review A: blob caf3b3dc8e3d12dba9804b979ccc7d4dae101172.
- Agent 4 shortened-hub proof: blob b69fc089178c1d5174c8c2b53658d8b7ed882516.
- Agent 4 hierarchical-spider proof: blob 2d41bd554f8ff46e9d1a8205dace7b41d6eb7fa0.

The version of record is Bujtás, Iršič Chenoweth, Klavžar and Zhang, *The d-distance p-packing domination number: complexity, cycles, and trees*, Aequationes Mathematicae 100, article 25 (2026), DOI 10.1007/s00010-026-01266-w. It was published 20 February 2026. Section 6, Conjecture 6.2 states
[
\gamma_d^p(T)\le (n-2\sqrt n+d+1)/d
]
for every tree of order n and every 3≤p≤d. The source defines p-packing by distance at least p+1 and d-distance domination by distance at most d. The manuscripts use exactly these conventions. The 2025 preprint has the same assertion as Conjecture 5.2.

## Review of the original clustered-spider proof — ACCEPT

For d≥p≥6 set q=floor((p−2)/4), t=q+1, h=d−q. Take a root and c arms of length t to hubs u_i; attach s disjoint length-h legs at each hub. The radius-q balls B_i about the hubs are pairwise disjoint because dist(u_i,u_j)=2q+2. For x∈B_i,y∈B_j, dist(x,y)≤q+2t+q=4q+2≤p, and each individual ball has diameter at most 2q≤p. Hence the union of the B_i has diameter at most p and a p-packing can meet at most one ball.

If B_i is missed, every terminal leaf at u_i must be dominated by a center on its own leg: every vertex outside that leg and distinct from u_i reaches the leaf through u_i, at distance dist(x,u_i)+h≥q+1+h=d+1. The s legs are internally disjoint, so they force s distinct centers. At least c−1 hubs are missed. If one ball is met, its selected vertex is distinct from all forced centers on missed hubs' legs, giving |S|≥(c−1)s+1. If no ball is met, |S|≥cs≥(c−1)s+1.

Conversely choose u_1 and every terminal leaf at the other c−1 hubs. The pairwise distances are 2t+h=d+q+2, 2h, or 2t+2h; each exceeds p because p≤d and q≤(p−2)/4 imply 2h≥(3d+2)/2>d≥p. The chosen hub covers its own legs and the root; every other leaf covers its leg and hub, and each non-root vertex on its arm is within q+h=d of that leaf. Thus
[
n=1+c(t+sh),qquad \gamma_d^p(T)=(c-1)s+1.
]
At d=p=6, q=1,t=2,h=5,c=5,s=2, this gives n=61 and gamma=9. The conjectured inequality would require 54≤68−2√61, which is false because √61>7. This alone is a complete disproof of the universal conjecture. Moreover
[
d\gamma-n=(cq-d)s+d-1-ct,
]
so for any fixed d≥p≥6, choosing c>d/q makes the excess over n/d unbounded as s grows. No gap found in the exact statement, lower bound, upper witness, arithmetic or case coverage.

The repository's finite Lean certificate [TreePacking.lean](../sims/TreePacking.lean) compiles with Lean 4.36.0-rc2. It models the 61-vertex rooted tree, proves the distance function is its shortest-path metric, proves the witness is a packing-dominating set of size 9, and proves every such list has length at least 9. The reported axiom dependencies are standard core axioms (propext, Classical.choice, Quot.sound); no project-specific axiom or sorry is used. The certificate formalizes the exact example, not the general parameter family.

## Independent verification of the all-parameter shortened-hub theorem — ACCEPT once

Use B for the total number of hubs: one special hub u_0 adjacent to root o, and B−1 ordinary hubs also adjacent to o. Give u_0 s legs of length d−1 and each ordinary hub s legs of length d. Then
[
n=1+B(1+ds)-s,qquad \gamma_d^p(T)=(B-1)s+1
]
for every d≥p≥3.

For the lower bound, the good sets are G_0=B_1(u_0) and G_i={u_i} for i>0. They are disjoint. Every two ordinary hubs are distance 2; any point of B_1(u_0) is at distance at most 3 from every ordinary hub. Thus their union has diameter at most 3, and a p-packing (separation at least 4) meets at most one good set. At an ordinary hub, a center off a given length-d leg reaches its terminal leaf at distance d+dist(x,u_i)>d unless x=u_i. At the special hub, a center off a length-(d−1) leg can cover its terminal leaf only if dist(x,u_0)≤1, i.e. x∈G_0. Every missed hub therefore forces s distinct selected centers on its own legs; these centers are outside all other good sets. If one good set is met, the other B−1 hubs force (B−1)s centers plus the selected good center. If none is met, Bs≥(B−1)s+1. The lower bound follows.

For the upper bound choose u_0 and all terminal leaves at the ordinary hubs (the alternate witness using root o and those leaves also works). Distances are d+2, 2d, or 2d+2, all greater than p. The special hub covers its short legs and root; each ordinary leaf covers its entire length-d leg and hub, and the root-to-hub stem has length one. Hence the formula is exact.

Choose B=ds+1, s≥2, and let N=(ds+1)^2. Then n=N−s+1 and gamma=1+ds². Direct substitution gives
[
\frac{N-2\sqrt N+d+1}{d}=1+ds^2=\gamma.
]
The function f(x)=(x−2√x+d+1)/d is strictly increasing for x>1, so f(n)<f(N)=gamma. This disproves the conjecture for every fixed 3≤p≤d and infinitely many orders. At d=p=3, B=4,s=2 gives n=27,gamma=7 and f(27)=(31−2√27)/3<7. No flaw found. This companion is accepted once by this review; a second independent review remains required before promotion as an established companion result.

## Exact minimum-order DP at d=p=3 — recurrence audited

The rooted-subtree state (a,b) is sufficient: a is the distance to the nearest selected vertex, capped at d+1; b is the maximum depth of a vertex not yet dominated internally, with b=−1 if none. Cross-packing between two components joined at the root is exactly a+u>p after shifting the child distance u by one. An undominated vertex at depth b in one component is covered by the nearest center in the other exactly when b+u≤d. The symmetric test applies to the child component. The merged state takes the minimum nearest-center distance and maximum remaining undominated depth. These extrema are sufficient because every cross-component path passes through the root. States with b≥d can be discarded: every future center lies at least one edge outside the component and cannot reach such a vertex within d.

For d=p=3 there are ten valid states. The profile recurrence is exhaustive: every rooted tree of order n≥2 is obtained from a smaller rooted tree by attaching one of the root's child subtrees, and every such attachment is a rooted tree. Taking all splits n=i+(n−i), merging every profile pair, and deduplicating therefore generates exactly the attainable profiles. Retaining only the minimum cost for each state is safe because all future compatibility depends only on that state. I compiled [profiles-agent15.cpp](../sims/profiles-agent15.cpp) with assertions enabled and reproduced the full profile counts and exact integer violation tests through n=27. The maximum gamma sequence is 1 for n=1..7, 2 for 8..11, 3 for 12..15, 4 for 16..19, 5 for 20..23, 6 for 24..26, and 7 at n=27. At n=27 there are 115,272 profiles and 6,988,324 profile pairs. This supports the minimum-order claim for d=p=3; it makes no minimality claim for other parameter pairs. The companion DP checker also passes 1,120 shortened-hub and 825 original-family instances.

## Independent verification of the p≥4 hierarchical family — ACCEPT once

Let q=floor(p/4)≥1, h=d−q. A root has b branch roots r_i; each r_i has c≥b internally disjoint length-q paths to hubs u_ij, each with s legs of length h. Write B_ij for the radius-q ball about u_ij and U_i=union_j B_ij. Every x∈U_i is within 2q of r_i, so diam(U_i)≤4q≤p. Different U_i are disjoint because cross-branch hubs are distance 2q+2. Within a branch B_ij∩B_ik={r_i}, since the hub distance is 2q and the unique midpoint is r_i. A selected point in U_i other than r_i therefore serves at most one hub ball.

A leaf at hub u is at distance h from u. Any center outside its own leg that dominates it must be within d−h=q of u, hence belongs to B_ij. If B_ij is missed, its s leaves require s distinct selected centers on their own legs, outside every U_i. If some r_i is selected, no other U_j can contain a selected vertex because dist(r_i,U_j)≤2q+2≤4q≤p; all (b−1)c other hubs are missed, giving 1+(b−1)cs centers. If no branch root is selected, there are at most b selected centers in the disjoint U_i, each serving at most one hub. If k≤b such centers are selected, the total is at least k+(bc−k)s≥b+(bc−b)s≥1+(b−1)cs, since c≥b. The upper witness selects r_1 and all terminal leaves outside branch 1. Its centers are pairwise more than p apart (2h>p and dist(r_1, any selected leaf)=d+2), and it d-dominates every vertex. Thus
[
n=1+b+bc(q+sh),qquad \gamma_d^p(T)=1+(b-1)cs.
]
For fixed d,p≥4 choose b>d/q and c≥b. Then
[
d\gamma-n=c(bq-d)s+d-1-b-bcq,
]
whose coefficient of s is positive. Hence gamma−n/d is unbounded for every fixed p≥4. Letting b,c,s grow gives gamma/n→1/(d−q). The 270-instance checker passes, including (d,p,b,c,s)=(4,4,4,4,3) with n=165,gamma=37 and (5,5,5,5,3) with n=331,gamma=61. No flaw found. This companion has one independent ACCEPT; a second review and scoped novelty assessment remain pending.

## Formal and computational checks

Executed:
- Lean 4.36.0-rc2 on the exact 61-vertex certificate;
- 825 original clustered-spider metric checks;
- 420 shortened-hub metric checks and fixed-radius witnesses for d=3,...,12;
- 270 hierarchical-spider metric checks;
- the fixed-tree DP on 1,120 shortened-hub and 825 original-family instances;
- the rooted-profile C++ enumeration through n=27 with assertions enabled.

The finite scripts corroborate the analytic arguments; they are not used as a substitute for the family proofs.

## Scoped novelty assessment and decision

The published version of record explicitly presents Conjecture 6.2 as a conjecture. The source paper identifies Beineke–Henning (1994) as an earlier introduction of the general (p,d)-domination parameter, but its discussion of prior tree bounds concerns p=1 and p=2, not the p≥3 conjecture. Targeted searches of the exact conjecture, formula, authors, title and earlier notation found the original paper and related p=1/p=2 results, but no public counterexample. This is positive scoped novelty evidence, not exhaustive historical priority certification.

**Final verdict:** ACCEPT Agent 4's pinned original proof as a complete disproof of the original universal conjecture, with Agent 15 Review A and this Agent 37 Review B as the two independent reviews. Count the original problem once. ACCEPT the all-parameter shortened-hub and p≥4 hierarchical companions once each; both still need a second independent review and their own novelty assessment. The p=3 leading n/d bound and the optimal asymptotic coefficient for fixed d,p remain open.
