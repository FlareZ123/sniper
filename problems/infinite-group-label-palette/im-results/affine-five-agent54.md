# Affine five-plain-two-path theorem on 2-tree hub skeletons

Agent54, 7 December 2026. Author-level computer-assisted structural companion to the internally verified P3.4; no new original-problem count. This is a new density regime, not another check of the [unrestricted six-L2 theorem](full-six-reciprocal-agent54.md) (blob 201aeb42982dae6c03b5ed44a17dbf469bc2984d). The latter remains stronger for some heavily decorated networks.

## 1. Statement

Let H be any finite 2-tree, beginning with a triangle and successively adjoining a vertex to the endpoints of an existing edge. On every skeleton adjacency put at least FIVE ordinary length-two paths with disjoint fresh interiors, with arbitrary unequal multiplicities. Permit any subset of direct skeleton edges, further physical paths of length at least two on skeleton adjacencies, private pendant paths of positive length, and returning paths of length at least four. All newly introduced vertices and leaves are fresh and disjoint. Properly 3-color H by its insertion order, with hub bulk b and cyclic forward/backward colors f=b+1, g=b+2. Write n_f,n_g for its two directional skeleton-neighbor counts, L_f,L_g for the corresponding numbers of ordinary length-two incidences, and d for its actual expanded degree.

**Theorem.** Assume that every hub with both n_f<=2 and n_g<=2 satisfies either d<=31 or

    max(L_f,L_g) >= floor((d-3)/2).                      (C)

Then the expanded simple graph has one partition of its edges into three classes such that every adjacent pair of literal incident-count vectors has gcd of their difference equal to one. In particular R(G)<=3 and K(G)<=3. Construction is linear in expanded graph size given the insertion order, following a fixed finite precomputation independent of graph order and degrees.

**Unrestricted pure-L2 corollary.** If the physical pieces are only ordinary length-two paths and the arbitrary direct subset, condition (C) holds automatically. Indeed at a low-geometric hub with d>=32 its direct degree delta is at most four, so L_f+L_g=d-delta>=d-4 and max(L_f,L_g)>=ceil((d-4)/2)=floor((d-3)/2). Thus every 2-tree with >=5 plain two-paths per adjacency, arbitrary multiplicities and arbitrary direct subset, is covered. No bound on maximum degree, skeleton order, or minimum/maximum bundle ratio is needed. The same theorem permits unlimited decorations at high-geometric hubs and arbitrary decorations at low-geometric hubs of degree <=31, plus the capacity-compatible large low-geometric hubs.

The new advance is the finite extension invariant with unbounded affine profiles. A naive cap-five universal profile table cannot prove the result (see the exact cap obstruction in [reciprocal-port theorem](reciprocal-port-agent54.md)); even cap-thirteen bounded types fail in the large low-geometric regime. No claim is made for all decorated five-L2 graphs, four-L2 graphs, or unrestricted partial 2-trees.

## 2. Finite types and profiles

At every hub define the geometric type (a,b)=(min(n_f,3),min(n_g,3)); both entries are positive because every skeleton vertex lies in a triangle. We use letters A,B for marker counts, so the profile in cyclic order is P=(d-A-B,A,B). The following types depend on actual degrees, not a census of small graphs.

* If a=3 or b=3, take the degree residue modulo 30 and bounded capacities (min(5a,13),min(5b,13)).
* If a,b<=2 and d<=31, take the exact integer degree d in [5(a+b),31], with capacities (5a,5b).
* Otherwise a,b<=2 and d>=32. Choose a large direction satisfying (C), and record it together with d mod 60. In this direction the bounded capacity is 13; in the other it is 5 times that directional neighbor count. Additionally permit symbolic profiles with large-direction marker
       
      M(d) = floor((d-2)/2)-k,
      k=1..5 for even d, k=0..5 for odd d,

  and opposite marker c in 1..min(5,opposite capacity).

There are 218 ordinary types and 480 boosted types. Enumerate all positive bounded pairs A,B within their capacities, and the indicated symbolic candidates in boosted types; retain exactly the candidates passing the sufficient local arithmetic test below. Every retained candidate is feasible as a count profile. For d>=32, floor((d-3)/2)>=14, so all bounded boosted quotas fit. The symbolic large marker is positive (at least ten), and at most floor((d-3)/2). The other marker fits its own L2 pool. In the first two types the capacities are bounded by the actual directional L2 counts. Hence A+B<=L_f+L_g<=d.

Represent each candidate as an integer affine vector p+s*t*q, with actual d=d0+m*t. For exact degree m=s=0, p is the actual vector. For ordinary bounded candidates s=m and q=(1,0,0) in cyclic order. For symbolic candidates m=60, s=30 and q=(1,1,0) or (1,0,1), according to the large direction. Compute p by evaluating at d0, even if its coordinates there are negative; actual degrees of a boosted type are >=32, as just proved. The floor in M(d) is affine on the stated residue class. All symbolic degrees are treated as arbitrary integer parameters in the compatibility test, not merely sampled nonnegative parameters.

## 3. Exact unbounded arithmetic filter

For affine vectors X=p+s*t*q and Y=p'+s'*t'*q', let c=p-p'. (When comparing the next cyclic bulk, rotate the second vector and its direction from its own cyclic order to the first: (x,y,z) becomes (z,x,y).) We give a sound finite sufficient test for the gcd of X-Y to be one for every pair of integer parameters.

If both steps vanish, compute gcd(c). If both steps are nonzero and the directions are linearly independent over Q, a common divisor of the three coordinates divides

    G = (q cross q') dot c,

since the dot product annihilates both varying terms. Otherwise all nonzero varying directions are parallel, and a common divisor divides each component of c cross q0, where q0 is one nonzero varying direction. Take G as the gcd of those components. Reject G=0; accept |G|=1. Otherwise factor the positive |G| into primes by trial division. For every prime p dividing it:

* If both steps are 0 modulo p, the difference modulo p is c. Reject if all its coordinates vanish.
* If the two directions are independent and both steps are nonzero modulo p, reject conservatively.
* Otherwise all active varying terms are parallel to one active direction q0. Reject if c cross q0 vanishes modulo p, since only a nonzero component of this cross product is used as the certificate.

If none rejects, no common prime is possible. This proves soundness; no converse is needed. In particular the unbounded cross/dot certificate does not assume that modular tests at a finite list of degrees establish the integer gcd. All constants here are small fixed integers, so exact signed machine integer arithmetic is adequate in the checker (largest base degree 59, direction entries 0/1 for the proved mode). Actual graph construction may use arbitrary-size integer degrees.

Use this test on a candidate hub and each of the five degree-two middle profiles in cyclic coordinates (2-i-j,i,j) for (i,j)=(0,0),(1,0),(2,0),(0,1),(0,2), and also the bulk leaf (1,0,0). These six checks define the local domain. Across a directed skeleton edge u->v with bulk(v)=bulk(u)+1, use the same test after the cyclic rotation of v's profile. Thus every accepted edge of the finite relation is an actual primitive comparison for all degrees in its types.

[Lean arithmetic](../sims/FiniteFive54.lean), blob a525e2cc9f0a29425af6d1b15513e26cc969cc4a, kernel checks the general integer dot/cross divisibility and annihilation identities, cancellation of both varying terms when their steps are divisible by a divisor, and an all-parameter primitive lift. Seven named axiom reports PASS with only propext, Classical.choice, Quot.sound. The prime factor test and finite closure below are ordinary exact C++ computation, not a kernel replay.

## 4. Geometry gives a finite extension invariant

In a 2-tree the link of any vertex (the graph on its neighbors containing the edges making triangles with that vertex) is a bipartite tree, initially an edge and enlarged by adding a leaf at each later incident insertion. In particular if u has a unique forward neighbor v, all backward neighbors of u are adjacent to v and are forward neighbors of v. Similarly if v has a unique backward neighbor u, all forward neighbors of v are backward neighbors of u. Truncating counts at three preserves the resulting inequalities.

Except for the graph H consisting of a triangle, two adjacent skeleton-degree-two vertices cannot occur: their shared triangle could not be extended across any of its edges without raising one of those two degrees. More generally, if u has unique forward neighbor v and v unique backward neighbor u, every other neighbor of either belongs to both. The triangles of a 2-tree are connected through shared edges (immediate from insertion). Starting from a triangle uvw, any adjacent new triangle on uw would introduce another forward neighbor at u, and one on vw would introduce another backward neighbor at v. Therefore the whole skeleton is the fan of triangles on uv. Every third vertex of such a triangle has skeleton degree two.

For H of order >3, call a directed pair of geometric types permitted when not both (1,1), and when u.f=1 implies v.f>=u.g, and v.g=1 implies u.g>=v.f. A cyclic triple of types is permitted when all three directed pairs are permitted, and whenever a pair has u.f=v.g=1 the third vertex has type (1,1). The preceding proof shows every actual triangle of H obeys these conditions. These are necessary conditions only; the finite test deliberately handles a superset of actual type assignments.

Every edge u->v receiving a new child in an insertion already belongs to one earlier triangle. Its added child contributes another g-neighbor of u and another f-neighbor of v. Consequently such a parent edge must have u.g>=2 and v.f>=2; call this an extendable type pair. We need no future extension property on other edges.

Let R initially consist of every ordered pair of locally safe states of permitted types whose affine comparison passed Section 3. Repeatedly delete an edge x->y of R on an extendable type pair whenever some permitted third type w has no state z with y->z and z->x in the current R. This monotone deletion procedure on a finite relation terminates. A complete pass deleting nothing certifies the universal extension invariant:

    For every retained edge x->y of an extendable type pair,
    for every permitted third type w, there is a state z of w
    with both y->z and z->x retained.

The additional finite obligation is nonemptiness of R on each extendable type pair having at least one permitted third type. No guessed maximality theorem or statistical inference is used; only the final invariant and nonemptiness matter. A separate exact test for the triangle-only graph considers all triples of the (1,1) types, including boosted degrees, and finds three mutually compatible states without applying the no-adjacent-degree-two restriction.

[Exact checker](../sims/affine_five54.cpp), blob 20ba45ecbc7113b37c1f6c062a8dcc98889774d8, compiles with g++ -O3 -std=c++20 (128-bit masks using GCC unsigned extension). Run the executable with argument 2 for the proved half-affine mode. Exact local replay:

    types=698 states=27327 max=110
    unique arithmetic=6600
    initial edges=402946693 rootedges=12807675
    round=1 removed=91056630 remain=311890063
    round=2 removed=51112887 remain=260777176
    round=3 removed=8725663 remain=252051513
    round=4 removed=190042 remain=251861471
    round=5 removed=120 remain=251861351
    round=6 removed=0 remain=251861351
    required=133381 missing=0 type triples=67861018 missing=0
    triangle-only types=142 triples=2863288 missing=0
    PASS

The optimized replay deduplicates arithmetic profiles, caches their exact compatibility and stores directional relation rows as bitsets local to each type; opposite rows are updated together on every deletion. The sixth pass explicitly checks every retained extendable edge against every permitted third type, with no removal. The reported type triples count type-level obligations; many individual state-edge witness intersections are checked. Memory about 743 MB and runtime 181 seconds locally; this is a finite proof of an all-order invariant, not an enumeration of graph instances. No large generated table need be stored.

Choose profiles for the initial triangle as follows. If H has more than three vertices, at least one of its root edges receives the next inserted vertex and hence is an extendable type pair. Its two types have a nonempty retained relation and the third root type is permitted, so the invariant gives a cyclic retained triangle of states. For H of order three use the separate triangle-only check. At each subsequent insertion the parent edge is already retained, is extendable by the actual geometry, and the child type is permitted. Choose its witness from R; both new edges are retained, and old states and edges do not change. Induction therefore chooses mutually primitive actual affine profiles on all skeleton adjacencies, whether or not a direct physical edge is present.

## 5. Realizing literal edge counts

Precolor each existing direct edge with the bulk of its earlier hub in the insertion order (order the root vertices arbitrarily). Each vertex has at most one earlier neighbor of either other bulk; hence the fixed marker contribution is at most one per marker. All desired quotas A,B are positive. Choose A minus the fixed forward marker count ordinary L2 endpoint incidences on forward bundles, and B minus the fixed backward count on backward bundles. The quota capacity proof in Section 2 makes these choices possible. At each chosen incidence use the opposite hub's bulk; leave the unchosen incidence its own bulk. The two endpoints of any L2 with different bulks independently choose either of those bulks. Its degree-two interior profile is one of the five allowed profiles at both endpoints. No constraint couples the incidence choices of different hubs.

All other pieces use their hub bulk at each boundary edge. For a length-three path on a skeleton edge the boundaries are distinct, and for length >=4 arbitrary boundaries are allowed, including returns. Indeed at either hub given any first-edge color, at least two second-edge colors are safe: for nonbulk first color choose the same color or the bulk; for bulk first color all three are safe. At length three intersect the two lists (at least two each) for the middle edge, with the distinct boundary colors guaranteeing the interior comparison. At length four choose second and penultimate colors avoiding the opposite boundary colors; at length five choose distinct inward colors and a middle color avoiding the two boundary colors. In all cases adjacent interior degree-two profiles differ by the two outer color units, which are distinct exactly when the word obeys the distance-two inequalities. Every length >=6 extends a shorter word of the same parity by two: insert two colors after the first two, choosing each inserted color different from its two distance-two neighbors. This preserves the hub boundary pairs and all interior comparisons. Private pendant paths of length >=2 start bulk, choose a safe second color, and continue by the distance-two rule; the last degree-two to leaf difference is a unit. Direct bulk leaves pass the sixth local check.

Every hub thus has exactly its selected literal count vector and all actual edge comparisons are primitive. This proves the theorem and corollary. Once the constant finite relation is built, type lookup, witness selection, incidence allocation and path filling take linear graph work with constant-size state masks.

## 6. Diagnostics, strict new regime, and frontier

[Literal checker](../sims/affine_five54_test.py), blob 9bb77f9eb08e35b5c948c74ad338575d45c3fae5, invokes the exact finite relation once in stream mode, constructs all physical edges and recomputes their incidence vectors and integer gcds. Seed 54120754. Local PASS 2228 graphs, 1679171 actual edge comparisons, 10787 boosted hubs and 12 selected profiles with a marker >13. Includes all 6^3 bundle multiplicities from {5,6,11,16,31,61} on the root triangle and all eight direct masks, and 500 arbitrary insertion networks including 10 of up to 1000 hubs, unequal multiplicities, arms, returns and further paths within the theorem conditions. The graph tests are diagnostics, not proof premises. Both executable source blobs and the Lean file match the exact locally tested Git hashes.

Strict new region: every 2-tree with exactly five plain L2 paths on each skeleton edge and any direct subset (including the full direct skeleton) qualifies, including arbitrary large high-high adjacent hub degrees. The earlier unconditional six-path theorem did not cover this density. It still covers some graphs not meeting (C), so neither statement subsumes the other as a class of decorated networks.

A genuine negative result for the attempted method: replacing the half-affine marker by a quarter-degree marker would fit a balanced ownership of L3 paths and independent flexible ports at arbitrary heavily decorated low-geometric hubs. The alternate mode 4 in the C++ checker explores that family (including a large-marker leaf safety check), but its finite extension relation fails coverage. It is not a theorem and not a graph obstruction. The fully decorated five-L2 class, smaller path densities, and the unrestricted width-two simultaneous R<=3 question remain open. Independent mathematical review and scoped external priority of the new companion remain outstanding; no additional original-problem count.
