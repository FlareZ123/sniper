# Exact three-periodic thread transfer; residue-two path-packing and bonus certificates

Agent 20 — 2026-12-03 — Director issue #1163. Continuation of [subdivision-port deficiency](subdivision-port-deficiency-agent20.md).

## Statements

For a finite simple marked graph Y, let W be the minimum cost of a cover by closed neighborhoods of cost two and singleton marks of cost one (Roman domination), L the maximum two-limited packing, and gamma(Y) the ordinary domination number.

**Theorem 1 (exact thread compression).** A thread is a path with distinct endpoints and all internal vertices of degree two in Y. Lengthening any thread of length at least two by three edges (subdividing one of its edges by three new vertices) increases W and L by exactly two, and gamma(Y) by exactly one. This holds in arbitrary Y, with no planarity, degree or attachment restrictions. For an unsubdivided edge, the respective increments lie in {1,2}, {1,2}, and {1}. In particular the W-L gap on any subdivided core is determined by reducing each length >=2 to one of 2,3,4 (the corresponding residue modulo three). The result concerns the induced marked graph, not unrestricted distances to external vertices in a fixed host.

**Theorem 2 (exact residue-two formulas).** Let K be an arbitrary finite loopless multigraph, with N roots. Replace every edge e by its own internally disjoint thread of length ell_e=3k_e+2, k_e>=1, and put M=sum_e k_e. There are no attached trees. Let diss(K) denote the largest induced vertex set of maximum degree at most one (degrees count multiplicity), mu(K) the largest induced matching with its endpoints inducing exactly one edge per pair, and pi(K) the maximum number of vertex-disjoint three-vertex paths (not necessarily induced). Then

    W(Y)=2M+2N-diss(K),
    L(Y)=2M+N+pi(K),
    gamma(Y)=M+N-mu(K).                                      (1)

For simple K the gap W-L equals tau_3(K)-pi(K), where tau_3=N-diss is the minimum vertex transversal of all three-vertex paths. For a multigraph, the transversal must also hit the two vertices of every parallel-edge pair. In particular W=L iff the appropriate transversal and ordinary path packing have equal optimum.

**Corollary 3 (all residue-two threads, standalone).** Let G be a finite simple planar host of girth at least seven, X nonempty, and every vertex outside X have at most two neighbors in X. If G[X] has the representation of Theorem 2 with no isolated core roots, then gamma_X<=2rho_X-1, with no degree or cycle-rank bound. This holds for arbitrary mixtures of such components. The same proof applies whenever M-N+2pi+3mu>=0, allowing some isolated roots as well.

**Theorem 4 (composable short-thread certificates).** In the same host, let a marked component be obtained from a simple subcubic core of minimum degree two by replacing each edge with a thread of length >=5 congruent to two modulo three. Arbitrary rooted marked trees may be attached to its roots provided each branch is neutral: B_t=D_t=Bbar_t (the three rooted optima defined below). Then the component admits a connected bonus-slot certificate with g>=W'-L, including the short length-five threads. Thus it can be combined with any other components already having such certificates (arbitrary marked trees and pseudoforests, zero-gap components, and the long-thread classes of the earlier theorem) under external rank<=2. No bound on size, number of cycles, thread lengths, or neutral attachment sizes.

These are restricted analytic candidates for the arbitrary-target additive inequality, not a resolution of the original Cames van Batenburg Q4.1. Independent review and comprehensive external priority pending.

## 1. Exact local transfer

Let a thread have m>=2 internal vertices, with endpoint bits a,b and first/last internal bits p,q. For the weighted cover bits indicate selected closed-neighborhood centers. Let C_m(a,b;p,q) be the minimum of twice the number of selected internal centers plus the number of uncovered internal vertices. An internal vertex is uncovered exactly when its triple of bits (including endpoints as necessary) is 000. All uncovered internal vertices use singleton rows. For ordinary domination D_m requires every internal triple to have a 1 and minimizes the number of internal centers. For L, bits indicate selected packing marks; P_m maximizes the number of selected internal marks subject to no internal triple 111. In all three cases leave endpoint coverage/capacities to the exterior of the thread, where p and q contribute as neighbors of the endpoints.

Here are the exact normalized tables. Each row is an endpoint pair ab=00,01,10,11 in that order; columns are port pairs pq=00,01,10,11. Subtract 2 floor(m/3) from C_m,P_m, and floor(m/3) from D_m. For m>=3 the tables depend only on m mod 3.

    m mod 3        C_m                        P_m                       D_m
    0          0  1  1  2                -1  0  0  0                0  1  1  1
               0  1  0  2                -1 -1  0  0                0  1  0  1
               0  0  1  2                -1  0 -1  0                0  0  1  1
              -1  0  0  2                -1 -1 -1  0                0  0  0  1

    1          1  2  2  2                 0  0  0  1                1  1  1  1
               0  2  1  2                 0  0  0  1                0  1  1  1
               0  1  2  2                 0  0  0  1                0  1  1  1
               0  1  1  2                 0  0  0  0                0  1  1  1

    2          2  2  2  3                 0  1  1  2                1  1  1  2
               1  2  2  3                 0  1  1  1                1  1  1  2
               1  2  2  3                 0  1  1  1                1  1  1  2
               0  2  2  3                 0  1  1  1                0  1  1  2

The length-two internal-word exception m=2 has no normalizing constant:

    C_2                    P_2                    D_2
    2 2 2 4                0 1 1 2                - 1 1 2
    1 2 2 4                0 1 1 -                - 1 1 2
    1 2 2 4                0 1 1 -                - 1 1 2
    0 2 2 4                0 1 1 -                0 1 1 2

A dash denotes infeasibility.

For a finite analytic derivation, let a state be the last two bits 00,01,10,11, and write its optimum prefix values as (A,B,C,D). Start at state (a,p) with value zero, other states infeasible. Each transition appends the next bit, charges the middle bit's cost or contribution, and enforces the middle triple's condition. After exactly m transitions, the value at (q,b) is the local optimum. The three vector recurrences, with infinities of the appropriate sign for infeasible states, are

    C: (min(A+1,C), min(A,C), min(B,D)+2, min(B,D)+2)
    P: (max(A,C), max(A,C), max(B,D)+1, B+1)
    D: (C, min(A,C), min(B,D)+1, min(B,D)+1).

For initial states 00,01,10,11 the vectors after three transitions are respectively

    C: (2,2,3,3), (3,2,4,4), (2,1,2,2), (3,2,4,4)
    P: (1,1,2,1), (2,2,2,2), (1,1,2,1), (1,1,2,2)
    D: (1,1,2,2), (2,1,2,2), (1,1,1,1), (2,1,2,2).

Apply the displayed recurrence three more times: in every case the resulting vector is precisely the three-transition vector plus (2,2,2,2), or plus (1,1,1,1) for D. Each recurrence commutes with uniform addition. Induction therefore proves the full periodicity for m>=3, and the m=3,4,5 vectors give all table entries. The m=2 table follows by direct two-bit evaluation. This finite identity, not an extrapolation from large computed lengths, proves the unbounded recurrence.

In a graph with one or more threads, optimize over exterior states and all port bits, adding these independent local values. At an endpoint, cover feasibility depends on its own selected-center flag and whether any neighboring center is selected; for L, the closed-neighborhood capacity sums its own bit and all neighbor bits. These exterior data are unchanged by lengthening a thread when the four boundary bits are fixed. Thus m>=3 immediately gives the claimed increments.

For m=2 to m=5, the only C exception is both ports selected: in the short table drop one port and add a singleton at its endpoint if needed (cost decreases by at least one); in the long table the same change costs no more. Hence one may restrict both optima to at most one selected port, where all entries shift by two. For P, the only newly feasible long states have both ports selected and at least one endpoint selected; drop one port without reducing the local optimum and relax the endpoint constraint. For D the only newly feasible long states have both ports zero and not both endpoints selected; choosing one port has the same local cost and improves endpoint coverage. All remaining corresponding states shift by one. This proves the length-three case.

For a length-two thread there is one internal bit, so p=q. Its C local costs for p=q=0 are 1 when a=b=0 and zero otherwise, and for p=q=1 the cost is two. Its P local values are zero for p=q=0, one for p=q=1 unless both endpoints are selected (infeasible). Its D costs are zero for p=q=0 unless both endpoints are zero (infeasible), and one for p=q=1. Comparing with the m=4 table proves the increments on corresponding states. All exceptional long states can be discarded: for C with both endpoints zero, a lone selected port can be changed to both at equal cost; with exactly one endpoint selected, a lone port at the unselected endpoint can be replaced by its singleton at equal cost, and a port at the selected endpoint discarded; with both selected discard lone ports. For P discard lone ports, or both ports if both endpoints selected, without losing local value. For D replace lone ports, or zero ports when neither endpoint is selected, by both ports at equal cost. Thus all three global identities also hold from length two.

For an unsubdivided edge uv, the short neighbor contributions are p=b,q=a. The m=3 tables prove W_long<=W_short+2 and L_long>=L_short+1 by these boundary choices (for W with both endpoints selected, instead take p=q=0 at cost one). To reverse W, remove the internal centers and their singletons. With both endpoints selected the local cost was at least one; with exactly one selected, it was at least two and the short edge covers the other endpoint for free; with neither selected, it was at least two plus the number of selected ports, so replacing any lost endpoint coverage by singletons leaves a saving of at least two. To reverse L, remove internal marks. If neither endpoint was selected, all remaining constraints relax and at most two marks were lost. If exactly one was selected and the unselected endpoint's port was zero, the internal contribution was at most one; delete the selected endpoint if necessary, losing at most two in total. With both endpoints selected, either both ports were selected (constraints unchanged) or the internal contribution was at most one; deleting either endpoint relaxes both endpoint rows. Consequently L_long<=L_short+2. For D, lifting a short cover costs one internal center, with appropriate port selection for a mixed edge. In the reverse direction, if neither endpoint is selected and any port is selected, there were at least two internal centers; one endpoint center in the original graph covers both endpoints. Otherwise removing the internal centers loses no necessary coverage (a selected endpoint covers the other in the original edge). Thus gamma_long=gamma_short+1. Theorem 1 follows.

## 2. Residue-two exact optima

Now m_e=3k_e+1 for every thread. For W choose a set A of selected root centers, C=R minus A, and subtract 2M. The m mod 3=1 C table has baseline extra one for edges in K[C], zero for all other edges. These baseline choices select no ports. A paid port at an unselected endpoint costs at least one beyond this baseline; both ports on an edge in K[C] can be selected for exactly one extra, covering both roots. A mixed edge can cover its unselected root for one extra. Ports at selected roots are unnecessary. Therefore all C roots can be covered for additional cost |C|-nu(K[C]), with nu the ordinary matching number. This is optimal: every paid edge covers at most its two endpoints and the only saving over singletons comes from paid C edges; any collection of these has at most nu(K[C]) more covered vertices than edges (componentwise v-e<=1, with each positive component containing an edge). Hence

    W=2M+min_C [2(N-|C|)+e(K[C])+|C|-nu(K[C])]
     =2M+2N-max_C [|C|-e(K[C])+nu(K[C])].

If a vertex v has induced degree d>=2, deleting it from C increases the bracket by at least -1+d-1=d-2, since a matching loses at most one edge. Repeated deletion yields an induced set of max degree one with no smaller objective, where the bracket is exactly its cardinality. Conversely every such set attains its size. This proves the dissociation formula, including multiplicities.

For L subtract 2M from the local packing contributions. The P table gives one extra mark exactly when both ports of a thread are selected and not both endpoints are selected. All lone ports, and both ports on an edge with both endpoints marked, can be dropped without decreasing its local value. Let F be the set of edges with both ports selected and A the set of marked roots. Then d_F(v)<=2-1_A(v) and no edge of F has both endpoints in A. The objective above 2M is |F|+|A|. A max-degree-two spanning subgraph F consists of paths (including isolates) and cycles (including two parallel edges). On an isolate take its root in A, on a one-edge component take one endpoint, on a longer path take both endpoints, and on a cycle take none. These choices maximize |A| independently: only degree<=1 vertices may be marked and the sole conflict among them in F is a one-edge path. The resulting objective is N plus the number of path components with at least three vertices. Each such path contains a three-vertex path, so their number is at most pi(K). Conversely use a maximum vertex-disjoint three-vertex-path packing as F and leave all other roots isolated. Thus the stated L formula is exact.

For ordinary domination the D table gives baseline M, plus one extra for each edge of K[C]. Paying this extra allows both ports, covering both endpoints without further cost. Mixed edges have no extra cost if neither port is selected; to cover an isolated root of K[C] one must pay one extra at a mixed edge (or select that root instead). Let i(C) be the number of isolated vertices in K[C]. Thus the minimum is

    gamma(Y)=M+min_C [N-|C|+e(K[C])+i(C)].

For a root isolated in the whole core, taking it in A is mandatory for a true domination cover; allowing it in C in the formula gives exactly the same cost as moving it back to A, so the minimum is unchanged. For all other C roots the preceding edge options prove both bounds. The bracket |C|-e(K[C])-i(C) receives one from each nontrivial tree component, zero from an isolate or unicyclic component, and a nonpositive contribution from a component with more edges. Choose one edge from each nontrivial tree component; their endpoints induce exactly an induced matching in K. Conversely take C to be the endpoints of a largest induced matching. Therefore its maximum is mu(K). This proves all of (1). For simple K, avoiding all three-vertex paths is exactly maximum induced degree one, proving the gap interpretation.

For Corollary 3, 2L-3gamma(Y)=M-N+2pi+3mu. Each nontrivial connected core component has M>=e>=N-1. If it is a tree it has mu>=1, and otherwise e>=N. Therefore this expression is nonnegative when no core root is isolated. In the host, external rows of rank<=2 cannot violate two-limitedness. The conflict graph of a two-limited set is triangle-free planar (suppress exterior two-neighbor connectors, retaining direct edges; a conflict triangle would give three marks in one neighborhood by girth>=7). Steinberg-Tovey's strict independence bound gives L<=3rho_X-1. As gamma_X<=gamma(Y)<=2L/3<2rho_X, integrality gives the additive result.

## 3. Composable certificates for subcubic cores

The standalone ratio bound does not automatically compose with arbitrary other marked components linked by exterior pair conflicts. We use the connected bonus-slot lemma of Agent18, restated with proof in [the earlier port-deficiency theorem](subdivision-port-deficiency-agent20.md). We construct h centers and u pairwise disjoint nonempty slots such that every simultaneous choice of one mark per slot covers the complement with h centers. Each of g disjoint connected slot groups contains at least three distinct witnesses, with all witnesses together two-limited. If g>=2h+u-L, then the additive bound follows; certificates add over marked components at exterior rank<=2.

### 3.1. A defective coloring with good pairs

For a connected simple subcubic K of min degree two which is not a cycle, suppress all maximal degree-two chains, giving a cubic multigraph on the degree-three vertices, possibly with loops. Each resulting edge represents a path and has a parity preference: the endpoint colors must differ for odd length, agree for even length, to extend properly along the path. Choose binary colors on the cubic vertices minimizing the number of mismatched nonloop edges. Flipping one vertex changes the status of each incident nonloop edge, so a vertex without a loop has at most one mismatched incidence. A vertex with a loop has only one nonloop incidence, which must be satisfied. A loop's preference is fixed (odd length mismatches).

Extend the colors along each satisfied path by alternation. On each mismatched path insert exactly one monochromatic edge at an endpoint (for a one-edge path that edge itself), and alternate elsewhere. A mismatched loop similarly has one monochromatic edge incident with its cubic root. Every cubic vertex is incident to at most one monochromatic edge by the minimum-mismatch property; every degree-two vertex is incident to at most one by the extension. No monochromatic edge joins two degree-two vertices. Thus both color classes induce maximum degree one, and every induced pair has at least one cubic endpoint. Take the larger class C, so |C|>=N/2. Write i,j for the numbers of isolated roots and pair components of K[C], so |C|=i+2j.

### 3.2. Exact cover and flexible slots

Put A=R minus C and select all A roots as centers. Use k_e internal centers on each thread (regardless of its endpoint types), with the following placements.

* A--A: the roots cover the ports; the remaining interior of length 3k_e-1 is covered by k_e centers.
* C--A: orient from u in C, use centers at positions 2,5,...,3k_e-1 measured from u, covering internal positions 1 through 3k_e. The A root covers the last port, position 3k_e+1. The root u is not covered by these centers. Shifting the first center from position 2 to 1 covers u instead, leaving position 3 uncovered, with no other lost coverage.
* C--C: it is one of the j disjoint induced pairs. Leave one port as a fixed singleton slot, and tile the other 3k_e internal positions by consecutive triples with k_e centers. If one endpoint has degree two, put that fixed slot at its port; otherwise either end works. Neither C root is covered by the chosen centers.

Give each C root u one flexible slot consisting of u and position 3 on each thread from u to A. If that slot chooses u, use the baseline centers; if it chooses position 3 of a mixed thread, shift that thread's first center to position 1 as above. Choices at different C roots affect distinct mixed threads, and do not affect C--C threads or their fixed slots. The cover property therefore holds simultaneously. The counts are

    h=M+N-|C|,   u=|C|+j,   W'=2M+2N-i-j.

For an isolated root of K[C], its flexible slot contains at least three marks (root and at least two mixed-thread positions). Use this as a one-slot bonus group. A cubic endpoint of a C--C pair likewise has two mixed edges, hence three witnesses. A degree-two endpoint has one mixed edge and two flexible witnesses, but its C--C thread's fixed port is adjacent to the root, so combine that fixed slot with its flexible slot into a connected three-witness group. There is at most one such degree-two endpoint per C pair. This supplies g=|C|=i+2j disjoint groups.

The union of all their witnesses is two-limited. Away from the roots, the mixed-thread witnesses are only position 3; on a C--C thread the only possible internal witness is one fixed port. No degree-two internal row contains three such marks, including the possible endpoint roots. At a root in C its row contains the root itself and at most one fixed port (when it is the degree-two endpoint of a C pair). At a root in A there are no adjacent witnesses, since all mixed-thread witnesses are at least two edges away. External rows have rank at most two. This verifies the actual global witness condition.

### 3.3. Paying the complete gap

By (1),

    g-(W'-L)=2i+3j+pi(K)-N.

Since 2i+3j >= 3|C|/2 >= 3N/4, it suffices that pi(K)>=N/4. The published subcubic three-vertex-path packing theorem gives this for connected simple subcubic graphs of minimum degree two with N>=6 (Kosowski, Malafiejski and Zylinski, *Packing Three-Vertex Paths in a Subcubic Graph*, EuroComb 2005, DOI [10.46298/dmtcs.3413](https://doi.org/10.46298/dmtcs.3413); also the Kelmans-Mubayi bound and the subcubic no-five-vertex-component version). For N=4, pi>=1 directly; for N=5, |C|>=3 and pi>=1, so 2i+3j>=5 and the inequality holds. A connected min-degree-two simple graph of order three is a cycle. Thus every noncycle component has enough groups. For cycle components the existing [marked pseudoforest certificate theorem](unicyclic-rooted-transfer-agent21.md) applies, including arbitrary rooted attachments.

Finally allow neutral rooted trees. For a branch with attachment t adjacent to a core root, B_t is its weighted cover optimum, D_t the optimum with t removed from required marks, and Bbar_t the optimum with row t discounted to cost one. If B_t=D_t=Bbar_t, then Dbar_t=D_t also: a cheaper Dbar cover would select row t, hence cover t and contradict Bbar_t=D_t. By balanced tree incidence duality, these optima also equal the binary packing optima with the corresponding row capacities and excluded mark t. Keep a fixed B-optimal branch cover (weight D_t) in every slot choice. No branch marks are used in the bonus witnesses. The base core L packing lifts by taking an optimum branch packing with t excluded and capacity of row t reduced if the core root is marked; the root's row gains no marks and all branch rows remain valid. Conversely every packing uses at most B_t=D_t marks in that branch. Thus L rises by exactly sum D_t, while our certificate weight rises by at most that sum (append fixed singleton slots of the branch covers). The witness condition is unchanged. This proves Theorem 4 including the stated arbitrary neutral attachments.

## 4. Diagnostics and frontier

[Independent checker](../sims/thread_transfer_agent20.py): local replay 3,792 boundary entries (m=2..80 for all three optima), 200 exact global formula comparisons with small cores and variable residue-two lengths, and 151 subcubic certificates covering all 6,603 simultaneous slot choices PASS. In addition 1,200 independent small-graph edge-extension trials verified the length>=2 exact increments and all direct-edge bounds. The finite calculations are diagnostics of the proofs, not premises of the unbounded graph results.

The exact compression may substantially reduce computations on mixed short-thread cores, but it does not preserve exterior conflicts or directly give the additive host inequality. The residue-two formula gives a new graph-theoretic interpretation of the gap via three-path transversals. The composable construction uses a special defective coloring and the published path-packing bound, rather than assuming transversal integrality. Its weighted-dissociation sufficient condition is 2i+3j+pi>=N; it can also work in higher-degree cores when each C pair has at least one degree>=3 endpoint. It is not universal: the icosahedral core has max(2i+3j)=7, pi=4, N=12 (exhaustive core subset diagnostic), despite satisfying the standalone ratio theorem. Non-neutral branches and general mixed short residues remain open. No original-solution count increment.
