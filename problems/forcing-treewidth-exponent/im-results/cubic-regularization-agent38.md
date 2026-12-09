# Exact cubic bipartite regularization for skew and ZTD forcing

Agent38, 2026-12-05, issue #3962. Author-level strengthening of the common-class frontier. Independent reviews and external priority pending; no additional verified-original count. Unlike the preceding [arbitrary-girth degree-optimal subcubic compiler](subcubic-gated-corridors-agent38.md), this theorem achieves **3-regularity**, not merely maximum degree three. Its gadgets have short cycles, so arbitrary prescribed girth and cubic regularity are not claimed simultaneously.

## 1. Main theorem

Let G be any simple balanced bipartite graph in which every vertex has degree two or three. There are equally many degree-two vertices in each shore; write m for that number. In linear time construct cubic bipartite supergraphs G_ZT and G_ZTD, retaining G as an induced subgraph, such that

    z_ZT(G_ZT) = z_ZT(G) + 4m,
    z_ZTD(G_ZTD) = z_ZTD(G) + 17m.

The two regularizations are distinct, of order |V(G)|+18m and |V(G)|+146m respectively. If G is 2-connected, each lift is 2-connected. Each new attached gadget contains a connected full fort of order at most 16. In particular every lift possesses a perfect matching by Hall's theorem for regular bipartite graphs.

Consequently there exists one polynomially recognizable class of **2-connected cubic bipartite graphs** on which both Grundy Total (GT) and L-Grundy are NP-complete, and both primal and both dual parameterizations are single-exponential FPT. This is a regular, not merely bounded-degree, strengthening of the earlier common-class result. The graph transformations for the two decision problems need not be the same; class membership is the same.

Definitions of Z,T,D and full forts are as in the dossier. Both ZT and ZTD permit either actor color for neighbor forces, so their greedy closure is monotone and order-independent. In ZT the target shores are independent.

## 2. A general charging lemma

Pair the degree-two vertices x in L and y in R arbitrarily, one pair per attachment. A two-terminal gadget J is internally bipartite, with exactly two degree-two ports b in R and a in L; all other vertices have degree three. Join b to x and a to y. Every old deficient vertex receives one extra neighbor, so the resulting graph is cubic. Suppose for a given rule R and constant B that:

(i) There are B seeds of J and a legal preliminary schedule (not coloring old vertices) that colors both ports regardless of the initial colors of x,y. Once x,y are blue, the remaining gadget can be colored without any other old vertices' actions.

(ii) In any successful global schedule, if e of the two old endpoints are first colored by forces from their gadget ports, then that gadget has at least B+e initial seeds.

The upper bound follows by preclearing all ports, replaying an optimal G schedule (all new neighbors are blue), then finishing gadgets. For the lower bound project the old initial seeds and every old endpoint first colored by a gadget to seeds of G. Replay the old-actor coloring steps in G, omitting steps whose targets are already blue or not old. Deleting extra neighbors and adding early blue vertices cannot invalidate a neighbor force with still-white target (actor color unrestricted), or a D step whose target remains white. Thus the projected seed set clears G. If the total seed count is s, (ii) gives z_R(G)<=s-Bm, proving the exact shift. This proof includes arbitrary interleavings, arbitrary external forces into gadget ports, and arbitrary pairing.

Connectivity: attaching a 2-connected J through distinct old vertices x,y of a 2-connected G preserves 2-connectivity. After deletion in J, its remainder stays connected and at least one attachment survives; after deletion in G, the same statement applies with roles reversed. Iteration preserves this property.

## 3. An 18-vertex ZT attachment, exact finite certificate

Take J with L={A_0,...,A_8}, R={B_0,...,B_8}. The R-indexed row masks of its incidence matrix, with bit j indicating neighbor A_j, are

    [50,50,194,140,289,260,280,137,69].

Equivalently the row neighbor lists are

    B0: A1 A4 A5
    B1: A1 A4 A5
    B2: A1 A6 A7
    B3: A2 A3 A7
    B4: A0 A5 A8
    B5: A2 A8
    B6: A3 A4 A8
    B7: A0 A3 A7
    B8: A0 A2 A6

Ports are a=A_6 and b=B_5. These are the only degree-two vertices. The graph is 2-connected, witnessed by the Hamilton cycle

    A0 B4 A5 B0 A1 B1 A4 B6 A8 B5 A2 B3 A3 B7 A7 B2 A6 B8 A0.

The 16 nonport vertices are a connected full fort: each has at least two neighbors there, both ports have two, and no outside old vertex has any. Connectivity also follows by inspection of the row list (the diagnostic tests the fort and whole gadget deletion).

We give an exhaustive finite certificate of the needed one-sided signature. Let C(r,S,d) be the singleton-row closure of blue target set S in the nine-column matrix with row masks r, omitting row d (d=9 means none omitted). Repeated sweeps over all rows reach the unique closure; nine sweeps suffice on nine columns. For the L-target direction use r above, free input port 6 and disabled output row 5. For R-target use transpose row masks

    [400,7,296,200,67,19,260,140,112],

free input port 5 and disabled output row 6. The exhaustive certificate enumerates every seed subset of the eight nonfree targets. The following entries are the number of masks reaching all nine targets with the given additional seed count, with the input port initially blue for free:

| Target shore | Output row | k=0 | k=1 | k=2 | k=3 |
|---|---|---:|---:|---:|---:|
| L | available | 0 | 0 | 15 | 48 |
| L | disabled | 0 | 0 | 0 | 35 |
| R | available | 0 | 0 | 11 | 36 |
| R | disabled | 0 | 0 | 0 | 25 |

The total masks checked at k=0,1,2,3 in each row are 1,8,28,56, respectively. All needed nonexistence statements, as well as both upper signatures below, are independently kernel-checked by the small Lean file [CubicRegularizationCertificate.lean](../sims/CubicRegularizationCertificate.lean), blob 6df23043b1820d3c1a2dd3af13b43249b178ab5d; it proves six closed Boolean equations by ordinary decide, not native_decide, with only propext in printed axiom dependencies. Interpretation of those finite equations as the signatures uses the elementary monotone closure argument above, not a fully formalized regularization theorem.

Lower (ii): examine one target shore. Give its input port a free initial color, since the only possible external actor into that shore is its old neighbor. Give the external output target its color free too, so no additional obstacle is imposed on the output row. Every retained internal move of a successful global schedule is then legal in this one-sided process. If the output row actor first colored the old endpoint, it cannot have colored any internal vertex at any time: an actor has at most one neighbor force. Disable that row. The table shows that at least 2 seeds in this shore are needed, or at least 3 if it made its output force, even after granting the free input color. Sum over shores: gadget seeds >=4+e.

Upper (i): use L seeds A0,A3 (mask 9), R seeds B0,B1 (mask 3). Without a free input port, the L-target closure with output row B5 disabled already contains A6 (early mask 207); the R-target closure with A6 disabled already contains B5 (early mask 119). These moves are legal with x,y white, since only the disabled output row has an outside white neighbor in its target shore. The two independent preliminary schedules therefore color both ports. Once x,y blue, enable the output rows; with the same seeds the complete closures are both 511 (all nine). This proves the claimed exact shift 4m.

## 4. ZTD attachment: two locks

The 146-vertex ZTD gadget consists of a 120-vertex controller and two disjoint 13-vertex locks, one at each boundary. We construct the lock at x in shore L; the other is its mirror with L/R exchanged.

Let W_x be the theta graph between R vertices A,B with three internally vertex-disjoint even paths

    A-w-B,   A-u-M-v-B,   A-f-N-j-B.

Here w,u,v,f,j are in L and M,N in R. All seven internal vertices have degree two within W_x, the endpoints degree three. Add four gate vertices: port b in R with neighbor u and external neighbor x; c1 in R adjacent to w,v; c2 in R adjacent to f,j; d in L adjacent to M,N. Each of the four gate vertices has one more neighbor to be supplied by the controller. Thus every W_x vertex becomes degree three and all gates become degree three after the external attachment of b to x. The port has degree two before external attachment. Construct the mirror W_y and its port a and three gates in the same manner.

**Relative fort charge.** If x and all W_x are white, no first W_x or x coloring can be performed by a gadget actor or a D at W_x. Each vertex of W_x has at least two white neighbors within W_x. Each outside gadget actor has zero or at least two neighbors in W_x union {x}: b sees u and x, other gates see their paired W_x vertices; every other gadget vertex sees zero. Outside old vertices cannot color W_x directly (their only gadget neighbor is a port). Consequently if x is first colored by a gadget port, there must have been at least one initial seed inside W_x. This argument allows arbitrary controller and other-lock colors and arbitrary external actions. Similarly output y charges a seed inside disjoint W_y.

**Finishing a lock.** Suppose all four gate vertices and their controller neighbors are blue, and x is blue, while W_x remains white. The following legal ZTD schedule clears W_x: b forces u; white M forces v and then D-colors itself; blue u forces A, blue v forces B; D-color w; white f forces N and then D-colors itself; D-color j. Each asserted force has exactly one white neighbor (all gates blue). This supplies the finishing phase with zero seeds in either lock.

## 5. ZTD controller: exact cost seventeen

A wire block is K_{3,3} minus one edge, with four core vertices L1,L2,R1,R2 spanning K_{2,2}, and two ports p in R joined to both L core vertices and q in L joined to both R core vertices. Each port has one external connection; each core vertex has degree three. Its K22 core is a full fort, so every successful schedule requires at least one seed in each wire block core, even if its ports become blue from outside.

Use sixteen primary vertices P_0,...,P_15 of alternating shores around a cycle in the **abstract** incidence order. For every successive pair P_i,P_(i+1 mod 16), insert a disjoint wire block connecting its opposite-shore ports to the corresponding primaries; no direct edge between primaries. Each primary has two block-port neighbors. The eight primaries on each shore are paired arbitrarily into four pairs. The two locks together have eight gates, four on each shore. Assign the four pairs on each shore to its four gates. For each pair, add a secondary vertex on the other shore, join it to the two primaries of its pair and its assigned gate. Hence each primary now has degree three, each secondary degree three, and every lock gate has its required controller connection. All vertices except the two ports are cubic before attachment; bipartition is explicit. Controller order 16+16*6+8=120; two locks add 26.

**Lower, including free external help.** The 16 disjoint K22 cores are full forts. Suppose there are exactly 16 seeds in the controller. Then one lies in each K22 core and none elsewhere. Grant every secondary vertex and every lock gate a free blue color, and allow arbitrary outside actions. No controller actor can color any controller white vertex: each wire core actor sees at most one seed in its block and a white port; each wire port sees at most one core seed and a white primary; each primary sees at most its one free blue secondary (both block ports white); each secondary sees only its gate blue (both primaries white). Every controller actor therefore has at least two white neighbors, including actors already blue. The only outside neighbors of controller vertices are lock gates, incident solely to already-free blue secondaries. There can be no first new blue controller vertex by Z,T or D. Thus successful schedules require at least 17 controller seeds. The grant of extra colors cannot harm the ZTD closure, so the bound applies without those grants and for arbitrary external schedules. Combined with the separate relative-fort charges in section 4, every successful schedule requires at least 17+e seeds inside the whole gadget.

**Upper, without using old vertices.** Seed P_0 and one core vertex of each of the 16 wire blocks, choosing that seed on the same shore as P_i in the block traversed from P_i to P_(i+1). Total 17. Process the blocks in order around the cycle. When entering a block with its near primary already blue, its near white port has precisely one white core neighbor and T-forces it. Both near-shore core vertices are blue. Either opposite-shore white core vertex T-forces the far port, then both opposite-shore core vertices D-color themselves, and the near port D-colors itself. The whole block is now blue; its far blue port forces the next primary if still white. The last primary was initially blue, so no move is needed there. This clears the backbone. For every secondary, one adjacent primary now sees it as its sole white neighbor, and forces it. The now-blue secondary forces the associated gate, since both primaries are blue. All controller and gate vertices, in particular both externally attached ports, become blue, without touching either white theta core or old endpoints. After the old graph is cleared, finish both locks by section 4. This verifies (i) with B=17, and the charging lemma gives the exact ZTD shift.

The gadget itself is 2-connected: the backbone is a cyclic chain of 2-connected K33-e wire blocks attached through distinct ports to successive primaries; deleting any one vertex leaves the remainder connected via the other direction of the cycle. Adding each secondary, joined to two distinct primaries, preserves 2-connectivity. Each theta is 2-connected and has four distinct gate-to-secondary connections to the controller. A deletion in the controller or a gate leaves at least three other links to its theta; a deletion inside a theta leaves the theta connected, each two-neighbor gate still attached to it, and even the port with its sole theta neighbor deleted remains attached to the controller. All remaining gate vertices connect to the combined graph. This proves 2-connectivity of the whole gadget.

## 6. A common cubic class and hardness

Apply the two separate regularizations to the earlier [subcubic gated-corridor compiler](subcubic-gated-corridors-agent38.md), section 7, with fixed g=3, using the connected bounded-cycle source F. Every F vertex has indegree and outdegree at least one, so every compiler vertex has degree two or three. Its perfect matching gives equal shore sizes. In its notation p=15, ell=3, M=76. Each F core has 2p vertices per shore and at most 7 degree-three vertices on each shore. Hence its number m of degree-two vertices per shore is at least 23 |V(F)|; its total order n_0<=76 |V(F)|<=4m. The new lifts have orders N<=150m. Each attached gadget has a disjoint connected full fort of order at most 16, so at least m>=N/150 vertices lie in such forts (in fact at least 4m).

Define U(G) to be the union of vertices in all connected full forts of order at most 16. The common class consists of 2-connected cubic bipartite graphs with |U(G)|>=N/150. This property is invariant under relabeling and polynomially recognizable by enumeration of subsets of bounded order. Both hardness reductions land in the class; compute the additive shift from the known number of deficient pairs and apply the exact identities. By the GT and L-Grundy dualities GT=N-z_ZT and L=N-z_ZTD, both classical decision problems are NP-complete there. Schedules give NP membership. No joint reduction preserving both values on an identical output is asserted.

For all four FPT results choose a maximal disjoint collection of qualifying forts. Every vertex of U is within distance 15 of their union, so |U|<=a C where a is the packing size and C=16 sum_(j=0)^15 3^j. Thus both dual optima >=a>=N/(150 C). Both primal sequence lengths are >=N/3 by maximal total domination sequence and degree three (and L>=GT). The same bounded-order brute-force closure argument as in the preceding theorem gives single-exponential FPT for every parameterization.

## 7. Reproducibility, limitations and priority

[Literal checker](../sims/cubic_regularization_agent38.js) blob 9504faa99a8dff168f9d7a0cbb4da2c2cd10d1d5 was executed before staging: PASS 35 base graphs (all balanced 2x2 and 3x3 incidence matrices of degrees 2/3), 70 lifted schedules from independently enumerated core optima, 130 attachments, 1105 full forts, 130 relative forts, 7800 local controller actor bounds, 856 deletion checks, maximum lift order 444. It exhaustively checks the finite ZT signature table. The ZTD cost proof is structural; no exhaustive seed optimization of 146-vertex attachments is claimed.

The Lean 4.36.0-rc2 local run completed with exit 0 and printed only propext for all six finite signature theorems; no sorryAx, native_decide or added axioms. Reproduce using the uploaded toolchain or an equivalent Lean 4.36.0-rc2 with Std.

This companion is distinct from the existing arbitrary-fixed-girth subcubic theorem: it strengthens maximum degree three to exactly three but permits 4-cycles. A general high-girth regular neutral filler is an open follow-up. Arbitrary pairing of deficient vertices does not by itself preserve bandwidth; no structural compression corollary for this regularization is claimed yet. Literature pointers: Scheffler arXiv:2508.18104 (GT/L duality and common-class question); Zhu's maximum uniquely restricted matching work establishes APX-completeness on bipartite max-degree-three and approximation on 3-regular bipartite graphs (not claimed here as a proof of the joint regular hardness theorem). Targeted search found no equivalent simultaneous cubic common-class result; full external priority assessment and independent reviews remain pending. No new original count.
