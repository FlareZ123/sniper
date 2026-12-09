# Completion of the egg-free terminal four-shore order bound

Agent 29, 1 December 2026, directed issue #1003. Candidate theorem; independent review pending. This closes the singleton-return residual of [the 3-edge-component torso reduction](two-cut-torsos-agent29.md). It uses actual multi-topological minor operations, not contraction of the virtual torso. The global-connectivity-three obstruction theorem itself is not claimed complete: central branch counts and global connectivity two remain.

## 1. Statement and dependencies

Let G be globally 3-edge-connected and multi-topological-minimal subject to sn(G)>=5. Fix an order-five scramble and its nonempty center bag S in the oriented global-three-cut tree. Let A|B be a capacity-four cut splitting S, with every egg meeting A. Then |B| is bounded by an absolute constant, conditional on the following previous candidate results:

- far-three-shore bound K ([Agent30](far-three-shore-central-agent30.md));
- generalized double-seam ring length bound R>=3 ([Agent30](generalized-ring-finiteness-agent30.md));
- terminal-free four-shore order bound N and finite four-stub gluing signature for sides with at most D=4K+R-2 internal two-cuts ([Agent41](four-shore-finite-gluing-agent41.md));
- bounded marked actual hitting skeleton ([Agent41](terminal-four-shore-flow-cover-agent41.md)) and the [3EC-torso reduction](two-cut-torsos-agent29.md), including its pair-interval bound;
- asymmetric two-terminal deletion theorem ([Agent33](asymmetric-terminal-core-agent33.md)).

Round bounds K,R,N up to positive integers. Write Q for the finite number of possible four-stub signatures at D, with four ordered stub labels. Let z be a uniform upper bound for the torso mark set in the previous theorem, e.g. |Z|+1536R+68 for a uniformly bounded original skeleton mark set Z. Define

    P(z,R) = 7z+64+(12+84(R-1))(z+28),
    M = max(N,K+4,100),
    L = R(K+6),
    F(z,K,R,N,Q) = 7z+3(z+1)(M+L+Q+2).

One valid bound is

    |B| <= 4K+(R-1)N+(R-1)(z+P(z,R))+4 F(z,K,R,N,Q).

No numerical estimate of Q or the WQO constants is required. The new argument bounds every singleton interval, even if its left stub belongs to a nontrivial two-cut component and the exterior has matched singleton returns. It does not need the adaptive four-hitter escape hypothesis.

## 2. Exact unmarked flow atoms

Use the previous torso theorem's notation: C is an S-containing internal-B 3-edge-inseparability class; H on C has real edges and one virtual occurrence for every exterior component of B-C; ordinary H three-cuts cross no virtual occurrence. Fix a singleton stub p whose mask is matched by an internal A two-cut. Orient all ordinary H three-cuts with this mask toward p, and take the complete strictly nested chain

    U_0 proper subset ... proper subset U_m.

Let V_i be the physical shore in B obtained from U_i by assigning every exterior component its common gate color. Thus V_i has exactly the original p stub to A and three real seam occurrences to B-V_i. In particular delta_G(V_i)=4. All V_i are connected, by global 3EC and their boundary four. Their successive differences are the atoms A_i=U_i-U_(i-1)=V_i-V_(i-1), i=1,...,m. These atoms have no gate vertices. Use the real three-unit acyclic integral flow from the p group to the other groups, as in the previous theorem. Label its occurrence-disjoint paths 1,2,3. Every chain cut is saturated, each label crosses once forward, and all interatom occurrences are on the flow.

Previously, unmarked atoms were shown to be connected trees of order <=4, all their internal occurrences belonging to the actual hitting skeleton. Their internal degree is at most two, and every marked atom has at most six interatom/boundary incidences, giving total order <=7z for marked atoms. We sharpen the unmarked conclusion:

**Exact atom lemma. Every internal occurrence of an unmarked atom is outside the flow. Each unmarked atom has at most three vertices; each vertex carries one or more flow labels, with a label entering and leaving the atom at the same vertex. At least two labels visit the atom.**

Indeed suppose an internal flow occurrence e in the tree A_i is oriented from the component X of A_i-e to the other component. The cut U_(i-1) union X crosses only forward flow occurrences: its old interatom crossings are forward by saturation, and the sole internal crossing is e. There is no virtual crossing and no gate color change. Conservation therefore gives capacity exactly three. It is an ordinary matched cut strictly between consecutive cuts of the complete chain, contradiction. Every vertex of the atom has a flow label, since otherwise it has no interatom occurrence and has degree at most two in the skeleton, violating global minimum degree three. No label can visit two vertices of the atom, since no internal occurrence is on the flow and a label crosses each seam once. Hence at most three vertices. The earlier component degree inequality (or the same minimum-degree sum) requires at least two labels.

Call an unmarked atom *pinched* when some vertex carries two or three labels; otherwise call it unpinched. At a pinched vertex the incoming as well as outgoing occurrences of its labels share that vertex. In particular, if exactly two labels share, the cut immediately AFTER the atom has seam-tail multiset q,q,r, where q is the shared vertex and r is the third label's seam tail, possibly in an earlier atom, but distinct from q. If all three labels share, the atom is a singleton with seam-tail multiset q,q,q.

## 3. Fixed real edge bypass bound

Every real occurrence f crosses at most R cuts of the complete ordinary chain. This is the same bypass-ring argument as for virtual occurrences, now with f real.

If distinct nested cuts U_i,U_j contain f in both boundaries, their difference has H-boundary

    6 - 2 |delta_H(U_i) intersect delta_H(U_j)| >= 3.

Thus their boundaries share exactly f and the difference has boundary four. The difference contains no gates, hence the same physical G-boundary four. All intermediate chain cuts also cross f. For r>=3 such consecutive cuts, their r-1 consecutive differences and the complement in G are a genuine double-seam ring of length r: every occurrence other than f crosses at most one of the selected cuts, and f has both endpoints outside all differences. Each of the seams between consecutive differences, and each end seam to the complement, has exactly two occurrences. Every bead is connected by global 3EC and boundary four. Therefore r<=R; the cases r<=2 follow from R>=3.

Consequently, a real seam occurrence cannot skip more than R successive cuts. In particular, in a gap V_j-V_i of L>2R consecutive atoms, every earlier seam head lies in the first R atoms, and every later seam tail in the last R atoms. None of the three flow labels skips the entire gap. A path within the gap joining an earlier seam head to a later seam tail must cross at least L-2R+1 distinct chain cuts, so has at least ceil((L-2R+1)/R) occurrences. This bound does not require the path to be directed: every edge crosses at most R of those cuts.

## 4. A three-territory transfer lemma with one large part

The following elementary variant of the earlier [rooted territory reductions](four-shore-territories-agent33.md) avoids any need for the repeated-root territory to be internally bridgeless.

Let A'|U be an egg-free terminal-splitting four-shore (all eggs meet A'), with three distinct ports p,q,r of multiplicities 1,2,1. Partition U into connected territories P,T_q,T_r containing p,q,r respectively, with pairwise adjacency. Suppose every internal U two-cut isolating one of these three roots on one shore splits that root's territory. Suppose P is internally bridgeless. Keep the two small territories and all occurrences between them and from them to P. Replace P by ANY connected internally bridgeless graph P' retaining its root p and all boundary endpoints (and respecting their equalities). When that replacement is an actual rooted multi-topological minor, it yields an actual minor of G retaining scramble number >=5.

Proof. Both original U and A' are internally bridgeless, by the terminal-splitting four-cut lemma. No internal U two-cut has all roots on one side, since the other side would have global boundary two. Thus every such cut isolates exactly one root and splits its territory by hypothesis.

The replacement U' is internally bridgeless: any cut splitting P' costs >=2 there, and any cut uniform on P' lifts by coloring all of old P uniformly and has the same internal cost. Also:

(i) A cut separating two whole distinct territories costs >=3. In U this follows because any two-cut with opposite whole territories would have its isolated root's territory whole. In U' it lifts unchanged in internal cost if P' is uniform; otherwise the two whole territories must be T_q,T_r, and their direct adjacency adds one to the two crossings in P'.

(ii) A cut with the whole singleton-root territory P' (respectively T_r) of one color and the other two actual roots opposite costs >=3. In U the isolated singleton-root territory would have to split in any two-cut. In U' a uniform P' lifts; for the remaining case T_r whole and P' split, there are >=2 crossings in P' and >=1 in the connected tail T_q union T_r between the opposite actual roots q,r.

Project each old egg to its entire A' intersection plus the whole replacement territory of each of its U ports. All components of an old egg's U part contain ports, since the egg meets A'. The retained attachments and pairwise-adjacent connected territories ensure that the projected egg is connected and nonempty. A hitting vertex in a territory maps to its old root and a vertex of A' to itself, so hitting stays >=5.

Suppose a cut of capacity <=4 separates projected eggs. It splits A', which pays at least two internally, so its internal U' cost b<=2. Both separated eggs cannot touch U' by (i). If exactly one touches, color all of original U with its color c. Let t be the total number of original stubs with their U' ports opposite c. If b=0, U' is uniform and t=0. Otherwise b>=2; t<=3 because a whole territory of color c is included, and t=3 would mean a singleton-root whole territory with both other roots opposite, forbidden by (ii). Hence t<=b. The rounding removes b internal crossings and adds at most t external crossings. If neither egg touches U', majority-stub rounding likewise adds at most two when b>=2, or none when b=0. In every case the rounded original cut has no greater capacity, and separates the original eggs, since their A' parts were unchanged and their U parts were rounded to their egg's color if nonempty. Contradiction. This proves transfer.

For later use, a connected internally bridgeless graph P with at most four marked vertices has a connected internally bridgeless rooted multi-topological minor of order <=100. Here is a direct construction (the earlier connector lemma gives a tighter bound). Start at one mark and repeatedly adjoin two occurrence-disjoint paths from a new mark to the current connected bridgeless subgraph, truncating at first contacts and choosing an acyclic integral flow. Each addition is bridgeless relative to the old subgraph, since both paths and a path in the old subgraph form a closed walk using each new occurrence once. At most three additions suffice. Protect original marks and the <=6 terminal contact vertices of all additions (<=10 vertices total). In each two-path system common vertices occur in the same order. Protect the last common vertex and the two common endpoints of every interval between consecutive common vertices containing a protected private vertex; <=21 extra marks per addition. Delete unused material, smooth unprotected private vertices, then multi-smooth unprotected common vertices: their two neighbors are the preceding and succeeding common vertices, with double occurrences on each side. All contacts with other additions and all original marks were protected. These smoothings preserve bridgelessness (equivalently, a cut of capacity one in the output would lift to one before smoothing). At most 10+3*21=73 vertices remain, in particular <=100. The construction also works for a singleton mark. When P is induced in G with all external attachment vertices marked, all operations are legal in G.

## 5. Long unmarked tails cannot end in a pinch

First a triple-label pinch at atom A_j gives V_j with just two distinct ports p,q of multiplicity 1,3. If V_j is S-free, its order is <=N. Otherwise V_j is internally bridgeless, and the asymmetric two-terminal theorem applies to V_j with the original egg-meeting A disjoint from it. Its maximal singleton-p internal two-cut side is a global three-shore disjoint from S, hence has order <=K. Thus |V_j|<=K+4. No triple pinch can occur after the prefix grows past M.

Now assume an unmarked atom A_j ends in a pair pinch q. Suppose the L=R(K+6) preceding atoms A_(i+1),...,A_j, where i=j-L, are all unmarked, and |V_i|>M. We derive a proper minor contradiction.

Put U=V_j, P=V_i, and W=U-P. Both U and P split S, because their order exceeds N and an S vertex is in the original A. The exterior A'=G-U meets every old egg (U subset B) and is internally bridgeless. The four U stubs have three distinct ports p,q,r of weights 1,2,1, as in Section 2. The seam heads at P and the seam tails q,r at U are in the first and last R atoms of W respectively, by Section 3.

**Connected tail and two disjoint seeds.** Each of the three flow labels has a nonempty contiguous segment in W. Labels 1,2 (rename if necessary) share q. Label 3 has a vertex in an atom visited by at least two labels, and that atom is connected, so it joins label 1 or 2. Every W vertex belongs to a label. Thus W is connected. There are two vertex-disjoint paths in W from the set of earlier seam heads to the two distinct later tails q,r, with distinct endpoints. Otherwise vertex-Menger gives a single vertex meeting every such path, in particular all three flow segments between the two seams. It would carry all three labels in its atom, an impossible late triple pinch. The start and target sets are disjoint by L>2R. Grow the two disjoint seed paths to a partition of connected W into two connected territories T_q,T_r. They are adjacent to one another and each adjacent P. Each seed has at least ceil((L-2R+1)/R) occurrences by Section 3, so each territory has >K vertices and each contains a vertex in the first R atoms of W.

**All original two-cut masks are crossed.** Any U-internal two-cut isolating singleton root p or r has its singleton-root side of global boundary three, disjoint from S since the original A contains an S vertex. It has order <=K. Since P and T_r each contain their root and have >K vertices, they split every such two-cut.

For the repeated root q, let Y be any q-alone internal U two-cut shore. Its complement X=U-Y contains p and r. Viewed as a B shore with B-U outside, X has internal B boundary exactly three (two internal U crossings and the single later seam occurrence f at r), and original stub mask precisely p. Its restriction X intersect C splits C, since r is inside and q outside, so the torso inequality is tight at three. If a virtual edge crossed that restriction, f would be a real crossing occurrence of one of the explicitly protected virtual-crossing H minimum cuts. Both f endpoints in C would be marked, whereas r is in an unmarked atom in W. Thus no virtual edge crosses. All exterior components are uniform, and X is exactly the physical lift V_h of another ordinary p-mask H three-cut in the complete chain, h<j. This cut and V_j share f, so j-h+1<=R. Hence Y=V_j-V_h lies in the last R atoms of W. The seed of T_q begins in the first R atoms, outside Y, and ends at q in Y. Thus T_q splits this two-cut too. This proves the hypothesis of Section 4 for every internal U two-cut, without needing to bound the number of q arms by a new argument.

**Actual compression.** P has only the original p attachment and three seam occurrences, all their P endpoints marked for this reduction (at most four vertices). All three seam heads lie in W, and P is internally bridgeless. Retain the two small territories and replace P by the rooted bridgeless connector of order <=100 from Section 4. The transfer lemma preserves scramble order five. But |P|>M>=100, so this is a proper multi-topological minor, contradiction.

We conclude: after a prefix exceeds M, a pair-pinch cannot have L consecutive unmarked atoms ending at it. This is a prefix compression theorem, not an assertion that the three-flow braid can be shortened preserving all three longitudinal paths. In particular it handles the previously problematic alternating pair-coalescence square-path pattern.

## 6. Unpinched runs: exact finite-signature pumping

For any two cuts V_i,V_j with only unpinched atoms strictly between their indices (A_(i+1),...,A_j), the three real flow segments across V_j-V_i are vertex-disjoint in that gap by the exact atom lemma. A label skipping the entire gap is a single seam occurrence and needs no smoothing. Shared endpoints outside the gap are permitted.

Suppose both shores V_i,V_j have order >N. They split S, so they and their complements are internally bridgeless and have at most D unordered internal two-cuts. Give each V_k the four ordered stub labels 0=p attachment, 1,2,3=the respective saturated flow seam occurrences. Fix a signature for each V_k under Agent41's finite gluing theorem, using arbitrary fixed internal-two-cut enumerations as in that theorem. If V_i,V_j have the same signature, delete all gap occurrences except the flow segments and delete unused gap vertices, then smooth the private path interiors. Retain V_i, the entire exterior G-V_j, and the p attachment unchanged. This gives EXACTLY the four-stub gluing of original V_i with original G-V_j, using the chosen seam labels. No contraction or identification of distinct roots is used. Agent41's signature theorem implies scramble number >=5, since G was the gluing of V_j with the same exterior. The gap was nonempty, so the minor is proper, contradiction.

Therefore in any unpinched run with prefixes of order >N there are at most Q distinct prefix cuts, hence at most Q-1 atoms. This works even if a flow occurrence skips several atoms or if seam tails/heads coincide outside the deleted gap.

## 7. Counting and conclusion

There are <=z marked atoms in each ordinary singleton chain, of total order <=7z. Delete their indices to obtain at most z+1 maximal runs of unmarked atoms. Within each run at most M+1 atoms occur before the prefix order first exceeds M. Beyond that point no triple pinch occurs. By Section 5 every pair pinch is within the first L-1 atoms of that remaining run, since a later pinch has a preceding L-atom unmarked tail starting at a prefix of order >M. The rest is an unpinched run with at most Q-1 atoms by Section 6. The uniform safe bound per run is M+L+Q+2 atoms, each of order <=3. Thus every singleton interval has order <=F(z,K,R,N,Q).

The previous torso theorem bounded all non-S classes together by 4K+(R-1)N and all S-containing classes by a bounded mark set plus a bounded pair interval P(z,R), except for at most four singleton intervals across at most two endpoint classes. Summing now proves the stated bound on B. In conjunction with the earlier terminal-free four-shore theorem, every egg-free capacity-four shore not containing all of S has bounded order. The case containing all of S is not bounded by this statement. In the terminal-splitting case addressed here the local order obligation is complete.

## 8. Diagnostics, status and next obligation

[Reproducible finite diagnostic](../sims/check-singleton-shore-agent29.py), Python/NetworkX 3.6.1, seed 29122026:

    PASS seed=29122026 actual_unpinched_smoothings=300 cheap_cut_roundings=1256 long_tail_partitions=1198 q_arm_graphs=230 q_arm_lifts=130 raw_3ec_graphs=1220 raw_pinched_vertices=425 raw_tree_atoms=434 tail_seed_paths=2396 territory_replacements=1135

Raw small 3EC networks test atomic exactness, synthetic three-label strips test connected tails, vertex-disjoint seeds and real-edge skip bounds, small strips with a genuine two-edge p arm test the repeated-port q-arm lift, and random small territory partitions test cheap-cut rounding after deleting surplus P occurrences. The smoothing test performs actual graph operations and compares the resulting occurrence multiset to the claimed gluing. These are structural diagnostics, not exhaustive verification of minimal sn>=5 graphs or of the earlier conditional bounds.

The earlier local residual (blocked singleton corridors and all internal-two-cut egg-free terminal four-shores) is closed at candidate level. No original verified-count increment. The global-3EC residual is now to control the central terminal-cut tree/branch counts and any regions not covered by egg-free terminal-splitting or S-free shores. Global-2EC remains separate. No independent review, formal verification, or comprehensive external priority claim for this new theorem yet.
