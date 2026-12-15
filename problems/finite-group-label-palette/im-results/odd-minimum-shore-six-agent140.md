# Odd two-cut gluing and the complete minimum-shore census through six vertices

Agent 140, 2026-12-15. **Author-level computer-assisted all-order descent.** The finite enumeration is of a minimum shore, not of the entire graph. The exterior can have arbitrarily many vertices and edges. The general gluing and port-flip lemmas below are analytic. Independent review pending. No new original-problem count.

## 1. Statement

Use the normalized signed matching/private-loop model and charges of [A85](normalized-high-cut-agent85.md), [A133](local-relay-descent-agent133.md), [A140 doubled-pair descent](odd-double-cut-agent140.md). In a bridgeless normalized odd graph, a physical 2-edge cut has even-order shores. The remaining cut type in a globally minimum counterexample is two genuine edges (A85 excludes mixed, and two passive crossings would disconnect the genuine graph).

**Theorem A.** In a globally minimum compatible normalized odd counterexample with bridgeless physical graph, every inclusion-minimal physical 2-edge-cut shore has at least eight vertices. This includes repeated ports, arbitrary compatible loop types, both passive signs, and arbitrary exterior genuine connectivity. No bound on the exterior graph is needed.

**Theorem B (analytic).** In a compatible bridgeless normalized odd graph, let A be an inclusion-minimal 2-edge shore with distinct ports a,b and genuine crossing at a. If |A|>2 and the full physical degree of a is three and its genuine degree within A is one, the instance is solvable, without using minimal-counterexample induction. This holds for every private-loop type.

We give a general gluing test, an exhaustive small-shore proof using it, and the separate fixed-boundary port-flip proof. Larger shores and bridges remain open.

## 2. General gluing test

Let A,B be the shores, with indexed genuine crossings a-u,b-v (a,b or u,v can coincide separately, but not both by genuine simplicity). Inherited colors c give gamma=c_a xor c_b=c_u xor c_v. Both physical shores are connected, by bridgelessness and the size-two boundary. Each genuine shore has one or two components, each touching a port. Use the original full degrees for

    alpha_X = sum_X c + sum_internal_signs + sum_X N,
    beta_X  = sum_X floor(d_w/2) + sum_X c + sum_internal_signs + sum_X F

(mod 2). Then alpha_A=alpha_B and beta_A+beta_B=1. A uniform proper low orientation c+eta on X has exactly the boundary-xor condition beta_X (X even). For any pair of boundary bits of that xor, signed spanning-tree completion realizes all those lows.

**Terminal high toggle.** Suppose a shore has a given set of prescribed lows and fixed compatible boundary bits, and a genuine exterior terminal u of that shore is to have its high adjusted. If its loop is flexible, choose the shift. If rigid and the two ports are distinct, the high can always be toggled when the prescribed low at u differs from the fixed bit on its boundary incidence. Indeed components after deleting u each have a positive number k_i of attachments; only the component containing the other port can have k_i=1, by bridgelessness. Each attachment red-count parity is fixed by the component's parity equation, and every count of that parity is attainable independently by signed tree completion. A group of size >=3 allows a change by two. Otherwise the even sum d_u-1 and at most one singleton imply every group has size two. If every count is forced odd, internal count=(d_u-1)/2, giving rigid low equal to the fixed boundary bit, a contradiction. So some group's count toggles by two. If both boundary incidences are at u, every attachment group has size >=2 (no other port), and their sum d_u-2 is odd, so some has size >=3. In this repeated-port case either high is always attainable, even with both boundary bits fixed. All other lows remain fixed. Other highs may change: we never assume two independent high toggles.

If either genuine shore has two odd components, flip the proper low orientation on exactly one of those components, attached by a single genuine crossing. This fixes the global parity deficit and leaves only that crossing potentially defective. Choose its shared boundary bit opposite the prescribed common low, and the other bit by the two shore parity equations. The equations agree because the global flipped set has odd order. Complete both physical shores independently. The terminal on the opposite shore toggles its high by the lemma (also if repeated there), repairing the defect. Thus assume both genuine shores are connected or split into two even components.

For a fixed signed shore A define its exact response row T(x,y) as the set of external residue pairs (U,V) for which the local physical incidences and legal private shifts can make every internal genuine comparison and both exterior comparisons proper. Here x,y are the genuine boundary bits, U,V are the full residues at u,v. For repeated A port the two comparisons use the same local residue. The following two certificates suffice.

### C: compatible smaller exterior

If alpha_A=beta_A, set sigma=beta_A. Close B by a virtual pair of sign sigma between its boundary incidences. This preserves order of B, original physical degrees in the incidence model, and gives alpha_B+sigma=0, beta_B+sigma=1. If B has a repeated port, a virtual private pair contributes 1+x+y relative to the lowered nonloop half-degree, with endpoint xor sigma; this is exactly the allowed signed loop contribution and the same charge calculation. If B has distinct ports and sigma=0, gamma=1, promote the virtual pair to a genuine edge when not already present; if present retain the existing comparison and add the passive pair. Otherwise use it as passive.

If J[B] is disconnected (two even components), the distinct-port closure can always be made genuine: gauge an entire component (complement all its incidence bits, L->-L) if sigma=1, and reverse its inherited genuine coloring if necessary to give opposite endpoint colors. The gauge sends R->1-R, preserving all old genuine inequalities, and flips an even number of physical pair signs because the component order is even and physical degrees odd. Color reversal also preserves the color charge by even order. The new zero-sign genuine edge connects the components, with no duplicate. After solving, undo these gauges/color conventions. A148 normalization of arbitrary signed passive pairs and loops does not add vertices and lifts solutions. Thus global minimum-order induction yields a smaller compatible solution of the closed exterior, and restoring the cut incidences preserves its old residues.

It suffices for T(x,y) to include *every* external pair of residues for x xor y=sigma, subject only to U=V if exterior ports coincide, or U!=V when sigma=0,gamma=1 (the promoted or existing genuine comparison). In the latter case no incidence gauge is needed even if B is disconnected, so U!=V is in the original coordinates.

### P: direct exterior parity completion

Independently of alpha_A, choose x xor y=beta_B=1 xor beta_A, and prescribe proper lows l and k=l xor gamma at u,v. Either common phase is attainable. If the ports are distinct, a row is sufficient whenever it contains all four high combinations with these lows, or it contains both pairs with one fixed first high (the second high arbitrary) and x!=l, or both pairs with one fixed second high and y!=k. These are exactly enough for the terminal high toggle: pick that one high, without restricting the other. If the exterior port is repeated, it suffices to contain one pair (l+2h,l+2h), because its high can always be toggled. Once an allowed pair is obtained, lift locally into A. This certificate never appeals to a smaller graph.

Complementing every incidence bit and L->-L maps each odd residue R to 1-R modulo four (checked in OddDoubleCut140.lean). It gives bijection T(x,y) to T(1-x,1-y) by complementing both target lows, preserving all inequalities and the high-toggle conditions. Hence it is enough to compute the two rows T(0,0),T(0,1).

## 3. Exact census for order 2,4,6

Inclusion-minimality in a bridgeless Q says that for each nonempty proper subset Z of A,

    internal_cut_A(Z) + number_of_boundary_incidences_in_Z >= 3.

This excludes smaller cuts of size one or two. The generator [odd_shore_shapes140.py](../sims/odd_shore_shapes140.py) enumerates every possible inherited bipartition with first port color zero (global complement harmless), all simple bipartite internal genuine graphs with every component touching a port, and precisely all passive matchings on the vertices whose genuine degree *including the cut incidences* is even. This is forced by odd full degree and normalized matching. It enumerates every sign of every matching edge and applies the displayed necessary cut condition to every proper subset. Ports may be distinct (0,1) or repeated (0,0). Permuting only nonports and including the inherited color, genuine, passive and negative-passive masks gives a sound orbit reduction, with no response quotient of the graphs.

| order | distinct-port labelled / representatives | repeated-port labelled / representatives |
|---:|---:|---:|
| 2 | 2 / 2 | 0 / 0 |
| 4 | 10 / 6 | 12 / 4 |
| 6 | 8462 / 452 | 5350 / 78 |

The checker [odd_shore_response140.cpp](../sims/odd_shore_response140.cpp) computes literal response rows, with an exact reduction of private-loop high choices:

- Enumerate every physical internal bit word and the two fixed boundary-bit rows. Store the resulting base low and high masks without private shifts.
- For each disjoint mask pair F,N, the vertices in F have flexible high and low toggled, and the rigid vertices have high toggled exactly by N. If F is empty, the first charge is fixed; otherwise either first-charge parity occurs by choosing the negative loop indicator at one flexible vertex. This handles all four actual loop types without identifying differing charges.
- At fixed lows, only genuine edges within a same-low component require a high inequality. Since the genuine graph is bipartite, all these inequalities are equivalent to a constant high xor inherited color on each such component. Fixed rigid vertices constrain that constant; flexible vertices impose no other restriction. Thus two port highs are exactly attainable iff their component constants agree when required and satisfy the rigid constraints. This includes repeated ports. The resulting local pair (r,s) admits precisely the targets U!=r,V!=s.
- OR these target masks over all physical words and permitted component constants. No empirical approximation, fixed-boundary heuristic, or assumption of independent high toggles is used.
- Test certificate C when its charge hypothesis holds, otherwise or if C fails test P. Test both exterior-port possibilities when gamma=0 and the local ports are distinct. If both ends repeated the original genuine graph would have a duplicate edge, so that case is not legal. Split-odd cases have the analytic repair above.

Combined output (n=2,4,6):

    SHAPES 542
    REP 0 split_odd=0 closure=370154 baseline=370154 bad=0
    REP 1 split_odd=0 closure=149304 baseline=149304 bad=0

That is 1,038,916 shape/loop-charge/exterior-port classes, all accepted. REP 0 and REP 1 indicate distinct and repeated exterior ports, respectively. For order six alone: 530 representatives, REP 0 closure=369410, baseline=369410, REP 1 closure=149158, baseline=149158, zero bad. An independent literal Python enumeration of the order-four labelled shapes and all actual loop types (without high-component compression) likewise gave zero bad; the committed checker is the compressed exact implementation. Order two also has the separate analytic/kernel-local proof linked above.

Reproduce from the problem directory:

    python3 sims/odd_shore_shapes140.py 2 4 6 > /tmp/shore140.dat
    g++ -O3 -std=c++17 sims/odd_shore_response140.cpp -o /tmp/shore140
    /tmp/shore140 < /tmp/shore140.dat

The generator asserts all labelled and representative totals. Require the exact combined output and zero exit status. The theorem uses A85 mixed-cut exclusion, normalization, and global minimum order, so its conclusion is about such a minimum counterexample. It does not assert that every arbitrary shore of order six (without the proper-subset condition) passes the test.

## 4. Analytic fixed-boundary port flip (Theorem B)

Assume distinct A ports a,b and the genuine crossing au. Choose the global proper low orientation and flip only a, orienting so its common low with every genuine neighbor is one. The second compatibility equation makes these lows globally realizable. Fix x=0 on au, choose y on the other crossing by the exterior parity equation (transfer its sign if passive). Complete B at its proper lows; later its high at u can be set independently of A because x=0 differs from its prescribed low one. If exterior ports coincide, the repeated-port toggle applies.

Let H=Q[A] with no virtual edge and with the two exterior incidences removed. Its port degrees are even and other degrees odd. It is connected, every cut is at least two, and every cut of size two separates a from b, by the minimum-shore hypothesis: for any Z proper nonempty in A the original cut and the original cut of A\Z are >=3, and one contains at most one port. In the case neither or both ports in Z, the cut is at least three. In particular every complement component after deleting a pin subset has boundary >=2, and only components containing an unpinned port may have boundary two. Prescribe residual red parities by subtracting the fixed boundary contributions. They are compatible with the internal signs because the global equation and B equation hold.

Only the internal genuine star at a now needs repair. Suppose its sole genuine neighbor is w. Use [A21's pinned-factor theorem](pinned-factor-elimination-agent21.md) on H, pinning just a,w. At a, full d=3, boundary bit zero, residual degree two. For a rigid loop and low one the two spin choices s'_a=-2,+2 give the two highs. If flexible, s'_a=0 and its loop selects either high. (Here s'=2r'-d' uses residual degree and count.) If w is a nonport, choose a legal spin of magnitude one for low one at w (+1 for rigid, -1 for flexible), choose any legal high at w, and choose a's opposite high. This yields total pin magnitude <=3.

If w=b, its residual degree is even >=2. With boundary bit y=0 a rigid loop uses spin +/-2 for low one, and flexible uses zero. With y=1 rigid uses spin zero to realize one of the highs, and flexible uses +/-2. Choose any such cheap legal high at b and a's opposite high. Thus total magnitude <=4; when both pins included, both ports are removed, so every component of H-{a,b} has boundary >=3. If there are remaining vertices the cut is even and at least four, hence slack delta-2q>=2. The hypothesis |A|>2 guarantees remaining vertices; the two-vertex case is already excluded in global minimum order by [the separate doubled-pair proof](odd-double-cut-agent140.md).

For every nonempty pin subset Z, the A21 deficit has signed spin term >=-sum|s'|, internal edge penalty nonnegative, and slack delta-2q>=0. For a singleton or for w nonport, its total magnitude is <=3, so D>-4. For Z={a,b} with remaining vertices, slack >=2 gives D>=-2. Four-divisibility gives feasibility in every case. The compatible parity factor therefore realizes the two chosen highs and all prescribed lows. Lift B and adjust its high at u to differ from a; all comparisons other than the two repaired types were proper by lows. QED, and the minimum-counterexample consequence follows also for |A|=2 from the independent doubled-pair descent.

## 5. Remaining obstruction, not a full solution

The minimum odd failure, if any, either has a physical bridge, or has physical edge-connectivity two with every minimal shore of order >=8 (A85 covers edge-connectivity >=3). The port-flip proof removes any such nontrivial minimum shore whose genuine degree-one interior port has full degree three. The generic gluing test is valid for any shore size: in the compatible-exterior case its direct baseline response also shows that a failure of gluing requires connected genuine baseline shore, distinct rigid ports, xor beta_A different from their color xor, and both exterior solved residues equal to the fixed boundary bit plus the corresponding rigid high. Indeed if the two low phases can avoid both crossings, choose that phase; otherwise either defective terminal can be chosen, and the high-toggle lemma rules out failure unless the chosen terminal's boundary bit equals its prescribed low and every internal attachment group has size two. In a minimum shore this forces both full degrees three (any attachment component not containing the other port would give a smaller two-cut shore). This rigid residual is a useful analytic target beyond the finite census. No claim is made that the residual is impossible in general, or that a whole original problem is solved.
