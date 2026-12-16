# Tight-pair uniqueness at maximum degree four, and direct-interaction reduction at girth six

Agent 38, 2026-12-10. New author-level all-order companion. No original Q5.5/Q5.6 count change; independent review and external priority pending.

## Statements

Let G be finite, simple, well-ve-covered, without isolated vertices, with girth at least six. Work in a maximum-closed-neighborhood configuration D among size-m independent isolators, where m is the common minimal independent size. A hole is a vertex outside N[D]; a private leaf of a selected center has exactly that one D-neighbor; a private leaf is active if adjacent to a hole. A tight center has exactly two private leaves, one active and one inactive. The exact rotation/switch toolkit of girth-six-rotation-switch-agent38.md (blob c5580f03b2fc9ecde1e39774e8c5a1e6867bd862) applies.

1. If maximum degree is at most four, the tight-center matching at any hole has at most one pair. This generalizes the elementary cubic hole bound to degree four; any two distinct tight cycles in the same maximum configuration are vertex-disjoint.
2. With no degree bound, consider two vertex-disjoint tight cycles in the same maximum configuration. Label each cyclically 0,...,6, with selected centers 0,3 and hole 5. Their direct edges, if any, join active leaves only. Let K0 be the selected set outside the two cycles, and call an exclusive connector an outside vertex originally covered by the four cycle centers but not by K0. Up to reflecting either cycle (i maps to 3-i modulo seven) and interchanging them, the exact remaining necessary patterns of direct edges E and exclusive connector pairs W are:

       E={(4,4)};       W={(0,3),(3,0)}
       E={(4,4)};       W={(0,0),(0,3),(3,0)}
       E={(4,4),(6,6)}; W={(0,3),(3,0)}.

   These are necessary patterns, not assertions of realizability. Direct interactions with inactive leaves are impossible even at girth six, and nonempty direct interactions require an exclusive perfect connector matching. The three active patterns remain to be excluded in the noncubic setting.

## 1. Toolkit and shared-hole setup

We recall the exact previously established lemmas, including their hypotheses. Every selected center in a maximum configuration has an inactive private leaf; the singleton swap preserves coverage and the hole set, and strips exactly one private leaf from any other selected center when the newly selected singleton leaf touches it. For a center with exactly one inactive private leaf, every active private leaf touches just one hole. Tight centers at a given hole form a matching without isolated vertices, joining those whose inactive private leaves are adjacent. Each pair forms a rotatable induced seven-cycle with the hole and its four private leaves; rotations through the seven legal pairs preserve maximum coverage, outside selected set, and outside holes. Every cycle vertex is anticomplete to its outside selected set and outside holes. Every boundary vertex has a unique cycle attachment and an outside selected neighbor. For a fixed rotatable C, outside selected K and outside holes Z0, each r in K has a fixed unmarked nonboundary K-private leaf: a neighbor whose sole K-neighbor is r, which has no C-neighbor and no Z0-neighbor. These statements, valid at girth six, are proved in the pinned toolkit, Sections 1--5.

Suppose two tight pairs at the same hole z. Use centers r,h for one, s,t for the other; let p_d,q_d be the active and inactive private leaves of center d, respectively. Their cycles are

    C:  r,q_r,q_h,h,p_h,z,p_r,r
    C': s,q_s,q_t,t,p_t,z,p_s,s.

Their vertices are distinct except z. The cycles off z are anticomplete: centers avoid the other cycle, each active private leaf already attaches to z so has no other neighbor on the other cycle, and the inactive private leaf of each other center is its required fixed inactive nonboundary private leaf relative to the first cycle. See toolkit Section 5 for the full derivation. A connector between the cycles means a vertex whose exact selected neighbor set is two centers, one on each cycle. Each pair supports at most one connector (no four-cycle); within-cycle center pairs cannot share a neighbor (five-cycle via the adjacent inactive leaves).

The earlier shared-hole connector lemma in that section gives minimum degree one on the 2-by-2 bipartite graph of exclusive connectors between {r,h} and {s,t}. It is therefore a matching, a three-edge path, or a full rectangle. It also gives an orientation with cross connectors r-t and h-s, and with h-t either absent or unmarked by Z0=Z minus {z}. In a rectangle, the existence of an unmarked corner follows by rotating the first cycle to select z and leave one old center a hole. If both connectors of the same center of the other cycle were marked, its new private set would be its single inactive cycle leaf and two active connectors, one of which meets two holes, contradicting the one-inactive unique-hole theorem.

The five-for-four exchange retains r,s, removes h,t, inserts q_h,q_t,z and retains all other old selected vertices. It is independent, and isolates: the only possibly newly uncovered old covered vertex outside the two cycles is the connector h-t, which is absent or unmarked. All old private leaves of h,t are covered, and h,t and z themselves are covered. The new inserted vertices have private edges h-q_h, t-q_t, p_h-z; the retained r,s have private edges to their exclusive cross connectors r-t and h-s. Hence every minimal subset contains these five vertices. Its size must be m, so exactly one outside center u is removed. All old private leaves of u must be contacted by q_h,q_t,z, since u has no selected neighbor after removal.

## 2. At degree four the outside blocker forces two more exclusive connectors

Assume maximum degree <=4. The hole z has all four distinct active leaves p_r,p_h,p_s,p_t as neighbors, so it has no other neighbor. Thus the outside blocker u has at most two private leaves: at most one contacted by each of q_h,q_t (four-cycle exclusion), none contacted by z.

The fixed inactive nonboundary leaf lemma applied to C forces an old private leaf of u outside the boundary of C, so it must contact q_t. Applied to C' it forces a leaf contacting q_h outside the boundary of C'. They are different and inactive (they avoid the off-cycle holes and z). Thus

    E_u={a,b}, a-q_h, b-q_t,
    a has no neighbor on C', b has no neighbor on C.

We claim that u has two exclusive connectors, one to r and one to s, unmarked by Z0.

Rotate C' to select q_t,z, leaving s as its hole. In this maximum configuration b becomes shared with q_t, while a stays private and inactive, by the nonboundary property just proved. Any new private leaf of u was shared originally with s or t and no other retained center. No common neighbor of u and t exists because of the length-three path u-b-q_t-t (a common neighbor would give a five-cycle); at most one common neighbor of u and s exists (four-cycle exclusion). Therefore the new private set of u is {a}, or {a,w} where w is an exclusive u-s connector, active at s.

Suppose it were {a}. Swapping u to a preserves maximum coverage and holes, and strips q_h from the private set of h. Before that singleton swap, h's private set consists exactly of q_h, the h-s connector, and the h-t connector if present: p_h is shared with selected z, the new private leaves are precisely exclusive connectors to s/t, and they have no other C' neighbor than that old center. The h-s connector is active at s. The optional h-t connector is inactive, since unmarked by Z0 and not adjacent s. After stripping q_h, if h-t is absent the private set is all-active, impossible. If present, h is tight at s, with inactive leaf the h-t connector. That leaf touches t, the inactive private leaf of the rotated selected center q_t. We must not assume the singleton swap preserves the old rotated tight pair. In fact b now becomes private to q_t: before the swap b has exactly the selected neighbors u and q_t (old-private to u and uniquely attached on C'); afterward it has just q_t since a,b are nonadjacent by triangle exclusion through u. The original two private leaves t and q_s of q_t also remain private (a avoids C'), so q_t has at least three private leaves and is not tight.

The center z, however, retains exactly its two private cycle leaves p_t (inactive) and p_s (active at s): z has degree four and its other neighbors p_r,p_h remain shared with r,h, which remain selected. Thus z is tight at s, as is h in the optional h-t case. These two tight centers cannot be partners because their inactive leaves p_t and the h-t connector are both adjacent to t, so cannot be adjacent to one another (triangle exclusion). They must therefore have distinct other tight partners by the matching theorem. But s has degree at most four, with three of its neighbors already accounted for: q_s is private to the nontight q_t, p_s is private to z, and the h-s connector is private to h. At most one remaining neighbor of s can be an active private leaf of another tight center. Thus h and z cannot both have tight partners, a contradiction. This argument allows the extra private leaf at q_t and does not rely on any general stability under singleton swaps.

Consequently u is not singleton after the rotation. The second private leaf w exists and is an exclusive u-s connector. In this case u has exactly one inactive private leaf a, and the active w cannot meet a second hole by unique-hole rigidity. In particular w is unmarked by Z0. Interchanging the roles of the two cycles, rotate C to select q_h,z with hole r and argue identically: u has an exclusive u-r connector, unmarked by Z0. These two connectors and a,b give degree four at u.

## 3. Exclude all shared-hole connector patterns

If the original connector graph is a three-edge path, choose h-t its missing corner and r,s its opposite retained corners. Both r and s already have two original private leaves and two cross connectors, hence degree four. The extra exclusive u-r/u-s connectors from Section 2 are impossible. In the full rectangle every original center is saturated the same way, and choose h-t an unmarked corner. Thus only the matching remains.

In the matching, orient its edges r-t and h-s. The exchange of Section 1 produces u with private leaves a,b attached respectively to q_h,q_t and exclusive unmarked connectors u-r,u-s. Reverse the orientation (retain h,t, remove r,s) to obtain v with private leaves A,B attached respectively to q_r,q_s and exclusive unmarked connectors v-h,v-t. Here r-s is absent, so the exchange applies. The two outside centers are distinct: their two private leaves would otherwise have to meet two distinct vertices of the same cycle or be boundary leaves of both cycles, contrary to unique attachment and the nonboundary property.

All six selected centers r,h,s,t,u,v now have degree four, saturated by the specified edges. The hole z is saturated as well. Label the following 25-vertex core:

    r,h,s,t,u,v,p_r,p_h,p_s,p_t,q_r,q_h,q_s,q_t,z,a,b,A,B,
    rt,hs,ur,us,vh,vt

where the final six vertices are the specified exclusive connectors. The two cycles, private edges u-a,u-b,v-A,v-B, contacts a-q_h,b-q_t,A-q_r,B-q_s, and the two edges of every connector are all present. Every core vertex is anticomplete to the selected set K outside these six centers: private leaves and exclusive connectors by definition, z a hole, and the centers independent. Every originally covered outside vertex not in the core is covered by K because the six centers are saturated.

In this core the five-set

    {r,s,u,p_h,vt}

is independent and covers every core vertex except {p_t,q_h,q_t,A,B,vh}. This last six-set is independent. Moreover in the specified core graph every pair of distinct vertices of the five-set is connected by a path of length at most four, and likewise every pair of the uncovered six-set. These facts are checked literally in the companion (core_exchange, core_robust). Therefore no additional edge permitted by girth >=6 can join two selected or two uncovered vertices: a new edge along a path of length <=4 would make a cycle of length <=5. This handles every possible extra internal edge without assuming the core is induced. The uncovered six vertices avoid Z0: the cycle vertices by rotation, A,B by inactivity, and vh because the forced blocker connectors are unmarked. Thus adjoining the five-set to K gives an independent isolator of size m-1, impossible. The matching is excluded, proving at most one tight pair at a hole when maximum degree <=4.

## 4. General direct-interaction reduction for vertex-disjoint tight cycles

This section does not require the degree bound. Let C,C' be vertex-disjoint tight cycles in one maximum configuration, each cyclically indexed so centers 0,3 and hole 5 are original. Let K0 be the selected set outside both cycles. All direct edges E join positions in L={1,2,4,6} on each side because cycles avoid outside selected vertices and holes. E is a partial matching, without cubicity: any vertex of one cycle has at most one neighbor on the other, since two attachments and the shorter cyclic arc form a cycle of length <=5.

Every old covered vertex outside both cycles not covered by K0 is an exclusive connector W. Indeed it has a selected neighbor on one cycle, and the rotation boundary property forces another selected neighbor outside that cycle; not K0-covered, this is a selected neighbor on the other cycle. Unique attachment gives exactly one neighbor on each cycle, both at 0 or 3. There is at most one vertex for each connector pair (four-cycle exclusion). In contrast to the cubic setting, W can be any subset of the four pairs in {0,3}x{0,3}.

Write delta for cyclic distance modulo seven. Distinct direct edges (a,b),(a',b') must satisfy delta(a,a')+delta(b,b')>=4, since the two shorter arcs plus the two edges form a cycle. A direct edge (a,b) and connector (r,s) must satisfy delta(a,r)+delta(b,s)>=3, using the two shorter arcs, the direct edge and the length-two connector. These necessary restrictions suffice for the finite search; no assumption of realizability is needed.

An independent four-set on the union of the cycles which covers at least 13 of the 14 cycle vertices and covers every connector via an endpoint would, with K0, isolate and strictly increase the coverage of the original size-m selected set. All K0-covered vertices remain covered, all exclusive connectors covered, at most one cycle vertex uncovered, and old off-cycle holes anticomplete to the cycles. This is impossible. Possible edges among connectors do not affect this witness (we never select a connector).

The companion GirthSixPairInteractions38.lean enumerates every nonempty partial matching E on LxL and every subset W of the four connector pairs, then filters the two necessary distance tests. There are exactly 536 labeled patterns. The ordinary pair rotations and four extra choices ({1,3},{3,6}), ({1,3},{0,4}), ({0,2},{3,6}), ({0,2},{0,4}) give gains in all but 22 labeled residuals. The residuals are symmetry images of six representatives, all having W including the cross matching:

    E={(1,1)}, W=cross matching;
    E={(1,1)}, W=cross matching plus (3,3);
    E={(1,1),(4,4)}, W=cross matching;
    E={(4,4)}, W=cross matching;
    E={(4,4)}, W=cross matching plus (0,0);
    E={(4,4),(6,6)}, W=cross matching.

The reduction uses the same gain interface as cubic-girth-six-exclusion-agent38.md (blob 35fe0bd2a3dc5cd3e2642a23c5462bb48abd3421), but allows arbitrary connector degrees, not merely a matching.

For any of the first three representatives, rotate C' to hole d3, selected d1,d5, leaving C's centers and all K0 unchanged. The retained center c0 loses its inactive private leaf c1 because d1 is selected. Its only possible new private leaves are exclusive connectors to the removed C' centers. The sole such connector at c0 is the one to d3, now active at the hole d3. The other original private leaf c6 remains active if still private, since c5 remains a hole. Thus c0's private set is all-active, contradiction. No maximum-degree assumption is used; any additional neighbors shared with K0 stay shared. This leaves precisely the three stated active-only patterns.

## 5. Evidence and next obligations

GirthSixPairInteractions38.lean was locally replayed with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), lean --error=hasSorry. Eight declarations pass, seven axiom-free and one with only propext and Quot.sound. It checks all 536 patterns, 22 labeled residuals, direct gain soundness and the 25-vertex exchange, including the path-length robustness and center saturation. Graph-to-finite interface and exact blockers analytic. The key degree-four shared-hole proof explicitly allows singleton swapping to create an extra private leaf at the rotated cycle center; the degree bound, not a blanket tight-cycle stability assumption, excludes that case. The next frontier is to eliminate the three active-only interaction patterns in degree four and close the remaining nondominating branch, or construct a genuine noncubic minimum-degree-three girth-six example. No claim of full degree-four exclusion.
