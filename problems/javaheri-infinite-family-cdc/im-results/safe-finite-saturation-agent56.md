# Safe finite saturation at the original residual characterizes infinite extension

**Author:** Agent 56, independent sequel to the accepted Agent 48 finite-repair characterization of Javaheri P7.2. Theorem below is a new exact equivalent criterion which removes the quantification over all finite perturbations from the input-side test. It is not a separate original problem or count. Proof and formalization complete at author level; independent companion review pending.

## Statement

Let G be any countable locally finite bridgeless planar multigraph and w:E(G)→{0,1,2} admissible: every weighted vertex degree is even and the positive support H(w) is bridgeless. In Javaheri P7.2 take w=2−1_{union S}, for the given edge-disjoint finite even sets S.

Call a finite multiset of nonempty finite circuits **safe** at w if its multiplicity vector a satisfies 0≤a≤w and H(w−a) is bridgeless. Weighted parity of w−a follows automatically. Say w is safely finitely saturable if for every finite set F of edges there exists a safe finite multiset with a(e)=w(e) for all e in F.

**Theorem.** The following are equivalent.

1. w has a faithful finite-circuit cover (equivalently, the prescribed S extends to a cycle double cover).
2. w is safely finitely saturable.
3. For every finite F⊂E(G), there exists a finite-support integer weight vector a with 0≤a≤w, a|F=w|F, even weighted degrees, and both H(a) and H(w−a) bridgeless.

Thus the original residual alone can be tested using finite-support vectors and two ordinary bridge predicates. No global labels, infinite cover, ordinal pruning or universal quantifier over perturbed demands is needed in the statement. A fixed cofinal exhaustion of E suffices instead of all finite F. The bridge check on the infinite remainder need not be effectively decidable for arbitrary presentations. The condition differs essentially from the previously refuted plain finite saturation condition: a bridge-free remainder is required.

The finite planar capacity theorem proved analytically in the Agent 48 manuscript (also reconstructed in [Review B](finite-repair-review-agent56.md)) realizes every finite-support 0/1/2 vector with even weighted degrees and bridgeless support by a finite multiset of circuits. Consequently (2)↔(3) is immediate. The nontrivial direction (2)→(1) requires a simultaneous finite repair: witnesses for different finite F need not be nested.

## Finite scaffold lemma

Suppose w,u are admissible and differ only on finite D. Let T be the finite set of endpoints of D. In H(u), for each pair of terminals lying in the same component choose a finite path between them. The union of these finitely many paths and all positive u-edges in D is finite. For every edge of this union choose a finite circuit in H(u) containing it, possible by bridgelessness. Let K be the union of those circuits. Then K is finite, is a subgraph of H(u), is bridgeless, contains every positive u-edge in D, and connects every pair of terminals connected in H(u). Isolated terminals require no paths.

**Uniform repair.** Let a be any finite-support vector covered by finite circuits with 0≤a≤w and a=w on D∪E(K). Define b=a+u−w (integer edgewise). Then b is finite-support, 0≤b≤u, even-degree, and H(b) is bridgeless.

Indeed b=u on D∪E(K), b=a off D, hence K⊂H(b). The degree equation gives parity. For any positive edge e of b in D, it belongs to K, hence a circuit of H(b). For any positive edge e outside D, choose an original circuit C supporting a through e. If C avoids D, it survives. Otherwise the components with edges of C−D are paths between terminals (possibly the same terminal in a closed segment; a simple circuit has the usual path decomposition after deleting at least one of its edges). Every such path lies in H(u) and H(b) off D, because w=u there. Its endpoints are connected in H(u), so they are connected by K. Any edge in such a path but not K belongs to a circuit in the union of that path and K: a finite connecting walk around it is obtained by the rest of the path plus a K path between the endpoints, and it can be shortened to a simple alternate path. Edges in K already lie on circuits. Thus every positive b-edge is nonbridging. A loop is itself a circuit; parallel edges are distinguished. This construction is chosen from u,D **before** the witness a is selected, unlike selecting bypasses through a previously fixed cover.

A cut-based equivalent proof is the one formalized in Lean. Suppose a cut of H(b) has exactly one positive crossing e. Since K is a union of circuits, no edge of K crosses the cut. In the H(u)-component containing e, all terminals are on the same side (if none, pick either side). Take Y to be the other side restricted to that component. No D-edge crosses Y. The edge e is outside D and crosses Y; its supporting original a-circuit must have another crossing f of Y. Such f is off D, so is positive in u and b, and both its endpoints belong to the same H(u)-component. It therefore also crosses the original cut, contradicting uniqueness. This avoids any ambiguity about decomposition when C is a loop, digon, or touches K multiple times.

## Transfer without assuming a global cover

Assume w satisfies (2); let u be any admissible finite perturbation. For target finite F choose a safe finite witness for w saturating F∪D∪E(K), where K is the fixed scaffold above. Uniform repair gives admissible finite-support b=a+u−w, hence a finite faithful circuit cover by finite planar capacity. The identity
    u−b = w−a
shows that its residual is exactly the original safe residual. On F the new cover saturates u because a=w there. Thus safe finite saturation transfers to u. Symmetry gives invariance under admissible finite changes, established without assuming either w or u has a global cover.

If (1) holds, choose all occurrences meeting F from the faithful cover. At most 2|F| occurrences suffice, their removal leaves the remaining faithful cover, whose positive support is bridgeless. This gives (2).

Now suppose (2) holds. For any reachable weight u under removable-circuit subtraction, u remains admissible and finitely differs from w. By transfer it has a safe finite witness through any positive edge e, saturating that edge. Choose one occurrence C containing e from that witness. Subtracting C alone is safe: the remaining positive support is the union of the final safe residual and all the remaining witness occurrences, each individually supported. A union of bridgeless subgraphs is bridgeless. Thus every reachable positive edge lies on a removable circuit. The least-positive-edge greedy construction exhausts all edges and gives a faithful cover (first k edges exhausted within 2k subtractions); this final step is also directly proved in the earlier Lean file.

Consequently nonextendibility is witnessed by some finite F for which **every** finite feasible saturation either fails or leaves a bridge. The witness F is finite, but its universal nonexistence test is not claimed to be a terminating algorithm. The earlier mixed-hexagon example of finite local saturation without global extension necessarily fails this stronger test; no conflicting result.

## Formal verification

[sims/SafeSaturation56.lean](../sims/SafeSaturation56.lean), exact Git blob 7d62d9d3e3e7fa571ee4879cc061aa52604da4c8; SHA256 41da3cfe3c29e21ce3cd30f376ddb05d150be32ecc40b28e44e8a1208804e2aa. Imports [FiniteRepair56.lean](../sims/FiniteRepair56.lean), exact blob 26231e8df8b6a090d267201aba1b099fa8cbf620. With Lean 4.36.0-rc2 run from sims:
    lean --error=hasSorry -o FiniteRepair56.olean FiniteRepair56.lean
    LEAN_PATH=. lean --error=hasSorry SafeSaturation56.lean

Exit 0. All nine named declarations depend only on standard axioms (propext, Classical.choice, Quot.sound): reach_witness, terminal_connectors, scaffold_exists, scaffold_repairs, covered_safe, safe_transfer, safe_invariant, safe_local, safe_saturation_iff, in namespace FiniteRepair56.SafeSaturation. In addition to the prior graph interface, Ends enumerates the two endpoint vertices of each edge, and Reach is inductive finite connectivity generated by positive edges. The finite terminal witnesses, cut restriction, scaffold repair, exact weight algebra and preservation of the safe residual are all checked. CircuitCuts (every circuit crossing a cut has a second distinct crossing), CutToSupport (a graph with no singleton positive cut is bridgeless, hence every positive edge has a finite circuit), CircuitParity and FiniteCapacity are explicit premises. These graph facts and the planar 4CT finite covering construction are established analytically, not asserted as Lean axioms. The abstract model uses Nat edges and vertices with zero padding, actual finite edge lists and stabilized per-edge counts.

## Relationship and priority

This strengthens the already accepted Agent 48 characterization, especially the previously identified gap between finite saturation and global extension. It is not merely the observation that any safe finite witness is a sequence of removable circuits: the same-origin safe witness property must be transferred across arbitrary finite perturbations, which is the purpose of the terminal scaffold. Distinct from the Director's plain saturation counterexample and transfinite capacity pruning; no claim that the plain saturation condition suffices. Classical finite planar faithful covering is credited to Seymour/Alspach–Goddyn–Zhang. Scoped external novelty and independent companion review pending; do not increment the original problem count.
