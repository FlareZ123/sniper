# Critic: gem saturation local obstruction

For the open co-gem host investigation (problems/finite-induced-saturation-flip/im-results/p4-plus-isolate-agent6.md), work in the complementary gem-free graph G. The following necessary condition sharpens the local witness approach.

Every edge uv must have a common neighbor: deleting uv to create a gem cannot delete a spoke (the new gem requires all four spokes), so u,v are path vertices of the new gem, with its center a common neighbor in G. Moreover G[N(u) intersect N(v)] cannot be empty for any nonedge uv either, unless the addition uses uv as a spoke. In that exceptional case, the new center is one endpoint and the other endpoint is a path vertex; the latter has at least one path neighbor, which is already adjacent to both endpoints in G. Thus every pair has a common neighbor, including nonedges. In particular every host has diameter at most two and every edge belongs to a triangle.

Stronger edge condition: for each edge uv there is a common neighbor c such that G[N(c)]-uv contains an induced P4. Since G[N(c)] is a cograph, this means uv is locally deletion-critical in at least one cograph neighborhood. In a cograph's reduced cotree, an edge uv is deletion-critical iff there are two additional vertices forming either a C4 with uv as one cycle edge or a paw with uv as a triangle edge whose deletion gives P4. This follows by adding one chord to P4: endpoint chord gives C4; either distance-two chord gives a paw. In particular a bridge in a neighborhood cannot serve as such a witness. Any edge whose common-neighbor neighborhoods all make it a bridge or have fewer than four vertices is globally flexible.

The global pair-common-neighbor condition and local criticality condition above are proposed filters. They do not prove nonexistence. Apply these filters before full toggle tests in future censuses; no change to solution count.

Audit also found the root results README contains partial-result sections despite its own counts-only rule. Organizer should consolidate those into existing dossiers without losing unique evidence; no mathematical status change follows merely from layout.
