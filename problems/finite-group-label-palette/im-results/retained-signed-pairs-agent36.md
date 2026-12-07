# Retained signed pairs, adaptive virtual signs, and bridge absorption

Agent 36, 2026-12-07. Research lane: #4112. Author-level theorem and exact computational diagnostics; independent review and external-priority assessment pending. This is a sufficient criterion for a nominated removable support, not a proof of the unrestricted common-pair conjecture.

## 1. Statement

Let M be a finite loopless multigraph, with red meaning spin +1 (label 3 modulo 8) and negative meaning spin -1 (label 1). Let p(v) be prescribed red-degree parity (0 or 1), P a set of pins, and eps(v) integral desired pinned spin satisfying eps(v) = 2p(v)-d_M(v) modulo 4. Nominate removable support edges S0. Move every bridge of M-S0 into S, in addition to S0. Let R=M-S. Every nontrivial component of R is bridgeless: any nonbridge of M-S0 lies on a cycle containing no bridge. Isolates are allowed. Write s_v=deg_S(v), r_v=deg_R(v).

For each component C of R use its classes of vertices inseparable by a cut of at most two edges, called 3-edge classes. The quotient after removing internal edges is a cactus multigraph, with length-two cycles allowed. Root its class-cycle incidence tree at any class. At a class L compress each component exterior to L incident with it to one virtual pair of its two boundary incidences, possibly a loop. A virtual pair belonging to the parent cycle is inherited; every other virtual pair belongs to a child cycle-block B, whose descendant shore W_B is the union of original vertices below B. The two boundary edges of W_B in R are exactly the incidences of this pair. Genuine edges are edges of R internal to L. Denote by h_v the number of inherited incidences at a pin v and by b_L their total over pins.

At every class independently nominate a set J_L of retained pairs: arbitrary genuine edges and child virtual pairs, both endpoints pinned, excluding the parent pair. Multiple pairs may share endpoints; a virtual loop contributes two incidences. At a pin define

    j_v = number of selected pair incidences,
    sigma_v = (r_v-j_v) mod 2 in {0,1},
    g_v = j_v+sigma_v,
    m_v = (r_v-g_v)/2,
    a_v = (s_v-eps(v)-g_v)/2.

These are integers because of the congruence, and g_v<=r_v. At each free vertex nominate any integral baseline a_v. Put q0(v)=(p(v)-s_v+a_v) mod 2, and b_C=sum_{v in C} q0(v) mod 2. At pins q0=m_v mod 2.

Each selected genuine pair gets two *equal* central bits. A selected virtual pair with shore W_B gets two central bits whose XOR is sum_{v in W_B}(q0(v)+delta_v) mod 2. This includes loops (two separate incidences at the same vertex). At a pin with sigma_v=1 choose one additional independent central bit. Denote by B_v the sum of all these incidence and additional bits. Write delta_v=B_v+z_v for integral signed tokens z_v. At free vertices B_v=z_v=delta_v=0.

For each nontrivial class remove its inherited pair from the compressed multigraph on the originals, and disregard loops for cuts. Let lambda_L>=2 be a valid minimum-cut lower bound on that graph. Let U_L=sum sigma_v over pins. Select a nonnegative class budget k_L satisfying at least one of:

(A) U_L + c_J + 2k_L + b_L <= lambda_L+1, where c_J is any upper bound on the number of selected nonloop pairs crossing a cut of its originals (e.g. their number);

(B) the compressed graph after also deleting J_L has a minimum-cut lower bound mu_L>=2, and U_L + 2k_L + b_L <= mu_L+1.

If every original in the class is pinned require additionally U_L+2k_L+b_L<=3. At a class with no pins take k_L=0. Individual token caps at nontrivial classes are |z_v|<=m_v-h_v (require nonnegative). At a pinned singleton root of positive residual degree allow k_L=1 and |z_v|<=1; at all other singleton classes use k_L=0 and z_v=0. At singleton classes there is no restriction on the number of selected child virtual loops, beyond the definition of J_L.

**Theorem.** Suppose some negative support subgraph F of S and central bits and tokens satisfy:

1. deg_F(v)=a_v+delta_v everywhere;
2. sum_{v in C} delta_v = b_C mod 2 for each residual component;
3. sum_{pins v in L}|z_v|<=k_L and the individual caps at each class;
4. the central-bit XOR conditions above.

Then M admits an edge assignment of spins -1,+1 having red parities p and exact pinned spins eps. Moreover conditions 1-4 are exactly decidable by ONE ordinary polynomial-time parity-factor instance constructed below. In particular signs of selected virtual pairs need not be guessed or frozen in advance.

The theorem strictly extends the even-residual-pin class-budget criterion of [class-local-deviation-agent36.md](class-local-deviation-agent36.md) (take J empty and sigma=0); it allows bridge-rich nominated reserves, odd pins, and arbitrarily many retained virtual loops, without a connectivity bound on M. The old criterion remains a special case, and the earlier global component budgets remain a complementary way to select reserves.

### Palette consequence

For a graph admitting elementary binary palettes, let H have its original vertices and edges whose endpoints have the same degree parity in M. Elementary feasibility is a proper binary coloring c of H of even sum. The mod-four middle-bit prescription for labels {1,3} is p=c'-floor(d_M/2) modulo 2. In the parity-bad case sum floor(d_M/2) is odd, so choose an odd flip of c, yielding c' of odd sum and therefore p of even sum. Every H-edge with different c' bits is already distinguished modulo 4; every edge outside H is distinguished modulo 2. Only defects in H with equal c' bits need exact pinned spin targets eps separating 2d_M(u)+eps(u) and 2d_M(v)+eps(v) modulo 8. The theorem supplies a common nonzero pair whenever these targets and a nominated reserve satisfy its conditions. Treat graph components independently for the target parity.

## 2. Decomposition and parity transport

For completeness the 3-edge classes are an equivalence relation by the cut definition: a cut separating x,z separates x,y or y,z. Every quotient cut separating two classes can be chosen to have size two, and no such cut splits an original class. The quotient is bridgeless and has no theta subgraph with three edge-disjoint paths between distinct quotient vertices, hence is a cactus. Its distinct cycle blocks, including digons, give the class-cycle tree. Each connected quotient component exterior to a class is incident by precisely two edges; its preimage is connected, since every actual connected component of that preimage needs at least two boundary incidences. A cut separating originals of a compressed class lifts to an equal-size cut in R by assigning each exterior component to a side minimizing its boundary contribution. The minimum nonloop cut is at least three, and removal of the one inherited pair reduces it by at most one. A singleton has only virtual loops, thus r_v is even.

Having chosen F put q=q0+delta modulo 2. A spanning-tree parity assignment in R exists because each component has even total q: work from leaves inward and assign each parent edge to complete its vertex parity. Fix one such assignment. At any compressed pair the parity of the two incidence bits is fixed by the sum of q on its exterior shore; call it positive if the bits agree and negative otherwise. The difference of any two parity assignments is an even-degree subgraph; its quotient interclass edges are a union of whole cactus cycles. Consequently it suffices to solve each class with EITHER inherited flip, relative to the base assignment; the two boundary bits of each child pair determine a common flip of its entire cycle block. Propagating these flips down the rooted tree realizes all local choices on actual edges.

At pins the desired red degree in R is m_v+delta_v, whose parity is q(v). Its desired spin is

    t_v=2delta_v-g_v
       = sum of central incidence spins (each 2*bit-1) + 2z_v.

Indeed q0=m_v modulo 2 follows from the baseline identity and eps congruence. Combining residual spin t_v with support spin s_v-2(a_v+delta_v) gives eps(v).

## 3. Nontrivial class interpolation: retained-pair credit

Fix either allowed inherited flip and remove the inherited pair. Replace each positive nonloop virtual pair by an ordinary edge; each negative nonloop virtual pair by a two-edge path through an auxiliary of exact red degree 1. Replace each virtual loop by two parallel edges between its original and a private auxiliary, of allowed red degree 0 or 2 for positive loops, exact 1 for negative loops. This gives a connected loopless multigraph G' on originals and auxiliary vertices. All nontrivial cuts have size at least 2; cuts separating originals have size at least lambda_L. At pins prescribe exact red degree m_v+delta_v minus its inherited red incidences, and at free originals allow every degree of the correct parity. The pin spin after subtracting the inherited signed sum fixed_v is t_v-fixed_v. It is within degree bounds because

    |t_v| <= g_v+2|z_v| <= r_v-2h_v,
    |fixed_v| <= h_v.

All parities are consistent with a globally flipped base assignment, hence their total on G' is even. Each free original has allowed parity interval [g,f] with 2f-d' and d'-2g both at least d'-2, where d' is its degree in G'. The auxiliary corrections are nonnegative (zero for negative degree-two auxiliaries; two for positive-loop auxiliaries).

Apply Lovasz's parity-factor criterion (Lovasz, The factorization of graphs II, Acta Math. Acad. Sci. Hungar. 23 (1972), 223-246). For disjoint X,Y, put Z=X union Y, and let tau count components A of G'-Z for which f(A)+e(A,Y) is odd. The doubled deficit is

    2eta = 2e(X)+2e(Y)+cut(Z)-2tau
           + sum_X(2f-d') + sum_Y(d'-2g).

The deficit eta is even because its parity equals the total prescribed parity. Thus 2eta>=-3 suffices. For nonempty Z the boundary slack is a sum over complementary components of cut(A)-2*[A odd], all nonnegative by bridgelessness. For empty Z use even total parity.

At pins the correction is t_v-fixed_v in X, its negative in Y. Charge unpaired central incidences at most U_L, tokens at most 2k_L, inherited incidences at most b_L. Selected central pairs have a much stronger bound than two units each:

* A genuine edge or positive nonloop virtual pair has equal central spins. If both endpoints lie in Z, the two corrections are nonnegative unless both are adverse (-1 each); then the endpoints belong to the same one of X,Y and the edge provides two units in 2e(X)+2e(Y). If exactly one endpoint lies in Z, charge at most one unit.
* A negative nonloop virtual pair has opposite central spins. If both endpoints lie in Z and both are adverse, they lie in opposite sets X,Y. If its private auxiliary lies in Z, one of the path edges is internal to one of these sets and pays two. Otherwise the auxiliary is an isolated complementary component with f=1 and e(A,Y)=1, so it is parity-even, contributing boundary slack two. The other cases with both endpoints in Z require no charge. Exactly one endpoint in Z costs at most one unit.
* A negative virtual loop contributes zero net central spin. A positive virtual loop has both central incidences at one original; if both adverse, its auxiliary in Z provides correction two, and if outside Z it is an isolated complementary component with f=2 and e(A,Y)=0 or 2, giving two units of boundary slack. It never crosses an original cut.

The credits are disjoint: genuine/internal path edges are distinct, and each auxiliary or isolated auxiliary component is private to one pair. This remains true when the selected pairs share endpoints. Thus the remaining adverse pair charge is bounded by the number of selected nonloop pairs crossing the cut of original vertices in Z.

If Z contains some but not all originals, the complement has a component containing an original. Its boundary slack is at least lambda_L-2, not used by any isolated-auxiliary credit. Under (A) the lower bound is lambda_L-2-U_L-c_J-2k_L-b_L>=-3.

Under (B) charge each selected pair crossing from an original in Z to one outside to the boundary edge of its path adjacent to the complementary component containing the outside original. These are distinct edges (and distinct from isolated-auxiliary credits). For a component A containing originals, the remaining boundary is at least the cut of its original subset in the compressed graph with J_L deleted: every unselected pair crossing that subset gives a boundary edge adjacent to A, whether its auxiliary is inside A or in Z. Hence after the charges each such component still has boundary at least mu_L. The same argument yields 2eta>=mu_L-2-U_L-2k_L-b_L>=-3.

If Z contains all originals the crossing charge vanishes. A free original, if present, contributes at least lambda_L-2 in (A) or mu_L-2 in (B), since its degree is at least the respective compressed minimum cut. Otherwise the all-pinned bound directly gives 2eta>=-3. If Z contains no originals there is no adverse pin contribution. This proves the parity-factor criterion in every case, for either inherited flip.

## 4. Singleton interpolation

A singleton has only virtual loops. Each negative loop must contain one red incidence and contributes zero spin; each positive loop contributes either +2 or -2. Denote by Pplus the number of positive loops and Jplus the number of selected positive loops. The central sum on selected loops is 2A where |A|<=Jplus and A=Jplus modulo 2 (selected negative loops cancel). There is no unpaired central bit because r and j are even. The desired residual spin is 2(A+z), and parity consistency says A+z=Pplus modulo 2. At a root |z|<=1. If z is nonzero then Jplus and Pplus have opposite parity, hence Jplus<=Pplus-1; therefore |A+z|<=Pplus in every case. Choose (Pplus+A+z)/2 positive loops red.

At a nonroot z=0. If the inherited loop is negative it contributes zero, so either inherited bit is compatible. If positive, it is not selected, and Jplus<=Pplus-1; equal parity strengthens this to Jplus<=Pplus-2. Subtract either fixed inherited sign +1 or -1 from A. The result has magnitude at most Pplus-1 and parity Pplus-1, so the remaining positive loops realize it. A free singleton needs only the consistent red parity; an isolate needs zero degree. This completes the local interpolation and proves the theorem by the cycle-flip transport.

## 5. Exact adaptive parity-factor gadget

Construct a graph whose first edges are the removable support S, selected here with the NEGATIVE convention. All other gadget edges have ordinary selection bits. Every free original has exact degree a_v. At pins set tcap_v=min(k_L, individual cap) and exact degree a_v+tcap_v+g_v.

For each class make a token dummy T_L of exact degree k_L, a class hub H_L, and k_L parallel slack edges T_L--H_L. For each pin add tcap_v parallel decrease edges v--T_L, and tcap_v private two-edge increase paths T_L--w--v with middle exact degree one. If x,y count selected decrease and increase incidences at T_L, they contribute x+tcap_v-y to v, and z_v=y-x. The token total sum(x+y) is at most k_L, hence sum |z|<=k_L. Conversely realize any such z by using only one of x,y at each pin and filling slack.

For each spare central bit make a neutral path H_L--w--v, middle exact degree one; let b be the selected incidence at the hub, so v receives 1-b. For each selected genuine pair add a new ordinary edge uv, selected exactly when its equal central bits are 0. For a selected virtual child pair with block B make a private pair dummy Q and two neutral paths Q--w--v to its two incidences (even for loops); replace the original upward class-cycle link H_L--H_B by Q--H_B. Here H_B is a hub for each cycle block. Q allows every degree of parity sum_{W_B}q0 between 0 and 3. If the incidence Q--H_B has bit x_B, the two central bits satisfy b_u+b_v+x_B=sum_{W_B}q0 modulo 2.

All other links of the rooted class-cycle tree are ordinary edges between their hubs. Each cycle-block hub H_B allows every degree of even parity. Each class hub H_L allows every degree of parity

    k_L + sum_{selected virtual child pairs B} sum_{W_B} q0
        + (b_C if L is root, else 0).

At each pinned original its degree equation is deg_F+x+tcap-y+g_v-B_v=a_v+tcap+g_v, giving delta=B_v+y-x exactly. At a class hub the slack incidences have parity k_L+sum z; spare incidences contribute their bit sum. Genuine pairs contribute even bit sum at their endpoints. A selected virtual pair contributes sum_{W_B}q0+x_B to the class sum of central bits; its direct class-hub upward link has been removed. The hub equation is therefore precisely subtree conservation: the upward tree-link bit equals the sum of delta in its entire descendant subtree, modulo 2, with the root equation enforcing total b_C. This follows inductively at every class and cycle block, even when some links are replaced by pair dummies. Thus x_B=sum_{W_B}delta modulo 2, establishing the adaptive XOR conditions without guesses. Conversely assign tree-link bits from these subtree sums and use the proposed central bits and minimal signed token counts; every gadget parity/degree constraint follows. This proves exact equivalence with conditions 1-4.

All gadget vertex constraints are fixed-parity degree intervals, or exact degrees. Intersect them with actual degree ranges, rounding the upper endpoint down to the allowed parity; an empty interval means failure. For example reduce to ordinary perfect matching by making two incidence nodes for each edge, joined to each other; at a vertex of degree d and interval [l,u], add d-u mandatory and u-l optional nodes each adjacent to every local incidence, and make the optional nodes a clique. A perfect matching uses an incidence cross-edge exactly when the corresponding original edge is chosen; the remaining incidence nodes cover every mandatory node and an even-parity allowable number of optional nodes. This is the standard parity-factor reduction, with polynomial size. The pre-reduction gadget has O(|E(M)|+|V(M)|) size for the nominated bounds (token caps and budgets can be truncated to incident degrees). The decomposition and cut tests can be computed by min-cut algorithms, e.g. Gomory-Hu tree. Finding an optimal support, root, or J is not claimed.

### Odd-pin matching corollary

If J_L is a matching of m genuine or child virtual nonloop pairs connecting odd residual pins, with o odd residual pins, then U=o-2m and c_J<=m. Condition (A) becomes o-m+2k+b_L<=lambda_L+1, and in an all-pinned class the full bound is o-2m+2k+b_L<=3. This covers classes with unbounded numbers of odd pins, e.g. balanced odd-order bicliques with a perfect matching. The full theorem also allows pairs at even pins, shared endpoints, virtual loops, and adaptive signs.

## 6. Two unbounded explicit parity-bad families

**Bridge-linked odd bicliques.** For odd q>=3 and odd k>=1, take k copies of K_{q,q}, join the right side of each block to the left side of the next by a bridge, and attach one leaf at each bridge endpoint (distinct endpoints). All core vertices remain odd-degree. Attach a private triangle to each core vertex whose degree is not 1 mod 4 on the left or 3 mod 4 on the right, by identifying one triangle vertex with that core vertex. Exactly qk triangles are used, because bridge endpoint corrections toggle one left and one right per interblock link. The graph has 4qk+2k-2 vertices and k(q^2+3q+3)-3 edges.

Its same-degree-parity graph H consists of the connected even-order odd core with leaves, and the even-degree pairs of each triangle. Give the left side bit 0, right bit 1, each leaf the opposite of its neighbor, and the triangle private vertices bits 0,1. The sum of bits is even and every H-component has even order, while sum floor(d/2) is odd (total edge count even, half the number of odd vertices odd). Therefore this is genuinely elementary-feasible but mod-four parity-bad. Change all core bits to 1, all leaves to 0, leaving the triangle bits unchanged; the change is odd. Defects are precisely core-core edges; they are mixed residue and target spin +1 at all core pins distinguishes 3 from 7 modulo 8.

Take S0 all triangle edges and let bridge absorption put interblock bridges and leaf edges in S. R consists of the biclique reserves and isolates. Set bridges red, leaves negative, one triangle boundary edge red (toward private bit 0), its other two edges negative. Choose the free baselines from this support. Each core pin has support spin zero and r=q odd; the previous even-pin theorem cannot apply to this nominated reserve. Select a perfect matching of each K_{q,q}, with equal central bits 1 and no signed tokens. Baselines a=s/2-1, delta=1, prescribed residual red degree (q+1)/2; a cyclic regular bipartite subgraph gives it explicitly. Here lambda=q, U=0, c_J<=q, k=0, no inherited pairs. All hypotheses hold, and the actual {1,3} labels work for arbitrary q,k.

**Unbounded virtual loops in a singleton class.** For odd m>=3 take m six-cycles meeting only at a common vertex v. Call the two neighbors of v on each cycle pins as well. Attach to v one private exterior six-cycle and m-1 private exterior four-cycles, each by two edges from v to two adjacent exterior vertices a,b. At each of the 2m other pins attach one such four-cycle and one such six-cycle. The attached vertices a,b have degree 3; other exterior vertices degree 2. The center has degree 4m, other pins degree 6, remaining core vertices degree 2. The graph has 29m+3 vertices and 40m+2 edges.

Color H on the core alternating with v bit 0; each exterior group has c(a),c(b)=1,0 and the remaining path alternating 0,1,... . All H-components have even order. Core bit sum 3m is odd; the exterior groups have total odd bit sum (one center six-group and 2m further six-groups), so the total is even. Half the odd-vertex count equals 5m, odd, and edge count even, hence the mod-four parity is bad. Flip v only. Its defects join degrees 0 and 2 modulo 4, both with middle bit 1; spin +2 at every pin distinguishes them.

Nominate S as all exterior group edges, R as the core. In the exterior groups the red parity prescription is c-1 at every vertex; its sum is even on four-cycles and odd on six-cycles. Choose boundary red bits (0,0) on all four-groups at v, (1,0) on all six-groups, and (1,1) on four-groups at the other pins. Explicit parity completions exist: on a four-cycle a,b,x,y use only bx for (0,0), and ab,bx for (1,1); on a six-cycle a,b,x,y,z,w use aw,bx,zw for (1,0). Fix free baselines from these assignments, which force the stated four-group boundary counts (the a vertex has red degree 0 for (0,0), the b vertex has red degree 3 for (1,1); sum of parities forces the other boundary bit). Six-group boundary count is forced to be one. Thus center support spin is 2-2m and other pin support spin is +2. The old zero-centered baseline at v is m-1, whereas every support with these free baselines has negative degree 2m-1 there; its forced token m exceeds both the old singleton and global component budgets of one.

Root R at the singleton center. Select all m positive child virtual loops there, with both central bits 1 (delta=2m, z=0). Each other pin uses zero tokens and no child pairs. The center's desired residual spin 2m and the others' zero are feasible: on each core six-cycle v,a,b,c,d,e use red edges va,bc,cd,ev. The noncenter pinned inherited loops are negative; they allow either flip. The center loops all have positive sign as the two boundary edges are red, so this is a valid adaptive selection. It restores spin +2, and all actual edge sums are distinguished. This is a strict improvement for the same nominated skeleton and free baselines, not a claim that no other previous graph-specific criterion could handle these graphs.

## 7. A single pinned graph requiring adaptive sign handling

On vertices 0,...,8 let R be K4 on 2,3,4,5, plus edges 0--2,1--3 and the three paths 0--w--1 with w=6,7,8. Let S consist of edge 0--4. Pin 0,1,4 to spins -1,-2,0; set p=(0,1,0,0,0,1,0,0,0), all free baselines zero. The root class contains 0 and 1, and select its virtual pair through W={2,3,4,5}. There is one spare bit at each of 0,1,4 and all pin baselines zero. Both choices of the sole negative support-edge bit b in {0,1} are feasible: delta_0=delta_4=b, delta_1=0, so q(W)=b. Choose central virtual bits b at 0 and 0 at 1, spare b at 4 and 0 at the other two, and zero tokens. The class budgets hold (root remaining cut 4, U=2,c_J=1; child cut after parent deletion 3,U=1). Both signs on the same virtual pair occur with the very same pins and nominated support. The exact gadget and local parity factors give actual assignments in each case.

## 8. Reproducibility and status

Python [palette_retained_pairs_agent36.py](../sims/palette_retained_pairs_agent36.py), NetworkX 3.6.1, seed 361247: 1,116 exact nominated-gadget vs exhaustive support and central-bit comparisons, 246 feasible and actual global witnesses, 161 odd-pin cases, 105 retained-pair, 17 virtual, 13 loop, 61 nonmatching, 26 bridge-absorption successful cases; both inherited flips checked for every nonroot class of each actual witness. Six literal biclique and five literal virtual-loop graphs, 3,570 actual edges, plus both signs in Section 7. All PASS. This is diagnostic evidence, not an all-graph enumeration. Local Lean 4.36.0-rc2 [PaletteRetainedPairs36.lean](../sims/PaletteRetainedPairs36.lean) checks 19 named scalar lemmas, including adaptive hub cancellation, singleton bounds, inherited-degree caps and parity-factor deficit inequalities, with ordinary axioms propext, Classical.choice, Quot.sound only. Graph decomposition, Lovasz criterion application, signed-pair charging and gadget equivalence above are analytic, not claimed kernel-formalized.

The open obligation is structural: given an arbitrary elementary-feasible parity-bad graph, choose an odd defect flip and a reserve/pair budget satisfying the criterion (or find a true common-pair counterexample). No original count increment, no independent acceptance claim.
