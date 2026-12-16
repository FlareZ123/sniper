# Fully doubled minimum counterexamples excluded, including parallel repeat edges (Agent38)

2026-12-09; issue #4120. Rank-three sparse paving, compatible ordered tuples of literal bases, maximum total multiplicity two, every row fully wrong. This supersedes the simple-repeat-graph hypothesis of the direct-correction reduction in [the preceding common-blocker manuscript](common-blocker-pair-doubled-source-agent38.md), not its exact pair-distance theorem. The full sharp diameter remains open.

**Main theorem.** If every label occurs exactly twice, then either one row can be corrected in at most three exchanges in one orientation, or both tuples consist of duplicate bases with the same pairing of row indices. In the latter case the rows have a nontrivial balanced cut (one copy per pair), and in fact two independent disjoint-base layers. Thus no minimum-length counterexample in the whole hereditary max-two class is all doubled, with or without parallel repeat-incidence edges.

The proof also gives quantitative restrictions for mixed multiplicities, below. The exact original §6(i) is not claimed solved.

## 1. Direct correction with general union-admissibility

For a fixed fully wrong source row A={u,v,t} and target T={x,y,w}, the union of admissible old labels at a desired label a is the set of old labels that can replace a in at least one source donor of a. A common blocker is an old label absent from all three unions. The following strengthens Section 2 of the preceding manuscript to arbitrary max-two multiplicities and arbitrary source repeat-incidence graphs:

**Union theorem.** If every desired-label admissibility union has cardinality at least two, then a direct three-exchange correction exists iff no common blocker exists.

Use the [distinct donor scheduling theorem](three-donor-hard-row-agent38.md) and [two-plus-one obstruction](shared-donor-bidirectional-agent38.md). The common blocker is unique when it exists by the [universal allocation-hard trichotomy](universal-allocation-hard-agent38.md), and obstructs every allocation. Two different feasible perfect matchings using distinct donors guarantee that one schedules, even if the donor choices differ: the matching-dependent first/last obstructions and their incompatibility depend only on A,T and the forbidden packing.

Assume no direct three-exchange correction, and no donor contains all of T (otherwise the disjoint basis-pair correction works). First exclude any grouped donor B={x,y,z} with fresh filler z outside A union T. For every w donor C, the exact two-plus-one theorem gives one of:
- no allocation: C admits exactly t, and its retained pair is a two-element subset of a forbidden triple {r,s,z}, where {r,s,t}=A;
- terminal obstruction: C admits exactly t, and the five forced forbidden triples include {r,y,z},{s,x,z},{t,x,y}.

If w is unique, its union is a singleton, contradiction. Otherwise two w donors must satisfy the tests. In the no-allocation case the forbidden triples {r,s,z} for the two donors coincide (any two pairs among three old labels intersect), and the retained pairs are two-element subsets of the same three-element set. Those pairs intersect, but each of r,s,z already occurs in A or B, so the common label would occur three times. If both tests are terminal their t is the same by uniqueness of the forbidden completion of {x,y}, again violating union size. Mixed tests force two distinct forbidden triples sharing z and an old label (the no-allocation old pair must intersect the terminal old pair). Thus all grouped donors have old fillers. This argument does not assume the repeat graph simple.

Two grouped donors cannot contain the same desired pair x,y: their old fillers u,v are different by max-two, and every w donor would have to reject both u,v genuinely by the old-filler two-plus-one test. This is impossible by packing. Consequently the grouped pairs form a simple graph on the three desired labels. Let g be its edge count.

* g=0: the union matrix has all desired degrees at least two. Hall failure is precisely a missing old column (common blocker); otherwise there are two perfect matchings by an alternating cycle, and donors can be chosen independently since each holds only one desired label.
* g=3: B={x,y,u}, D={x,w,v}, E={y,w,t}. Old fillers distinct. Forbidden {u,v,x},{u,t,y},{v,t,w} by the grouped tests. The assignments (x,y,w) to (v,u,t) from (B,E,D), and to (u,t,v) from (D,B,E), both work on donor sides.
* g=2: B={x,y,u}, D={x,w,v}, forced forbidden {u,v,x}. At y, donor B admits only t (collides with u, rejects v genuinely); at w, D admits only t. The union-size assumption forces additional singleton donors E of y, F of w. E must reject v genuinely, hence admits u (u is absent by saturation). Likewise F admits v. Assignments (v,u,t) from (B,E,D) and (u,t,v) from (D,B,F) both work.
* g=1: B={x,y,u}. Every w donor rejects u, and their union admits v,t. If neither any extra x donor nor any extra y donor admits u, it is common. Otherwise WLOG D is a singleton x donor admitting u. If B at y admits v,t, there are two assignments with D for x and B for y. If B at y admits only v, then {u,x,t} is forbidden, B at x admits t, and the union condition on y forces an additional singleton E. It must admit t or u: otherwise u is absent from E (saturated) so t must collide, and the forbidden replacement by u forces x as the other filler, contradicting singleton status. The assignment (u,v,t) from (D,B,w-donor) is available; additionally (u,t,v) from (D,E,w-donor) if E admits t, or (t,u,v) from (B,E,w-donor) if E admits u. The other sole-admissible case symmetric.

In every noncommon case there are two distinct matchings and one schedules. This proves the union theorem without source simplicity, without assuming all desired labels doubled, and without treating repeated occurrences as distinct labels.

## 2. A doubled singleton union forces a parallel-donor triangle

Every noncommon hard row (no direct three-swap correction) now has a desired label with singleton admissibility union. If that desired label x is unique, its sole donor must share an old label with A, since two genuine rejections through one pair are impossible.

If x is doubled, write A={r,s,t}, with sole admitted old label t at both donors. Each donor must collide with r or s; at most one spare occurrence of each exists. Thus they have respectively one of r,s, not both. Their other fillers z,z' give forbidden {r,s,z},{r,s,z'}, so z=z'. The two donors are

    B={x,z,r}, C={x,z,s}, H={r,s,z} forbidden.

All five labels x,z,r,s,t are distinct: forbidden packing gives r,s,z distinct; source rows give x distinct from z,r,s, full wrongness x outside A, and t cannot equal z since z is already doubled in B,C and t occurs in A. The other parallel label z cannot be desired at A in a hard instance: if it were, the two grouped donors B,C for x,z would have old fillers r,s, and every donor of the third desired would have to reject both r,s genuinely, impossible. Call this motif a parallel-donor triangle (centre A, parallel pair B,C). No source row other than A can be the centre for the same pair B,C, since the spare occurrences of both third labels r,s are in A.

The double pair B,C has exactly two shared labels, not three. Such parallel pairs are disjoint as row pairs: both shared labels are saturated, so B has at most one label in common with any other row, and likewise C. In particular witness labels of distinct pairs are disjoint.

## 3. Shared-label blocker restriction and the crucial counting resource

Let H denote common-blocker rows in a given orientation. For this section classify a row as common only if fully wrong and has a common blocker; every such row is hard. Let J be the complement, including noncommon hard and cheap rows.

**Parallel holder restriction.** Suppose a source double pair B,C shares x,z and has distinct third labels r,s. A target holder A' of x that is common-hard must have old common blocker r or s. Indeed its source row A is not B,C because x is fully wrong. Thus its blocker u cannot equal z (already saturated in B,C). If u differs from r,s too, both replacements of x by u give distinct forbidden {u,z,r},{u,z,s}, impossible. Same reasoning for a target holder of z. In a parallel-donor triangle of Section 2, the only outside row containing either third label is its centre A, which is noncommon. Therefore both x and z have **both target occurrences in J**.

**Distinct-blocker edge.** Suppose common-hard rows A,D share a target label x but have different blockers u,v. Each of the two source donors of x rejects both u,v. Each must collide with one; the old labels u,v have at most one spare occurrence outside A,D, so the collisions separate and the other fillers coincide by packing. The donors are B={x,z,u}, C={x,z,v}, with forbidden {u,v,z}. By the parallel holder restriction, only the rows A,D could be common-hard target holders of either x or z. Neither can target z: e.g. if A did, donor C must reject replacing z by u, forcing {u,x,v} in conflict with {u,v,z}. Thus the other parallel label z has both target occurrences in J. The source pair supports at most one such distinct-blocker target edge: its third labels determine the two outside blocker rows, and z cannot be a common-hard desired at either. It cannot witness a parallel-donor triangle of Section 2 because its two third-label spare occurrences lie in distinct rows A,D rather than a single centre.

Choose one singleton-union witness for each noncommon hard row, preferring a unique desired label if one exists. Let o_U count those assigned unique labels, o_P those assigned parallel-donor triangles. Let c be the number of cheap rows, b the number of distinct-blocker target edges between common-hard rows (one edge per actual doubled label), U the total number of globally unique labels, U_J the number of unique target incidences in J. All o_U chosen unique labels are distinct and in J. The o_P parallel pairs are distinct (unique centre), and the b pairs are distinct and disjoint from them. Therefore J contains both target occurrences of at least b+2o_P distinct doubled labels. It also contains U_J unique labels. Slot counting gives

    2 b + 4 o_P + U_J <= 3 |J| = 3(o_U + o_P + c),
    hence 2 b + o_P + U_J <= 3(o_U+c).

This is the decisive stronger inequality; counting only the parallel source pairs, rather than both target occurrences of the witness labels, loses this conclusion. The arbitrary finite slot counting lemma two_slot_capacity is kernel-checked without any cardinality axiom.

## 4. All-double theorem and mixed restrictions

Assume no forward-cheap row and all labels doubled. Then c=o_U=U_J=0. The preceding inequality forces b=o_P=0, so every row is common-hard. Every doubled label joins two target rows with the same common blocker. Common blockers are unique; their total multiplicity at most two means a row has at most one distinct same-blocker neighbor. Since every target row has three doubled labels, all three join the same partner. Thus the target consists of disjoint index pairs of identical triples, and every such pair shares its common blocker in the source.

If there is a reverse-cheap row the theorem is done. Otherwise apply the same proof reversed: the source consists of disjoint index pairs of identical triples. A pair of identical source rows uses both occurrences of every one of its labels, so the target pairing, which shares a blocker in the source, must equal the source pairing. Select one index from each pair; source and target both have every label exactly once on these indices. The complementary indices likewise have every label exactly once. This is a nonempty proper balanced cut. The balanced membership argument is checked by aligned_cut_balanced. In particular a length-minimum max-two counterexample cannot be all doubled: either fix a row and induct in the hereditary class, or use this balanced cut and induct independently on the two nonempty halves. (The prior bidirectional discrepancy-two theorem already makes such a minimum counterexample fully wrong.) One must not replace this with an unconditional induction for the nonhereditary all-double subclass alone.

For arbitrary mixed multiplicities, no forward-cheap row implies

    o_P + 2 b <= 2 o_U,   o_U+o_P <= 3 U,

using o_U <= U_J <= U. Thus at most 3U rows are noncommon hard, and every distinct-blocker edge consumes the same exceptional-slot resource. Another useful bound: let p_Y be the total excess parallel multiplicity on same-blocker target pairs among common-hard rows (bounded by the total parallel excess of the target repeat graph). Those same-blocker pairs form a matching, so the number of H-H target edges is at most |H|/2 + p_Y + b. Let e be the number of target repeat edges within J, and m the number crossing H,J. With U_H=U-U_J,

    2|H| - U_H - 2 p_Y - 2 b <= m <= 3|J| - U_J - 2e,
    e >= b + 2 o_P.

The b terms cancel, giving

    2k <= 5c + 3o_U + o_P + U + 2p_Y.

If no cheap row this implies 2k <= 6U+2p_Y. In the simple-source case b=o_P=0, yielding the stronger 2k <=4U+2p_Y (in particular the earlier k<=2U when both endpoints simple). These bounds do not yet eliminate mixed cases with sufficiently many unique labels. A minimum counterexample needs at least one unique label and must meet the previous cut-defect condition. In either orientation any noncommon hard row or distinct-blocker edge obeys the exceptional-slot inequalities. No full original increment.

## 5. Formal verification

[Parallel38.tar.gz](../sims/Parallel38.tar.gz), Git blob edd11aade7f0dd2234973499735fa7b1b3c115f0; SHA256 531911d4c877f07baa1ff222b8d83c51baee6d2091f3e848e379ad71e56c3fc9. Extract together with [DoubledStructure38.tar.gz](../sims/DoubledStructure38.tar.gz). With Lean 4.36.0-rc2 run:

    lean -o PairStructural38.olean PairStructural38.lean
    LEAN_PATH=. lean Parallel38.lean

All 15 printed declarations kernel PASS, standard-only axioms (or none), no sorryAx/custom axioms/native_decide. They check twin_rejectors (literal arbitrary labels), two_subsets_intersect, parallel_blocker and unused_shared_label, max-two source membership and spare occurrence uniqueness, triangle holder restrictions, finite slot injection, both counting bounds, and aligned-cut compatibility. The union-theorem case assembly and assignment of actual witnesses to slot indices, as well as the global row-correction/induction, are analytic as above. Author-level mathematical result, independent reviews and scoped priority not yet obtained.
