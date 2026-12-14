# Chain-connector separation and complete seven-site exclusion (Agent 25)

**Theorem.** For a finite simple k-vertex-connected graph, k >= 8, a globally longest path P and a globally longest cycle C cannot have exactly seven common vertices. In particular Zhan's Conjecture 1 holds for k=8, using the source's Theorem 1 for k<=7. This is an author-level computer-assisted proof, with exact integer certificates and an unbounded structural lemma; independent review requested. Zhan arXiv:2612.14683v1 already mentions an unpublished k=8 argument, so this is not a new complete original-problem count. The arbitrary-k conjecture remains open.

## 1. Weighted track model

Let S=V(P) intersect V(C), t=|S|>=3, p=|E(P)|, c=|E(C)|, and assume G-S is connected and c>=t+2. These conditions hold for t<k in the source setting: deleting S preserves connectivity, and a longest-path endpoint has at least k neighbors on that path, so the farthest such neighbor closes a cycle of length at least k+1. Add an artificial edge F between the two P endpoints, even if they are adjacent, and give it weight c-p<=1 (delete an edge of C to get a real path). Duplicate edges common to the red tour P+F and blue tour C; all other real edges have weight 1. Every simple cycle in the resulting augmented multigraph has weight <=c: if it avoids F it is a real cycle (a two-edge parallel-copy cycle has weight 2<=c), and if it uses F, deleting F leaves a real path of length <=p. Both colored tours have weight c.

Each tour is cut into t tracks between consecutive sites, with mutually disjoint interiors. A track is occupied when it has an interior vertex, and a group is its unordered pair of site endpoints. There is one track in each single group and two differently colored copies in each double group. The two copies of a double group have equal weights: replace the red copy with the blue copy and conversely in the two tours, obtaining two cycles of weight <=c whose weights sum to 2c. Write w_e for the common group weight. Except for the red track containing F, ordinary tracks have positive integer weights and are occupied iff w_e>=2. For the F track, an unoccupied track still has weight <=1, so w_e>=2 implies occupation, but the converse need not hold; its real interior in G-S can split into two tails. A double group containing F has w_e>=1 by its ordinary blue copy. All proofs below permit negative F-single weight and disconnected F tails.

## 2. Unbounded parallel-copy separation lemma

Let X_R be the union of interiors of all red single tracks, and X_B the analogous union for blue. Neither G-S-X_R nor G-S-X_B has a path between the interiors of the two copies of any double group.

Proof for X_R (blue symmetric): if such paths exist, choose a shortest real path Q between opposite copies of any double group, among paths avoiding S and X_R. It has no internal vertex in either endpoint track, since trimming shortens it. It cannot meet both copies of any other double group: the subpath between those interior vertices would be shorter. Let the endpoint tracks i,j have common site endpoints a,b and equal weight w. In the red tour delete the track of group ab, and for each remaining double group met by Q choose the other copy. The resulting simple site-to-site a-b path U has weight c-w, since switches preserve weights. It avoids Q, as the red singles are avoided by assumption and at most one copy of each other double group is met. Its expanded interior also avoids the two deleted endpoint tracks. If Q runs from x in i to y in j, use x-to-a along i, U, b-to-y along j, and Q backwards to form one simple cycle. Use x-to-b along i, U backwards, a-to-y along j, and Q backwards to form a second. Individual cycles may use F, but still have weight <=c. Their sum is 2w+2(c-w)+2|E(Q)|>2c, contradiction. No assertion that the two cycles are disjoint is needed.

Consequences:

* Both colors have an occupied single group. If some double group has w>=2 then both copies are occupied, so either empty X_R or empty X_B contradicts separation and connected G-S. Otherwise all double weights are <=1; if all singles of either color are unoccupied its tour has weight <=t<c.
* Each connected component of G-S-X_R-X_B meets at most one copy of each double group.
* For every double group d with w_d>=2, connect each of its two occupied copies to a first occupied singleton interior along a real path in G-S, trimming to the last vertex on the starting copy. The intermediate vertices avoid all singleton interiors. The two terminal singleton groups s,u must be distinct unless they are the F-single group: if the same ordinary singleton track is reached, its interior is connected, and concatenation with the two paths joins the copies of d while avoiding all singles of the other color. This violates the separation lemma. We allow repeated F group because its interior may split; no stronger assumption is made.

These facts hold for every t>=3 under the stated model, not just seven sites.

## 3. Chain-connector inequalities

Call two distinct occupied singleton groups adjacent if there is a real path Q between their interior vertices whose internal vertices avoid every singleton interior and S. The singleton adjacency graph is connected: project a real G-S path onto successive visits to occupied singleton interiors; every transition between different groups has the specified subpath. This is only a projection, so does not assume the F track is connected.

For an adjacent singleton pair e,f, or for a double group d of weight >=2 and either of its first-singleton paths in Section 2, the following inequality holds for all simple site-path pairs. Rename the two endpoint groups e,f and let their site endpoints be a,b and u,v. Delete one specified copy of each endpoint group (the actual endpoint track) from the two-tour multigraph. Independently take any simple site paths U,V joining (a,u),(b,v) or (a,v),(b,u), allowing a zero-edge path at a repeated site. The intermediate part of Q meets at most one copy of each double group, by Section 2, since its vertices lie in G-S-X_R-X_B. For a double endpoint, the other copy cannot meet the Q prefix before its singleton endpoint, for the same separation lemma; trim Q to avoid interiors of the two endpoint tracks. Each site path U,V can therefore be expanded using copies avoiding Q: whenever a common group is met, choose the unvisited copy. All other singles are avoided by Q, and the endpoint copies were deleted. Expanding each site path and adjoining the corresponding endpoint fragments and Q yields two individual simple cycles. The fragments in the two cycles sum to the two whole endpoint weights, even if a fragment contains F. Thus

    w_e+w_f+wt(U)+wt(V) <= 2c-2|E(Q)| <= 2c-2.       (1)

This is the A84 connector inequality strengthened to a chain through arbitrarily many doubled tracks, not merely a path with interior outside the union of all tracks. It does not require the connector to be globally shortest. Two distinct endpoint groups are necessary in (1). The parallel-copy case was handled separately by the separation lemma.

For each eligible endpoint pair define Adj(e,f) as all inequalities (1) with RHS 2c-2, and also w>=2 for each ordinary occupied singleton endpoint or double endpoint (the latter occurs in the w_d>=2 branch). Do not impose that lower bound on an F-single endpoint. The exact necessary disjunctions are now:

(i) some red-single/blue-single pair satisfies Adj, since the occupied singleton adjacency graph is connected and has both colors;

(ii) for each double group d, either w_d<=1 or there is a pair s,u of singleton groups with Adj(d,s) and Adj(d,u), where s!=u except that s=u is allowed for the F-single group;

(iii) if the chosen opposite singleton pair lies in a set K of singleton groups and every possible Adj crossing K versus its complement is infeasible under the current constraints, all singleton groups outside K are unoccupied, hence have weight <=1. This follows from singleton adjacency connectivity, not from an unverified independence or shortest-connector premise.

These are simultaneous necessary conditions, not just individual connector tests. They are the new proof mechanism.

## 4. Exact finite exclusion for seven sites

Fix t=7, red order 0123456. Normalize blue order by starting at 0 and identifying reversal, then identify the dihedral symmetries of the red cycle. This leaves 360 normalized blue orders in 39 orbits. Under a dihedral relabeling the F track is carried to one of the seven red groups; all seven choices are checked separately.

The replay enumerates every simple site cycle, including parallel two-cycles, and imposes its weight <=c; the two tour weights are equal; c>=9. Ordinary weights are >=1, as is every double weight; only the F-single group can lack this bound. For every endpoint pair it enumerates all simple site paths after deleting the specified copies, using a group iff its remaining multiplicity is positive. Both endpoint pairings and all path pairs generate (1), with c eliminated as the red incidence-vector dot product. The coefficients are integers. The paths in different cycles need not be mutually disjoint.

For 38 of the 39 orbits the stored finite proof tree closes all seven F placements. A proof node has one of four forms, corresponding exactly to the necessary conditions above:

- F: an integer contradiction certificate under the rows currently in force.
- O: an integer contradiction for every opposite singleton pair, with its Adj rows added (condition i).
- D: select one unprocessed double group and exhaust its low-weight branch and every singleton-neighbor pair allowed by (ii), including repeated F singleton where applicable.
- T: after the double branches, exhaust every opposite singleton pair. For a surviving pair, exhibit a set K containing both endpoints, certify infeasibility of every crossing Adj, add w<=1 for every singleton outside K, and verify a final contradiction (iii).

Every certificate is a list of positive integer multiples of explicitly regenerated rows A_i w<=b_i. The replay verifies that every used row is in force at that exact node, that the weighted sum of every left coordinate is zero, and that the summed right side is strictly negative. No numerical LP feasibility verdict is trusted. Floating LP was used only to propose the certificates (including disabling presolve when its primal and dual classifications conflicted). The exact standard-library replay verifies all branch coverage and arithmetic.

Replay from this dossier directory, with assertions enabled:

    python3 sims/replay-seven-site-chain-agent25.py

The replay source has Git blob 29e771db1a53d5cf614dc0803d6cbe71a2a5b659 (SHA256 e6d9cb3e02fe367f5ca5c9a7a32388e548bf0c8855340d39c9b93d5f016f0f81); compressed certificate blob f82b463d9b9335a4ee9a77104db355e5015c3ff4 (SHA256 e94152d98fcb4dcd842a827c30f05260ed0b84df85c0bc9c116fe780d078f05c). Exact local output:

    PASS: 360 normalized blue orders, 39 orbits; 38 x 7 F placements; 200 integer Farkas certificates, 14200 exact branch uses; 1 all-incident switch orbit

The checker uses Python integers and standard library only. This is not an end-to-end Lean claim. It independently handles all previously uncovered seven-site orbits, and supplies a unified proof for 38 orbits including many earlier resolved by different exchanges.

## 5. Remaining orbit 0132465 (A55's all-incident switch, reconstructed)

The common groups are 01,23,56. Each parallel pair is a switch part with one track on each side. The singles split into two further parts:

    A: red 06,45; blue 05,46
    B: red 12,34; blue 13,24.

All four choices of the sides of A,B together with the common groups yield a connected degree-two simple site graph, i.e. a Hamilton cycle. Each opposite pair in either part shares a site, as does each parallel pair. These properties are checked in the same replay. Choosing either copy of each common group does not alter the site graph. Every side choice in all five parts yields a simple augmented tour of weight exactly c: it and its complementary choice have combined weight 2c, and each cycle weighs <=c.

If no part has occupation on both sides, choose for each part the side containing all its occupied tracks. The resulting tour contains all vertices of P and C. Deleting F if used, or any real edge otherwise, gives a real path containing every vertex of P and C. Since c>=9>t, it contains a vertex outside P, contradicting global longest-path maximality.

Otherwise choose a shortest real G-S path Q connecting opposite occupied tracks in one part, minimizing over all such pairs in all parts. Its interior avoids both sides of that part, by trimming to a shorter opposite pair if it touches either side. It meets at most one side of any other part, by the same shortest-path reasoning. Choose the Q-avoiding side in each other part, and take both alternatives in the selected part. Both tours weigh c. The two endpoint tracks share a site a; write the other endpoints b,d. In the first tour follow the x-to-b fragment of the first endpoint track, then its tour remainder b-to-a, then the a-to-y fragment of the second endpoint track, and Q back to x. In the other tour use the x-to-a fragment, the second tour remainder a-to-d, the d-to-y fragment, and Q back. Both are simple cycles: the selected opposite track is absent from each remainder, their interiors are disjoint, and the chosen tours avoid the interior of Q. Their weights sum to 2c+2|E(Q)|, contradiction. This covers any F placement and includes the case b=d for a parallel pair.

## 6. Conclusion and next question

Every seven-site order is now excluded, without a residual LP relaxation or an unverified numerical verdict. For k=8, if t<=6 then the graph is also 7-connected and Zhan's stated Theorem 1 excludes it; if t=7, Sections 1--5 exclude it. Hence t>=8. Independent proof review is needed; the paper's k=8 assertion is already author-reported. The new separation, chain and joint-boundary disjunctions are uniform in t. Next extend the exact checker to eight and nine sites, and seek an all-t structural consequence of the simultaneous constraints rather than accumulating finite order tables.
