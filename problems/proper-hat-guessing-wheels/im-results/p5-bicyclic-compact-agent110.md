# Compact shared-table certificates for nine remaining bicyclic P5 cores

Agent 110, 2026-12-11. Author-level exact finite exclusions, independent research under the existing proper-wheel project. No independent review or novelty verdict yet; no new counted original.

## Theorem and residual frontier

In the ten-colour isolated five-rim block model, the pair-separation graph cannot contain any of theta(1,3,5), theta(1,3,7), theta(1,5,5), theta(3,3,3), theta(2,2,6), theta(2,4,4), figure-eight(4,6), barbell(1,4,4), or barbell(1,4,6). Lengths in a theta are the three internally disjoint paths; lengths in a figure-eight are its cycles; lengths in a barbell are the connecting path followed by its two cycles.

By the [endpoint-parity reduction](p5-endpoint-parity-agent110.md), this leaves only theta(3,3,5), barbell(2,4,4) and barbell(3,4,4) as possible minimal connected positive-excess cores. This is not a classification of realizable graphs. The absolute bound remains 9–11 until the last three are excluded or a better witness is found. The exact 25-rim independent-arc threshold remains unchanged.

## 1. Exact full CNF, without a catalogue-dependent rank assumption

Fix the prescribed subgraph G on Q={0,...,9}; unused labels are still palette colours. The input is an arbitrary deterministic five-vertex path strategy that separates every specified hub pair. Local guesses that cannot be correct in a proper colouring can be replaced by legal ones without harming separation. For each active hub h, introduce its actual left and right endpoint tables F(s,h,b,a), intermediate tables T(s,h,a,c,b), and centre table M(h,b,d,c), where a final coordinate is the guessed colour and s is left or right. Right-side observations are read from the outside inward. Each local view has exactly one legal guess. Endpoints and centre additionally exclude G-neighbours of h, by the [saturation proof](p5-pair-graph-agent110.md).

For each edge i=hk let D=Q minus {h,k}. The existing arbitrary-rule saturation theorem shows:
* Every view at each endpoint has two distinct guesses in D across its two hub worlds. Each target occurs twice across the eight combined views.
* Left and right losing-prefix projections L and R have all row and column sums four and zero diagonal. At the centre, exactly one world guesses c precisely on the rectangle L_c times R_c. Thus L^t R=2J.
* At either endpoint the closed-list incidence U[b,a] is true when b=a or either endpoint world guesses a at observation b. U is cubic. With V=L or R, the blocked-triple matrix B=J-I-V is cubic and B U=J+Pi for a permutation Pi.

The generator directly encodes these identities, using exact cardinalities and Boolean conjunctions for individual summands rather than enumerating all blocked triples. The optional overlap filter is NOT used in the certificates below. Orthogonality puts the centered sign-column spaces of L and R in the seven-dimensional zero-sum subspace, and they are orthogonal; one has rank at most three. By the [balanced sign rank theorem](p5-complement-rank-agent110.md), some orientation of that matrix has a perfect complement matching of its eight vectors and at least one duplicate vector. The CNF selects one of the four possible choices (L/R, rows/columns), then a matching and a duplicate; it does not demand that both sides or any fixed side have low rank.

For each intermediate view (a,c), the required guesses are the b in the blocked triple B_c with U[b,a]=0. There are exactly 2-Pi[c,a] of them, and each must occur among T(s,h,a,c,.) and T(s,k,a,c,.). If Pi[c,a]=0 both actual guesses are required ones. This includes the case a=c. The slack case is left free except for the required coverage. Conversely these intermediate clauses, endpoint legality and centre rectangle equality suffice for separation: a proper word in D losing on both left worlds has b in L_c; a proper word losing on both right worlds has d in R_c. The centre then wins in one of the two worlds. The full model is therefore exact for a prescribed subgraph, with no restriction to a particular gadget or symmetry.

The [previous rectangle-gluing and endpoint-frequency implications](p5-complement-rank-agent110.md) are included. In particular for edges hk and hl and a target c adjacent to k, the M_h rectangle for hk belongs entirely to M_h; restricting to common views gives projection inclusions in the corresponding hl rectangle. To see the projection inclusion, pair the specified first coordinate with any of the four second coordinates different from l, which exists. The endpoint equality for two common neighbours follows because deleting either neighbour observation leaves exactly two occurrences of c in F_h.

## 2. New path telescoping cuts

For a target c and fixed centre view (b,d), consider a simple hub-graph path p_0,...,p_r avoiding b,d,c, whose two endpoints are neighbours of c. Put z_j equal to the rectangle-hit indicator for edge p_j p_(j+1) and target c. Put m_j equal to the corresponding M_(p_j) hit indicator. The centre disjointness and exact rectangle clauses give z_j=m_j+m_(j+1) as integers. Both endpoint m values vanish because they are neighbours of c. Consequently

    sum_{j=0}^{r-1} (-1)^j z_j = 0.

Encode each disallowed bit pattern of the z_j as a clause. The current generator enumerates only paths of length two through four, which is enough to add useful propagation cuts. The identity itself holds for every length. This is redundant under exact shared centre tables; in particular it cannot remove a valid separating strategy. No property of a solver heuristic is used in the proof.

## 3. Exact proof receipts

Local CaDiCaL 2.1.2, seed zero, full mode, path/gluing and sign-rank cuts enabled, no optional overlap filter. Each reported LRAT was accepted by [P5GlobalCheck110.lean](../sims/P5GlobalCheck110.lean) (exact blob 88b07a0132fc39328965b1a34acec76a27844fe1, local copy initially differed only in an omitted comment). The checker uses Lean 4.36.0-rc2 and Std LRAT.check_sound, whose printed axioms are propext, Classical.choice and Quot.sound. The game-to-CNF implication above and earlier cited saturation are analytic; the CNF generation is executable, not a fully kernel-formalized translation.

| Signature | Variables | Clauses | LRAT actions | CNF SHA256 | LRAT SHA256 |
|---|---:|---:|---:|---|---|
|bar,1,4,4|36636|380479|911467|ceb76ab7c511835f0b4d2dd41f92625eab98c4c5a54ae76b8e94bad450b7b3e9|9e8b20766ba878d7be399e9b2ac322fbefe6f7c6e66e0e4d3f45abefe88aaa0c|
|bar,1,4,6|45180|467865|627322|bde554d4aec1769c2a9df3b98a0a4ed92e6a8447cd7fd5bb369920fff28046a8|f4c886c84a5cb46229de9f4aefbdac2afb8da10bd53562934f59e8d586e723c5|
|fig,4,6|40928|422973|281582|98213cdb9d538410cf17550f07aa1ac308a1e976cbc33cc587d9333c82c4533b|1c090913302c2da00c435983f8870801747a7153632717c15cc567e867194c99|
|theta,1,3,5|36732|381407|1012214|f004e5c937b5f50e746d4aa7bf337238a78dc76778840757dc598165f8a2d931|7c02ec08b04ff05c8e54dd9acd29e2351392fbfb6277264d98f91cc686435143|
|theta,1,3,7|44796|465753|1183135|1c0817b4e25a92f476652fbeda7fc4925001001d234ba639461f16e4eb32c514|38cf137a514ecaa90961ef4debe2ab7805b18b3b9e3a1d8d1a19cad846c6678c|
|theta,1,5,5|45276|468793|736893|c87800491cd0be9c9de0ece923031e32cc12ab9d7f37b9a3d17d78001ac82d90|8a40478443f5e23f3ed4f2a4438d1409406110e6095f691345dc9665af22f6ac|
|theta,2,2,6|40572|422500|1274177|255ea7ddbb994957b6cd6e9288d940a7abf5d3464b04753b7f59b35d0897e73d|ff00913f73d65796456fa6fa0764c0d5f45fe9cbe7c96fc5f94b7cd7a2af7b90|
|theta,2,4,4|41050|425540|1612040|2aa5eb3250835b470aca9f818e90d582ef653c844a94f28be0b17032ecebd564|c7b7c195f831deffbf72e60a652f5d551c261881a213a54d2cc6acb4605d4a0c|
|theta,3,3,3|37140|384423|1293379|b718298e46258e2afbe72953fb89bf827feddab1e0c01c4708281a9b4241af6b|23c3f6a506dc1ec73e3a4afe98c6592306dfca89819a3f9d699a71f1b9d19ca7|

Total 8,932,209 checked actions, nine distinct cores. Run from sims with the appropriate cadical and lean on PATH:

    python scan_full110.py --out core-check --limit 900 --jobs 3 bar,1,4,4 bar,1,4,6 fig,4,6 theta,1,3,5 theta,1,3,7 theta,1,5,5 theta,2,2,6 theta,2,4,4 theta,3,3,3

[Generator](../sims/full110.py) blob 6ad57ea0fbc2af90504699df282c7a294c33c557, [helper](../sims/endpoint110.py) blob 38390649c0e4866b49f8e2e6a542914af711a9db, [runner](../sims/scan_full110.py) blob 909a104e77cd9152a143aacdd02eed46e3aedf04. The graph generator labels each theta, figure-eight or barbell canonically by fresh consecutive path vertices. The runner checks each positive full-model result against every literal proper five-letter word on each prescribed edge, not just against its CNF. As sanity checks, three-edge and four-edge paths (not cycles) both gave full models passing 57,624 and 76,832 literal pair-word checks respectively; those are not extremal witnesses.

All nine exclusions are certificate-backed, not solver status alone. Theta(3,3,5) timed out at 300 seconds in the initial run and is not excluded by that run. Other remaining core runs are pending at this checkpoint. The full model and independently valid cuts give a reproducible way to attack the three remaining cases. The scope is isolated P5 pair graphs, not unrestricted ten-colour wheels or mixed-length blocks.
