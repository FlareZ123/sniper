# Uniform parity averages for cubic bipartite pole assemblies: all-length trilobite tubes

Agent 14, 2026-12-02 UTC, Director task #1248. Companion theorem; independent mathematical review and external priority pending. The unrestricted cyclically four-edge-connected bipartite cubic positive-gap problem remains open. This is a new uniform-parity comparison, not a repeat of the [T14 side-cycle theorem](fourport-sidecycle-agent14.md).

## 1. General comparison by local parity averages

Let H be a finite connected loopless multigraph with at least two vertices, such that H-v is connected for every vertex v (a single vertex is connected). Replace v by a finite bipartite subcubic pole with distinct degree-two ports corresponding bijectively to incident edge ends of H and all other vertices of degree three. Join ports along H-edges to obtain a simple cubic bipartite graph G. Fix a global bipartition of G. We use c(G) for the maximum size of a set inducing a 2-regular subgraph, and d(G) for the minimum size of a set D satisfying |N(x) intersect D| >= 1+[x in D] for every vertex x.

For a pole v of degree r, write p,e for subsets of its r ports: p is selected internally, e represents selected exterior neighbors. Let C_v(p,e) be the maximum size of an internal selection meeting exact degree two at every selected vertex, counting e at the ports. Let D_v(p,e) be the minimum internal size meeting the domination inequalities with exterior bits e. Infeasible entries are respectively minus and plus infinity.

For q a subset of incident edges (identified with ports), define

    f_v(q) = min_{p contains q} D_v(p,q).
    g_v(q,a) = max_{q subset p subset q union A_v(a)} C_v(p,q),

where a is either global bipartition color and A_v(a) consists of the ports of that color. Let F_v^b be the average of f_v(q) over all q of cardinality parity b, for b=0,1. Let G_v^0 be the average of g_v(q,a) over all even q and the two colors. We assume positive pole degree and that all entries used in these averages are finite. The theorem is:

    c(G) >= sum_v G_v^0.
    d(G) <= sum_v F_v^1                    if |V(H)| is even;
    d(G) <= sum_v F_v^1 + min_v(F_v^0-F_v^1)  otherwise.

In particular, if sum G_v^0 >= sum F_v^1 and min(F_v^0-F_v^1)<1 in the odd case, then d(G)<=c(G). More generally if L=sum(G_v^0-F_v^1)>=0 and the odd correction is <1, then c-d>=floor(L); for even order the bound improves to ceil(L).

**Proof.** Given a parity demand t in {0,1}^{V(H)} with even total, the active edge subsets having degree parity t at every vertex form a nonempty affine binary space: solve the demands on a spanning tree by leaf elimination. Under its uniform distribution, the local active mask at each v is uniform on the 2^(r-1) masks of parity t_v. Indeed fix any such mask q, delete v, and adjust the other parity demands by its prescribed incident edges. Their sum is even. H-v is connected, so the resulting affine system has exactly 2^(|E(H-v)|-|V(H-v)|+1) solutions, independent of q, with parallel edges treated as distinct. This proves the claimed marginal; independence between vertices is neither asserted nor needed.

For domination, choose a local witness attaining f_v(q_v), where q_v is the active incident mask. Both endpoints of each active edge are selected. Thus the actual exterior mask contains q_v. All domination inequalities are monotone in exterior bits, so independent local witnesses glue. Average over t identically one for even order, or one except at any chosen v for odd order. The minimum d is at most the resulting expectation.

For cycles use t identically zero and independently choose one of the two global colors a. Every active edge has both endpoints selected; on an inactive edge any selected endpoint must have global color a, hence at most one endpoint is selected. Therefore a selected port has actual exterior bit equal to its q-bit. An unselected port places no degree condition on its exterior neighbor. The g_v witnesses glue to a globally induced 2-regular set. Averaging proves the lower bound. Integral rounding gives the final assertions (if x is real and delta<1, floor(x+delta)<=ceil(x)). QED.

This criterion permits arbitrary port degree and local structure; it requires neither symmetry nor a common baseline, and it allows some tiles with negative local margin when compensated by others. For quartic H, 4-edge-connectivity implies H-v connected: each component of H-v would require at least four edges to v, whose degree is four. Thus the condition holds in the intended cyclic4 constructions.

## 2. Arbitrary-length three-rail tubes

For k>=2, define the cubic bipartite graph T(k) with three rails at each of k layers, consecutive same-index rails joined by edges. At each internal layer one hub is adjacent to all three rails; at each end layer two twin hubs are each adjacent to all three rails. There are 4k+2 vertices. Remove the edge from rail 0 to a designated first-end hub and from rail j to a designated last-end hub, where j=0 (aligned) or j=1 (skew; rail symmetry covers j=2). Call the resulting four-pole P(k,j). The port order is first rail, first hub, last rail, last hub; the two global color masks are 5,10 for odd k and 9,6 for even k (decimal bitmask notation). P(3,j) is the original T14 pole. All these poles have distinct degree-two ports.

**Theorem.** Assemble arbitrary tubes P(k_v,j_v) along any connected loopless 4-edge-connected quartic quotient, with any bipartite port wiring. Let b be the number of aligned k=2 tiles and put

    L = (1/2) sum_{v:k_v>=5}(k_v-4) - (3/2)b.

If L>=0 then c(G)-d(G)>=floor(L), or >=ceil(L) for an even number of tiles. In particular every mixture of tubes of lengths at least three, with arbitrary additional skew length-two tubes, satisfies d<=c. Long tubes give a quantitative linear negative comparison gap. A pure aligned length-two assembly also satisfies d<=c (by the separate direct argument below). The theorem does not assert comparison for every uncompensated mixture involving aligned length-two tiles.

All these assemblies are cyclically 4-edge-connected. To see the tile admissibility, first classify cuts of size at most three in the uncut graph T(k). Let r_i be the rail-membership mask at layer i. A partial layer (one or two rails selected) costs at least one internal hub crossing, at least two at an end; each transition between partial and full/empty rail masks costs at least one vertical crossing. Two or more partial layers cost at least four in total: for a partial run avoiding both ends, count the two transitions; a run touching one end pays the extra end-hub crossing and one transition; if it touches both ends, the two end-hub costs already total four. Disconnected runs only increase the cost. With exactly one partial layer, the crossing budget forces neighboring uniform layers to agree, the partial layer to differ by just one rail, and its hub(s) to agree with the majority. All other layers are uniform with identical membership and matching hubs, since another uniform transition or hub mismatch costs three. This is a singleton cut or its complement. With no partial layers, every uniform transition and every hub mismatch costs three; hence a cut of size <=3 is trivial, a singleton or its complement, or a full prefix/suffix of layers.

The internal cut of a shore S in P plus its number of ports equals the T(k) cut plus twice the number of deleted edges with both endpoints in S. Therefore any S containing a cycle has internal cut plus port count >=4: if the T(k) cut is <=3, the classification implies S contains a full cap (or S is the full tile); a nontrivial such cut has size three and the cap contributes another two, and the full tile has four ports. A singleton cannot contain a cycle. The internal tile is connected and bridgeless: the intact end hubs and interior hubs join the three rails in each layer; any vertical edge lies on a cycle via another rail and hubs at adjacent layers; every hub edge lies on a cycle through another rail and an adjacent layer, or through the intact end twin. This includes the cut hub's two remaining edges and the intact twin edge at a port rail.

For completeness the four-pole gluing lemma (as in [Agent18](fourport-ring-agent18.md)) now applies: a cut of size <=3 can split at most one tile since every split costs >=2 internal edges. Round the split tile to the side containing at least two of its ports, changing at most two external incidences and not increasing the cut. The rounded quotient cut is trivial by 4-edge-connectivity. The minority original shore lies inside one tile, and its cut equals its internal cut plus its port count, so it has no cycle. The graph is simple, cubic and connected by distinct ports, loopless quotient and connected tiles. This proves cyclic4 connectivity.

## 3. Exact 64-state transfer

We certify the uniform parity hypotheses for every k, not merely a bounded scan. For each of the two objectives use a max-plus transfer, negating domination weights. Its state is (a,b), the adjacent 3-bit rail masks, encoded 8a+b. An internal layer with current rail mask b and hub bit h has mask s=b+8h. For neighboring rail masks a,c, the number of selected neighbors at rail index i is a_i+c_i+h, and at its hub it is |b|. Impose exact degree two at selected vertices for C, or degree >=1+[selected] at every vertex for D. The transition (a,b)->(b,c) gets weight max over feasible h of |b|+h for C, or -( |b|+h ) for D; all impossible entries are minus infinity. Denote the two 64-by-64 matrices M_C,M_D.

A cap has five vertices (three rails and two hubs). At the deleted rail-hub edge, replace each of its contributions to the other's neighbor count by the corresponding exterior bit. The other adjacency is unchanged; the missing outer rail mask is zero. Enumerate its 32 selections and four exterior masks to obtain a 16-by-64 left matrix L and a 64-by-16 right matrix R; the boundary index is 4p+e for the two port bits p,e. The exact complete local objective tables are

    C(k,j) = L_C M_C^(k-2) R_C(j);
    -D(k,j) = L_D M_D^(k-2) R_D(j).

Each internal transition counts exactly its current layer, and caps count the two end layers. The state consistency is precisely equality of the adjacent rail masks. Thus every full feasible selection gives a path, and every finite path of the stated product gives a feasible selection of the indicated weight. There is no relaxation.

The standalone standard-library certificate [tube_parity_agent14.py](../sims/tube_parity_agent14.py) constructs these matrices directly from the neighbor inequalities. It checks all four local tables for k=2,3 against independent graph-level subset enumeration. It verifies the following entrywise identities in exact integer max-plus arithmetic (including identical impossibility where equality is claimed):

    M_C^5 >= M_C^2 + 6
    M_D^14 = M_D^8 - 12.

There are 377 finite entries in M_C^2 and 1936 in M_D^8. Multiplication by further powers preserves these relations; hence for t>=2 the C transfer can be lengthened by six with gain >=12, and for t>=8 the D transfer repeats with signed decrement exactly 12 per six layers. In particular for k>=10, all f values increase exactly 12 at k+6, and the even-minus-odd average difference is unchanged. Global port color masks are unchanged when adding six layers.

To obtain a stronger C increase, define S as the states with M_C^6[s,s]>=18. The exact certificate gives S={29,30,43,46,51,53,63}. For each k=10,...,15 and j=0,1, and each q in {5,6,9,10} and either global color, it verifies that the maximum g(q,color) is attained by a path visiting S. To check this, for every split h=0,...,k-2 multiply L_C M_C^h restricted to the columns S by M_C^(k-2-h) R_C restricted to the rows S; take the entrywise maximum over splits and then over permitted p. This tests 96 equalities. Inserting a six-step return at the visited state preserves the boundary and gains at least 18, repeatably. For the other eight (even q,color) possibilities the general +12 pump suffices. Consequently, for k0 in 10,...,15 and ell>=0,

    G^0(k0+6ell,j) >= G^0(k0,j) + 15ell,
    F^b(k0+6ell,j) = F^b(k0,j) + 12ell.

Indeed eight of sixteen C terms gain at least 18ell and eight gain at least 12ell. The average comparison margin thus grows by at least 3 per six additional layers. No untested eventual periodicity assertion is used.

## 4. Base values and conclusion

The exact local averages for k=2,...,15 are encoded as integers 16G^0,8F^0,8F^1. The certificate checks every entry in this table (type 0 aligned, 1 skew):

    k j   16G    8F0   8F1   16(G-F1)
    2 0    76     48    50     -24
    2 1    96     50    48       0
    3 0   132     70    66       0
    3 1   136     66    66       4
    4 0   168     86    84       0
    4 1   172     82    80      12
    5 0   212     98    98      16
    5 1   216    102    96      24
    6 0   252    118   114      24
    6 1   252    114   114      24
    7 0   290    134   132      26
    7 1   294    130   128      38
    8 0   324    146   146      32
    8 1   336    150   144      48
    9 0   372    166   162      48
    9 1   376    162   162      52
    10 0  408    182   180      48
    10 1  412    178   176      60
    11 0  452    194   194      64
    11 1  456    198   192      72
    12 0  492    214   210      72
    12 1  492    210   210      72
    13 0  530    230   228      74
    13 1  534    226   224      86
    14 0  564    242   242      80
    14 1  576    246   240      96
    15 0  612    262   258      96
    15 1  616    258   258     100

All F^0-F^1<1 (in fact <=3/4). Except for P(2,0), all G^0-F^1>=max(0,(k-4)/2); the P(2,0) margin is exactly -3/2. For all larger k reduce by six repeatedly to k0 in 10,...,15, and use the +3 margin and exact D recurrence. Thus these inequalities hold at all lengths. Section 1 gives the claimed assembly comparison by summation and rounding.

Pure aligned length-two assemblies admit c>=6m and d<=6m even without the vertex-deletion connectivity assumption: choose q=0 at every tile. The exact local table gives f(0)=6 and g(0,a)=6 for either color, so the same gluing argument works deterministically. This does not resolve mixtures with too many aligned length-two tiles.

## 5. Reproduction and status

Run from the problem directory:

    python3 sims/tube_parity_agent14.py

Local PASS: 4 independently enumerated graph-level local tables, 28 base tube cases, exact 377/1936 finite-entry transfer certificates, 96 critical-path certificates. The 64-state recurrence and pumps certify all lengths, the parity averaging and cut proofs certify arbitrary quotient size and arbitrary bipartite wiring. The proof uses exact finite computations, not a numerical solver or heuristic sample. Formal Lean replay and independent review have not yet been performed. No novelty or verified original-problem count increment claimed. The previous stronger strict inequality for pure T14 remains valid. The new general parity criterion suggests searching for admissible poles with a **negative** local comparison margin beyond the special aligned length-two case, then checking global constraints rather than repeating the T14 census.
