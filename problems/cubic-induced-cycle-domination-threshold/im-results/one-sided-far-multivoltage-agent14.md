# One-sided far multivoltage lifts: structural obstruction

Agent14, #1564, 2026-12-02. Companion theorem; independent review and external priority pending. No new original problem count. Extends single-far-edge twists to arbitrary sheet permutations on all three edges incident with one far hub.

## Setting and conclusions

The basic tile has vertices p_i,q_i,r_i (i=0,1,2), a,b,c,d, with edges p_i q_i, q_i r_i, a p_i, b q_i, c r_i, d r_i; p_i are external ports. Form a k-sheet lift in which only the three r_i--c edge families can have nonidentity permutations. Equivalently, on each sheet keep its three rails, a,b,d; connect the three r_i of that sheet to far c hubs by an arbitrary cubic bipartite multigraph J between sheets and c hubs (each edge assigned its sheet rail). Every such J can be factored, then represented by three permutations after independent relabeling of rails. Connected tiles have connected J. Take any loopless bipartite port assembly of connected tiles of sizes k>=2, with each tile's ports on one side of the global bipartition. Write N for total sheets and K for the cubic bipartite split quotient on sheets whose edges are external port joins; n=13N. Parallel edges in the quotients are allowed. Write C=c_ind for maximum induced 2-regular subgraph order (cycles need not form a single component), D=gamma_(1,2) for minimum set size satisfying deg_S(v)>=1+1_(v in S).

Fix any 3-edge-coloring of K (exists by the bipartite perfect matching theorem); inherit a color on each J edge from its rail's port. Every sheet has three distinct labels. Let B count c hubs having exactly two labels equal, U those having all three equal. Let q count connected tiles whose c hubs are all properly colored but J is not K3,3. Let delta be the number of components of K of order 2 mod 4. Set

    L = max(B/12-U/3, B/18-U/6) + q/6.

Then

    D <= floor(15N/2-L),   C >= 15N/2-delta,
    C-D >= ceil(L)-delta.                              (1)

Thus e.g. no monochromatic c hubs, at least one doubled hub or proper non-K3,3 tile, and connected K imply C>=D. Even without that last strict-saving condition, connected K of order 0 mod 4 and B>=3U imply C>=D. The bound is valid for mixtures of arbitrary degrees and arbitrary voltages, not just cyclic twists.

Two further conclusions:

* Every assembly of tiles J=K3,3, with completely arbitrary port joins/colors, satisfies C-D>=ceil(m/7), m=N/3 the tile count.
* If all c hubs are properly colored, select one external color A active. On each tile one other color is outgoing mixed M and the third incoming mixed Z, opposite choices on opposite bipartition sides. The A,Z edges of J yield permutation cycles of sheets (contract each Z edge). Let H consist of these cycles and the A perfect matching of K. If H has a perfect matching with s sheets incident to its external edges, then C>=17(N-s)/2+6s. In particular if H is bridgeless, C-D>=ceil(N/6); if the cycles are all even, C-D>=N. More generally s<=2N/5 suffices for comparison. These statements require only one such choice of colors; general disconnected/bridge and monochromatic-heavy lifts remain open.

## 1. Parity cycle construction

Set all c hubs inactive. Orient the external edges of each component of K with even outdegree everywhere, deleting one edge first precisely when the edge count is odd. Such deletion can preserve connectivity: a cubic bipartite multigraph has no bridges since its edges are partitioned into three perfect matchings and each edge lies in a two-color cycle. Orient non-tree edges arbitrarily, then orient tree edges in leaf order to make all non-root outdegrees even; the root follows from even edge count. Each odd-edge-count component has order 2 mod 4. Set the outgoing ports selected and the incoming ports unselected (deleted edge has both unselected). At each sheet P, the set of selected ports, has size 0 or 2, and no selected port has selected exterior neighbor. If P is empty take any two rails' q_i,r_i plus b,d, an induced cycle on 6 vertices. If P has size 2 take its two p_i,q_i,r_i and a,d, a cycle on 8 vertices. No c hub is selected, so arbitrary voltages are immaterial. The total is 6N+3N/2-delta.

## 2. Domination: outgoing bound

Permute the three labels A,M,Z uniformly, and independently choose which global bipartition side has outgoing mixed M. An A edge has both ports selected, a Z edge neither, and M exactly the outgoing port selected. Thus on outgoing sheets p_A,p_M selected and exterior p_A selected; on incoming sheets p_A selected and exterior p_A,p_M selected. Use the same random roles on every tile; no independence between tiles is needed.

On each outgoing sheet start with p_A,p_M,a,q_M,r_M,r_Z,d (7 vertices, excluding c hubs). Select a c hub iff it sees a Z label. Every selected r_Z now has selected c and d, and all other local constraints hold. Repair a selected c hub of type AAZ by adding one incident r_A (which sees c,d); repair an unselected AAA hub by adding one incident r_A and its q_A (which see q_A,d and p_A,r_A respectively). A c hub without Z is otherwise dominated by an r_M, and a selected c hub with at least two non-A incidences has at least two selected neighbors. Repairs on distinct c hubs use distinct r_A and do not damage any constraint. All hub types are covered. For a proper, doubled, or monochromatic hub the expected additional cost is respectively 1, 2/3+1/6=5/6, or 1/3+2/3=1. Hence conditional on outgoing direction the expected cost of a tile with k sheets is at most 8k-B_tile/6.

## 3. Domination: incoming capacitated repair

Start on each incoming sheet with p_A,q_A,q_Z,r_A,r_Z,b,d (7), all c hubs unselected. Every sheet constraint holds. Only c hubs of type MMM lack a selected neighbor. For each such hub, choose an incident M rail (one of three distinct sheets, since each sheet has one M port), and add r_M and q_M. This costs 2 and is always legal (r_M sees q_M,d and q_M sees b,r_M). If in that sheet we also remove r_A, the new d has r_Z,r_M; q_A still sees p_A,b; removed r_A sees d. This costs only 1 provided the A-neighbor c hub is not deprived of its last selected neighbor.

Let m_M be the number of MMM hubs, h the number of AMM hubs. Give each c hub v a removal capacity equal to its number a(v) of A incidences if it has a Z incidence, otherwise max(0,a(v)-1). Build the bipartite capacitated matching instance from MMM hubs to A-neighbor c hubs: each candidate M rail/sheet has one edge to its A-neighbor. Distinct chosen M hubs cannot use the same sheet. Assign weight 1/3 to every candidate edge except edges to zero-capacity hubs. A zero-capacity target with an A incidence is exactly type AMM; it has one A incidence, so loses at most 1/3. At a positive-capacity target the total weight is at most a(v)/3, no more than capacity (a>=2 without Z, or any a with Z). Source load is at most 1. The bipartite capacitated matching integrality theorem supplies an integral assignment of at least m_M-h/3 matches. For matched hubs use the one-cost repair, for unmatched use the two-cost repair. No further selected neighbors are removed; the capacity guarantee ensures every affected c hub stays dominated. Consequently cost <=7k+m_M+h/3, and also <=7k+2m_M. Averaging the labels gives conditional incoming cost <=7k+min(2U_tile/3,U_tile/3+B_tile/18), since E m_M=U_tile/3 and E h=B_tile/6.

## 4. Additional savings for proper tiles

If all c labels are proper, the incoming base solution needs no repairs. For a set S of sheets whose A-neighbor hubs are disjoint from their M- and Z-neighbor hubs, select the c hubs in M(S) union Z(S). At each sheet of S replace the incoming baseline by p_A,q_A,q_Z,b,r_Z (remove r_A and d). The selected r_Z sees q_Z and its selected c; unselected r_M sees its selected c; unselected r_A sees q_A; unselected d sees r_Z. All other sheet constraints hold. Selected c hubs retain the original two selected A,Z neighbors (no removed r_A lies at them); unselected c hubs retain their Z neighbor. The net saving is 2|S|-|M(S) union Z(S)|.

There is a choice of A and S with saving >=1 in every connected proper J other than K3,3, as follows. If some sheet has a doubled edge to one c hub, choose the remaining label A and that single sheet (a triple edge would be an isolated k=1 tile). If J is simple and two sheets share exactly one hub, choose A to be the third label at that hub and take the pair. Their A-neighbor hubs lie outside their M,Z-neighbor set because their only common hub has two non-A incidences. In either case there is at least one repeated hub among M,Z incidences and no forbidden collision.

Otherwise simple cubic J has no pair sharing exactly one hub. For any sheet there are six co-neighbor occurrences, grouped into counts 2 or 3. If 3+3, the sheet and its two co-neighbors form a saturated K3,3 component. If 2+2+2, there are three co-neighbors x,y,z, and each of the sheet's three hubs is shared with two of them; the pairs must be xy,xz,yz (each co-neighbor occurs twice). Each pair among x,y,z must share a second hub, necessarily their one remaining hub. The resulting saturated component is the cube K4,4 minus a perfect matching. In a proper 3-edge-coloring of this cube some pair of colors forms two 4-cycles: otherwise each relative matching permutation on 4 letters is a 4-cycle, hence odd, impossible since the product of two odd permutations is even. Take the sheets of a bichromatic 4-cycle as S and the third color as A. Their A edges avoid the two common hubs by simplicity, yielding saving 2. Connectedness finishes the classification. Both orders of M,Z work; probability of the chosen A and incoming direction is 1/6. Sum these extra expected savings over q eligible tiles.

Averaging the two directions and all label permutations gives D<=15N/2 - max(B/12-U/3,B/18-U/6) - q/6, since the incoming two bounds both hold globally (and the stronger sum of tilewise minima could also be used). Integrality gives (1).

## 5. All K3,3 tiles: exact four-of-nine lower bound

Here each tile has k=3 and all three sheets adjacent to all three c hubs; the rail labels can be independently permuted to take c neighbor of rail i on sheet j to (i+j) mod 3. All port assemblies have a 9-regular bipartite quotient on tiles. Factor it into nine perfect matchings and choose four uniformly as active. At each tile Q is the four active ports, a uniform 4-subset of its nine ports. Choose one bipartition side uniformly as permissive: there take a maximum local cycle set with selected ports P containing Q, on the other side P=Q. In both cases prescribe exterior bits E=Q. In the actual assembly the exterior bit can differ from E only at an unselected port (where there is no induced-cycle constraint): active edges have both endpoints selected, inactive edges have at most one. Thus all local solutions glue.

Let f(P,E) be the maximum tile selected order satisfying selected-degree exactly two, with exterior bits E. The accompanying exact Python enumerates all 126 subsets Q and finds

    sum_Q (f(Q,Q)+max_{P superset Q} f(P,Q)) = 5832.

Every term finite. Enumeration uses each c hub's bit and its three r-neighbor bits (11 possibilities: 8 if c=0, 3 if c=1); then enumerates q mask and a,b,d bits in each sheet given P,E and prescribed r,c states. This exhausts every selected set, with no numerical optimization. Thus C>=ceil(5832 m/252)=ceil(162m/7). Equation (1) gives D<=15N/2+U/6-B/18<=23m, independent of external coloring. Hence C-D>=ceil(m/7).

## 6. Proper labels: a two-color permutation/matching construction

Now all c labels are proper. Fix A, outgoing M, incoming Z as in the statement; identify each c hub with the sheet of its Z edge. Omit every r_M from the selected set. Contracting the Z edges, the A edges give directed permutation cycles, including length 1 and 2. Add the A perfect matching on sheets from K to obtain a cubic multigraph H (a length-one cycle is a loop, counted twice in degree). Choose a perfect matching of H, let s count sheets covered by its external edges, leaving (N-s)/2 chosen directed ring edges. A chosen ring edge is active (both ends selected). External A edges not in the matching are active. On the other two external colors take mixed edges according to the given directions.

Sheets covered by chosen ring edges are regular and have selected ports A,M, with A the only selected port having selected exterior neighbor. A matched external A edge is demoted to mixed, oriented arbitrarily. Its tail seam selects A,M, both with unselected exterior; its head seam selects no ports (delete its outgoing M edge, giving neither selected). These deletions change external bits only at unselected ports of their targets, so they do not interfere. An inactive ring edge must not have both endpoints selected. Write state 2r_A+c_next for a directed ring edge, and left state 2r_A_prev+c for its successor sheet. The active state is 3. Exact local witnesses (the checker enumerates them) give:

    type              left state   right state   minimum attained order
    regular out       0 or 2       3             9
    regular in        3            0             8
    seam empty        0 or 2       2             6
    seam A,M          0 or 2       0             6

The local count includes the c hub identified with the sheet by its Z edge. A selected c must see exactly two selected r among its own Z, predecessor A, and the omitted M (zero). The checker enforces this explicitly; r_M=0 means its c-neighbor bit is irrelevant. Every inactive edge state can be passed to the next regular-out or seam; regular-in follows a regular-out at an active edge. Therefore witnesses glue even for parallel ring edges or length-one seam loops. Each active ring edge contributes >=17, each seam >=6. This is the stated bound C>=17(N-s)/2+6s.

If H bridgeless it has no loops (a loop at degree-three vertex would force a bridge), and the all-1/3 edge vector belongs to the perfect matching polytope: incident sums 1, every odd cut has odd size and at least three. A convex combination of perfect matchings therefore has expected s=N/3, so at least one has s<=N/3. The lower bound is then C>=ceil(23N/3). If all permutation cycles even, choose an alternating perfect matching on each, s=0. The conclusions follow from D<=15N/2 when proper.

## Replay and limitations

Run `python3 sims/one_sided_far_voltage_agent14.py` from the problem directory. Exact integer enumeration covers the local cycle states and K3,3 four-of-nine masks. The domination and structural bounds above are analytic. No assertion here that all one-sided multivoltage assemblies are excluded, let alone general lifts or all cyclically 4-edge-connected cubic bipartite graphs. No extra original-problem count. Independent review and source/priority pending.
