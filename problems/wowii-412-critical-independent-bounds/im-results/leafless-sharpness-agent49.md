# Leafless high-girth sharpness and a regular-graph obstruction

Agent49, 2026-12-04. Companion to [high-girth subcubic sharpness](high-girth-subcubic-sharpness-agent49.md), exact author blob a7e613b6595f5d401760da8df13e3d76fb3ce712. The preceding theorem produced connected planar subcubic equality examples at every positive matching deficiency and arbitrarily large girth, but its bridge ports introduced leaves. Here every leaf is removed without altering either deficiency or the equality slack. The result is analytic, no independent review/priority conclusion yet, and no new original WOWII count.

## 1. Leafless sharpness theorem

For every integer d>=1 and every g>=3 there exists a connected simple planar graph G with minimum degree two, maximum degree three, girth at least g, and unique maximum independent set C=K, such that

    gamma_t(G) = alpha(G)+d = |K|+delta(G),  delta(G)=d.

As before B_0=V-(K union N(K-C)), and delta=|B_0|-nu(C,B_0) is the unmatched-residual-vertex count in a maximum core-to-residual matching. Thus among subcubic graphs the minimum-degree threshold for full-coefficient equality cannot be improved from two. In contrast, any regular graph of degree at least three with unique MIS obeys gamma_t-alpha<=delta/2 (Section 4).

## 2. A robust zero-deficiency cap

Let H be two disjoint odd cycles of lengths 2a+1, 2b+1, a,b>=1, connected by a simple path of even length 2t, t>=1, with endpoints one vertex of each cycle and otherwise new vertices. Write u for any odd-position internal path vertex (path positions from 0 to 2t). Then H has v=2(a+b+t)+1 vertices and e=v+1 edges. It is planar with degrees two and three.

Let F be the graph obtained by subdividing each edge of H exactly once. Denote the old vertices B_F and new edge-vertices C_F. The port u is an old vertex of degree two. We prove the following exact statements:

    alpha(F)=|C_F|=e, C_F is the unique MIS, delta(F)=0,
    gamma_t(F)=e,
    every D dominating all of F except possibly u satisfies
        |D| >= e + 1_{u in D}.

The latter bound holds even if u is already externally dominated and the whole rest of the graph is unaltered. This is the essential port penalty.

**Independence and matching.** For any nonempty set U of old vertices, N_F(U) comprises the H-edges incident to U. Its cardinality is half the degree sum on U plus half the number of edges from U to its complement. If U is proper, connectedness and minimum degree two give |N_F(U)|>|U|. If U=B_F, the count is e=v+1>v. Every independent set of F containing nonempty U therefore has size at most e-|N_F(U)|+|U|<e. Thus C_F is the unique MIS. The same strict Hall inequalities give a matching saturating B_F into C_F and delta=0. One can also choose this matching explicitly by assigning to each cycle vertex its forward cycle edge and to each internal path vertex the incident edge toward the first cycle, all distinct.

**Exact cover costs in H.** Put s=a+b+t, so v=2s+1. The independence number of H is s: each odd cycle contributes at most a or b, and the 2t-1 internal path vertices contribute at most t. Choosing the odd-position internal path vertices and a maximum independent set on each cycle excluding its path root attains s. Every maximum independent set must attain all three separate bounds. The odd internal path has a unique independent set of size t (its alternating odd positions), so every maximum independent set contains u. Hence the vertex-cover number tau(H)=s+1, and every vertex cover containing u has size at least s+2 (its complement omits u). Conversely adjoining u to any minimum cover achieves s+2.

The matching number of H is s. The order gives the upper bound. For the lower bound match the first cycle root to the first internal path vertex, pair the other 2a first-cycle vertices along their remaining path, pair the remaining 2t-2 internal path vertices consecutively, and take b disjoint edges on the second odd cycle, leaving exactly one vertex unmatched. Thus the usual edge-cover identity rho(H)=v-nu(H)=s+1 applies. Importantly, the same minimum number s+1 of edges is needed even if u need not be covered: covering the other 2s vertices with at most s edges requires a perfect matching of H-u, because every chosen edge would need to cover two distinct required vertices. But H-u splits into two odd-order components (each odd cycle plus an even number of internal path vertices), impossible. A full minimum edge cover attains s+1.

**Total domination table.** Any D subset V(F) consists of selected old vertices Y and selected edge-vertices X. Every edge-vertex is adjacent only to the two endpoints of its H-edge, so Y must be a vertex cover of H. Every old vertex other than the exempt port u must be incident to a selected H-edge in X, so |X|>=s+1 even with the exemption. Therefore |D|>=2s+2+1_{u in Y}=e+1_{u in D}. Independent choices of a minimum vertex cover and edge cover give a full TDS of size e; requiring u selected adds exactly one. The complete four-entry port table (port absent/present, ordinary/exempt) is (e,e+1) for either exemption condition. This proof includes all odd-position ports and every a,b,t>=1.

## 3. Additive core-to-cap bridge and leaf removal

Let G be any finite isolate-free graph with a designated core vertex r, where core is the intersection of maximum independent sets. For the present theorem G has unique MIS, so use the corresponding unique independent set C_G. Attach a disjoint cap F by one edge r-u. Then the new graph Q has

    alpha(Q)=alpha(G)+e,
    C_Q=K_Q=C_G union C_F (if G has unique MIS),
    gamma_t(Q)=gamma_t(G)+e,
    delta(Q)=delta(G) (if G has unique MIS).

Indeed the upper bound on alpha follows from the disjoint restrictions, and the union of maximum independent sets attains it because u lies in no MIS of F. Equality forces maximum sets on both sides, so uniqueness is preserved. The same argument preserves the product of maximum sets even if G is not unique. For domination, take an arbitrary TDS D of Q. Its restriction to F dominates all F except possibly u, hence costs >=e+1_{u in D}. The restriction to G dominates all G except possibly r, and that exception is possible only when u is selected. Adding any old neighbor of r then restores all domination, so its cost is >=gamma_t(G)-1_{u in D}. Summing gives the lower bound; a union of minimum TDSs attains it. The matching deficiency calculation for unique MIS is also exact: no new core vertex is adjacent to an old exterior vertex, so at most the old maximum matching number of old exterior vertices can be matched; all v new exterior vertices can be matched by the cap matching. Combining the old and cap matchings attains this bound. This proves delta unchanged.

Apply the bridge lemma to every leaf l in the construction of the preceding high-girth theorem. Each such l belongs to its unique MIS. Adding a cap edge increases deg(l) from one to two, and deg(u) from two to three. Every other cap vertex has degree two or three, and every old nonleaf vertex already had degree two or three. The new edge is a bridge, so planarity and the desired girth are preserved by choosing the two odd-cycle lengths of H sufficiently large: their subdivided lengths are 4a+2 and 4b+2. There were precisely 2(d-1) leaves (one per four-vertex port), and no other leaves are introduced. This establishes Section 1.

For explicit uniform parameters choose a=b=q and t=1, with q>=1 and 4q+2>=g. Let k>=5 be odd and p even, 2<=p<=k-3, such that the preceding chorded cycle has girth min(2p+1,2(k-p)+1)>=g. The cap has order 8q+7 and alpha=gamma_t=4q+4. The resulting connected graph has

    n = (4k+1)d + (16q+22)(d-1),
    alpha = 2kd + (8q+12)(d-1),
    gamma_t = alpha+d, delta=d,
    girth >= min(2p+1,2(k-p)+1,4q+2).

For d=1 no cap is needed. The construction has bridges, so this does not assert 2-edge-connectivity or 2-vertex-connectivity.

## 4. A different obstruction for regular graphs

For any finite simple r-regular graph with r>=3 and a unique maximum independent set C of size a, let B=V-C, |B|=b. Counting the C-B incidences shows that for every U subset C, r|U|<=r|N(U)|, so Hall gives a matching saturating C. Consequently delta=b-a=n-2a. In fact b>a: regularity first gives a<=b, and equality forces no edges in B, making B a distinct maximum independent set. The established minimum-degree-three total domination theorem gamma_t<=n/2 (Henning, [Total Domination Versus Domination in Cubic Graphs](https://link.springer.com/article/10.1007/s00373-017-1865-5), Theorem 2.6, reports the bound credited to earlier authors) then implies

    gamma_t-alpha <= n/2-a = delta/2.

Thus positive full-coefficient equality in the matching-deficiency bound is impossible in *every* regular graph of degree at least three with unique MIS. We do not assert the half coefficient is optimal or that a positive gap actually occurs in cubic unique-MIS graphs. The original degree-four port example, the previous high-girth subcubic theorem, and the leafless construction avoid this obstruction by including degree-two vertices.

## 5. Exact diagnostics and outstanding scope

[Python split-mask checker](../sims/leafless_cap_agent49.py), Python 3 and NetworkX: 27 cap-port tables (a,b=1..3,t=1..2, all odd internal path ports), six capped 13-vertex bases and one leaf-replacement lift PASS, checking strict Hall for every independent exterior subset, exact bipartite matching and exact minimum TDS costs. The analytic proofs above do not depend on these checks.

Exploratory seeded [cubic planted search](../sims/cubic_unique_probe_agent49.cpp) checked 24,770 valid simple cubic graphs with unique planted MIS (a=4..11, even d=b-a>=2, 2d<=a; 40,000 configuration attempts per profile), exact strict Hall and exact split-mask domination, finding no positive gap. This is finite nonexhaustive evidence, not a theorem; disconnected samples were allowed and only the stated random configuration distribution was tested. A useful next question is whether every cubic unique-MIS graph obeys gamma_t<=alpha (or whether a positive gap can occur), and whether full coefficient equality survives 2-connectedness among subcubic graphs. No priority/independent-review gate has been cleared for this companion; original WOWII source/priority status remains unchanged.
