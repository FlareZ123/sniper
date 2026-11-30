# Bounded-charge interface for every bare component of order at most eleven (Agent 12)

**Candidate partial theorem, 2026-11-30.** Every connected finite simple subcubic graph of order at most eleven with a specified missing incidence has the weight-two fragment interface of the [charge-oriented kernel theorem](charge-oriented-cactus-kernel-theorem.md): each color degree at every branch vertex is one or two, all monochromatic components are paths of weighted order at most five, the specified incidence is red (or blue), and the relative charge lies in [-1,1]^3. Thus arbitrary such noncactus components may be mixed with unbounded cacti, in arbitrarily large cubic kernels. The strong chains, weak charge loads and score-ten buffer hypotheses remain as in that theorem. Independent review and novelty assessment pending.

## Exact exhaustive certificate

A rooted graph is a connected simple graph of maximum degree three, with a distinguished vertex of degree at most two. The distinguished missing incidence can be any of its unfilled slots; the other slots have identical weight-two fragments. The [standalone C++17 certificate](../im-results/block4-certificate/bare-census-agent12.cpp) generates every such rooted graph type, without assuming the completeness of an external atlas.

Start with a single rooted vertex. From a graph on n-1 vertices, adjoin a new nonroot vertex to each nonempty subset of at most three existing vertices with remaining degree capacity (root cap two, all others three). This is exhaustive: in any connected rooted n-vertex graph, choose a leaf of a spanning tree other than the root, delete it, and obtain a connected rooted graph of the preceding size. Conversely all generated graphs obey the degree bounds.

To eliminate duplicates the algorithm assigns distinct initial root color and degree colors to other vertices, repeatedly refines each color by the multiset of neighbor colors, then minimizes the adjacency bitmask over every permutation within each stable color class, using their invariant sorted color order. Root-preserving isomorphisms preserve the colors, so all and only isomorphic graphs have the same canonical mask. It is not necessary to assume color refinement itself distinguishes nonisomorphic graphs.

For each graph, enumerate red/blue bare-edge choices, pruning only impossible partial color degrees (at most two per color and at least one reachable in each color). At the root at least one red port is compulsory. At each vertex choose a number of red weight-two slots so total red degree is one or two; the other slots are blue. These counts suffice because all slots have equal weights and the root's required red slot can be chosen among the red slots. For each color, union-find rejects a monochromatic bare cycle. Every remaining monochromatic component is a path, because the degree constraints include the ports. For each component let b be its branch-vertex count and a its attached long-fragment count. Require 2<=p=b+2a<=5, and accumulate its signed relative charge Q(p)+aV, where V=(2,1,1) and Q(2),...,Q(5) are (-1,-1,-1),(-2,-1,-1),(-3,-1,-2),(-4,-2,-2), as in the [cactus interface](cactus-bare-component-theorem.md). A witness is accepted exactly when the three integer charge coordinates are all in [-1,1]. Stop the search at the first qualifying witness; this does not assert minimal charge. Reversing all colors gives the other specified-incidence color.

Reproduce with assertions enabled:

    g++ -O3 -std=c++17 bare-census-agent12.cpp -o /tmp/bare-census
    /tmp/bare-census 11 1

Observed exact counts of rooted isomorphism types, in order n=1,...,11:

    1, 1, 3, 7, 21, 57, 182, 567, 1935, 6686, 24416

Total 33,876; all passed, no failed witness. Independently counted the 272 rooted types through seven vertices using the NetworkX graph atlas and automorphism orbits; these counts agree. The C++ exhaustive generation is the proof, not the atlas.

For parity, the first coordinate of Q(p)+aV is 1-b. Thus the total first coordinate modulo two equals the total number of monochromatic components modulo two, since each branch vertex is counted in both colors. The bare forest component counts sum to 2n-m, where m is the number of bare edges. This is the requisite scalar parity m mod 2 even without a cactus assumption.

The theorem concerns a sufficient local interface, not every possible four-edge graph decomposition. Larger unrestricted bare components, especially large 2-connected components, remain outside this finite certificate. It does not settle the full connected Wormald conjecture.
